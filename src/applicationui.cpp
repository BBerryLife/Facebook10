#include <QRegExp>
#include <QNetworkRequest>
#include <QNetworkCookie>
#include <QTimer>
#include "applicationui.hpp"

#include <bb/cascades/Application>
#include <bb/cascades/QmlDocument>
#include <bb/cascades/AbstractPane>
#include <bb/cascades/LocaleHandler>

#include <QtDeclarative/qdeclarative.h>
#include <QtDeclarative/QDeclarativeEngine>
#include <QtDeclarative/QDeclarativeContext>
#include <QCoreApplication>
#include <QDir>
#include <QFile>
#include <QFileInfo>
#include <QLocale>
#include <QStringList>
#include <QMutex>
#include <QMutexLocker>
#include <QDateTime>
#include <QTranslator>

#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

using namespace bb::cascades;


namespace
{
    // Thử tạo thư mục và ghi file thật để chắc chắn ghi được.
    bool dirWritable(const QString &dir)
    {
        if (!QDir().mkpath(dir))
            return false;
        QFile t(dir + "/.w_test");
        if (!t.open(QIODevice::WriteOnly | QIODevice::Truncate))
            return false;
        t.write("x");
        t.close();
        QFile::remove(dir + "/.w_test");
        return true;
    }

    QStringList logDirCandidates()
    {
        QStringList c;
        c << QDir::currentPath() + "/shared/documents/Facebook10";
        c << QString("/accounts/1000/shared/documents/Facebook10");
        c << QString("/accounts/1000/shared/misc/Facebook10");
        return c;
    }

    QString tailOf(const QString &path, int maxBytes)
    {
        QFile f(path);
        if (!f.open(QIODevice::ReadOnly))
            return QString("(khong doc duoc)");
        qint64 size = f.size();
        if (size > maxBytes)
            f.seek(size - maxBytes);
        return QString::fromUtf8(f.readAll());
    }

    // Ghi thông điệp Qt/QML (console.log, cảnh báo, lỗi nạp file QML...) vào console.log.
    // File được giữ mở; các dòng cảnh báo lặp lại vô ích chỉ được đếm để không làm chậm app.
    QString g_consolePath;
    QFile *g_consoleFile = 0;
    QMutex g_consoleMutex;
    int g_noiseCount = 0;

    bool isNoiseMsg(const char *msg)
    {
        return strstr(msg, "Invalid scaling method")
            || strstr(msg, "ConstantsManager: cannot find cppSource")
            || strstr(msg, "preferredWidth is NOT set");
    }

    void writeConsoleLine(const char *tag, const char *msg, bool flushNow)
    {
        if (!g_consoleFile)
            return;
        QByteArray line = QDateTime::currentDateTime().toString("MM-dd HH:mm:ss").toUtf8();
        line += " ";
        line += tag;
        line += " ";
        line += msg;
        line += "\n";
        g_consoleFile->write(line);
        if (flushNow)
            g_consoleFile->flush();
    }

    void fb10MsgHandler(QtMsgType type, const char *msg)
    {
        QMutexLocker lock(&g_consoleMutex);
        if (type != QtFatalMsg && isNoiseMsg(msg)) {
            ++g_noiseCount;
            if (g_noiseCount == 1 || g_noiseCount % 500 == 0) {
                QByteArray s = "(log lap lai da luoc bot, tong so dong: " + QByteArray::number(g_noiseCount) + ")";
                writeConsoleLine("N", s.constData(), true);
            }
            return;
        }
        fprintf(stderr, "%s\n", msg);
        const char *tag = (type == QtWarningMsg) ? "W" : (type == QtCriticalMsg) ? "C" : (type == QtFatalMsg) ? "F" : "D";
        writeConsoleLine(tag, msg, true);
        if (type == QtFatalMsg)
            abort();
    }

    QString listDir(const QString &dir)
    {
        QString out;
        QFileInfoList l = QDir(dir).entryInfoList(QDir::Files | QDir::NoDotAndDotDot, QDir::Name);
        if (l.isEmpty())
            return "  (trong hoac khong ton tai)\n";
        for (int i = 0; i < l.size(); ++i)
            out += QString("  %1  (%2 bytes)\n").arg(l.at(i).fileName()).arg(l.at(i).size());
        return out;
    }
}

