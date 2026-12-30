#include <QCoreApplication>
#include <QDesktopServices>
#include <QDir>
#include <QElapsedTimer>
#include <QFile>
#include <QFileInfo>
#include <QGuiApplication>
#include <QImage>
#include <QMetaObject>
#include <QPointer>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQuickWebEngineProfile>
#include <QStandardPaths>
#include <QThread>
#include <QUrl>
#include <QVariantMap>
#include <QWebEngineUrlRequestInfo>
#include <QWebEngineUrlRequestInterceptor>
#include <QtWebEngineQuick>
#include <algorithm>
#include <atomic>
#include <string_view>
#include <vector>

#ifdef HAS_QT_MULTIMEDIA
#include <QVideoFrame>
#include <QVideoSink>
#endif

#ifdef HAS_ZXING
#include <ZXing/BarcodeFormat.h>
#include <ZXing/ImageView.h>
#include <ZXing/ReadBarcode.h>
#include <ZXing/ReaderOptions.h>
#endif

class LumenAdInterceptor final : public QWebEngineUrlRequestInterceptor
{
public:
    explicit LumenAdInterceptor(QObject *parent = nullptr)
        : QWebEngineUrlRequestInterceptor(parent) {}

    void setEnabled(bool on) { m_enabled.store(on, std::memory_order_relaxed); }
    bool isEnabled() const { return m_enabled.load(std::memory_order_relaxed); }
    quint64 blockedCount() const { return m_blockedCount.load(std::memory_order_relaxed); }

    static bool isAdHost(const QString &host)
    {
        static const std::vector<std::string_view> adDomains = [] {
            std::vector<std::string_view> v = {
                "doubleclick.net", "googlesyndication.com", "googleadservices.com",
                "adservice.google.com", "adservice.google.ru", "imasdk.googleapis.com",
                "2mdn.net", "google-analytics.com", "googletagmanager.com",
                "taboola.com", "outbrain.com", "criteo.com", "criteo.net",
                "adnxs.com", "pubmatic.com", "rubiconproject.com", "openx.net",
                "scorecardresearch.com", "hotjar.com", "mgid.com", "adroll.com",
                "bidswitch.net", "casalemedia.com", "moatads.com", "quantserve.com",
                "amazon-adsystem.com", "appsflyer.com", "adjust.com", "branch.io",
                "amplitude.com", "mixpanel.com",
                "an.yandex.ru", "bs.yandex.ru", "mc.yandex.ru", "mc.yandex.com",
                "yandexadexchange.net", "adfox.ru", "ads.vk.com", "adriver.ru",
                "adriver.com", "target.my.com", "ad.mail.ru", "rs.mail.ru",
                "r.mail.ru", "top-fwz10.mail.ru", "relap.io", "smi2.ru", "smi2.net",
                "24smi.net", "24smi.org", "directadvert.ru", "lentainform.com",
                "marketgid.com", "adskeeper.co.uk", "buzzoola.com", "nativeroll.tv",
                "betweendigital.com", "soloway.ru", "videoroll.net", "gnezdo.ru",
                "beseed.ru", "rtbhouse.com", "k50.ru", "dsp-rambler.ru",
                "ssp.rambler.ru", "top100.rambler.ru", "counter.yadro.ru",
                "tns-counter.ru", "mediascope.net", "hybrid.ai", "astralab.io",
                "vidigital.ru", "seedr.com", "plista.com", "adlabs.ru",
                "teasernet.com", "tizer.ru", "trafmag.com", "trafaret.pro",
                "push.world", "gravitec.net", "onesignal.com", "alright.ad",
                "adhigh.net", "otm-r.com", "weborama.fr", "advmaker.net",
                "exoclick.com", "realsrv.com", "tsyndicate.com", "popads.net",
                "popcash.net", "propellerads.com", "clickadu.com", "hilltopads.net",
                "adsterra.com", "onclkds.com", "trafficjunky.com", "juicyads.com",
                "a-ads.com", "dolohen.com", "acscdn.com"
            };
            std::sort(v.begin(), v.end());
            return v;
        }();

        const QByteArray hostBytes = host.toLower().toLatin1();
        std::string_view sv(hostBytes.constData(), static_cast<size_t>(hostBytes.size()));
        while (!sv.empty()) {
            if (std::binary_search(adDomains.begin(), adDomains.end(), sv))
                return true;
            const size_t dot = sv.find('.');
            if (dot == std::string_view::npos)
                break;
            sv.remove_prefix(dot + 1);
        }
        return false;
    }

