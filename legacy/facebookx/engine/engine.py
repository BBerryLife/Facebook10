# FacebookX v0.4.36 launcher helper for BlackBerry 10 (strict Python 3.2).
# Starts and supervises the local Go core (native/fbcore) on 127.0.0.1.
import os
import signal
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
CORE = os.path.join(os.path.dirname(HERE), 'fbcore')
VERSION = 'facebookx-0.4.36'

LOG_FILE = None
LOG_DIR = '/shared/documents/facebookx1'
DATA_DIR = 'data'
PORT = 47835
CHILD = [None]
STOPPING = [False]


def ensure_dir(path):
    if path and not os.path.isdir(path):
        try:
            os.makedirs(path)
        except OSError:
            pass


def rotate_file(path, limit):
    try:
        if path and os.path.exists(path) and os.path.getsize(path) > limit:
            bak = path + '.1'
            if os.path.exists(bak):
                os.remove(bak)
            os.rename(path, bak)
    except Exception:
        pass


def log(msg):
    line = '%s [%s] %s\n' % (time.strftime('%Y-%m-%d %H:%M:%S'), VERSION, str(msg))
    if not LOG_FILE:
        return
    try:
        ensure_dir(os.path.dirname(LOG_FILE))
        rotate_file(LOG_FILE, 200000)
        f = open(LOG_FILE, 'a')
        f.write(line)
        f.close()
    except Exception:
        pass


def parse_args(argv):
    global DATA_DIR, LOG_FILE, LOG_DIR, PORT
    i = 1
    n = len(argv)
    while i < n:
        a = argv[i]
        if a == '--data' and i + 1 < n:
            DATA_DIR = argv[i + 1]
            i += 2
        elif a == '--log' and i + 1 < n:
            LOG_FILE = argv[i + 1]
            d = os.path.dirname(LOG_FILE)
            if d:
                LOG_DIR = d
            i += 2
        elif a == '--port' and i + 1 < n:
            try:
                PORT = int(argv[i + 1])
            except ValueError:
                PORT = 47835
            i += 2
        elif a in ('--curl', '--cafile', '--olm') and i + 1 < n:
            i += 2
        else:
            i += 1


def kill_stale(pid_path):
    if not os.path.exists(pid_path):
        return
    try:
        f = open(pid_path, 'r')
        raw = f.read().strip()
        f.close()
        pid = int(raw)
        if pid > 1 and pid != os.getpid():
            os.kill(pid, signal.SIGTERM)
            time.sleep(0.2)
    except Exception:
        pass


def copy_err_tail(src_path, dst_path):
    try:
        if not os.path.exists(src_path):
            return
        sz = os.path.getsize(src_path)
        if sz <= 0:
            return
        f = open(src_path, 'rb')
        if sz > 16384:
            f.seek(sz - 16384)
        chunk = f.read()
        f.close()
        ensure_dir(os.path.dirname(dst_path))
        rotate_file(dst_path, 200000)
        out = open(dst_path, 'wb')
        out.write(chunk)
        out.close()
    except Exception:
        pass


def handle_signal(signum, frame):
    STOPPING[0] = True
    log('received signal %d, stopping fbcore' % signum)
    pr = CHILD[0]
    if pr is not None:
        try:
            pr.terminate()
        except Exception:
            pass


def main():
    global DATA_DIR
    parse_args(sys.argv)
    DATA_DIR = os.path.abspath(DATA_DIR)
    ensure_dir(DATA_DIR)
    ensure_dir(LOG_DIR)

    signal.signal(signal.SIGTERM, handle_signal)
    signal.signal(signal.SIGINT, handle_signal)

    log('engine starting port=%d data=%s logdir=%s' % (PORT, DATA_DIR, LOG_DIR))
    if not os.path.exists(CORE):
        log('FATAL: missing fbcore binary at %s' % CORE)
        sys.exit(2)

    if not os.access(CORE, os.X_OK):
        log('WARN: fbcore not marked executable at %s' % CORE)
        try:
            os.chmod(CORE, 0o755)
        except Exception:
            pass

    pid_path = os.path.join(DATA_DIR, 'fbcore.pid')
    err_private = os.path.join(DATA_DIR, 'fbcore_err.txt')
    err_shared = os.path.join(LOG_DIR, 'fbcore_loi.txt')
    kill_stale(pid_path)

    backoff = 1.0
    while not STOPPING[0]:
        rotate_file(err_private, 200000)
        t0 = time.time()
        devnull = None
        errf = None
        try:
            devnull = open(os.devnull, 'wb')
            errf = open(err_private, 'ab')
            cmd = [CORE, '--data', DATA_DIR, '--logdir', LOG_DIR, '--port', str(PORT)]
            pr = subprocess.Popen(cmd, stdout=devnull, stderr=errf, close_fds=True)
            CHILD[0] = pr
            try:
                pf = open(pid_path, 'w')
                pf.write(str(pr.pid))
                pf.close()
            except Exception:
                pass
            log('fbcore started pid=%d' % pr.pid)
            code = pr.wait()
            CHILD[0] = None
            elapsed = time.time() - t0
            log('fbcore exited code=%s after %.1fs' % (str(code), elapsed))
            if code != 0 and not STOPPING[0]:
                copy_err_tail(err_private, err_shared)
            if elapsed > 15.0:
                backoff = 1.0
            else:
                backoff = min(backoff * 2.0, 8.0)
        except Exception:
            CHILD[0] = None
            log('spawn error: %s' % str(sys.exc_info()[1]))
            backoff = min(backoff * 2.0, 8.0)
        finally:
            if devnull is not None:
                try:
                    devnull.close()
                except Exception:
                    pass
            if errf is not None:
                try:
                    errf.close()
                except Exception:
                    pass
        if not STOPPING[0]:
            time.sleep(backoff)

    log('engine stopped cleanly')


if __name__ == '__main__':
    main()
