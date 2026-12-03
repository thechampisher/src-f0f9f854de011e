.class public final Lcom/gunes/tv/UnifiedMediaSniffer;
.super Ljava/lang/Object;
.source "UnifiedMediaSniffer.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nUnifiedMediaSniffer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 UnifiedMediaSniffer.kt\ncom/gunes/tv/UnifiedMediaSniffer\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,794:1\n1#2:795\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0001\u000bB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0006\u0010\u0006\u001a\u00020\u0005J\u0006\u0010\u0007\u001a\u00020\u0005J\u0012\u0010\u0008\u001a\u0004\u0018\u00010\t2\u0008\u0010\n\u001a\u0004\u0018\u00010\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/gunes/tv/UnifiedMediaSniffer;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "buildDocumentStartStealthAndBlobHookJs",
        "buildUniversalSnifferJs",
        "parseConsoleMessage",
        "Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent;",
        "rawMessage",
        "SnifferEvent",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I = 0x0

.field public static final INSTANCE:Lcom/gunes/tv/UnifiedMediaSniffer;

.field private static final TAG:Ljava/lang/String; = "UnifiedMediaSniffer"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/UnifiedMediaSniffer;

    invoke-direct {v0}, Lcom/gunes/tv/UnifiedMediaSniffer;-><init>()V

    sput-object v0, Lcom/gunes/tv/UnifiedMediaSniffer;->INSTANCE:Lcom/gunes/tv/UnifiedMediaSniffer;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final buildDocumentStartStealthAndBlobHookJs()Ljava/lang/String;
    .locals 1

    .line 136
    const-string v0, "(function() {\n    if (window.__gunesStealthCloakInstalled) return;\n    window.__gunesStealthCloakInstalled = true;\n\n    // 1. Function.prototype.toString Native Masking Registry\n    try {\n        var origToString = Function.prototype.toString;\n        var maskedFns = typeof WeakMap === \'function\' ? new WeakMap() : null;\n        window.__maskAsNative = function(fn, nativeName) {\n            if (typeof fn !== \'function\') return fn;\n            try {\n                if (maskedFns) {\n                    var label = nativeName || fn.name || \'\';\n                    maskedFns.set(fn, \'function \' + label + \'() { [native code] }\');\n                }\n            } catch (e) {}\n            return fn;\n        };\n        if (maskedFns) {\n            var wrappedToString = function toString() {\n                try {\n                    if (maskedFns.has(this)) {\n                        return maskedFns.get(this);\n                    }\n                } catch (e) {}\n                return origToString.apply(this, arguments);\n            };\n            maskedFns.set(wrappedToString, \'function toString() { [native code] }\');\n            Function.prototype.toString = wrappedToString;\n        }\n    } catch (e) {}\n\n    // 2. Chrome Nesnesi, Webdriver ve G\u00f6r\u00fcn\u00fcrl\u00fck Maskesi\n    try {\n        Object.defineProperty(navigator, \'webdriver\', {\n            get: window.__maskAsNative ? window.__maskAsNative(function webdriver() { return false; }, \'get webdriver\') : function() { return false; },\n            configurable: true,\n            enumerable: true\n        });\n    } catch (e) {}\n\n    try {\n        if (!window.chrome) {\n            window.chrome = {};\n        }\n        if (!window.chrome.runtime) {\n            window.chrome.runtime = {\n                PlatformOs: { ANDROID: \'android\', CROS: \'cros\', LINUX: \'linux\', MAC: \'mac\', OPENBSD: \'openbsd\', WIN: \'win\' },\n                PlatformArch: { ARM: \'arm\', ARM64: \'arm64\', X86_32: \'x86-32\', X86_64: \'x86-64\' }\n            };\n        }\n        if (!window.chrome.app) {\n            window.chrome.app = { isInstalled: false };\n        }\n    } catch (e) {}\n\n    // Arka katmanda \u00e7al\u0131\u015fan WebView\'\u0131n sayfa taraf\u0131ndan \"gizli sekme\" san\u0131lmas\u0131n\u0131 \u00f6nle\n    try {\n        Object.defineProperty(document, \'hidden\', { get: function() { return false; }, configurable: true });\n        Object.defineProperty(document, \'visibilityState\', { get: function() { return \'visible\'; }, configurable: true });\n    } catch (e) {}\n\n    // 3. Blob / MediaSource (URL.createObjectURL) Manifest Yakalay\u0131c\u0131\n    try {\n        if (window.URL && typeof window.URL.createObjectURL === \'function\') {\n            var origCreateObjectURL = window.URL.createObjectURL;\n            var hookedCreateObjectURL = function createObjectURL(obj) {\n                try {\n                    if (obj && typeof Blob !== \'undefined\' && obj instanceof Blob && obj.size > 16 && obj.size < 2097152) {\n                        if (typeof obj.text === \'function\') {\n                            obj.text().then(function(txt) {\n                                if (!txt) return;\n                                if (txt.indexOf(\'#EXTM3U\') !== -1 || txt.indexOf(\'#EXT-X-\') !== -1) {\n                                    console.log(\'xhr_response_body:\' + txt.substring(0, 4000));\n                                }\n                            }).catch(function() {});\n                        }\n                    }\n                } catch (e) {}\n                return origCreateObjectURL.apply(this, arguments);\n            };\n            if (window.__maskAsNative) {\n                window.__maskAsNative(hookedCreateObjectURL, \'createObjectURL\');\n            }\n            window.URL.createObjectURL = hookedCreateObjectURL;\n        }\n    } catch (e) {}\n})();"

    return-object v0