    void interceptRequest(QWebEngineUrlRequestInfo &info) override
    {
        if (!m_enabled.load(std::memory_order_relaxed))
            return;

        const auto resType = info.resourceType();
        if (resType == QWebEngineUrlRequestInfo::ResourceTypeMainFrame)
            return;

        const QUrl url = info.requestUrl();
        const QString host = url.host().toLower();
        if (host.isEmpty())
            return;

        bool match = isAdHost(host);

        if (!match) {
            const QString path = url.path().toLower();
            if ((host.endsWith(QLatin1String("yastatic.net"))
                 && (path.startsWith(QLatin1String("/pcode/"))
                     || path.contains(QLatin1String("partner-code"))
                     || path.contains(QLatin1String("/metrika/"))))
                || ((host == QLatin1String("yandex.ru") || host.endsWith(QLatin1String(".yandex.ru")))
                    && (path.startsWith(QLatin1String("/ads")) || path.startsWith(QLatin1String("/an/"))))
                || (host.endsWith(QLatin1String("vk.com")) && path.startsWith(QLatin1String("/rtrg")))
                || (host.endsWith(QLatin1String("rutube.ru")) && path.startsWith(QLatin1String("/api/ad")))
                || (host.endsWith(QLatin1String("youtube.com"))
                    && (path.startsWith(QLatin1String("/pagead/"))
                        || path.startsWith(QLatin1String("/api/stats/ads"))
                        || path.startsWith(QLatin1String("/ptracking"))))
                || (host == QLatin1String("connect.facebook.net") && path.contains(QLatin1String("fbevents")))) {
                match = true;
            } else if (resType != QWebEngineUrlRequestInfo::ResourceTypeMedia) {
                if (path.contains(QLatin1String("/pagead/"))
                    || path.contains(QLatin1String("/yandex_rtb"))
                    || path.contains(QLatin1String("/adfox"))
                    || path.contains(QLatin1String("/preroll"))
                    || path.contains(QLatin1String("/midroll"))
                    || path.contains(QLatin1String("/vast."))
                    || path.contains(QLatin1String("/vast/"))
                    || path.contains(QLatin1String("/vmap"))
                    || path.contains(QLatin1String("popunder"))
                    || path.contains(QLatin1String("clickunder"))
                    || path.contains(QLatin1String("/ads-api/"))
                    || path.endsWith(QLatin1String("/gtm.js"))) {
                    match = true;
                }
            }
        }

        if (match) {
            info.block(true);
            m_blockedCount.fetch_add(1, std::memory_order_relaxed);
        }
    }

private:
    std::atomic<bool> m_enabled{true};
    std::atomic<quint64> m_blockedCount{0};
};