/* ------------------------------------------------------------------ */
/* FbCoreController                                                    */
/* ------------------------------------------------------------------ */

FbCoreController::FbCoreController(QObject *parent) :
        QObject(parent),
        m_process(new QProcess(this)),
        m_loginProc(new QProcess(this)),
        m_msgProc(new QProcess(this)),
        m_net(0),
        m_datrHops(0),
        m_restartTimer(new QTimer(this)),
        m_tickTimer(new QTimer(this)),
        m_state("stopped"),
        m_port(47835),
        m_loginPort(47836),
        m_failures(0),
        m_stopping(false)
{
    // Thư mục làm việc của app BB10 là sandbox: app/, data/, shared/, tmp/
    m_root = QDir::currentPath();
    m_corePath = m_root + "/app/native/fbcore";
    m_loginPath = m_root + "/app/native/fblogin";
    m_dataDir = m_root + "/data/fbcore";
    // Chọn thư mục log ghi được đầu tiên; nếu không có thì dùng thư mục data.
    m_logDir = m_dataDir + "/logs";
    QStringList cands = logDirCandidates();
    for (int i = 0; i < cands.size(); ++i) {
        if (dirWritable(cands.at(i))) {
            m_logDir = cands.at(i);
            break;
        }
    }

    // Bắt log console của QML và lỗi nạp file; giữ file dưới ~600 KB
    QDir().mkpath(m_dataDir);
    g_consolePath = m_dataDir + "/console.log";
    if (QFileInfo(g_consolePath).size() > 600000) {
        QFile::remove(g_consolePath + ".old");
        QFile::rename(g_consolePath, g_consolePath + ".old");
    }
    g_consoleFile = new QFile(g_consolePath);
    if (!g_consoleFile->open(QIODevice::Append)) {
        delete g_consoleFile;
        g_consoleFile = 0;
    }
    qInstallMsgHandler(fb10MsgHandler);
    qDebug("=== Facebook10 khoi dong ===");

    m_restartTimer->setSingleShot(true);

    connect(m_process, SIGNAL(started()), this, SLOT(onStarted()));
    connect(m_process, SIGNAL(finished(int, QProcess::ExitStatus)),
            this, SLOT(onFinished(int, QProcess::ExitStatus)));
    connect(m_process, SIGNAL(error(QProcess::ProcessError)),
            this, SLOT(onError(QProcess::ProcessError)));
    connect(m_restartTimer, SIGNAL(timeout()), this, SLOT(onRestartTimeout()));

    // Nhịp 2 giây cho QML (QTimer không dùng trực tiếp được trong QML Cascades)
    m_tickTimer->setInterval(2000);
    connect(m_tickTimer, SIGNAL(timeout()), this, SIGNAL(tick()));
    m_tickTimer->start();
}

FbCoreController::~FbCoreController()
{
    stop();
}

void FbCoreController::setState(const QString &state, const QString &error)
{
    m_state = state;
    if (!error.isEmpty())
        m_lastError = error;
    emit stateChanged();
}

void FbCoreController::killStale()
{
    // Nếu lần chạy trước bị tắt đột ngột, fbcore cũ có thể còn giữ cổng.
    QFile pidFile(m_dataDir + "/fbcore.pid");
    if (pidFile.exists() && pidFile.open(QIODevice::ReadOnly)) {
        int pid = QString::fromLatin1(pidFile.readAll()).trimmed().toInt();
        pidFile.close();
        if (pid > 1) {
            if (::kill(pid, SIGTERM) == 0)
                ::usleep(300000);
        }
        QFile::remove(m_dataDir + "/fbcore.pid");
    }
}

