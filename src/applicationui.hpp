#ifndef ApplicationUI_HPP_
#define ApplicationUI_HPP_

#include <QObject>
#include <QString>
#include <QProcess>
#include <QTimer>
#include <QDateTime>
#include <QVariant>
#include <QUrl>

namespace bb
{
    namespace cascades
    {
        class LocaleHandler;
    }
}

class QTranslator;


/*!
 * Thay thế cho các kiểu C++ của module com.facebook.bb10 (facebook.so gốc).
 */
class ConstantsHolderWrapper : public QObject
{
    Q_OBJECT
public:
    // objectName để trống => ConstantsManager.qml tự dùng bản QML dự phòng.
    explicit ConstantsHolderWrapper(QObject *parent = 0) : QObject(parent) {}
};

class A11yLoader : public QObject
{
    Q_OBJECT
public:
    explicit A11yLoader(QObject *parent = 0) : QObject(parent) {}
    // Bản gốc nạp thiết lập accessibility; ở đây trả null (không có thiết lập).
    Q_INVOKABLE QObject *loadA11ySettings(const QString &, QObject *) { return 0; }
};

// Hỗ trợ focus/điều hướng bàn phím (Passport/Classic). Tạm thời là no-op.
class CompatibilityManager : public QObject
{
    Q_OBJECT
public:
    explicit CompatibilityManager(QObject *parent = 0) : QObject(parent) {}
    Q_INVOKABLE void setFocusable(const QVariant &a = QVariant(), const QVariant &b = QVariant(), const QVariant &c = QVariant()) { Q_UNUSED(a); Q_UNUSED(b); Q_UNUSED(c); }
    Q_INVOKABLE void setLocallyFocused(const QVariant &a = QVariant(), const QVariant &b = QVariant(), const QVariant &c = QVariant()) { Q_UNUSED(a); Q_UNUSED(b); Q_UNUSED(c); }
    Q_INVOKABLE void setDefaultHighlightEnabled(const QVariant &a = QVariant(), const QVariant &b = QVariant(), const QVariant &c = QVariant()) { Q_UNUSED(a); Q_UNUSED(b); Q_UNUSED(c); }
    Q_INVOKABLE void emitSignalOnBackKey(const QVariant &a = QVariant(), const QVariant &b = QVariant(), const QVariant &c = QVariant()) { Q_UNUSED(a); Q_UNUSED(b); Q_UNUSED(c); }
    Q_INVOKABLE void setNavigationUp(const QVariant &a = QVariant(), const QVariant &b = QVariant(), const QVariant &c = QVariant()) { Q_UNUSED(a); Q_UNUSED(b); Q_UNUSED(c); }
    Q_INVOKABLE void setNavigationDown(const QVariant &a = QVariant(), const QVariant &b = QVariant(), const QVariant &c = QVariant()) { Q_UNUSED(a); Q_UNUSED(b); Q_UNUSED(c); }
    Q_INVOKABLE void setNavigationLeft(const QVariant &a = QVariant(), const QVariant &b = QVariant(), const QVariant &c = QVariant()) { Q_UNUSED(a); Q_UNUSED(b); Q_UNUSED(c); }
    Q_INVOKABLE void setNavigationRight(const QVariant &a = QVariant(), const QVariant &b = QVariant(), const QVariant &c = QVariant()) { Q_UNUSED(a); Q_UNUSED(b); Q_UNUSED(c); }
    Q_INVOKABLE void setNavigationUpAllowed(const QVariant &a = QVariant(), const QVariant &b = QVariant(), const QVariant &c = QVariant()) { Q_UNUSED(a); Q_UNUSED(b); Q_UNUSED(c); }
    Q_INVOKABLE void setNavigationDownAllowed(const QVariant &a = QVariant(), const QVariant &b = QVariant(), const QVariant &c = QVariant()) { Q_UNUSED(a); Q_UNUSED(b); Q_UNUSED(c); }
    Q_INVOKABLE void setNavigationLeftAllowed(const QVariant &a = QVariant(), const QVariant &b = QVariant(), const QVariant &c = QVariant()) { Q_UNUSED(a); Q_UNUSED(b); Q_UNUSED(c); }
    Q_INVOKABLE void setNavigationRightAllowed(const QVariant &a = QVariant(), const QVariant &b = QVariant(), const QVariant &c = QVariant()) { Q_UNUSED(a); Q_UNUSED(b); Q_UNUSED(c); }
    Q_INVOKABLE void emitSignalOnMenuKey(const QVariant &a = QVariant(), const QVariant &b = QVariant(), const QVariant &c = QVariant()) { Q_UNUSED(a); Q_UNUSED(b); Q_UNUSED(c); }
    Q_INVOKABLE void emitSignalOnWantsHighlightChanged(const QVariant &a = QVariant(), const QVariant &b = QVariant(), const QVariant &c = QVariant()) { Q_UNUSED(a); Q_UNUSED(b); Q_UNUSED(c); }
    Q_INVOKABLE void resetNavigationDown(const QVariant &a = QVariant(), const QVariant &b = QVariant(), const QVariant &c = QVariant()) { Q_UNUSED(a); Q_UNUSED(b); Q_UNUSED(c); }
    Q_INVOKABLE void resetNavigationUp(const QVariant &a = QVariant(), const QVariant &b = QVariant(), const QVariant &c = QVariant()) { Q_UNUSED(a); Q_UNUSED(b); Q_UNUSED(c); }
    // Đặt imageSource cho ImageView con theo objectName (QML Cascades không có findChild)
    Q_INVOKABLE bool setChildImage(QObject *root, const QString &objectName, const QString &source)
    {
        if (!root)
            return false;
        QObject *o = root->findChild<QObject *>(objectName);
        if (!o)
            return false;
        return o->setProperty("imageSource", QUrl(source));
    }
    Q_INVOKABLE QVariant getHighlightPrimaryColor(const QVariant &a = QVariant(), const QVariant &b = QVariant(), const QVariant &c = QVariant()) { Q_UNUSED(a); Q_UNUSED(b); Q_UNUSED(c); return QVariant(); }
};