class LumenBridge final : public QObject
{
    Q_OBJECT
    Q_PROPERTY(bool adBlockEnabled READ adBlockEnabled WRITE setAdBlockEnabled NOTIFY adBlockEnabledChanged)
    Q_PROPERTY(bool qrScannerSupported READ qrScannerSupported CONSTANT)

public:
    explicit LumenBridge(QObject *parent = nullptr)
        : QObject(parent), m_interceptor(this)
    {
        m_musicDir     = ensureDir(QStandardPaths::writableLocation(QStandardPaths::MusicLocation), QStringLiteral("/Music"));
        m_picturesDir  = ensureDir(QStandardPaths::writableLocation(QStandardPaths::PicturesLocation), QStringLiteral("/Pictures"));
        m_documentsDir = ensureDir(QStandardPaths::writableLocation(QStandardPaths::DocumentsLocation), QStringLiteral("/Documents"));
        m_downloadsDir = ensureDir(QStandardPaths::writableLocation(QStandardPaths::DownloadLocation), QStringLiteral("/Downloads"));

        m_cacheDir = QStandardPaths::writableLocation(QStandardPaths::CacheLocation);
        if (m_cacheDir.isEmpty())
            m_cacheDir = QDir::tempPath() + QStringLiteral("/lumen-browser-lite");
        QDir().mkpath(m_cacheDir + QStringLiteral("/previews"));

        QString cfgDir = QStandardPaths::writableLocation(QStandardPaths::AppConfigLocation);
        if (cfgDir.isEmpty())
            cfgDir = QDir::homePath() + QStringLiteral("/.config/lumen-browser-lite");
        QDir().mkpath(cfgDir);
        m_settingsFile = cfgDir + QStringLiteral("/lumen.conf");

        m_qrThrottle.start();
    }

    ~LumenBridge() override
    {
        while (m_qrScanning.load(std::memory_order_relaxed))
            QThread::msleep(5);
    }

    bool adBlockEnabled() const { return m_interceptor.isEnabled(); }
    void setAdBlockEnabled(bool on)
    {
        if (m_interceptor.isEnabled() == on) return;
        m_interceptor.setEnabled(on);
        emit adBlockEnabledChanged();
    }

    bool qrScannerSupported() const
    {
#if defined(HAS_ZXING)
        // Camera live preview needs Qt Multimedia (not on UT image).
        // Gallery / file pick + ZXing works without Multimedia.
        return true;
#else
        return false;
#endif
    }

    // Live camera preview only when Qt Multimedia was linked at build time.
    Q_INVOKABLE bool qrCameraSupported() const
    {
#if defined(HAS_ZXING) && defined(HAS_QT_MULTIMEDIA)
        return true;
#else
        return false;
#endif
    }

    Q_INVOKABLE QString settingsFilePath() const { return m_settingsFile; }

    Q_INVOKABLE void attachInterceptor(QObject *qmlProfile)
    {
        auto *profile = qobject_cast<QQuickWebEngineProfile *>(qmlProfile);
        if (profile)
            profile->setUrlRequestInterceptor(&m_interceptor);
    }

    Q_INVOKABLE int blockedCount() const { return static_cast<int>(m_interceptor.blockedCount()); }

    Q_INVOKABLE QString tabPreviewPath(int tabUid, int rev) const
    {
        return m_cacheDir + QStringLiteral("/previews/tab_%1_%2.jpg").arg(tabUid).arg(rev);
    }

    Q_INVOKABLE void removeTabPreview(int tabUid, int rev) const
    {
        if (rev > 0)
            QFile::remove(tabPreviewPath(tabUid, rev));
    }

    Q_INVOKABLE void cleanupTabPreviews(int tabUid) const
    {
        QDir dir(m_cacheDir + QStringLiteral("/previews"));
        const QStringList files = dir.entryList({QStringLiteral("tab_%1_*.jpg").arg(tabUid)}, QDir::Files);
        for (const QString &f : files)
            dir.remove(f);
    }

    Q_INVOKABLE void pruneUnusedPreviews(const QStringList &keepPaths) const
    {
        QDir dir(m_cacheDir + QStringLiteral("/previews"));
        const QFileInfoList entries = dir.entryInfoList(QDir::Files);
        for (const QFileInfo &fi : entries) {
            if (!keepPaths.contains(fi.absoluteFilePath()))
                QFile::remove(fi.absoluteFilePath());
        }
    }

    Q_INVOKABLE bool fileExists(const QString &path) const
    {
        return !path.isEmpty() && QFileInfo::exists(path);
    }