void FbCoreController::start()
{
    if (m_process->state() != QProcess::NotRunning)
        return;

    m_stopping = false;
    m_restartTimer->stop();

    QDir().mkpath(m_dataDir);
    QDir().mkpath(m_logDir);

    if (!QFile::exists(m_corePath)) {
        setState("missing", "Khong tim thay " + m_corePath);
        return;
    }

    killStale();

    QProcessEnvironment env = QProcessEnvironment::systemEnvironment();
    env.insert("LD_LIBRARY_PATH",
               m_root + "/app/native/lib:" + m_root + "/app/native:"
               "/usr/lib/qt4/lib:/base/usr/lib:/base/lib:/base/lib/dll:/proc/boot");
    m_process->setProcessEnvironment(env);
    m_process->setWorkingDirectory(m_dataDir);
    m_process->setStandardOutputFile(m_dataDir + "/fbcore_out.txt");
    m_process->setStandardErrorFile(m_dataDir + "/fbcore_err.txt");

    QStringList args;
    args << "--data" << m_dataDir
         << "--logdir" << m_logDir
         << "--port" << QString::number(m_port);

    setState("starting");
    m_startedAt = QDateTime::currentDateTime();
    m_process->start(m_corePath, args);

    startLoginHelper();
}

bool FbCoreController::loginHelper() const
{
    return QFile::exists(m_loginPath);
}

void FbCoreController::startLoginHelper()
{
    if (!QFile::exists(m_loginPath) || m_loginProc->state() != QProcess::NotRunning)
        return;
    QProcessEnvironment env = QProcessEnvironment::systemEnvironment();
    env.insert("LD_LIBRARY_PATH",
               m_root + "/app/native/lib:" + m_root + "/app/native:"
               "/usr/lib/qt4/lib:/base/usr/lib:/base/lib:/base/lib/dll:/proc/boot");
    // fbcore ghi cacert.pem vào thư mục dữ liệu khi khởi động; fblogin dùng chung file này.
    env.insert("SSL_CERT_FILE", m_dataDir + "/cacert.pem");
    m_loginProc->setProcessEnvironment(env);
    m_loginProc->setWorkingDirectory(m_dataDir);
    m_loginProc->setStandardOutputFile(m_dataDir + "/fblogin_out.txt");
    m_loginProc->setStandardErrorFile(m_dataDir + "/fblogin_err.txt");
    QStringList args;
    args << "--data" << m_dataDir
         << "--port" << QString::number(m_loginPort)
         << "--fbport" << QString::number(m_port);
    m_loginProc->start(m_loginPath, args);
}

void FbCoreController::stopLoginHelper()
{
    if (m_loginProc->state() != QProcess::NotRunning) {
        m_loginProc->terminate();
        if (!m_loginProc->waitForFinished(1000)) {
            m_loginProc->kill();
            m_loginProc->waitForFinished(500);
        }
    }
}

void FbCoreController::fetchDatr()
{
    if (!m_net)
        m_net = new QNetworkAccessManager(this);
    m_datrHops = 0;
    requestDatr(QUrl("https://www.facebook.com/"));
}

void FbCoreController::requestDatr(const QUrl &url)
{
    QNetworkRequest req(url);
    req.setRawHeader("User-Agent", "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Mobile Safari/537.36");
    req.setRawHeader("Accept-Language", "en-US,en;q=0.9");
    QNetworkReply *reply = m_net->get(req);
    connect(reply, SIGNAL(finished()), this, SLOT(onDatrReply()));
    QTimer::singleShot(12000, reply, SLOT(abort()));
}