/*!
 * Khởi động và giám sát lõi fbcore (binary Go của FacebookX) chạy ở 127.0.0.1.
 * Được đưa vào QML dưới tên context property "fbcore".
 */
class FbCoreController : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString state READ state NOTIFY stateChanged)
    Q_PROPERTY(QString lastError READ lastError NOTIFY stateChanged)
    Q_PROPERTY(QString translatorInfo READ translatorInfo NOTIFY stateChanged)
    Q_PROPERTY(int port READ port CONSTANT)
    Q_PROPERTY(int loginPort READ loginPort CONSTANT)
    Q_PROPERTY(bool loginHelper READ loginHelper CONSTANT)
    Q_PROPERTY(QString dataDir READ dataDir CONSTANT)
    Q_PROPERTY(QString logDir READ logDir CONSTANT)
public:
    explicit FbCoreController(QObject *parent = 0);
    virtual ~FbCoreController();

    QString state() const { return m_state; }
    QString lastError() const { return m_lastError; }
    QString translatorInfo() const { return m_translatorInfo; }
    void setTranslatorInfo(const QString &info) { m_translatorInfo = info; emit stateChanged(); }
    int port() const { return m_port; }
    // fblogin: trình đăng nhập phụ (xử lý 2FA); chỉ dùng nếu file fblogin có trong gói.
    int loginPort() const { return m_loginPort; }
    bool loginHelper() const;
    QString dataDir() const { return m_dataDir; }
    QString logDir() const { return m_logDir; }

    Q_INVOKABLE void start();
    Q_INVOKABLE void stop();
    Q_INVOKABLE void restart();
    Q_INVOKABLE QString readErrorLog() const;
    Q_INVOKABLE QString exportLog();
    Q_INVOKABLE QString saveText(const QString &name, const QString &text);
    // Ghi một dòng vào console.log (QML gọi: fbcore.log("..."))
    Q_INVOKABLE void log(const QString &msg);

signals:
    void stateChanged();
    void tick();

private slots:
    void onStarted();
    void onFinished(int exitCode, QProcess::ExitStatus status);
    void onError(QProcess::ProcessError error);
    void onRestartTimeout();

private:
    void setState(const QString &state, const QString &error = QString());
    void scheduleRestart();
    void killStale();
    void startLoginHelper();
    void stopLoginHelper();

    QProcess *m_process;
    QProcess *m_loginProc;
    QTimer *m_restartTimer;
    QTimer *m_tickTimer;
    QString m_state;
    QString m_lastError;
    QString m_translatorInfo;
    QString m_corePath;
    QString m_loginPath;
    QString m_dataDir;
    QString m_logDir;
    QString m_root;
    QDateTime m_startedAt;
    int m_port;
    int m_loginPort;
    int m_failures;
    bool m_stopping;
};

/*!
 * @brief Application UI object
 */
class ApplicationUI : public QObject
{
    Q_OBJECT
public:
    ApplicationUI();
    virtual ~ApplicationUI() {}
private slots:
    void onSystemLanguageChanged();
private:
    QTranslator* m_pTranslator;
    bb::cascades::LocaleHandler* m_pLocaleHandler;
    FbCoreController* m_pCore;
    CompatibilityManager* m_pCompat;
};

#endif /* ApplicationUI_HPP_ */