    Q_INVOKABLE bool isAdPopupUrl(const QString &urlStr) const
    {
        const QUrl u(urlStr);
        const QString host = u.host().toLower();
        if (!host.isEmpty() && LumenAdInterceptor::isAdHost(host))
            return true;
        const QString low = urlStr.toLower();
        return low.contains(QLatin1String("clickunder"))
            || low.contains(QLatin1String("popunder"))
            || low.contains(QLatin1String("adclick"))
            || low.contains(QLatin1String("1xbet"));
    }

    Q_INVOKABLE void attachQrVideoSink(QObject *sinkObj)
    {
#ifdef HAS_QT_MULTIMEDIA
        if (m_qrSinkConn)
            QObject::disconnect(m_qrSinkConn);
        m_nullFrameCount = 0;
        auto *sink = qobject_cast<QVideoSink *>(sinkObj);
        if (!sink) return;
        m_qrSinkConn = QObject::connect(sink, &QVideoSink::videoFrameChanged, this, [this](const QVideoFrame &frame) {
            if (m_qrScanning.load(std::memory_order_relaxed))
                return;
            if (m_qrThrottle.elapsed() < 220)
                return;
            m_qrThrottle.restart();
            QImage img = frame.toImage();
            if (img.isNull()) {
                if (++m_nullFrameCount >= 3)
                    emit qrGrabFallbackRequested();
                return;
            }
            m_nullFrameCount = 0;
            decodeImageAsync(img);
        });
#else
        Q_UNUSED(sinkObj);
#endif
    }

    Q_INVOKABLE void scanQImage(const QVariant &imgVar)
    {
        if (m_qrScanning.load(std::memory_order_relaxed))
            return;
        const QImage img = imgVar.value<QImage>();
        if (!img.isNull())
            decodeImageAsync(img);
    }

    // Scan QR / barcode from a local image path (gallery / file picker).
    Q_INVOKABLE void scanImageFile(const QString &path)
    {
        if (path.isEmpty() || m_qrScanning.load(std::memory_order_relaxed))
            return;
        QString local = path;
        if (local.startsWith(QLatin1String("file://")))
            local = QUrl(local).toLocalFile();
        QImage img(local);
        if (img.isNull()) {
            // try common URL form without scheme
            img = QImage(QUrl::fromUserInput(path).toLocalFile());
        }
        if (!img.isNull())
            decodeImageAsync(img);
    }

    Q_INVOKABLE QString profileStoragePath() const
    {
        QString p = QStandardPaths::writableLocation(QStandardPaths::AppDataLocation);
        if (p.isEmpty())
            p = QDir::homePath() + QStringLiteral("/.local/share/lumen-browser-lite");
        QDir().mkpath(p + QStringLiteral("/QtWebEngine/lumen_main"));
        return p;
    }

    Q_INVOKABLE QString profileCachePath() const
    {
        QString p = QStandardPaths::writableLocation(QStandardPaths::CacheLocation);
        if (p.isEmpty())
            p = QDir::homePath() + QStringLiteral("/.cache/lumen-browser-lite");
        QDir().mkpath(p + QStringLiteral("/QtWebEngine/lumen_main"));
        return p;
    }