void FbCoreController::onDatrReply()
{
    QNetworkReply *reply = qobject_cast<QNetworkReply *>(sender());
    if (!reply)
        return;
    reply->deleteLater();
    QString datr;
    const QVariant cookies = reply->header(QNetworkRequest::SetCookieHeader);
    const QList<QNetworkCookie> list = cookies.value<QList<QNetworkCookie> >();
    for (int i = 0; i < list.size(); ++i) {
        if (list.at(i).name() == "datr")
            datr = QString::fromLatin1(list.at(i).value());
    }
    if (datr.isEmpty() && reply->error() == QNetworkReply::NoError) {
        const QVariant redirect = reply->attribute(QNetworkRequest::RedirectionTargetAttribute);
        if (redirect.isValid() && m_datrHops < 2) {
            ++m_datrHops;
            requestDatr(reply->url().resolved(redirect.toUrl()));
            return;
        }
        QRegExp re("\\\"_js_datr\\\",\\\"([^\\\"]+)\\\"");
        if (re.indexIn(QString::fromUtf8(reply->readAll())) >= 0)
            datr = re.cap(1);
    }
    log(QString("[datr] %1 (network error %2)").arg(datr.isEmpty() ? "not found" : "obtained").arg(int(reply->error())));
    if (!datr.isEmpty()) {
        QFile out(m_dataDir + "/datr.txt");
        if (out.open(QIODevice::WriteOnly | QIODevice::Truncate)) {
            out.write(datr.toLatin1());
            out.close();
        }
    }
    emit datrReady(datr);
}

// Chẩn đoán ảnh: tồn tại, kích thước và định dạng thật của file
QString FbCoreController::fileInfo(const QString &path) const
{
    QString p = path;
    if (p.startsWith("file://"))
        p = p.mid(7);
    QFile f(p);
    if (!f.open(QIODevice::ReadOnly))
        return "cannot open";
    const QByteArray head = f.read(12);
    QString type = "unknown:" + QString::fromLatin1(head.toHex());
    if (head.startsWith("\xff\xd8"))
        type = "jpeg";
    else if (head.startsWith("\x89PNG"))
        type = "png";
    else if (head.startsWith("RIFF"))
        type = "webp";
    else if (head.startsWith("GIF8"))
        type = "gif";
    return type + " " + QString::number(f.size()) + " bytes";
}

void FbCoreController::msgStart()
{
    if (m_msgProc->state() != QProcess::NotRunning)
        return;
    const QString exe = m_root + "/app/native/messenger-daemon";
    const QString dir = m_root + "/data/messenger";
    if (!QFile::exists(exe)) {
        log("[msg] thieu " + exe);
        return;
    }
    QDir().mkpath(dir);
    QProcessEnvironment env = QProcessEnvironment::systemEnvironment();
    // cacert.pem do fbcore ghi ra khi khởi động
    env.insert("SSL_CERT_FILE", m_dataDir + "/cacert.pem");
    m_msgProc->setProcessEnvironment(env);
    m_msgProc->setWorkingDirectory(dir);
    m_msgProc->setStandardOutputFile(m_dataDir + "/messenger_out.txt");
    m_msgProc->setStandardErrorFile(m_dataDir + "/messenger_err.txt");
    QStringList args;
    args << "-addr" << "127.0.0.1:47837" << "-data" << dir;
    m_msgProc->start(exe, args);
    log("[msg] khoi dong daemon");
}

void FbCoreController::msgStop()
{
    if (m_msgProc->state() == QProcess::NotRunning)
        return;
    m_msgProc->terminate();
    if (!m_msgProc->waitForFinished(1500)) {
        m_msgProc->kill();
        m_msgProc->waitForFinished(500);
    }
}

QString FbCoreController::msgToken() const
{
    QFile f(m_root + "/data/messenger/api.token");
    if (!f.open(QIODevice::ReadOnly))
        return QString();
    return QString::fromLatin1(f.readAll()).trimmed();
}