.end method

.method public final buildUniversalSnifferJs()Ljava/lang/String;
    .locals 1

    .line 711
    const-string v0, "(function() {\n    if (window.__unifiedMediaSnifferInstalled) return;\n    window.__unifiedMediaSnifferInstalled = true;\n\n    var maskNative = window.__maskAsNative || function(fn) { return fn; };\n\n    // 0. Stealth Anti-Detection & DevTools Neutralization Cloak\n    try {\n        var noop = function() {};\n        var dummyDetector = {\n            isDevToolOpened: function() { return false; },\n            isRunning: false,\n            isDetecting: false,\n            isOpen: false,\n            paused: true,\n            addListener: noop,\n            removeListener: noop,\n            launch: noop,\n            stop: noop,\n            destroy: noop,\n            close: noop,\n            checkWindowSizeUneven: function() { return false; }\n        };\n        window.DisableDevtool = function() { return dummyDetector; };\n        window.DisableDevtool.isDevToolOpened = function() { return false; };\n        window.DisableDevtool.isRunning = false;\n        window.DisableDevtool.stop = noop;\n        window.DisableDevtool.close = noop;\n        window.devtoolsDetector = dummyDetector;\n    } catch(e) {}\n\n    try {\n        window.checkWindowSizeUneven = function() { return false; };\n        var sW = (window.screen && window.screen.width) ? window.screen.width : 1920;\n        var sH = (window.screen && window.screen.height) ? window.screen.height : 1080;\n        Object.defineProperty(window, \'outerWidth\', { get: function() { return window.innerWidth || sW; }, configurable: true });\n        Object.defineProperty(window, \'outerHeight\', { get: function() { return window.innerHeight || sH; }, configurable: true });\n    } catch(e) {}\n\n    try {\n        Object.defineProperty(navigator, \'webdriver\', { get: maskNative(function() { return false; }, \'get webdriver\'), configurable: true });\n    } catch(e) {}\n\n    try {\n        window.close = maskNative(function close() {}, \'close\');\n        window.history.back = maskNative(function back() {}, \'back\');\n    } catch(e) {}\n\n    // 1. TV Kumanda D-Pad Odak G\u00f6rselle\u015ftirici (CSS)\n    try {\n        if (!document.getElementById(\'gunes-tv-focus-style\')) {\n            var style = document.createElement(\'style\');\n            style.id = \'gunes-tv-focus-style\';\n            style.innerHTML = \'*:focus, a:focus, button:focus, input:focus, select:focus, textarea:focus, [tabindex]:focus { outline: 3.5px solid #00E5FF !important; outline-offset: 2px !important; box-shadow: 0 0 14px rgba(0, 229, 255, 0.9) !important; }\';\n            (document.head || document.documentElement).appendChild(style);\n        }\n    } catch(e) {}\n\n    // 2. Audio Guardian: Video oynat\u0131ld\u0131\u011f\u0131nda otomatik ses k\u0131s\u0131lmas\u0131n\u0131/kesilmesini engelle\n    function ensureMediaUnmuted(el) {\n        if (!el) return;\n        try {\n            if (el.muted) el.muted = false;\n            if (el.volume < 1.0) el.volume = 1.0;\n            if (el.hasAttribute(\'muted\')) el.removeAttribute(\'muted\');\n            try {\n                            }\n                        }\n                    }\n                }\n            } catch(e) {}\n\n            try {\n                        }\n                    }\n                }\n            } catch(e) {}\n        } catch(e) {}\n    }\n\n    try {\n        document.addEventListener(\'play\', function(e) {\n            if (e.target && (e.target.tagName === \'VIDEO\' || e.target.tagName === \'AUDIO\')) {\n                ensureMediaUnmuted(e.target);\n                setTimeout(function() { ensureMediaUnmuted(e.target); }, 250);\n                setTimeout(function() { ensureMediaUnmuted(e.target); }, 800);\n                inspectMediaElement(e.target, \'play_event\');\n            }\n        }, true);\n\n        document.addEventListener(\'loadedmetadata\', function(e) {\n            if (e.target && (e.target.tagName === \'VIDEO\' || e.target.tagName === \'AUDIO\')) {\n                ensureMediaUnmuted(e.target);\n                inspectMediaElement(e.target, \'loadedmetadata_event\');\n            }\n        }, true);\n    } catch(e) {}\n\n    // Evrensel Ak\u0131\u015f URL Kontrol Fonksiyonu\n    function isStreamingMediaUrl(url) {\n        if (!url || typeof url !== \'string\') return false;\n        var l = url.toLowerCase();\n        if (l.indexOf(\'trafficjunky\') !== -1 || l.indexOf(\'/ad/\') !== -1 || l.indexOf(\'/ads/\') !== -1 ||\n            l.indexOf(\'preview\') !== -1 || l.indexOf(\'sample\') !== -1 || l.indexOf(\'telemetry\') !== -1 ||\n            l.indexOf(\'analytics\') !== -1 || l.indexOf(\'/tracking\') !== -1 || l.indexOf(\'doubleclick\') !== -1) {\n            return false;\n        }\n        return l.indexOf(\'.m3u8\') !== -1 || l.indexOf(\'.mpd\') !== -1 ||\n               l.indexOf(\'.mp4\') !== -1 || l.indexOf(\'.webm\') !== -1 || l.indexOf(\'.mkv\') !== -1 ||\n               l.indexOf(\'dt-switch.akamaized.net\') !== -1 || l.indexOf(\'dt-vod-beinsports\') !== -1 ||\n               l.indexOf(\'master.txt\') !== -1 || l.indexOf(\'playlist.txt\') !== -1 ||\n               l.indexOf(\'manifest.txt\') !== -1 || l.indexOf(\'/txt/master.txt\') !== -1 ||\n               l.indexOf(\'/hls/\') !== -1 || l.indexOf(\'/stream\') !== -1 || l.indexOf(\'m3u8-proxy\') !== -1;\n    }\n\n    function isSubtitleUrl(url) {\n        if (!url || typeof url !== \'string\') return false;\n        var l = url.toLowerCase();\n        return l.indexOf(\'.vtt\') !== -1 || l.indexOf(\'.srt\') !== -1 ||\n               (l.indexOf(\'sub\') !== -1 && (l.indexOf(\'.php\') !== -1 || l.indexOf(\'/subtitles/\')));\n    }\n\n    function reportMedia(url, format, duration, resolution, source) {\n        if (!url || url.indexOf(\'blob:\') === 0 || url.indexOf(\'http\') !== 0) return;\n        var dur = duration || 0;\n        var res = resolution || \'\';\n        var fmt = format || \'video\';\n        console.log(\'gunes_media_found:\' + url + \'|\' + fmt + \'|\' + dur + \'|\' + res);\n        console.log(\'xhr_response_video:\' + url);\n    }\n\n    function reportSubtitle(url, lang, label) {\n        if (!url || url.indexOf(\'http\') !== 0) return;\n        var sLang = lang || \'tr\';\n        var sLabel = label || \'Altyaz\u0131\';\n        console.log(\'gunes_subtitle_found:\' + url + \'|\' + sLang + \'|\' + sLabel);\n        console.log(\'browser_track_sub:\' + sLang + \'|\' + sLabel + \'|\' + url);\n    }\n\n    function reportIframe(url) {\n        if (!url || url.indexOf(\'http\') !== 0 || url.indexOf(\'about:blank\') !== -1) return;\n        var l = url.toLowerCase();\n        if (l.indexOf(\'adtrafficquality.google\') !== -1 ||\n            l.indexOf(\'/sodar/\') !== -1 ||\n            l.indexOf(\'googlesyndication\') !== -1 ||\n            l.indexOf(\'doubleclick\') !== -1 ||\n            l.indexOf(\'facebook.com\') !== -1 ||\n            l.indexOf(\'google.com/recaptcha\') !== -1 ||\n            l.indexOf(\'cloudflare.com\') !== -1 ||\n            l.indexOf(\'challenge-platform\') !== -1 ||\n            l.indexOf(\'/m.php\') !== -1) {\n            return;\n        }\n        if ((l.indexOf(\'youtube.com/embed\') !== -1 || l.indexOf(\'youtube-nocookie.com/embed\') !== -1) &&\n            window.location.hostname.indexOf(\'youtube.com\') === -1) {\n            return;\n        }\n        try {\n            var uObj = new URL(url, window.location.href);\n            if ((uObj.pathname === \'\' || uObj.pathname === \'/\') && !uObj.search) return;\n        } catch(e) {}\n        console.log(\'gunes_iframe_detected:\' + url);\n        console.log(\'player_iframe_detected:\' + url);\n    }\n\n    function inspectMediaElement(v, sourceTag) {\n        try {\n            if (!v) return;\n            var src = v.currentSrc || v.src || \'\';\n            if (src && src.indexOf(\'blob:\') !== 0 && src.indexOf(\'http\') === 0) {\n                var dur = Math.round(v.duration || 0);\n                var res = (v.videoWidth || 0) + \'x\' + (v.videoHeight || 0);\n                reportMedia(src, \'html5_video\', dur, res, sourceTag);\n            }\n            var sources = v.querySelectorAll(\'source\');\n            for (var s = 0; s < sources.length; s++) {\n                var sUrl = sources[s].src || sources[s].getAttribute(\'src\') || \'\';\n                if (sUrl && sUrl.indexOf(\'http\') === 0 && sUrl.indexOf(\'blob:\') !== 0) {\n                    reportMedia(sUrl, sources[s].type || \'video\', 0, \'\', sourceTag + \'_source\');\n                }\n            }\n            try {\n                            }\n                        }\n                    }\n                }\n            } catch(e) {}\n\n            try {\n                        }\n                    }\n                }\n            } catch(e) {}\n        } catch(e) {}\n    }\n\n    // 3. XHR (XMLHttpRequest) A\u011f Kancas\u0131\n    try {\n        var origOpen = XMLHttpRequest.prototype.open;\n        var origSend = XMLHttpRequest.prototype.send;\n        XMLHttpRequest.prototype.open = maskNative(function open(method, url) {\n            this._u = url || \'\';\n            return origOpen.apply(this, arguments);\n        }, \'open\');\n        XMLHttpRequest.prototype.send = maskNative(function send() {\n            var self = this;\n            self.addEventListener(\'load\', function() {\n                try {\n                    var u = self._u || \'\';\n                    if (isStreamingMediaUrl(u)) {\n                        reportMedia(u, \'xhr\', 0, \'\', \'xhr_network\');\n                    }\n                    if (isSubtitleUrl(u)) {\n                        reportSubtitle(u, \'\', \'Altyaz\u0131\');\n                    }\n                } catch(e) {}\n            });\n            return origSend.apply(this, arguments);\n        }, \'send\');\n    } catch(e) {}\n\n    // 4. Fetch API A\u011f Kancas\u0131\n    try {\n        var origFetch = window.fetch;\n        if (origFetch) {\n            window.fetch = maskNative(function fetch(input, init) {\n                try {\n                    var u = typeof input === \'string\' ? input : (input && input.url ? input.url : \'\');\n                    if (isStreamingMediaUrl(u)) {\n                        reportMedia(u, \'fetch\', 0, \'\', \'fetch_network\');\n                    }\n                    if (isSubtitleUrl(u)) {\n                        reportSubtitle(u, \'\', \'Altyaz\u0131\');\n                    }\n                } catch(e) {}\n                return origFetch.apply(this, arguments);\n            }, \'fetch\');\n        }\n    } catch(e) {}\n\n    // 5. HTMLMediaElement.src \u00d6zellik Kancas\u0131\n    try {\n        var origSrcDesc = Object.getOwnPropertyDescriptor(HTMLMediaElement.prototype, \'src\');\n        if (origSrcDesc && origSrcDesc.set) {\n            Object.defineProperty(HTMLMediaElement.prototype, \'src\', {\n                set: maskNative(function set(val) {\n                    if (val && typeof val === \'string\' && val.indexOf(\'blob:\') !== 0 && val.indexOf(\'http\') === 0) {\n                        reportMedia(val, \'src_property\', 0, \'\', \'media_src_prop\');\n                    }\n                    return origSrcDesc.set.apply(this, arguments);\n                }, \'set src\'),\n                get: origSrcDesc.get,\n                configurable: true\n            });\n        }\n    } catch(e) {}\n\n    // 6. Pop\u00fcler Video Oynat\u0131c\u0131 K\u00fct\u00fcphaneleri Derin Kancalar\u0131\n    // A) Hls.js Hook\n    try {\n        function hookHls() {\n            if (window.Hls && window.Hls.prototype && !window.__hlsHooked) {\n                window.__hlsHooked = true;\n                var origLoad = window.Hls.prototype.loadSource;\n                window.Hls.prototype.loadSource = function(srcUrl) {\n                    if (srcUrl) {\n                        reportMedia(srcUrl, \'hls\', 0, \'\', \'hls_js_hook\');\n                        console.log(\'hls_load_source:\' + srcUrl);\n                    }\n                    return origLoad.apply(this, arguments);\n                };\n            }\n        }\n        hookHls();\n        setInterval(hookHls, 1500);\n    } catch(e) {}\n\n    // B) JWPlayer Hook\n    try {\n        function hookJw() {\n            if (typeof window.jwplayer === \'function\' && !window.__jwHooked) {\n                window.__jwHooked = true;\n                var origJw = window.jwplayer;\n                window.jwplayer = function() {\n                    var p = origJw.apply(this, arguments);\n                    if (p && !p.__hooked) {\n                        p.__hooked = true;\n                        var origSetup = p.setup;\n                        if (origSetup) {\n                            p.setup = function(cfg) {\n                                try {\n                                    if (cfg) {\n                                        if (cfg.file) reportMedia(cfg.file, \'jwplayer\', 0, \'\', \'jw_setup\');\n                                        if (Array.isArray(cfg.sources)) {\n                                            for (var i = 0; i < cfg.sources.length; i++) {\n                                                if (cfg.sources[i] && cfg.sources[i].file) {\n                                                    reportMedia(cfg.sources[i].file, cfg.sources[i].type || \'jwplayer\', 0, \'\', \'jw_sources\');\n                                                }\n                                            }\n                                        }\n                                        if (Array.isArray(cfg.playlist)) {\n                                            for (var j = 0; j < cfg.playlist.length; j++) {\n                                                var item = cfg.playlist[j];\n                                                if (item && item.file) reportMedia(item.file, \'jwplayer\', 0, \'\', \'jw_playlist\');\n                                                if (item && Array.isArray(item.sources)) {\n                                                    for (var k = 0; k < item.sources.length; k++) {\n                                                        if (item.sources[k] && item.sources[k].file) {\n                                                            reportMedia(item.sources[k].file, item.sources[k].type || \'jwplayer\', 0, \'\', \'jw_playlist_sources\');\n                                                        }\n                                                    }\n                                                }\n                                            }\n                                        }\n                                        if (Array.isArray(cfg.tracks)) {\n                                            for (var t = 0; t < cfg.tracks.length; t++) {\n                                                var trk = cfg.tracks[t];\n                                                if (trk && trk.file) {\n                                                    reportSubtitle(trk.file, trk.label || \'tr\', trk.label || \'Altyaz\u0131\');\n                                                }\n                                            }\n                                        }\n                                    }\n                                } catch(e) {}\n                                return origSetup.apply(this, arguments);\n                            };\n                        }\n                    }\n                    return p;\n                };\n                for (var prop in origJw) {\n                    window.jwplayer[prop] = origJw[prop];\n                }\n            }\n        }\n        hookJw();\n        setInterval(hookJw, 1500);\n    } catch(e) {}\n\n    // C) Video.js Hook\n    try {\n        function hookVideoJs() {\n            if (typeof window.videojs === \'function\' && !window.__vjsHooked) {\n                window.__vjsHooked = true;\n                try {\n                    window.videojs.hook(\'setup\', function(player) {\n                        if (!player) return;\n                        try {\n                            var src = player.currentSrc ? player.currentSrc() : (player.src ? player.src() : \'\');\n                            if (src) reportMedia(src, \'videojs\', 0, \'\', \'vjs_setup_hook\');\n                            player.on(\'loadedmetadata\', function() {\n                                var s2 = player.currentSrc ? player.currentSrc() : \'\';\n                                if (s2) reportMedia(s2, \'videojs\', Math.round(player.duration() || 0), \'\', \'vjs_loadedmetadata\');\n                            });\n                        } catch(e) {}\n                    });\n                } catch(e) {}\n            }\n        }\n        hookVideoJs();\n        setInterval(hookVideoJs, 2000);\n    } catch(e) {}\n\n    // D) Clappr & DPlayer Generic Hooks\n    try {\n        function hookGenericPlayers() {\n            // DPlayer\n            if (window.dp && window.dp.options && window.dp.options.video) {\n                var vOpt = window.dp.options.video;\n                if (vOpt.url) reportMedia(vOpt.url, \'dplayer\', 0, \'\', \'dp_url\');\n                if (Array.isArray(vOpt.quality)) {\n                    for (var q = 0; q < vOpt.quality.length; q++) {\n                        var qItem = vOpt.quality[q];\n                        if (qItem && qItem.url) {\n                            reportMedia(qItem.url, \'dplayer_quality\', 0, qItem.name || \'\', \'dp_quality\');\n                            console.log(\'player_quality_stream:\' + qItem.url + \'|\' + (qItem.name || \'\') + \'|hls\');\n                        }\n                    }\n                }\n            }\n        }\n        hookGenericPlayers();\n        setInterval(hookGenericPlayers, 2000);\n    } catch(e) {}\n\n    // 7. Evrensel DOM ve Iframe Taray\u0131c\u0131 (Generic Scanner)\n    function scanGenericDom() {\n        try {\n            // Videolar\u0131 tara\n            var vids = document.querySelectorAll(\'video\');\n            for (var i = 0; i < vids.length; i++) {\n                inspectMediaElement(vids[i], \'dom_scan\');\n            }\n\n            // Altyaz\u0131 <track> etiketlerini tara\n            var tracks = document.querySelectorAll(\'track\');\n            for (var t = 0; t < tracks.length; t++) {\n                var trk = tracks[t];\n                var src = trk.src || trk.getAttribute(\'src\');\n                if (src && src.indexOf(\'http\') === 0) {\n                    var lang = trk.srclang || trk.getAttribute(\'srclang\') || \'\';\n                    var label = trk.label || trk.getAttribute(\'label\') || \'\';\n                    reportSubtitle(src, lang, label);\n                }\n            }\n\n            // Iframeleri tara (src, data-src, data-lazy-src)\n            var iframes = document.querySelectorAll(\'iframe\');\n            for (var f = 0; f < iframes.length; f++) {\n                var ifr = iframes[f];\n                var ifSrc = ifr.src || ifr.getAttribute(\'src\') || ifr.getAttribute(\'data-src\') ||\n                            ifr.getAttribute(\'data-lazy-src\') || (ifr.dataset ? ifr.dataset.src : \'\') || \'\';\n                if (ifSrc && ifSrc.indexOf(\'http\') === 0 && ifSrc.indexOf(\'about:blank\') === -1) {\n                    var lowerIfr = ifSrc.toLowerCase();\n                    if (lowerIfr.indexOf(\'youtube.com\') === -1 && lowerIfr.indexOf(\'google.com\') === -1 &&\n                        lowerIfr.indexOf(\'facebook.com\') === -1 && lowerIfr.indexOf(\'doubleclick\') === -1 &&\n                        lowerIfr.indexOf(\'/ad/\') === -1 && lowerIfr.indexOf(\'/ads/\') === -1) {\n                        reportIframe(ifSrc);\n                    }\n                }\n            }\n            try {\n                            }\n                        }\n                    }\n                }\n            } catch(e) {}\n\n            try {\n                        }\n                    }\n                }\n            } catch(e) {}\n        } catch(e) {}\n    }\n\n    scanGenericDom();\n    setInterval(scanGenericDom, 2500);\n\n    // 8. DOM MutationObserver ile dinamik y\u00fcklenen elementleri an\u0131nda yakala\n    try {\n        var observer = new MutationObserver(function(mutations) {\n            for (var m = 0; m < mutations.length; m++) {\n                var added = mutations[m].addedNodes;\n                for (var a = 0; a < added.length; a++) {\n                    var node = added[a];\n                    if (node.nodeType === 1) {\n                        if (node.tagName === \'VIDEO\' || node.tagName === \'AUDIO\') {\n                            inspectMediaElement(node, \'mutation_observer\');\n                        } else if (node.tagName === \'IFRAME\') {\n                            var src = node.src || node.getAttribute(\'src\') || \'\';\n                            if (src) reportIframe(src);\n                        } else if (node.querySelector) {\n                            var v = node.querySelector(\'video, audio\');\n                            if (v) inspectMediaElement(v, \'mutation_nested_video\');\n                            var ifr = node.querySelector(\'iframe\');\n                            if (ifr) {\n                                var ifrSrc = ifr.src || ifr.getAttribute(\'src\') || \'\';\n                                if (ifrSrc) reportIframe(ifrSrc);\n                            }\n                        }\n                    }\n                }\n            }\n        });\n        observer.observe(document.body || document.documentElement, { childList: true, subtree: true });\n    } catch(e) {}\n\n    // 9. Evrensel Derin JSON / Window Obje Taray\u0131c\u0131 (Site-Ba\u011f\u0131ms\u0131z)\n    // Sayfadaki global nesneleri ve inline script\'leri generic olarak tarar\n    function scanGlobalMediaObjects() {\n        try {\n            // window \u00fczerindeki pop\u00fcler media \u00f6zellikleri\n            for (var key in window) {\n                try {\n                    if (!window.hasOwnProperty(key)) continue;\n                    var obj = window[key];\n                    if (obj && typeof obj === \'object\') {\n                        // .stream, .videoUrl, .source, .manifest \u00f6zellikleri\n                        var candidate = obj.stream || obj.videoUrl || obj.file || obj.src || obj.playbackUrl || \'\';\n                        if (candidate && typeof candidate === \'string\' && isStreamingMediaUrl(candidate)) {\n                            reportMedia(candidate, \'global_object_\' + key, 0, \'\', \'window_deep_hunt\');\n                        }\n                    }\n                } catch(e) {}\n            }\n            // Schema.org VideoObject\n            try {\n                var ldScripts = document.querySelectorAll(\'script[type=\"application/ld+json\"]\');\n                for (var l = 0; l < ldScripts.length; l++) {\n                    var ldText = ldScripts[l].textContent || \'\';\n                    if (ldText.indexOf(\'contentUrl\') !== -1 || ldText.indexOf(\'VideoObject\') !== -1) {\n                        var ldObj = JSON.parse(ldText);\n                        var items = Array.isArray(ldObj) ? ldObj : [ldObj];\n                        for (var it = 0; it < items.length; it++) {\n                            var o = items[it];\n                            if (o && (o.contentUrl || o.embedUrl)) {\n                                var vUrl = o.contentUrl || o.embedUrl;\n                                if (isStreamingMediaUrl(vUrl)) reportMedia(vUrl, \'schema_video\', 0, \'\', \'ld_json\');\n                            }\n                        }\n                    }\n                }\n            } catch(e) {}\n\n            // Next.js __NEXT_DATA__\n            try {\n                var nextEl = document.getElementById(\'__NEXT_DATA__\');\n                if (nextEl && nextEl.textContent) {\n                    var mNext = nextEl.textContent.match(/https?:\\/\\/[^\\s\"\'<>\\\\]+?(?:dt-switch\\.akamaized\\.net[^\\s\"\'<>\\\\]*|\\.m3u8[^\\s\"\'<>\\\\]*|\\.mp4[^\\s\"\'<>\\\\]*)/gi);\n                    if (mNext) {\n                        for (var mi = 0; mi < mNext.length; mi++) {\n                            if (isStreamingMediaUrl(mNext[mi])) reportMedia(mNext[mi], \'next_video\', 0, \'\', \'next_data\');\n                        }\n                    }\n                }\n            } catch(e) {}\n        } catch(e) {}\n    }\n    scanGlobalMediaObjects();\n    setTimeout(scanGlobalMediaObjects, 1500);\n    setTimeout(scanGlobalMediaObjects, 3500);\n\n    // 10. Evrensel Otomatik Oynatma Tetikleyici (Generic Play Trigger)\n    // Sayfadaki video butonlar\u0131n\u0131 veya elementlerini sessizce tetiklemeye \u00e7al\u0131\u015f\u0131r\n    window.__triggerUniversalVideoPlay = function() {\n        try {\n            var vids = document.querySelectorAll(\'video\');\n            for (var i = 0; i < vids.length; i++) {\n                var v = vids[i];\n                ensureMediaUnmuted(v);\n                var p = v.play();\n                if (p && typeof p.catch === \'function\') {\n                    p.catch(function() {\n                        try {\n                            v.muted = true;\n                            var p2 = v.play();\n                            if (p2 && typeof p2.then === \'function\') {\n                                p2.then(function() {\n                                    setTimeout(function() { ensureMediaUnmuted(v); }, 300);\n                                });\n                            }\n                        } catch(e) {}\n                    });\n                }\n            }\n            // Genel oynat butonlar\u0131na t\u0131kla (.play, .vjs-big-play-button, .jw-display-icon-container, etc.)\n            var playBtns = document.querySelectorAll(\'.vjs-big-play-button, .jw-display-icon-container, .play-button, .btn-play, [class*=\"play-btn\" i], [class*=\"playbtn\" i], [aria-label*=\"play\" i], [title*=\"play\" i], button.play\');\n            for (var b = 0; b < playBtns.length; b++) {\n                try { playBtns[b].click(); } catch(e) {}\n            }\n            try {\n                            }\n                        }\n                    }\n                }\n            } catch(e) {}\n\n            try {\n                        }\n                    }\n                }\n            } catch(e) {}\n        } catch(e) {}\n    };\n\n    window.__triggerUniversalVideoPlay();\n})();"

    return-object v0