    Q_INVOKABLE QVariantMap prepareDownload(const QString &rawName,
                                            const QString &mimeType,
                                            bool sortFolders) const
    {
        QString clean = rawName.trimmed();
        const int qIdx = clean.indexOf(QLatin1Char('?'));
        if (qIdx >= 0) clean = clean.left(qIdx);
        clean = QFileInfo(clean).fileName();
        if (clean.isEmpty()) clean = QStringLiteral("download");

        const QString lowMime = mimeType.toLower();
        const QString ext = QFileInfo(clean).suffix().toLower();

        static const QStringList audioExts{
            QStringLiteral("mp3"), QStringLiteral("flac"), QStringLiteral("wav"),
            QStringLiteral("ogg"), QStringLiteral("aac"), QStringLiteral("m4a"),
            QStringLiteral("opus"), QStringLiteral("wma")
        };
        static const QStringList imageExts{
            QStringLiteral("jpg"), QStringLiteral("jpeg"), QStringLiteral("png"),
            QStringLiteral("webp"), QStringLiteral("gif"), QStringLiteral("bmp"),
            QStringLiteral("svg"), QStringLiteral("avif"), QStringLiteral("heic"),
            QStringLiteral("ico")
        };
        static const QStringList docExts{
            QStringLiteral("pdf"), QStringLiteral("doc"), QStringLiteral("docx"),
            QStringLiteral("xls"), QStringLiteral("xlsx"), QStringLiteral("ppt"),
            QStringLiteral("pptx"), QStringLiteral("txt"), QStringLiteral("rtf"),
            QStringLiteral("odt"), QStringLiteral("ods"), QStringLiteral("odp"),
            QStringLiteral("csv"), QStringLiteral("epub"), QStringLiteral("fb2"),
            QStringLiteral("djvu"), QStringLiteral("md")
        };

        const bool isAudio = audioExts.contains(ext) || lowMime.startsWith(QLatin1String("audio/"));
        const bool isImage = !isAudio && (imageExts.contains(ext) || lowMime.startsWith(QLatin1String("image/")));
        const bool isDoc   = !isAudio && !isImage && (docExts.contains(ext)
                             || lowMime == QLatin1String("application/pdf")
                             || lowMime == QLatin1String("application/msword")
                             || lowMime.contains(QLatin1String("officedocument"))
                             || lowMime == QLatin1String("text/plain"));

        if (isAudio && ext.isEmpty() && (lowMime == QLatin1String("audio/mpeg") || lowMime == QLatin1String("audio/mp3")))
            clean += QStringLiteral(".mp3");
        if (isImage && ext.isEmpty()) {
            if (lowMime.contains(QLatin1String("png"))) clean += QStringLiteral(".png");
            else if (lowMime.contains(QLatin1String("webp"))) clean += QStringLiteral(".webp");
            else if (lowMime.contains(QLatin1String("gif"))) clean += QStringLiteral(".gif");
            else clean += QStringLiteral(".jpg");
        }

        QString category = QStringLiteral("downloads");
        QString targetDir = m_downloadsDir;
        if (sortFolders) {
            if (isAudio)      { category = QStringLiteral("music");     targetDir = m_musicDir; }
            else if (isImage) { category = QStringLiteral("pictures");  targetDir = m_picturesDir; }
            else if (isDoc)   { category = QStringLiteral("documents"); targetDir = m_documentsDir; }
        }
        QDir().mkpath(targetDir);

        QFileInfo fi(targetDir + QLatin1Char('/') + clean);
        if (fi.exists()) {
            const QString base = fi.completeBaseName();
            const QString sfx = fi.suffix();
            int n = 1;
            QString candidate;
            do {
                candidate = sfx.isEmpty()
                    ? QStringLiteral("%1 (%2)").arg(base).arg(n++)
                    : QStringLiteral("%1 (%2).%3").arg(base).arg(n++).arg(sfx);
            } while (QFileInfo::exists(targetDir + QLatin1Char('/') + candidate) && n < 500);
            clean = candidate;
        }

        QVariantMap res;
        res.insert(QStringLiteral("dir"), targetDir);
        res.insert(QStringLiteral("fileName"), clean);
        res.insert(QStringLiteral("fullPath"), targetDir + QLatin1Char('/') + clean);
        res.insert(QStringLiteral("category"), category);
        return res;
    }

    Q_INVOKABLE bool openFileExternally(const QString &filePath) const
    {
        if (filePath.isEmpty() || !QFileInfo::exists(filePath))
            return false;
        return QDesktopServices::openUrl(QUrl::fromLocalFile(filePath));
    }

    // --- Image browser for QR scanner (no Multimedia on UT) ---
    Q_INVOKABLE QString picturesDir() const { return m_picturesDir; }
    Q_INVOKABLE QString downloadsDir() const { return m_downloadsDir; }
    Q_INVOKABLE QString documentsDir() const { return m_documentsDir; }
    Q_INVOKABLE QString homeDir() const { return QDir::homePath(); }