// Đọc cookie từ file phiên của fbcore để đăng nhập Messenger mà không phải nhập lại.
// Không ghi giá trị cookie ra log.
QVariantMap FbCoreController::msgCookies() const
{
    QVariantMap out;
    {
        QFile d(m_dataDir + "/datr.txt");
        if (d.open(QIODevice::ReadOnly)) {
            const QString v = QString::fromLatin1(d.readAll()).trimmed();
            if (!v.isEmpty())
                out.insert("datr", v);
        }
    }
    QFileInfoList files = QDir(m_dataDir).entryInfoList(QStringList("*session*.json"), QDir::Files, QDir::Time);
    QStringList keys;
    keys << "c_user" << "xs" << "datr";
    for (int i = 0; i < files.size(); ++i) {
        QFile f(files.at(i).absoluteFilePath());
        if (!f.open(QIODevice::ReadOnly))
            continue;
        const QString text = QString::fromUtf8(f.readAll());
        for (int k = 0; k < keys.size(); ++k) {
            const QString key = keys.at(k);
            if (out.contains(key))
                continue;
            QStringList patterns;
            patterns << "\"" + key + "\"\\s*:\\s*\"([^\"]+)\""
                     << "\"[Nn]ame\"\\s*:\\s*\"" + key + "\"\\s*,\\s*\"[Vv]alue\"\\s*:\\s*\"([^\"]+)\""
                     << "\\b" + key + "=([^;\"\\s\\\\]+)";
            for (int p = 0; p < patterns.size(); ++p) {
                QRegExp re(patterns.at(p));
                if (re.indexIn(text) >= 0) {
                    out.insert(key, re.cap(1));
                    break;
                }
            }
        }
    }
    return out;
}

void FbCoreController::stop()
{
    m_stopping = true;
    m_restartTimer->stop();

    if (m_process->state() != QProcess::NotRunning) {
        m_process->terminate();
        if (!m_process->waitForFinished(1500)) {
            m_process->kill();
            m_process->waitForFinished(500);
        }
    }
    stopLoginHelper();
    msgStop();
    QFile::remove(m_dataDir + "/fbcore.pid");
    setState("stopped");
}

void FbCoreController::restart()
{
    stop();
    m_failures = 0;
    start();
}

void FbCoreController::onStarted()
{
    QDir().mkpath(m_dataDir);
    QFile pidFile(m_dataDir + "/fbcore.pid");
    if (pidFile.open(QIODevice::WriteOnly | QIODevice::Truncate)) {
        pidFile.write(QByteArray::number((qint64) m_process->pid()));
        pidFile.close();
    }
    setState("running");
}

void FbCoreController::onFinished(int exitCode, QProcess::ExitStatus status)
{
    QFile::remove(m_dataDir + "/fbcore.pid");
    if (m_stopping) {
        setState("stopped");
        return;
    }

    QString why = QString("fbcore thoat (code %1, %2)")
            .arg(exitCode)
            .arg(status == QProcess::CrashExit ? "crash" : "normal");

    // Chạy ổn định > 15 giây thì coi như lần lỗi liên tiếp được reset.
    if (m_startedAt.secsTo(QDateTime::currentDateTime()) > 15)
        m_failures = 0;

    setState("exited", why);
    scheduleRestart();
}

void FbCoreController::onError(QProcess::ProcessError error)
{
    if (error == QProcess::FailedToStart) {
        setState("failed", "Khong khoi dong duoc fbcore (kiem tra quyen thuc thi / duong dan)");
        if (!m_stopping)
            scheduleRestart();
    }
}

void FbCoreController::scheduleRestart()
{
    m_failures++;
    if (m_failures > 8) {
        setState("crashed", m_lastError);
        return;
    }
    m_restartTimer->start(m_failures * 1500);
}

void FbCoreController::onRestartTimeout()
{
    start();
}

QString FbCoreController::readErrorLog() const
{
    QFile f(m_dataDir + "/fbcore_err.txt");
    if (!f.open(QIODevice::ReadOnly))
        return QString();
    qint64 size = f.size();
    if (size > 3000)
        f.seek(size - 3000);
    return QString::fromUtf8(f.readAll());
}