.end method

.method public final parseConsoleMessage(Ljava/lang/String;)Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent;
    .locals 19

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 720
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    const-string v2, ""

    if-nez v1, :cond_1

    move-object v1, v2

    .line 721
    :cond_1
    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    return-object v0

    .line 724
    :cond_2
    const-string v3, "gunes_media_found:"

    const/4 v4, 0x0

    const/4 v5, 0x2

    invoke-static {v1, v3, v4, v5, v0}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x3

    const/4 v8, 0x1

    const-string/jumbo v9, "|"

    if-eqz v6, :cond_b

    .line 725
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v1, v3}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Ljava/lang/CharSequence;

    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v11

    const/4 v14, 0x6

    const/4 v15, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 726
    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_3
    move-object v3, v0

    :goto_1
    if-nez v3, :cond_4

    move-object v10, v2

    goto :goto_2

    :cond_4
    move-object v10, v3

    .line 727
    :goto_2
    move-object v3, v10

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_21

    invoke-static {v10}, Lcom/gunes/tv/IframeVideoExtractorConstantsKt;->isTelemetryOrAnalyticsUrl(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_21

    .line 728
    invoke-static {v1, v8}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_5

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_5
    move-object v3, v0

    :goto_3
    if-nez v3, :cond_6

    move-object v3, v2

    :cond_6
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_7

    const-string/jumbo v3, "video"

    :cond_7
    move-object v11, v3

    check-cast v11, Ljava/lang/String;

    .line 729
    invoke-static {v1, v5}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_8

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_8

    invoke-static {v3}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_8

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    :cond_8
    move v12, v4

    .line 730
    invoke-static {v1, v7}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_9

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_9
    if-nez v0, :cond_a

    move-object v13, v2

    goto :goto_4

    :cond_a
    move-object v13, v0

    .line 731
    :goto_4
    new-instance v9, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent$MediaFound;

    const-string/jumbo v14, "universal_media"

    invoke-direct/range {v9 .. v14}, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent$MediaFound;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    check-cast v9, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent;

    return-object v9

    .line 735
    :cond_b
    const-string v3, "gunes_subtitle_found:"

    invoke-static {v1, v3, v4, v5, v0}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_14

    .line 736
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v1, v3}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Ljava/lang/CharSequence;

    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v11

    const/4 v14, 0x6

    const/4 v15, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 737
    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_c

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_5

    :cond_c
    move-object v3, v0

    :goto_5
    if-nez v3, :cond_d

    move-object v3, v2

    .line 738
    :cond_d
    move-object v4, v3

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_21

    .line 739
    invoke-static {v1, v8}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_e

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_6

    :cond_e
    move-object v4, v0

    :goto_6
    if-nez v4, :cond_f

    move-object v4, v2

    :cond_f
    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_10

    const-string/jumbo v4, "tr"

    :cond_10
    check-cast v4, Ljava/lang/String;

    .line 740
    invoke-static {v1, v5}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_11

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_11
    if-nez v0, :cond_12

    goto :goto_7

    :cond_12
    move-object v2, v0

    :goto_7
    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_13

    const-string v2, "Altyaz\u0131"

    :cond_13
    check-cast v2, Ljava/lang/String;

    .line 741
    new-instance v0, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent$SubtitleFound;

    invoke-direct {v0, v3, v4, v2}, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent$SubtitleFound;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    check-cast v0, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent;

    return-object v0

    .line 745
    :cond_14
    const-string v3, "gunes_iframe_detected:"

    invoke-static {v1, v3, v4, v5, v0}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_15

    .line 746
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v1, v3}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 747
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_21

    invoke-static {v1}, Lcom/gunes/tv/IframeVideoExtractorConstantsKt;->isTelemetryOrAnalyticsUrl(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_21

    .line 748
    new-instance v0, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent$IframeDetected;

    invoke-direct {v0, v1}, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent$IframeDetected;-><init>(Ljava/lang/String;)V

    check-cast v0, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent;

    return-object v0

    .line 753
    :cond_15
    const-string/jumbo v3, "xhr_response_video:"

    invoke-static {v1, v3, v4, v5, v0}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_20

    const-string/jumbo v3, "video_src_prop:"

    invoke-static {v1, v3, v4, v5, v0}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_20

    .line 754
    const-string v3, "hls_load_source:"

    invoke-static {v1, v3, v4, v5, v0}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_20

    const-string v3, "player_hook_src:"

    invoke-static {v1, v3, v4, v5, v0}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    goto/16 :goto_d

    .line 761
    :cond_16
    const-string v3, "browser_track_sub:"

    invoke-static {v1, v3, v4, v5, v0}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_17

    .line 762
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v1, v3}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Ljava/lang/CharSequence;

    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v11

    const/4 v14, 0x6

    const/4 v15, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 763
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lt v2, v7, :cond_21

    .line 764
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 765
    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 766
    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1, v5}, Lkotlin/collections/CollectionsKt;->drop(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Ljava/lang/Iterable;

    move-object v11, v9

    check-cast v11, Ljava/lang/CharSequence;

    const/16 v17, 0x3e

    const/16 v18, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v10 .. v18}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 767
    move-object v4, v1

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_21

    .line 768
    new-instance v0, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent$SubtitleFound;

    invoke-direct {v0, v1, v2, v3}, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent$SubtitleFound;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    check-cast v0, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent;

    return-object v0

    .line 773
    :cond_17
    const-string v3, "player_iframe_detected:"

    invoke-static {v1, v3, v4, v5, v0}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_18

    .line 774
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v1, v3}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 775
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_21

    invoke-static {v1}, Lcom/gunes/tv/IframeVideoExtractorConstantsKt;->isTelemetryOrAnalyticsUrl(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_21

    .line 776
    new-instance v0, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent$IframeDetected;

    invoke-direct {v0, v1}, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent$IframeDetected;-><init>(Ljava/lang/String;)V

    check-cast v0, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent;

    return-object v0

    .line 780
    :cond_18
    const-string v3, "player_quality_stream:"

    invoke-static {v1, v3, v4, v5, v0}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_21

    .line 781
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v1, v3}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Ljava/lang/CharSequence;

    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v11

    const/4 v14, 0x6

    const/4 v15, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 782
    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_19

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_8

    :cond_19
    move-object v3, v0

    :goto_8
    if-nez v3, :cond_1a

    move-object v10, v2

    goto :goto_9

    :cond_1a
    move-object v10, v3

    .line 783
    :goto_9
    move-object v3, v10

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_21

    invoke-static {v10}, Lcom/gunes/tv/IframeVideoExtractorConstantsKt;->isTelemetryOrAnalyticsUrl(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_21

    .line 784
    invoke-static {v1, v8}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_1b

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_a

    :cond_1b
    move-object v3, v0

    :goto_a
    if-nez v3, :cond_1c

    move-object v13, v2

    goto :goto_b

    :cond_1c
    move-object v13, v3

    .line 785
    :goto_b
    invoke-static {v1, v5}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_1d

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1d
    if-nez v0, :cond_1e

    goto :goto_c

    :cond_1e
    move-object v2, v0

    :goto_c
    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1f

    const-string v2, "hls"

    :cond_1f
    move-object v11, v2

    check-cast v11, Ljava/lang/String;

    .line 786
    new-instance v9, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent$MediaFound;

    const/4 v12, 0x0

    const-string/jumbo v14, "quality_stream"

    invoke-direct/range {v9 .. v14}, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent$MediaFound;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    check-cast v9, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent;

    return-object v9

    .line 755
    :cond_20
    :goto_d
    const-string v2, ":"

    invoke-static {v1, v2, v0, v5, v0}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 756
    move-object v1, v3

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_21

    invoke-static {v3}, Lcom/gunes/tv/IframeVideoExtractorConstantsKt;->isTelemetryOrAnalyticsUrl(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_21

    .line 757
    new-instance v2, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent$MediaFound;

    const-string v6, ""

    const-string v7, "console_hook"

    const-string v4, "legacy_hook"

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent$MediaFound;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    check-cast v2, Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent;

    return-object v2

    :cond_21
    return-object v0
.end method