    Q_INVOKABLE QVariantList listImageFolders() const
    {
        QVariantList out;
        const struct { QString label; QString path; } roots[] = {
            { QStringLiteral("Фото"),      m_picturesDir },
            { QStringLiteral("Загрузки"),  m_downloadsDir },
            { QStringLiteral("Документы"), m_documentsDir },
            { QStringLiteral("Камера"),    QDir::homePath() + QStringLiteral("/Pictures/Camera") },
            { QStringLiteral("DCIM"),      QDir::homePath() + QStringLiteral("/DCIM") },
            { QStringLiteral("Screenshots"), QDir::homePath() + QStringLiteral("/Pictures/Screenshots") },
        };
        for (const auto &r : roots) {
            if (r.path.isEmpty() || !QDir(r.path).exists())
                continue;
            QVariantMap m;
            m.insert(QStringLiteral("label"), r.label);
            m.insert(QStringLiteral("path"), r.path);
            out.append(m);
        }
        // Also include first-level subdirs of Pictures
        QDir pic(m_picturesDir);
        if (pic.exists()) {
            const QFileInfoList subs = pic.entryInfoList(QDir::Dirs | QDir::NoDotAndDotDot, QDir::Name);
            for (const QFileInfo &fi : subs) {
                QVariantMap m;
                m.insert(QStringLiteral("label"), fi.fileName());
                m.insert(QStringLiteral("path"), fi.absoluteFilePath());
                out.append(m);
            }
        }
        return out;
    }

    Q_INVOKABLE QVariantList listImages(const QString &dirPath, int limit = 120) const
    {
        QVariantList out;
        if (dirPath.isEmpty())
            return out;
        QDir dir(dirPath);
        if (!dir.exists())
            return out;

        static const QStringList filters{
            QStringLiteral("*.jpg"), QStringLiteral("*.jpeg"), QStringLiteral("*.png"),
            QStringLiteral("*.bmp"), QStringLiteral("*.webp"), QStringLiteral("*.gif"),
            QStringLiteral("*.JPG"), QStringLiteral("*.JPEG"), QStringLiteral("*.PNG"),
            QStringLiteral("*.BMP"), QStringLiteral("*.WEBP"), QStringLiteral("*.GIF")
        };

        const QFileInfoList files = dir.entryInfoList(filters, QDir::Files, QDir::Time);
        int n = 0;
        for (const QFileInfo &fi : files) {
            if (limit > 0 && n >= limit)
                break;
            QVariantMap m;
            m.insert(QStringLiteral("path"), fi.absoluteFilePath());
            m.insert(QStringLiteral("name"), fi.fileName());
            m.insert(QStringLiteral("size"), fi.size());
            m.insert(QStringLiteral("mtime"), fi.lastModified().toSecsSinceEpoch());
            out.append(m);
            ++n;
        }
        return out;
    }

    Q_INVOKABLE bool deleteFile(const QString &filePath) const
    {
        if (filePath.isEmpty())
            return false;
        QString local = filePath;
        if (local.startsWith(QLatin1String("file://")))
            local = QUrl(local).toLocalFile();
        if (!QFileInfo::exists(local) || !QFileInfo(local).isFile())
            return false;
        // Safety: only allow under home
        const QString home = QDir::homePath();
        if (!local.startsWith(home))
            return false;
        return QFile::remove(local);
    }