QString FbCoreController::exportLog()
{
    QString t = QDateTime::currentDateTime().toString("yyyyMMdd_HHmmss");
    QString body;
    body += "=== Facebook10 log " + t + " ===\n";
    body += "state: " + m_state + "\n";
    body += "lastError: " + m_lastError + "\n";
    body += "port: " + QString::number(m_port) + "\n";
    body += "cwd: " + m_root + "\n";
    body += "core: " + m_corePath + "  exists=" + (QFile::exists(m_corePath) ? "yes" : "no")
            + "  size=" + QString::number(QFileInfo(m_corePath).size()) + "\n";
    body += "dataDir: " + m_dataDir + "\n";
    body += "logDir: " + m_logDir + "\n";
    body += "restart failures: " + QString::number(m_failures) + "\n";
    body += "translator: " + m_translatorInfo + "\n\n";

    body += "--- files in dataDir ---\n" + listDir(m_dataDir) + "\n";
    body += "--- files in logDir ---\n" + listDir(m_logDir) + "\n";

    body += "--- fbcore_err.txt (tail) ---\n" + tailOf(m_dataDir + "/fbcore_err.txt", 20000) + "\n\n";
    body += "--- fbcore_out.txt (tail) ---\n" + tailOf(m_dataDir + "/fbcore_out.txt", 20000) + "\n\n";

    body += "--- messenger_err.txt (tail) ---\n" + tailOf(m_dataDir + "/messenger_err.txt", 30000) + "\n\n";

    if (QFile::exists(m_loginPath)) {
        body += "--- fblogin_err.txt (tail) ---\n" + tailOf(m_dataDir + "/fblogin_err.txt", 8000) + "\n\n";
        body += "--- fblogin.log (tail) ---\n" + tailOf(m_dataDir + "/fblogin.log", 20000) + "\n\n";
    } else {
        body += "fblogin: khong co trong goi (dung luong dang nhap cua fbcore)\n\n";
    }

    body += "--- console.log (QML console, loi nap file, thong bao trong app; tail) ---\n" + tailOf(m_dataDir + "/console.log", 60000) + "\n\n";

    // Các file log do chính fbcore ghi trong logDir (trừ file export cũ)
    QFileInfoList l = QDir(m_logDir).entryInfoList(QDir::Files | QDir::NoDotAndDotDot, QDir::Name);
    for (int i = 0; i < l.size(); ++i) {
        if (l.at(i).fileName().startsWith("export_"))
            continue;
        body += "--- " + l.at(i).fileName() + " (tail) ---\n" + tailOf(l.at(i).absoluteFilePath(), 20000) + "\n\n";
    }

    // Ghi ra mọi nơi ghi được để chắc chắn bạn tìm thấy.
    QStringList targets = logDirCandidates();
    targets << m_dataDir;
    QString report;
    QByteArray data = body.toUtf8();
    for (int i = 0; i < targets.size(); ++i) {
        if (!dirWritable(targets.at(i)))
            continue;
        QString path = targets.at(i) + "/export_" + t + ".txt";
        QFile f(path);
        if (f.open(QIODevice::WriteOnly | QIODevice::Truncate)) {
            f.write(data);
            f.close();
            report += "Da ghi: " + path + "\n";
        }
    }
    if (report.isEmpty())
        report = "Khong ghi duoc log o dau ca (kiem tra quyen access_shared).\n";
    return report + "\n" + body.left(1500);
}

void FbCoreController::log(const QString &msg)
{
    qDebug("[ui] %s", msg.toUtf8().constData());
}

QString FbCoreController::saveText(const QString &name, const QString &text)
{
    // Chỉ giữ ký tự an toàn trong tên file
    QString safe = name;
    for (int i = 0; i < safe.size(); ++i) {
        QChar c = safe.at(i);
        if (!(c.isLetterOrNumber() || c == QChar('.') || c == QChar('_') || c == QChar('-')))
            safe[i] = QChar('_');
    }
    QStringList targets = logDirCandidates();
    targets << m_dataDir;
    QByteArray data = text.toUtf8();
    QString report;
    for (int i = 0; i < targets.size(); ++i) {
        if (!dirWritable(targets.at(i)))
            continue;
        QString path = targets.at(i) + "/" + safe;
        QFile f(path);
        if (f.open(QIODevice::WriteOnly | QIODevice::Truncate)) {
            f.write(data);
            f.close();
            report += path + " (" + QString::number(data.size()) + " bytes)\n";
        }
    }
    if (report.isEmpty())
        report = "KHONG GHI DUOC " + safe + "\n";
    return report;
}

/* ------------------------------------------------------------------ */
/* ApplicationUI                                                       */
/* ------------------------------------------------------------------ */