    Q_INVOKABLE bool pathExists(const QString &path) const
    {
        return !path.isEmpty() && QFileInfo::exists(path);
    }

signals:
    void adBlockEnabledChanged();
    void qrDecoded(const QString &text, const QString &format);
    void qrGrabFallbackRequested();

private:
    void decodeImageAsync(const QImage &src)
    {
#ifdef HAS_ZXING
        if (m_qrScanning.exchange(true, std::memory_order_relaxed))
            return;

        QImage scaled = (src.width() > 720 || src.height() > 720)
                        ? src.scaled(720, 720, Qt::KeepAspectRatio, Qt::FastTransformation)
                        : src;
        QImage gray = scaled.convertToFormat(QImage::Format_Grayscale8);
        if (gray.isNull()) {
            m_qrScanning.store(false, std::memory_order_relaxed);
            return;
        }

        QPointer<LumenBridge> guard(this);
        QThread *worker = QThread::create([guard, gray]() {
            QString foundText;
            QString foundFmt;
            try {
                ZXing::ImageView view(gray.constBits(), gray.width(), gray.height(),
                                      ZXing::ImageFormat::Lum, static_cast<int>(gray.bytesPerLine()));
                ZXing::ReaderOptions opts;
                opts.setFormats(ZXing::BarcodeFormat::Any);
                opts.setTryRotate(true);
                opts.setTryHarder(false);
                auto result = ZXing::ReadBarcode(view, opts);
                if (result.isValid()) {
                    foundText = QString::fromStdString(result.text());
                    foundFmt = QString::fromStdString(ZXing::ToString(result.format()));
                }
            } catch (...) {}

            if (guard) {
                QMetaObject::invokeMethod(guard, [guard, foundText, foundFmt]() {
                    if (!guard) return;
                    guard->m_qrScanning.store(false, std::memory_order_relaxed);
                    if (!foundText.isEmpty())
                        emit guard->qrDecoded(foundText, foundFmt);
                }, Qt::QueuedConnection);
            }
        });
        QObject::connect(worker, &QThread::finished, worker, &QObject::deleteLater);
        worker->start();
#else
        Q_UNUSED(src);
#endif
    }

    static QString ensureDir(const QString &loc, const QString &fallbackSuffix)
    {
        QString p = loc.isEmpty() ? (QDir::homePath() + fallbackSuffix) : loc;
        QDir().mkpath(p);
        return p;
    }

    QString m_musicDir;
    QString m_picturesDir;
    QString m_documentsDir;
    QString m_downloadsDir;
    QString m_cacheDir;
    QString m_settingsFile;
    LumenAdInterceptor m_interceptor;
    QMetaObject::Connection m_qrSinkConn;
    QElapsedTimer m_qrThrottle;
    std::atomic<bool> m_qrScanning{false};
    int m_nullFrameCount{0};
};

int main(int argc, char *argv[])
{
    qputenv("QT_QUICK_CONTROLS_STYLE", "Basic");

    QByteArray flags = qgetenv("QTWEBENGINE_CHROMIUM_FLAGS");
    const char *extraFlags = "--enable-viewport --main-frame-resizes-are-orientation-changes --disable-blink-features=AutomationControlled --disk-cache-size=67108864 --renderer-process-limit=4";
    if (!flags.contains("--enable-viewport")) {
        if (!flags.isEmpty()) flags += ' ';
        flags += extraFlags;
        qputenv("QTWEBENGINE_CHROMIUM_FLAGS", flags);
    }

    QtWebEngineQuick::initialize();

    QGuiApplication app(argc, argv);
    // Обязательно совпадает с "name" в manifest.json для AppArmor!
    app.setOrganizationName(QStringLiteral("lumen-browser-lite"));
    app.setApplicationName(QStringLiteral("lumen-browser-lite"));

    LumenBridge bridge;
    QQmlApplicationEngine engine;
    engine.rootContext()->setContextProperty(QStringLiteral("lumenBridge"), &bridge);

    const QString qmlPath = QCoreApplication::applicationDirPath() + QStringLiteral("/qml/Main.qml");
    const QUrl url = QUrl::fromLocalFile(qmlPath);

    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated, &app,
        [url](QObject *obj, const QUrl &objUrl) {
            if (!obj && url == objUrl)
                QCoreApplication::exit(-1);
        }, Qt::QueuedConnection);

    engine.load(url);
    return app.exec();
}

#include "main.moc"