ApplicationUI::ApplicationUI() :
        QObject(),
        m_pCore(0),
        m_pCompat(0)
{
    // Lõi fbcore (tạo trước để ghi nhận thông tin bản dịch; chưa start)
    m_pCore = new FbCoreController(this);

    // prepare the localization
    m_pTranslator = new QTranslator(this);
    m_pLocaleHandler = new LocaleHandler(this);

    bool res = QObject::connect(m_pLocaleHandler, SIGNAL(systemLanguageChanged()), this, SLOT(onSystemLanguageChanged()));
    Q_ASSERT(res);
    Q_UNUSED(res);

    // initial load
    onSystemLanguageChanged();

    QObject::connect(QCoreApplication::instance(), SIGNAL(aboutToQuit()), m_pCore, SLOT(stop()));
    m_pCore->start();

    // Đăng ký các kiểu C++ của module com.facebook.bb10 mà QML gốc import.
    qmlRegisterType<QTimer>("com.facebook.bb10", 1, 0, "QTimer");
    qmlRegisterType<ConstantsHolderWrapper>("com.facebook.bb10", 1, 0, "ConstantsHolderWrapper");
    qmlRegisterType<KeyboardBpsEventHandler>("com.facebook.bb10", 1, 0, "KeyboardBpsEventHandler");
    qmlRegisterType<ThumbnailGenerator>("com.facebook.bb10", 1, 0, "ThumbnailGenerator");
    qmlRegisterType<A11yLoader>("com.facebook.bb10", 1, 0, "A11yLoader");

    m_pCompat = new CompatibilityManager(this);

    // Khung chính tạm thời: đăng nhập (UI gốc) + menu công cụ.
    QmlDocument *qml = QmlDocument::create("asset:///main.qml").parent(this);
    qml->setContextProperty("fbcore", m_pCore);
    qml->setContextProperty("compatibilityManager", m_pCompat);
    // ListItemComponent được tạo ngoài ngữ cảnh của tài liệu, nên đăng ký cả ở ngữ cảnh gốc của engine
    if (qml->documentContext() && qml->documentContext()->engine()) {
        QDeclarativeContext *rootCtx = qml->documentContext()->engine()->rootContext();
        rootCtx->setContextProperty("compatibilityManager", m_pCompat);
        rootCtx->setContextProperty("fbcore", m_pCore);
    }

    AbstractPane *root = qml->createRootObject<AbstractPane>();
    Application::instance()->setScene(root);
}

void ApplicationUI::onSystemLanguageChanged()
{
    QCoreApplication::instance()->removeTranslator(m_pTranslator);

    // Bản dịch gốc của Facebook (id-based): facebook_<locale>.qm.
    // Đặt trong assets/qm (không bị "Clean" xoá như translations/*.qm); thư mục qm là dự phòng.
    QString root = QDir::currentPath();
    QString localeName = QLocale().name();            // vd en_US
    QString lang = localeName.section('_', 0, 0);     // vd en

    QStringList dirs;
    dirs << root + "/app/native/assets/qm" << root + "/app/native/qm";
    QStringList names;
    names << "facebook_" + localeName << "facebook_" + lang << "facebook_en" << "facebook";

    QString info = "locale=" + localeName + "; ";
    bool loaded = false;
    for (int d = 0; d < dirs.size() && !loaded; ++d) {
        for (int n = 0; n < names.size() && !loaded; ++n) {
            QString path = dirs.at(d) + "/" + names.at(n) + ".qm";
            if (QFile::exists(path) && m_pTranslator->load(path)) {
                QCoreApplication::instance()->installTranslator(m_pTranslator);
                info += "da nap " + path;
                loaded = true;
            }
        }
    }
    if (!loaded) {
        info += "KHONG nap duoc ban dich. ";
        for (int d = 0; d < dirs.size(); ++d) {
            QDir dir(dirs.at(d));
            info += dirs.at(d) + (dir.exists() ? QString(" (%1 file); ").arg(dir.entryList(QStringList("*.qm")).size())
                                               : QString(" (khong ton tai); "));
        }
    }
    if (m_pCore)
        m_pCore->setTranslatorInfo(info);
}
