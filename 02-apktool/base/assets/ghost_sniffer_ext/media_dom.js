/**
 * Gunes TV - Event-Driven Isolated DOM Media Sniffer (Seçenek B)
 * Runs at document_idle (never delays first paint/layout).
 * Zero setInterval timers on listing/home/poster pages; activates only when a
 * <video>, player <iframe>, #cstk preroll, Gecko C++ MediaSession, or AutoDispatch is active.
 */
(function() {
    "use strict";

    if (window.__gunesMediaDomInitialized) return;
    window.__gunesMediaDomInitialized = true;

    const isTopFrame = (window === window.top);
    const currentProtocol = (location.protocol || "").toLowerCase();
    const currentHost = (location.hostname || "").toLowerCase();
    const currentPath = (location.pathname || "").toLowerCase();

    // Skip internal pages, bot challenges, Google Search, and YouTube completely
    if (currentProtocol === "resource:" || currentProtocol === "about:") {
        return;
    }

    const isBotChallengeDomain =
        /(?:^|\.)(?:gstatic\.com|recaptcha\.net|cloudflare\.com|hcaptcha\.com)$/i.test(currentHost) ||
        currentPath.indexOf("/cdn-cgi/challenge-platform") !== -1;
    if (isBotChallengeDomain) return;

    const isGoogleDomain = /(?:^|\.)google\./i.test(currentHost);
    if (isGoogleDomain) return;

    const isYouTubeDomain = /(?:^|\.)(?:youtube\.com|youtu\.be|youtube-nocookie\.com)$/i.test(currentHost);
    if (isYouTubeDomain) return;

    var scannedScriptNodes = typeof WeakSet === "function" ? new WeakSet() : null;
    var checkedOverlayNodes = typeof WeakSet === "function" ? new WeakSet() : null;
    var aggressiveExtractorMode = false;
    var manualScanUntilTs = 0;
    var mediaPausedByApp = false;

    let remoteAdSkipSelectors = [];
    let remoteTopFrameGateSelectors = [];
    let remoteSubtitleGateParamKeys = ["p", "token", "gate", "sig", "key", "auth", "t"];
    let remoteExtraSubtitleKeywords = ["nsub.php", "sub.php", "subtitle.php", "captions.php", "/subtitles/", "/subtitle/"];
    let remoteAutoActivateIframeHosts = ["closeload.filmmakinesi."];

    function isAutoActivateIframeHost(iframeUrl) {
        if (!iframeUrl || !remoteAutoActivateIframeHosts.length) return false;
        let host = "";
        try {
            host = new URL(iframeUrl, location.href).hostname.toLowerCase();
        } catch (e) {
            host = String(iframeUrl).toLowerCase();
        }
        for (let i = 0; i < remoteAutoActivateIframeHosts.length; i++) {
            const pattern = remoteAutoActivateIframeHosts[i];
            if (pattern && host.indexOf(pattern) !== -1) return true;
        }
        return false;
    }

    function isIframeActivationAllowed(targetUrl) {
        if (aggressiveExtractorMode || Date.now() < manualScanUntilTs) return true;
        return isAutoActivateIframeHost(targetUrl);
    }

    function disablePassiveSubframeAutoplay() {
        if (isTopFrame || aggressiveExtractorMode || Date.now() < manualScanUntilTs) return;
        try {
            const mediaList = document.querySelectorAll("video, audio");
            for (let i = 0; i < mediaList.length; i++) {
                const m = mediaList[i];
                m.autoplay = false;
                m.removeAttribute("autoplay");
                if (!m.paused) {
                    m.muted = true;
                    try { m.pause(); } catch (e2) {}
                }
            }
        } catch (e) {}
    }

    var mediaPauseGuardAttached = false;
    var mediaLifecycleActivated = false;
    var mediaWatchIntervalId = null;
    var playIntervalId = null;
    var mediaWakeupObserverAttached = false;

    function getLastUserNavTs() {
        try {
            return globalThis.__gunesLastNavTs || 0;
        } catch (e) {
            return 0;
        }
    }

    function getZoomedViewportSize() {
        const rawW = window.innerWidth || 1280;
        const rawH = window.innerHeight || 720;
        return {
            width: Math.max(rawW, 1),
            height: Math.max(rawH, 1)
        };
    }

    function applyRemoteConfig(cfg) {
        if (!cfg) return;
        if (Array.isArray(cfg.extra_ad_skip_selectors)) {
            for (let i = 0; i < cfg.extra_ad_skip_selectors.length; i++) {
                const s = (cfg.extra_ad_skip_selectors[i] || "").trim();
                if (s && remoteAdSkipSelectors.indexOf(s) === -1) {
                    remoteAdSkipSelectors.push(s);
                }
            }
        }
        if (Array.isArray(cfg.extra_top_frame_gate_selectors)) {
            for (let i = 0; i < cfg.extra_top_frame_gate_selectors.length; i++) {
                const g = (cfg.extra_top_frame_gate_selectors[i] || "").trim();
                if (g && remoteTopFrameGateSelectors.indexOf(g) === -1) {
                    remoteTopFrameGateSelectors.push(g);
                }
            }
        }
        if (Array.isArray(cfg.subtitle_gate_param_keys)) {
            for (let i = 0; i < cfg.subtitle_gate_param_keys.length; i++) {
                const k = (cfg.subtitle_gate_param_keys[i] || "").trim();
                if (k && remoteSubtitleGateParamKeys.indexOf(k) === -1) {
                    remoteSubtitleGateParamKeys.push(k);
                }
            }
        }
        if (Array.isArray(cfg.extra_subtitle_keywords)) {
            for (let i = 0; i < cfg.extra_subtitle_keywords.length; i++) {
                const kw = (cfg.extra_subtitle_keywords[i] || "").trim().toLowerCase();
                if (kw && remoteExtraSubtitleKeywords.indexOf(kw) === -1) {
                    remoteExtraSubtitleKeywords.push(kw);
                }
            }
        }
        if (Array.isArray(cfg.auto_activate_iframe_hosts)) {
            const nextHosts = [];
            for (let i = 0; i < cfg.auto_activate_iframe_hosts.length; i++) {
                const h = (cfg.auto_activate_iframe_hosts[i] || "").trim().toLowerCase();
                if (h && nextHosts.indexOf(h) === -1) {
                    nextHosts.push(h);
                }
            }
            remoteAutoActivateIframeHosts = nextHosts;
        }
    }

    try {
        browser.runtime.onMessage.addListener(function(msg) {
            if (!msg) return;
            if (msg.type === "cs_pause_media") {
                pauseAndMuteAllMedia();
            } else if (msg.type === "cs_set_remote_config") {
                applyRemoteConfig(msg.config);
            } else if (msg.type === "cs_set_extractor_mode") {
                aggressiveExtractorMode = !!msg.aggressive;
                if (aggressiveExtractorMode) {
                    mediaPausedByApp = false;
                    activateMediaLifecycle("extractor_mode");
                    startAutoPlayLoopIfNeeded();
                }
            } else if (msg.type === "cs_media_session_active") {
                // Native Gecko C++ MediaSession.Delegate wakeup: harvest <video>/<track> immediately
                try {
                    inspectMediaDom();
                    autoSkipPlayerAds();
                    activateMediaLifecycle("gecko_media_session");
                } catch (e) {}
            } else if (msg.type === "cs_trigger_media_scan") {
                try {
                    manualScanUntilTs = Date.now() + 8000;
                    mediaPausedByApp = false;
                    tapSequenceCount = Math.min(tapSequenceCount, Math.max(0, MAX_TAP_SEQUENCES - 2));
                    inspectMediaDom();
                    autoSkipPlayerAds();
                    findAndTriggerVisualPlay();
                    activateMediaLifecycle("manual_trigger");
                } catch (e) {}
            }
        });
        browser.runtime.sendMessage({ type: "cs_get_remote_config" }).then(function(resp) {
            if (resp) {
                if (resp.config) {
                    applyRemoteConfig(resp.config);
                }
                if (resp.aggressiveExtractorMode) {
                    aggressiveExtractorMode = true;
                    mediaPausedByApp = false;
                    activateMediaLifecycle("extractor_config");
                    startAutoPlayLoopIfNeeded();
                }
            }
        }).catch(function() {});
    } catch (e) {}

    const seenUrls = new Set();

    let tapSequenceCount = 0;

    let topFrameHardwareTapCount = 0;

    let scriptsScannedCount = 0;

    const MAX_TAP_SEQUENCES = 6;



    function getSafeCookie() {

        try {

            return document.cookie || "";

        } catch (e) {

            return "";

        }

    }



    function sendToBackground(bgPayload) {

        try {

            browser.runtime.sendMessage(bgPayload).catch(function() {});

        } catch (e) {}

    }



    function pauseAndMuteAllMedia() {

        try {

            mediaPausedByApp = true;

            if (playIntervalId) {

                clearInterval(playIntervalId);

                playIntervalId = null;

            }

            if (mediaWatchIntervalId) {

                clearInterval(mediaWatchIntervalId);

                mediaWatchIntervalId = null;

            }

            tapSequenceCount = MAX_TAP_SEQUENCES;

            const mediaList = document.querySelectorAll("video, audio");

            for (let i = 0; i < mediaList.length; i++) {

                const m = mediaList[i];

                try {

                    m.pause();

                    m.muted = true;

                    m.removeAttribute("autoplay");

                } catch (e) {}

            }

            try {
                if (typeof window.jwplayer === "function") {
                    const jp = window.jwplayer();
                    if (jp && typeof jp.pause === "function") jp.pause(true);
                    if (jp && typeof jp.setMute === "function") jp.setMute(true);
                }
            } catch (e) {}

            if (!mediaPauseGuardAttached) {
                mediaPauseGuardAttached = true;
                const enforcePause = function(ev) {
                    if (!mediaPausedByApp) return;
                    const t = ev && ev.target;
                    if (t && typeof t.pause === "function") {
                        try {
                            t.pause();
                            t.muted = true;
                        } catch (e) {}
                    }
                };
                document.addEventListener("play", enforcePause, true);
                document.addEventListener("playing", enforcePause, true);
            }

        } catch (e) {}

    }





    function resolveRelativeUrl(raw) {

        if (!raw || typeof raw !== "string") return "";

        const trimmed = raw.trim().replace(/\\+/g, "");

        if (!trimmed) return "";

        try {

            return new URL(trimmed, location.href).href;

        } catch (e) {

            return trimmed;

        }

    }



    function decodeUnicodeEscapes(str) {

        if (!str || typeof str !== "string") return "";

        try {

            return str.replace(/\\u([0-9a-fA-F]{4})/g, function(match, grp) {

                return String.fromCharCode(parseInt(grp, 16));

            });

        } catch (e) {

            return str;

        }

    }



    function isAdOrStaticMedia(cleanUrl) {

        const lower = cleanUrl.toLowerCase();

        const path = lower.split("?")[0].split("#")[0];

        if (path.endsWith(".png") || path.endsWith(".jpg") || path.endsWith(".jpeg") ||

            path.endsWith(".gif") || path.endsWith(".webp") || path.endsWith(".svg") ||

            path.endsWith(".js") || path.endsWith(".css") || path.endsWith(".json") ||

            path.endsWith(".webmanifest") || path.endsWith(".manifest") || path.endsWith(".ico") ||

            path.endsWith(".woff") || path.endsWith(".woff2") || path.endsWith(".ttf")) {

            return true;

        }

        if (lower.indexOf("stream.php") === -1 && (lower.indexOf("/stream_v") !== -1 || lower.indexOf("/stream_a") !== -1 || /\/\d{4,6}\.(?:txt|ts|m4s)$/i.test(path))) {

            return true;

        }

        if (lower.indexOf("cdnhipter") !== -1 ||

            lower.indexOf("grandvv") !== -1 ||

            lower.indexOf("filmakinesimp4-f9gx1m12bwc") !== -1 ||

            lower.indexOf("/f/fv/") !== -1 ||

            lower.indexOf("/ads/") !== -1 ||

            lower.indexOf("/advert/") !== -1 ||

            lower.indexOf("exoclick") !== -1 ||

            lower.indexOf("juicyads") !== -1 ||

            lower.indexOf("popads") !== -1) {

            return true;

        }

        return false;

    }



    function normalizeMediaUrl(rawUrl) {

        if (!rawUrl) return rawUrl;

        let url = rawUrl;

        const lower = url.toLowerCase();

        if (lower.indexOf("stream.php") !== -1 && (lower.indexOf("stream_v") !== -1 || lower.indexOf("stream_a") !== -1 || lower.indexOf("stream_") !== -1)) {

            url = url.replace(/([?&])p=stream_[^&]*(&|$)/gi, function(match, p1, p2) {

                return (p1 === "?" && p2 === "&") ? "?" : (p2 === "&" ? "&" : "");

            });

            if (url.endsWith("?") || url.endsWith("&")) {

                url = url.slice(0, -1);

            }

        }

        if (lower.indexOf("/txt/sublist") !== -1 || lower.indexOf("/sublist_aud") !== -1 || lower.indexOf("/sublist_vid") !== -1) {

            url = url.replace(/\/txt\/sublist_[^/?#]+\.txt/gi, "/txt/master.txt");

            url = url.replace(/\/sublist_aud[^/?#]*\.(?:txt|m3u8)/gi, "/master.txt");

            url = url.replace(/\/sublist_[0-9]+\.(?:txt|m3u8)/gi, "/master.txt");

        }

        return url;

    }



    function isAudioOnlyUrl(rawUrl) {

        if (!rawUrl) return false;

        const lower = rawUrl.toLowerCase();

        if (lower.indexOf("stream.php") !== -1 && lower.indexOf("stream_a") === -1) {

            return false;

        }

        if (lower.endsWith("master.txt") || lower.endsWith("master.m3u8") || lower.indexOf("master.m3u8?") !== -1 || lower.indexOf("master.txt?") !== -1) {

            return false;

        }

        return lower.indexOf("stream_a") !== -1 ||

               lower.indexOf("/audio/") !== -1 ||

               lower.indexOf("audio.m3u8") !== -1 ||

               lower.indexOf("/audio.txt") !== -1 ||

               lower.indexOf("_audio.m3u8") !== -1 ||

               lower.indexOf("/a0/index.m3u8") !== -1 ||

               lower.indexOf("audio-only") !== -1 ||

               lower.indexOf("sublist_aud") !== -1 ||

               lower.indexOf("_aud1.") !== -1 ||

               lower.indexOf("_aud2.") !== -1 ||

               lower.indexOf("_audio1.") !== -1 ||

               lower.indexOf("_audio2.") !== -1 ||

               lower.indexOf("/pl/mp4a/") !== -1 ||

               lower.indexOf("/aud/mp4a/") !== -1 ||

               lower.indexOf("/pl/aac/") !== -1 ||

               lower.indexOf("/pl/opus/") !== -1;

    }



    const seenMediaRawUrls = new Set();

    const seenActiveMediaUrls = new Set();

    function isPassiveMediaSource(source) {

        if (!source) return false;

        return source === "schema_video_object" ||

            source.indexOf("passive_script") === 0 ||

            source.indexOf("unpacked_script") === 0;

    }

    function notifyMedia(url, format, source, durationSec, resolution) {

        const clean = resolveRelativeUrl(url);

        if (clean.indexOf("http://") !== 0 && clean.indexOf("https://") !== 0) return;

        // Kök URL veya uzantısız/path'siz alan adları doğrudan medya akışı olamaz (Örn: https://i.tmgrup.com.tr/)
        const pathPart = clean.replace(/^https?:\/\/[^\/?#]+/, "").split("?")[0].split("#")[0];
        if (!pathPart || pathPart === "/" || pathPart.length <= 1) return;

        if (isAdOrStaticMedia(clean)) return;

        const normalized = normalizeMediaUrl(clean);

        if (isAudioOnlyUrl(normalized)) return;

        for (const existing of seenMediaRawUrls) {

            if (existing !== normalized && (existing.indexOf(normalized + "&") === 0 || existing.indexOf(normalized + "?") === 0)) {

                return;

            }

        }

        seenMediaRawUrls.add(normalized);

        if (!isPassiveMediaSource(source)) {

            seenActiveMediaUrls.add(normalized);

        }

        const key = normalized + "|" + (durationSec || 0) + "|" + (resolution || "");

        if (seenUrls.has(key)) return;

        seenUrls.add(key);



        sendToBackground({

            type: "cs_media_found",

            url: normalized,

            format: format || "",

            source: source || "dom_video",

            durationSec: durationSec || 0,

            resolution: resolution || "",

            pageUrl: location.href,

            cookie: getSafeCookie()

        });

    }



    const seenSubtitleLabels = new Map();

    function notifySubtitle(url, lang, label) {

        const clean = resolveRelativeUrl(url);

        if (clean.indexOf("http://") !== 0 && clean.indexOf("https://") !== 0) return;

        for (const existingUrl of Array.from(seenSubtitleLabels.keys())) {
            if (existingUrl !== clean) {
                if (existingUrl.indexOf(clean + "&") === 0 || existingUrl.indexOf(clean + "?") === 0) {
                    return;
                }
                if (clean.indexOf(existingUrl + "&") === 0 || clean.indexOf(existingUrl + "?") === 0) {
                    seenSubtitleLabels.delete(existingUrl);
                }
            }
        }

        const normalizedLabel = (label || "").trim();

        const prev = seenSubtitleLabels.get(clean);

        if (prev !== undefined) {

            // Zaten bildirilmiş. Eğer önceki etiket boştu ve şimdi dolu geldiyse güncelle!

            if (!prev && normalizedLabel) {

                seenSubtitleLabels.set(clean, normalizedLabel);

                sendToBackground({

                    type: "cs_subtitle_found",

                    url: clean,

                    lang: lang || "",

                    label: normalizedLabel

                });

            }

            return;

        }

        seenSubtitleLabels.set(clean, normalizedLabel);



        sendToBackground({

            type: "cs_subtitle_found",

            url: clean,

            lang: lang || "",

            label: normalizedLabel

        });

    }



    function isAdOrNonPlayerIframeUrl(lower) {

        return lower.indexOf("google.com") !== -1 ||

            lower.indexOf("imasdk.googleapis.com") !== -1 ||

            lower.indexOf("googlesyndication") !== -1 ||

            lower.indexOf("adtrafficquality") !== -1 ||

            lower.indexOf("/sodar/") !== -1 ||

            lower.indexOf("doubleclick.net") !== -1 ||

            lower.indexOf("facebook.com") !== -1 ||

            lower.indexOf("yandex.") !== -1 ||

            lower.indexOf("exoclick") !== -1 ||

            lower.indexOf("juicyads") !== -1 ||

            lower.indexOf("youtube.com/embed") !== -1 ||

            lower.indexOf("youtube-nocookie.com/embed") !== -1 ||

            lower.indexOf("/ad/") !== -1 ||

            lower.indexOf("/ads/") !== -1 ||

            lower.indexOf("/embed/sheila") !== -1 ||

            lower.indexOf("challenge-platform") !== -1;

    }



    function activateLazyIframeInDom(targetIframeUrl) {

        if (!isIframeActivationAllowed(targetIframeUrl)) return false;

        try {

            const iframes = document.querySelectorAll("iframe");

            for (let i = 0; i < iframes.length; i++) {

                const ifr = iframes[i];

                const curSrc = (ifr.src || ifr.getAttribute("src") || "").trim();

                if (!curSrc || curSrc === "about:blank") {

                    ifr.src = targetIframeUrl;

                    return true;

                }

            }

        } catch (e) {}

        return false;

    }



    function notifyIframe(url, sourceTag) {

        const clean = resolveRelativeUrl(url);

        if (clean.indexOf("http://") !== 0 && clean.indexOf("https://") !== 0) return;

        if (clean.indexOf("about:blank") !== -1) return;

        if (clean === location.href) return;

        const lower = clean.toLowerCase();

        if (isAdOrNonPlayerIframeUrl(lower)) return;

        if (seenUrls.has("ifr:" + clean)) return;

        seenUrls.add("ifr:" + clean);



        sendToBackground({

            type: "cs_iframe_detected",

            url: clean,

            source: sourceTag || "dom_iframe",

            pageUrl: location.href,

            cookie: getSafeCookie()

        });

    }



    // Generic ROT13 + Base64 helper (decodes any obfuscated http URL token in scripts)

    function rot13(str) {

        return str.replace(/[a-zA-Z]/g, function(c) {

            const base = c <= "Z" ? 65 : 97;

            return String.fromCharCode(((c.charCodeAt(0) - base + 13) % 26) + base);

        });

    }



    function tryDecodeTokenToUrl(token) {

        if (!token || token.length < 16 || token.length > 512) return "";

        const attempts = [token, rot13(token)];

        for (let i = 0; i < attempts.length; i++) {

            try {

                const decoded = atob(attempts[i]);

                if (decoded && (decoded.indexOf("http://") === 0 || decoded.indexOf("https://") === 0 || decoded.indexOf("//") === 0)) {

                    return decoded.indexOf("//") === 0 ? ("https:" + decoded) : decoded;

                }

            } catch (e) {}

        }

        return "";

    }



    // Generic reversed-Base64 + byte-shift JSON config decoder (instantly extracts stream + subtitles in <20ms)

    function tryDecodeShiftedBase64Json(encodedStr) {

        if (!encodedStr || encodedStr.length < 32 || encodedStr.length > 8192) return false;

        try {

            const reversed = encodedStr.split("").reverse().join("");

            const rawBin = atob(reversed);

            const key = "K9L";

            let innerB64 = "";

            for (let i = 0; i < rawBin.length; i++) {

                const kChar = key.charCodeAt(i % 3);

                const diff = (kChar % 5) + 1;

                innerB64 += String.fromCharCode((rawBin.charCodeAt(i) & 0xFF) - diff);

            }

            const jsonStr = atob(innerB64);

            if (!jsonStr || jsonStr.indexOf("{") !== 0) return false;

            const obj = JSON.parse(jsonStr);

            const streamUrl = (obj.tm && typeof obj.tm === "string") ? obj.tm :

                ((obj.cm && typeof obj.cm === "string") ? obj.cm : "");

            if (streamUrl && streamUrl.indexOf("http") === 0) {

                if (Array.isArray(obj.ct)) {

                    for (let s = 0; s < obj.ct.length; s++) {

                        const sub = obj.ct[s];

                        if (sub && sub.file && sub.file.indexOf("http") === 0) {

                            notifySubtitle(sub.file, sub.language || sub.srclang || "", sub.label || "");

                        }

                    }

                }

                notifyMedia(streamUrl, "HLS", "instant_sandbox_config");

                disablePassiveSubframeAutoplay();

                return true;

            }

        } catch (e) {}

        return false;

    }



    function unescapePackedJsLiteral(raw) {
        if (!raw || raw.indexOf("\\") === -1) return raw || "";
        let out = "";
        for (let i = 0; i < raw.length; i++) {
            const ch = raw.charAt(i);
            if (ch === "\\" && i + 1 < raw.length) {
                const next = raw.charAt(i + 1);
                if (next === "'") { out += "'"; i++; continue; }
                if (next === '"') { out += '"'; i++; continue; }
                if (next === "\\") { out += "\\"; i++; continue; }
                if (next === "n") { out += "\n"; i++; continue; }
                if (next === "r") { out += "\r"; i++; continue; }
                if (next === "t") { out += "\t"; i++; continue; }
                if (next === "/") { out += "/"; i++; continue; }
                out += ch + next;
                i++;
            } else {
                out += ch;
            }
        }
        return out;
    }

    function unpackSingleLayerAll(code) {
        const out = [];
        if (!code || code.indexOf("function(p,a,c,k,e,") === -1) return out;
        try {
            const packerRegex = /eval\s*\(\s*function\s*\(\s*p\s*,\s*a\s*,\s*c\s*,\s*k\s*,\s*e\s*,\s*[rd]\s*\)\s*\{[\s\S]*?return\s+p\s*;?\s*\}\s*\(\s*(?:'((?:[^'\\]|\\.)*)'|"((?:[^"\\]|\\.)*)")\s*,\s*(\d+)\s*,\s*(\d+)\s*,\s*(?:'((?:[^'\\]|\\.)*)'|"((?:[^"\\]|\\.)*)")\s*\.split\s*\(\s*['"]\|['"]\s*\)/g;
            let match;
            while ((match = packerRegex.exec(code)) !== null) {
                const rawP = match[1] !== undefined ? match[1] : match[2];
                const a = parseInt(match[3], 10);
                let c = parseInt(match[4], 10);
                const rawK = match[5] !== undefined ? match[5] : match[6];
                if (!rawP || !a || a < 2 || a > 62 || !c || !rawK) continue;

                const p = unescapePackedJsLiteral(rawP);
                const k = unescapePackedJsLiteral(rawK).split("|");
                if (!k.length) continue;

                const baseEncode = function(num) {
                    const rem = num % a;
                    const prefix = num < a ? "" : baseEncode(Math.floor(num / a));
                    return prefix + (rem > 35 ? String.fromCharCode(rem + 29) : rem.toString(36));
                };

                const dict = {};
                while (c--) {
                    dict[baseEncode(c)] = k[c] || baseEncode(c);
                }

                const unpacked = p.replace(/\b\w+\b/g, function(w) {
                    return dict[w] !== undefined ? dict[w] : w;
                });
                if (unpacked) out.push(unpacked);
            }
        } catch (e) {}
        return out;
    }

    // Pure sandbox unpacker for Dean Edwards p,a,c,k,e,d scripts (zero eval, base 2..62 & all blocks)
    function unpackAllPackedJs(code) {
        const seen = new Set();
        const result = [];
        try {
            let frontier = unpackSingleLayerAll(code);
            for (let i = 0; i < frontier.length; i++) {
                if (!seen.has(frontier[i])) {
                    seen.add(frontier[i]);
                    result.push(frontier[i]);
                }
            }
            if (frontier.length > 0) {
                for (let i = 0; i < frontier.length; i++) {
                    const nested = unpackSingleLayerAll(frontier[i]);
                    for (let j = 0; j < nested.length; j++) {
                        if (!seen.has(nested[j])) {
                            seen.add(nested[j]);
                            result.push(nested[j]);
                        }
                    }
                }
            }
        } catch (e) {}
        return result;
    }

    function unpackPackedJs(code) {
        const all = unpackAllPackedJs(code);
        return all.length ? all.join("\n") : "";
    }

    function safeAtob(input) {
        if (!input || typeof input !== "string") return "";
        try {
            let s = input.replace(/\s+/g, "").replace(/-/g, "+").replace(/_/g, "/");
            if (!s || s.length % 4 === 1) return "";
            while (s.length % 4 !== 0) s += "=";
            return atob(s);
        } catch (e) {
            return "";
        }
    }

    function normalizeAndValidateCloseLoadCandidate(raw) {
        if (!raw || typeof raw !== "string") return "";
        let trimmed = raw.replace(/\\\//g, "/").trim().replace(/^["']+|["']+$/g, "");
        if (!trimmed) return "";

        if (trimmed.charAt(0) === "{") {
            try {
                const obj = JSON.parse(trimmed);
                const keys = ["file", "src", "stream", "playlist", "tm", "cm"];
                for (let i = 0; i < keys.length; i++) {
                    const val = obj && obj[keys[i]];
                    if (typeof val === "string") {
                        const valid = normalizeAndValidateCloseLoadCandidate(val);
                        if (valid) return valid;
                    }
                }
                if (obj && Array.isArray(obj.sources)) {
                    for (let i = 0; i < obj.sources.length; i++) {
                        const sItem = obj.sources[i];
                        const u = typeof sItem === "string" ? sItem : (sItem && (sItem.file || sItem.src || sItem.url));
                        if (typeof u === "string") {
                            const valid = normalizeAndValidateCloseLoadCandidate(u);
                            if (valid) return valid;
                        }
                    }
                }
            } catch (e) {}
            return "";
        }

        if (trimmed.indexOf("//") === 0) {
            trimmed = "https:" + trimmed;
        }
        const lower = trimmed.toLowerCase();
        if (lower.indexOf("http://") !== 0 && lower.indexOf("https://") !== 0) return "";
        if (/[\s\u0000-\u0020]/.test(trimmed)) return "";
        if (isAdOrStaticMedia(trimmed)) return "";

        const cleanPath = lower.split("?")[0].split("#")[0];
        if (cleanPath.endsWith(".png") || cleanPath.endsWith(".jpg") || cleanPath.endsWith(".jpeg") ||
            cleanPath.endsWith(".webp") || cleanPath.endsWith(".gif") || cleanPath.endsWith(".svg") ||
            cleanPath.endsWith(".css") || cleanPath.endsWith(".js") || cleanPath.endsWith(".vtt") ||
            cleanPath.endsWith(".srt") || cleanPath.endsWith(".ico") || cleanPath.endsWith(".woff") ||
            cleanPath.endsWith(".woff2") || cleanPath.endsWith(".html") || cleanPath.endsWith(".htm")) {
            return "";
        }
        if (lower.indexOf("/video/embed/") !== -1 || lower.indexOf("/ad/") !== -1 ||
            lower.indexOf("doubleclick") !== -1 || lower.indexOf("googlesyndication") !== -1 ||
            lower.indexOf("preview.") !== -1 || lower.indexOf("preroll") !== -1 ||
            lower.indexOf("trailer") !== -1 || lower.indexOf("sample") !== -1) {
            return "";
        }

        const hasIndicator = lower.indexOf(".m3u8") !== -1 || lower.indexOf(".mpd") !== -1 ||
            lower.indexOf(".mp4") !== -1 || lower.indexOf("master.txt") !== -1 ||
            lower.indexOf("playlist.txt") !== -1 || lower.indexOf("/hls/") !== -1 ||
            lower.indexOf("/manifest") !== -1 || lower.indexOf("/stream/") !== -1 ||
            lower.indexOf("/master") !== -1 || lower.indexOf("/playlist") !== -1 ||
            lower.indexOf("/video/") !== -1 || lower.indexOf("/play/") !== -1;

        return hasIndicator ? trimmed : "";
    }

    function unescapeHexEscapes(str) {
        if (!str || typeof str !== "string" || str.indexOf("\\x") === -1) return str || "";
        try {
            return str.replace(/\\x([0-9a-fA-F]{2})/g, function(match, grp) {
                return String.fromCharCode(parseInt(grp, 16));
            });
        } catch (e) {
            return str;
        }
    }

    function shiftCloseLoadChars(input, shiftMod, shiftOffset, subtract) {
        let out = "";
        const modVal = shiftMod || 3997569;
        const offVal = shiftOffset || 5;
        const sub = (subtract !== false);
        for (let i = 0; i < input.length; i++) {
            const delta = modVal % (i + offVal);
            const code = sub ? (input.charCodeAt(i) - delta) : (input.charCodeAt(i) + delta);
            out += String.fromCharCode(code & 0xFF);
        }
        return out;
    }

    function tryDecodeCloseLoadToken(token) {
        if (!token || typeof token !== "string") return "";
        const clean = token.trim().replace(/^["']+|["']+$/g, "");
        if (clean.length < 12) return "";

        const b1 = safeAtob(clean);
        if (b1) {
            let v = normalizeAndValidateCloseLoadCandidate(b1);
            if (v) return v;

            const doubleB64 = safeAtob(b1);
            if (doubleB64) {
                v = normalizeAndValidateCloseLoadCandidate(doubleB64);
                if (v) return v;
            }

            const rotB1 = rot13(b1);
            v = normalizeAndValidateCloseLoadCandidate(rotB1);
            if (v) return v;
            const decRotB1 = safeAtob(rotB1);
            if (decRotB1) {
                v = normalizeAndValidateCloseLoadCandidate(decRotB1);
                if (v) return v;
            }
            const decRotRevB1 = safeAtob(rotB1.split("").reverse().join(""));
            if (decRotRevB1) {
                v = normalizeAndValidateCloseLoadCandidate(decRotRevB1);
                if (v) return v;
            }

            const b1Rev = b1.split("").reverse().join("");
            v = normalizeAndValidateCloseLoadCandidate(b1Rev);
            if (v) return v;

            const doubleRev = safeAtob(b1Rev);
            if (doubleRev) {
                v = normalizeAndValidateCloseLoadCandidate(doubleRev);
                if (v) return v;
            }

            const subFlags = [true, false];
            for (let sf = 0; sf < subFlags.length; sf++) {
                const sub = subFlags[sf];
                const shiftedAfterRev = shiftCloseLoadChars(b1Rev, 3997569, 5, sub);
                v = normalizeAndValidateCloseLoadCandidate(shiftedAfterRev);
                if (v) return v;
                const decodedShifted = safeAtob(shiftedAfterRev);
                if (decodedShifted) {
                    v = normalizeAndValidateCloseLoadCandidate(decodedShifted);
                    if (v) return v;
                }

                const shiftedBeforeRev = shiftCloseLoadChars(b1, 3997569, 5, sub).split("").reverse().join("");
                v = normalizeAndValidateCloseLoadCandidate(shiftedBeforeRev);
                if (v) return v;
                const decodedShiftedRev = safeAtob(shiftedBeforeRev);
                if (decodedShiftedRev) {
                    v = normalizeAndValidateCloseLoadCandidate(decodedShiftedRev);
                    if (v) return v;
                }
            }

            const revRot = rot13(b1Rev);
            v = normalizeAndValidateCloseLoadCandidate(revRot);
            if (v) return v;
            const decodedRevRot = safeAtob(revRot);
            if (decodedRevRot) {
                v = normalizeAndValidateCloseLoadCandidate(decodedRevRot);
                if (v) return v;
            }
        }

        const revClean = clean.split("").reverse().join("");
        const revDirect = safeAtob(revClean);
        if (revDirect) {
            const v = normalizeAndValidateCloseLoadCandidate(revDirect);
            if (v) return v;
        }
        const revRotDirect = safeAtob(rot13(revClean));
        if (revRotDirect) {
            const v = normalizeAndValidateCloseLoadCandidate(revRotDirect);
            if (v) return v;
        }
        const rotRevDirect = safeAtob(rot13(clean).split("").reverse().join(""));
        if (rotRevDirect) {
            const v = normalizeAndValidateCloseLoadCandidate(rotRevDirect);
            if (v) return v;
        }

        const rotDirect = safeAtob(rot13(clean));
        if (rotDirect) {
            let v = normalizeAndValidateCloseLoadCandidate(rotDirect);
            if (v) return v;
            const rotDecRev = safeAtob(rotDirect.split("").reverse().join(""));
            if (rotDecRev) {
                v = normalizeAndValidateCloseLoadCandidate(rotDecRev);
                if (v) return v;
            }
        }

        return "";
    }

    function scanCloseLoadEncodedTokens(code, isUnpacked) {
        if (!code || code.length < 20) return false;
        let foundAny = false;
        try {
            const normalizedCode = unescapeHexEscapes(code);
            const patterns = [
                /(?:dc_\w+|getSC|getFile|decode\w*|atob)\s*\(\s*['"]([A-Za-z0-9+/=_-]{20,})['"]\s*\)/gi,
                /window\s*\[\s*['"][^'"]+['"]\s*\]\s*=\s*['"]([A-Za-z0-9+/=_-]{24,})['"]/gi
            ];
            if (isUnpacked) {
                patterns.push(/['"]([A-Za-z0-9+/=_-]{32,})['"]/g);
            }
            for (let p = 0; p < patterns.length; p++) {
                let m;
                while ((m = patterns[p].exec(normalizedCode)) !== null) {
                    const streamUrl = tryDecodeCloseLoadToken(m[1]);
                    if (streamUrl) {
                        const lower = streamUrl.toLowerCase();
                        const fmt = lower.indexOf(".mpd") !== -1 ? "DASH" :
                            (lower.indexOf(".mp4") !== -1 ? "PROGRESSIVE" : "HLS");
                        notifyMedia(streamUrl, fmt, "instant_sandbox_config");
                        disablePassiveSubframeAutoplay();
                        foundAny = true;
                    }
                }
            }
        } catch (e) {}
        return foundAny;
    }



    function scanTextForUrls(txt, sourcePrefix) {

        if (!txt || txt.length < 12) return;

        const normalized = decodeUnicodeEscapes(txt).replace(/\\\//g, "/");



        // 0. Structured player configs first (Pilavyer window.__PLAYER__) so full token URLs & subtitle labels are registered first

        const playerObjRegex = /(?:window\.__PLAYER__|__PLAYER__)\s*=\s*(\{[\s\S]+?\});/gi;

        let pm;

        while ((pm = playerObjRegex.exec(txt)) !== null) {

            try {

                const playerJson = JSON.parse(pm[1]);

                if (playerJson) {

                    if (playerJson.stream) {

                        notifyMedia(decodeUnicodeEscapes(playerJson.stream).replace(/\\\//g, "/"), "HLS", sourcePrefix + "_pilavyer_stream");

                    }

                    if (Array.isArray(playerJson.subs)) {

                        for (let s = 0; s < playerJson.subs.length; s++) {

                            const sub = playerJson.subs[s];

                            const rawSubUrl = decodeUnicodeEscapes(sub.src || sub.file || sub.url || "").replace(/\\\//g, "/");

                            const sUrl = resolveRelativeUrl(rawSubUrl);

                            if (sUrl && sUrl.indexOf("http") === 0) {

                                const sLang = sub.lang || sub.language || sub.srclang || "";

                                const sLabel = decodeUnicodeEscapes(sub.label || sub.title || sub.name || "");

                                notifySubtitle(sUrl, sLang, sLabel);

                            }

                        }

                    }

                }

            } catch (e) {}

        }



        // 1. Direct player config stream properties (e.g. jwplayer file: "https://...", sources: [{file: ...}], src: ...)

        const configStreamRegex = /(?:["']?(?:file|video_url|stream_url|hls|mp4)["']?\s*:\s*["'])(https?:\/\/[^"'\s<>\\]+)["']/gi;

        let cm;

        while ((cm = configStreamRegex.exec(normalized)) !== null) {

            const candidate = cm[1];

            const lower = candidate.toLowerCase();

            const cleanPath = lower.split("?")[0].split("#")[0];

            if (!cleanPath.endsWith(".vtt") && !cleanPath.endsWith(".srt") && !cleanPath.endsWith(".jpg") &&

                !cleanPath.endsWith(".png") && !cleanPath.endsWith(".webp") && !cleanPath.endsWith(".svg") &&

                !cleanPath.endsWith(".js") && !cleanPath.endsWith(".css") && !cleanPath.endsWith(".json") &&

                lower.indexOf("preview") === -1 && !isAdOrStaticMedia(candidate)) {

                const fmt = lower.indexOf(".mpd") !== -1 ? "DASH" : (lower.indexOf(".mp4") !== -1 ? "PROGRESSIVE" : "HLS");

                notifyMedia(candidate, fmt, sourcePrefix + "_config");

            }

        }



        // 2. Direct m3u8 / mpd / master.txt / stream.php / mp4 / akamai links

        const streamRegex = /(?:https?:\/\/|\/api\/)[^\s"'<>\\]+?(?:master\.txt[^\s"'<>\\]*|playlist\.txt[^\s"'<>\\]*|\.m3u8[^\s"'<>\\]*|\.mpd[^\s"'<>\\]*|stream\.php\?[^\s"'<>\\]+|m\.php\?v=[^\s"'<>\\]+|dt-switch\.akamaized\.net[^\s"'<>\\]*|dt-vod-beinsports[^\s"'<>\\]*|\.mp4(?![/a-z0-9_-])[^\s"'<>\\]*)/gi;

        let m;

        while ((m = streamRegex.exec(normalized)) !== null) {

            const candidate = m[0];

            const lower = candidate.toLowerCase();

            const cleanPath = lower.split("?")[0].split("#")[0];

            if (!cleanPath.endsWith(".js") && !cleanPath.endsWith(".css") &&

                lower.indexOf("stream_v") === -1 && lower.indexOf("stream_a") === -1 &&

                lower.indexOf("preview") === -1 && lower.indexOf("sublist_aud") === -1) {

                const isHls = lower.indexOf(".m3u8") !== -1 || lower.indexOf("master.txt") !== -1 || lower.indexOf("playlist.txt") !== -1 || lower.indexOf("/hls/") !== -1 || lower.indexOf("stream.php") !== -1 || lower.indexOf("m.php?v=") !== -1;

                const fmt = isHls ? "HLS" : (lower.indexOf(".mpd") !== -1 ? "DASH" : "PROGRESSIVE");

                notifyMedia(candidate, fmt, sourcePrefix + "_stream");

            }

        }



        // 3. Subtitle extraction (subs: [...], PlayerJS, JSON tracks, HTML5 tracks)

        // A1. Generic "subs": [ { ... } ] array in JSON blocks

        const subsArrayRegex = /["']subs["']\s*:\s*(\[\s*\{[\s\S]+?\}\s*\])/gi;

        let sam;

        while ((sam = subsArrayRegex.exec(normalized)) !== null) {

            try {

                const arr = JSON.parse(sam[1]);

                if (Array.isArray(arr)) {

                    for (let s = 0; s < arr.length; s++) {

                        const sub = arr[s];

                        const sUrl = resolveRelativeUrl(sub.src || sub.file || sub.url || "");

                        if (sUrl && sUrl.indexOf("http") === 0) {

                            const sLang = sub.lang || sub.language || sub.srclang || "";

                            const sLabel = decodeUnicodeEscapes(sub.label || sub.title || sub.name || "");

                            notifySubtitle(sUrl, sLang, sLabel);

                        }

                    }

                }

            } catch (e) {

                const subItemRegex = /\{[^{}]*["']label["']\s*:\s*["']([^"']+)["'][^{}]*["'](?:src|file|url)["']\s*:\s*["']([^"']+)["'][^{}]*\}/gi;

                let sim;

                while ((sim = subItemRegex.exec(sam[1])) !== null) {

                    const sLabel = decodeUnicodeEscapes(sim[1]);

                    const sUrl = resolveRelativeUrl(sim[2]);

                    if (sUrl.indexOf("http") === 0) {

                        notifySubtitle(sUrl, "", sLabel);

                    }

                }

            }

        }



        // A2. PlayerJS subtitle config: subtitle: "[Türkçe]url,[English]url"

        const pjsSubRegex = /["']?subtitle["']?\s*:\s*["'](\[[^"']+\][^"']+)["']/gi;

        let pjsMatch;

        while ((pjsMatch = pjsSubRegex.exec(normalized)) !== null) {

            const list = pjsMatch[1].split(",");

            for (let li = 0; li < list.length; li++) {

                const item = list[li].trim();

                const m = item.match(/^\s*\[([^\]]+)\]\s*(.+)$/);

                if (m) {

                    const cleanPjsUrl = resolveRelativeUrl(m[2].trim());

                    if (cleanPjsUrl.indexOf("http") === 0) {

                        notifySubtitle(cleanPjsUrl, "", decodeUnicodeEscapes(m[1].trim()));

                    }

                }

            }

        }



        // B. JSON track objects (e.g. DPlayer, HTML5 tracks, openPlayer argument): { "file": "...", "label": "..." }

        const jsonTrackObjRegex = /\{[^{}]*["'](?:file|src|url)["']\s*:\s*["']([^"']+(?:\.(?:vtt|srt|ass)|sub\.php|subtitle)[^"']*)["'][^{}]*\}/gi;

        let jom;

        while ((jom = jsonTrackObjRegex.exec(normalized)) !== null) {

            try {

                const trk = JSON.parse(jom[0]);

                const tFile = resolveRelativeUrl(trk.file || trk.src || trk.url || "");

                const tKind = (trk.kind || "").toLowerCase();

                if (tFile.indexOf("http") === 0 && tKind !== "thumbnails" && tKind !== "chapters") {

                    const tLang = trk.lang || trk.language || trk.srclang || "";

                    const tLabel = decodeUnicodeEscapes(trk.label || trk.title || trk.name || "");

                    notifySubtitle(tFile, tLang, tLabel);

                }

            } catch (e) {

                const fileMatch = jom[0].match(/["'](?:file|src|url)["']\s*:\s*["']([^"']+)["']/i);

                const labelMatch = jom[0].match(/["'](?:label|title|name)["']\s*:\s*["']([^"']+)["']/i);

                const langMatch = jom[0].match(/["'](?:lang|language|srclang)["']\s*:\s*["']([^"']+)["']/i);

                if (fileMatch) {

                    const tFile = resolveRelativeUrl(fileMatch[1]);

                    if (tFile.indexOf("http") === 0) {

                        notifySubtitle(tFile, langMatch ? langMatch[1] : "", labelMatch ? decodeUnicodeEscapes(labelMatch[1]) : "");

                    }

                }

            }

        }



        // C. JSON track pairs: "file": "....vtt", "label": "English"

        const trackPairRegex1 = /["'](?:file|src)["']\s*:\s*["']([^"']+\.(?:vtt|srt|ass)[^"']*)["'][\s\S]{0,160}?["']label["']\s*:\s*["']([^"']+)["']/gi;

        let tpm;

        while ((tpm = trackPairRegex1.exec(normalized)) !== null) {

            const cleanSubUrl = resolveRelativeUrl(tpm[1].trim());

            if (cleanSubUrl.indexOf("http") === 0) {

                const matchBlock = tpm[0];

                const langMatch = matchBlock.match(/["'](?:lang|language|srclang)["']\s*:\s*["']([a-zA-Z]{2,3})["']/i);

                const foundLang = langMatch ? langMatch[1] : "";

                notifySubtitle(cleanSubUrl, foundLang, decodeUnicodeEscapes(tpm[2].trim()));

            }

        }

        const trackPairRegex2 = /["']label["']\s*:\s*["']([^"']+)["'][\s\S]{0,160}?["'](?:file|src)["']\s*:\s*["']([^"']+\.(?:vtt|srt|ass)[^"']*)["']/gi;

        while ((tpm = trackPairRegex2.exec(normalized)) !== null) {

            const cleanSubUrl = resolveRelativeUrl(tpm[2].trim());

            if (cleanSubUrl.indexOf("http") === 0) {

                const matchBlock = tpm[0];

                const langMatch = matchBlock.match(/["'](?:lang|language|srclang)["']\s*:\s*["']([a-zA-Z]{2,3})["']/i);

                const foundLang = langMatch ? langMatch[1] : "";

                notifySubtitle(cleanSubUrl, foundLang, decodeUnicodeEscapes(tpm[1].trim()));

            }

        }



        // D. DPlayer subtitle object option: subtitle: { url: "...", type: "webvtt" }

        const dpSubRegex = /["']?subtitle["']?\s*:\s*\{[^}]*["']url["']\s*:\s*["']([^"']+\.(?:vtt|srt|ass)[^"']*)["'][^}]*\}/gi;

        let dpm;

        while ((dpm = dpSubRegex.exec(normalized)) !== null) {

            const cleanSubUrl = resolveRelativeUrl(dpm[1].trim());

            if (cleanSubUrl.indexOf("http") === 0) {

                notifySubtitle(cleanSubUrl, "", "");

            }

        }



        // E. Standalone Subtitle links (.vtt, .srt, /api/sub.php)

        const subRegex = /(?:https?:\/\/|\/api\/)[^\s"'<>\\]+?(?:\.vtt|\.srt|sub\.php\?[^\s"'<>\\]+)/gi;

        let sm;

        while ((sm = subRegex.exec(normalized)) !== null) {

            notifySubtitle(sm[0], "", "");

        }



        // 4. Embedded player iframe URLs in scripts (excluding /embed/sheila which is a direct stream endpoint)

        const iframeRegex = /https?:\/\/[^\s"'<>\\]+?(?:\/embed\/(?!sheila)|\/player\/|\/vod\/|\/vx\/|iframe\.php\?|s\.php\?|king\.php\?)[^\s"'<>\\]*/gi;

        let im;

        while ((im = iframeRegex.exec(normalized)) !== null) {

            const ic = im[0];

            if (!ic.toLowerCase().endsWith(".js") && !ic.toLowerCase().endsWith(".css") && ic.toLowerCase().indexOf("/embed/sheila") === -1) {

                notifyIframe(ic, sourcePrefix + "_iframe");

            }

        }

    }



    function inspectPassiveScripts() {

        try {

            const scripts = document.querySelectorAll("script:not([src])");

            if (scripts.length === scriptsScannedCount) return;

            scriptsScannedCount = scripts.length;



            for (let i = 0; i < scripts.length; i++) {

                const scEl = scripts[i];

                if ((scEl.type || "").toLowerCase() === "application/ld+json") continue;

                if (scannedScriptNodes && scannedScriptNodes.has(scEl)) continue;

                if (scannedScriptNodes) scannedScriptNodes.add(scEl);

                const code = scEl.textContent || "";

                if (!code || code.length < 16) continue;



                scanTextForUrls(code, "passive_script");
                scanCloseLoadEncodedTokens(code, false);

                // Unpack all p,a,c,k,e,d blocks (base 2..62 & nested) if present
                if (code.indexOf("function(p,a,c,k,e,") !== -1 || code.indexOf("('|')") !== -1 || code.indexOf('("|")') !== -1) {
                    const unpackedBlocks = unpackAllPackedJs(code);
                    for (let ub = 0; ub < unpackedBlocks.length; ub++) {
                        const unpacked = unescapeHexEscapes(unpackedBlocks[ub]);
                        scanTextForUrls(unpacked, "unpacked_script");
                        scanCloseLoadEncodedTokens(unpacked, true);

                        const unpackedB64Regex = /['"]([A-Za-z0-9+/=]{64,4096})['"]/g;
                        let ubm;
                        while ((ubm = unpackedB64Regex.exec(unpacked)) !== null) {
                            tryDecodeShiftedBase64Json(ubm[1]);
                        }
                    }
                }

                // Check for shifted-Base64 JSON player config (e.g. rapidvid/embed players)
                const longB64Regex = /['"]([A-Za-z0-9+/=]{64,4096})['"]/g;
                let bm;
                while ((bm = longB64Regex.exec(code)) !== null) {
                    tryDecodeShiftedBase64Json(bm[1]);
                }



                // Generic Base64 / ROT13+Base64 encoded URL tokens inside JSON arrays/strings

                if (code.indexOf('"t"') !== -1 || code.indexOf("atob") !== -1 || code.indexOf("scx") !== -1) {

                    const tokenRegex = /"([A-Za-z0-9+/=]{20,240})"/g;

                    let tm;

                    while ((tm = tokenRegex.exec(code)) !== null) {

                        const decodedUrl = tryDecodeTokenToUrl(tm[1]);

                        if (decodedUrl) {

                            const lowerDec = decodedUrl.toLowerCase();

                            if (lowerDec.indexOf(".m3u8") !== -1 || lowerDec.indexOf(".mp4") !== -1) {

                                notifyMedia(decodedUrl, "HLS", "decoded_script_token");

                            } else {

                                activateLazyIframeInDom(decodedUrl);

                                notifyIframe(decodedUrl, "passive_script_token");

                            }

                        }

                    }

                }

            }



            // Scan Schema.org VideoObject and Next.js __NEXT_DATA__

            try {

                const ldScripts = document.querySelectorAll('script[type="application/ld+json"]');

                for (let l = 0; l < ldScripts.length; l++) {

                    const ldEl = ldScripts[l];

                    if (scannedScriptNodes && scannedScriptNodes.has(ldEl)) continue;

                    if (scannedScriptNodes) scannedScriptNodes.add(ldEl);

                    const ldText = ldEl.textContent || "";

                    if (ldText.indexOf("VideoObject") !== -1 || ldText.indexOf("contentUrl") !== -1) {

                        try {

                            const ldObj = JSON.parse(ldText);

                            const items = Array.isArray(ldObj) ? ldObj : [ldObj];

                            for (let it = 0; it < items.length; it++) {

                                const o = items[it];

                                if (o && (o["@type"] === "VideoObject" || o.contentUrl || o.embedUrl)) {

                                    const contentUrl = o.contentUrl;
                                    const embedUrl = o.embedUrl;

                                    if (contentUrl && typeof contentUrl === "string") {
                                        const cClean = resolveRelativeUrl(contentUrl.trim());
                                        const cPath = cClean.replace(/^https?:\/\/[^\/?#]+/, "").split("?")[0].split("#")[0];
                                        // contentUrl ancak geçerli bir medya uzantısı veya yayın belirteci içeriyorsa video akışıdır
                                        if (cPath && cPath !== "/" && cPath.length > 3) {
                                            const vLower = cClean.toLowerCase();
                                            const isHlsUrl = vLower.indexOf(".m3u8") !== -1 || vLower.indexOf("master.txt") !== -1 ||
                                                vLower.indexOf("playlist.txt") !== -1 || vLower.indexOf("/hls/") !== -1 ||
                                                vLower.indexOf("stream.php") !== -1;
                                            const hasMediaExt = isHlsUrl || vLower.indexOf(".mpd") !== -1 ||
                                                vLower.indexOf(".mp4") !== -1 || vLower.indexOf(".m4v") !== -1 ||
                                                vLower.indexOf(".webm") !== -1 || vLower.indexOf(".ts") !== -1 ||
                                                vLower.indexOf(".mkv") !== -1;
                                            if (hasMediaExt) {
                                                const vFmt = isHlsUrl ? "HLS" : (vLower.indexOf(".mpd") !== -1 ? "DASH" : "PROGRESSIVE");
                                                notifyMedia(cClean, vFmt, "schema_video_object");
                                            }
                                        }
                                    }

                                    if (embedUrl && typeof embedUrl === "string") {
                                        const eClean = resolveRelativeUrl(embedUrl.trim());
                                        if (eClean.indexOf("http://") === 0 || eClean.indexOf("https://") === 0) {
                                            activateLazyIframeInDom(eClean);
                                            notifyIframe(eClean, "schema_video_object");
                                        }
                                    }

                                }

                            }

                        } catch (e) {}

                    }

                }

            } catch (e) {}



            try {

                const nextScript = document.getElementById("__NEXT_DATA__");

                if (nextScript && (!scannedScriptNodes || !scannedScriptNodes.has(nextScript))) {

                    if (scannedScriptNodes) scannedScriptNodes.add(nextScript);

                    const nextText = nextScript.textContent || "";

                    if (nextText.length > 32) {

                        scanTextForUrls(nextText, "next_data");

                    }

                }

            } catch (e) {}

        } catch (e) {}

    }



    function inspectMediaDom() {

        try {

            inspectPassiveScripts();



            // 1. Check <video> and <audio> elements

            const videos = document.querySelectorAll("video, audio");

            for (let i = 0; i < videos.length; i++) {

                const v = videos[i];

                const src = v.currentSrc || v.src || v.getAttribute("src") || "";

                const dur = (typeof v.duration === "number" && isFinite(v.duration) && v.duration > 0)

                    ? Math.round(v.duration)

                    : 0;

                const res = (v.videoWidth > 0 && v.videoHeight > 0)

                    ? (v.videoHeight + "p")

                    : "";

                if (src && src.indexOf("http") === 0) {

                    notifyMedia(src, "", "video_element", dur, res);

                }

            }



            // 2. Check <source> elements

            const sources = document.querySelectorAll("source");

            for (let s = 0; s < sources.length; s++) {

                const srcUrl = sources[s].src || sources[s].getAttribute("src") || "";

                if (srcUrl && srcUrl.indexOf("http") === 0) {

                    notifyMedia(srcUrl, "", "source_element");

                }

            }



            // 3. Check <track> subtitle elements

            const tracks = document.querySelectorAll("track");

            for (let t = 0; t < tracks.length; t++) {

                const trk = tracks[t];

                const tSrc = trk.src || trk.getAttribute("src") || "";

                if (tSrc && tSrc.indexOf("http") === 0) {

                    notifySubtitle(

                        tSrc,

                        trk.srclang || trk.getAttribute("srclang") || "",

                        trk.label || trk.getAttribute("label") || ""

                    );

                }

            }



            // 4. Check <iframe> elements (notify lazy iframes immediately; only load visible non-duplicate iframes)

            const iframes = document.querySelectorAll("iframe");
            const loadedIframeSrcs = new Set();
            for (let f = 0; f < iframes.length; f++) {
                const existingSrc = (iframes[f].src || iframes[f].getAttribute("src") || "").trim();
                if (existingSrc && existingSrc !== "about:blank" && existingSrc !== "#" && existingSrc !== location.href) {
                    loadedIframeSrcs.add(existingSrc);
                }
            }

            for (let f = 0; f < iframes.length; f++) {

                const ifr = iframes[f];

                const lazySrc = (ifr.getAttribute("data-src") ||

                    ifr.getAttribute("data-lazy-src") ||

                    ifr.getAttribute("data-litespeed-src") ||

                    ifr.getAttribute("data-original") ||

                    ifr.getAttribute("data-url") || "").trim();

                const rawAttrSrc = (ifr.getAttribute("src") || "").trim();

                const curSrc = (ifr.src || rawAttrSrc).trim();

                if (lazySrc && (!rawAttrSrc || rawAttrSrc === "about:blank" || rawAttrSrc === "#" || !curSrc || curSrc === "about:blank" || curSrc === location.href)) {

                    const fullLazy = resolveRelativeUrl(lazySrc);

                    if (fullLazy.indexOf("http") === 0 && !isAdOrNonPlayerIframeUrl(fullLazy.toLowerCase())) {

                        notifyIframe(fullLazy, "dom_lazy_iframe");

                        const shouldActivateLazy = isIframeActivationAllowed(fullLazy);
                        if (shouldActivateLazy && !loadedIframeSrcs.has(fullLazy)) {
                            loadedIframeSrcs.add(fullLazy);
                            try {
                                ifr.src = fullLazy;
                            } catch (e) {}
                        }

                    }

                } else if (curSrc && curSrc !== "about:blank" && curSrc !== location.href) {

                    notifyIframe(curSrc, "dom_iframe");

                }

            }



            // 5. Check other containers with data-embed, data-frame, data-player or data-video-url

            const embedContainers = document.querySelectorAll("[data-embed], [data-frame], [data-player], [data-video-url]");

            for (let d = 0; d < embedContainers.length; d++) {

                const el = embedContainers[d];

                const rawUrl = (el.getAttribute("data-embed") || el.getAttribute("data-frame") || el.getAttribute("data-player") || el.getAttribute("data-video-url") || "").trim();

                if (rawUrl) {

                    const fullEmbed = resolveRelativeUrl(rawUrl);

                    if (fullEmbed.indexOf("http") === 0 && !isAdOrNonPlayerIframeUrl(fullEmbed.toLowerCase())) {

                        notifyIframe(fullEmbed, "dom_data_embed");

                    }

                }

            }

        } catch (e) {}

    }



    function isElementVisible(el, allowOffscreen) {

        if (!el) return false;

        try {

            const style = window.getComputedStyle(el);

            if (!style || style.display === "none" || style.visibility === "hidden" || parseFloat(style.opacity || "1") < 0.05) {

                return false;

            }

            const rect = el.getBoundingClientRect();

            if (rect.width < 16 || rect.height < 16) return false;

            if (allowOffscreen) return true;

            return rect.bottom > 0 && rect.right > 0 &&

                rect.top < (window.innerHeight * 1.6) && rect.left < (window.innerWidth * 1.6);

        } catch (e) {

            return false;

        }

    }



    function findActiveLoadedPlayerIframe() {

        const iframes = document.querySelectorAll("iframe");

        for (let i = 0; i < iframes.length; i++) {

            const ifr = iframes[i];

            if (!isElementVisible(ifr)) continue;

            const r = ifr.getBoundingClientRect();

            if (r.width < 180 || r.height < 110) continue;

            const src = (ifr.src || ifr.getAttribute("src") || "").trim();

            if (src.indexOf("http") === 0 && src.indexOf("about:blank") === -1 && !isAdOrNonPlayerIframeUrl(src.toLowerCase())) {

                return ifr;

            }

        }

        return null;

    }



    /**
     * Checks whether a candidate element is a safe, genuine video player control
     * and NOT a navigation link, movie poster card, trailer button, or server switcher tab.
     */
    function isSafePlayerTarget(el) {
        if (!el || !isElementVisible(el)) return false;
        try {
            const tag = (el.tagName || "").toUpperCase();
            if (tag === "BODY" || tag === "HTML") return false;

            // 1. Never click an <a> link or anything inside an <a href="..."> that navigates to another page!
            const anchor = (tag === "A") ? el : (el.closest ? el.closest("a") : null);
            if (anchor) {
                const rawHref = (anchor.getAttribute("href") || "").trim().toLowerCase();
                if (rawHref && rawHref !== "#" && !rawHref.startsWith("javascript:")) {
                    return false;
                }
            }

            // 2. Never click trailer ("Fragman") buttons, server/source tabs, or navigation menus
            const desc = (
                (el.id || "") + " " +
                (typeof el.className === "string" ? el.className : "") + " " +
                (el.getAttribute("title") || "") + " " +
                (el.getAttribute("aria-label") || "") + " " +
                (el.getAttribute("data-target") || "") + " " +
                (el.getAttribute("data-bs-target") || "") + " " +
                (el.innerText || el.textContent || "").slice(0, 80)
            ).toLowerCase();

            if (/fragman|trailer|önceki\s*bölüm|sonraki\s*bölüm|bölümler|sezonlar|yorumlar|giriş\s*yap|kayıt\s*ol|üye\s*ol/i.test(desc)) {
                return false;
            }

            // 3. Never click inside headers, navbars, sidebars, footers, comment sections, trailer modals, or movie poster cards
            if (el.closest) {
                const forbiddenAncestor = el.closest(
                    "header, nav, footer, aside, .header, .navbar, .menu, .sidebar, .widget, " +
                    ".poster, .film-poster, .movie-poster, .card-poster, .poster-box, " +
                    ".benzer, .related, .similar, .comments, #comments, " +
                    "#fragmanModal, [id*='fragman' i], [class*='fragman' i], [id*='trailer' i], [class*='trailer' i], " +
                    ".server-list, .source-list, .video-parts, .parts-list, .episodes-list, .seasons-list"
                );
                if (forbiddenAncestor) return false;

                // If on top frame, also guard against generic movie/episode grid cards that contain poster images + links
                if (isTopFrame && tag !== "VIDEO" && tag !== "IFRAME") {
                    const cardContainer = el.closest(".card, .item, .film, .movie, .episode, article");
                    if (cardContainer) {
                        const hasNavLinks = cardContainer.querySelectorAll("a[href]:not([href='#']):not([href^='javascript:'])").length >= 1;
                        const isDedicatedPlayerChild = !!el.closest(
                            "#plx, #player, .player, .video-player, #video-area, .player-container, .player-box, .video-box, .before-player, .hdmv-play-container, #mPlayerFd"
                        );
                        if (hasNavLinks && !isDedicatedPlayerChild) {
                            return false;
                        }
                    }
                }
            }

            // 4. Never click a container that wraps multiple buttons or links (e.g. action bars or server tab bars)
            if (tag !== "VIDEO" && tag !== "IFRAME" && el.querySelectorAll) {
                if (el.querySelectorAll("a[href], button").length >= 2) {
                    return false;
                }
            }

            return true;
        } catch (e) {
            return false;
        }
    }

    function isAnyMainVideoPlaying() {
        try {
            const vids = document.querySelectorAll("video");
            for (let i = 0; i < vids.length; i++) {
                const v = vids[i];
                if (!v) continue;
                const dur = v.duration || 0;
                const isAd = (dur > 0 && dur <= 45) ||
                    /cdnhipter|reklam|banner|\/ad\/|\/ads\/|preroll|midroll|postroll/i.test(v.currentSrc || v.src || "");
                if (!isAd && !v.paused && !v.ended && v.currentTime > 0.1) {
                    return true;
                }
            }
        } catch (e) {}
        return false;
    }

    function tryStartHtml5VideosInDocument() {
        if (mediaPausedByApp) return false;
        let startedAny = false;
        try {
            const vids = document.querySelectorAll("video");
            for (let i = 0; i < vids.length; i++) {
                const v = vids[i];
                if (!v || !isSafePlayerTarget(v)) continue;
                if (!v.paused && !v.ended && v.currentTime > 0.1) {
                    startedAny = true;
                    continue;
                }
                if (v.paused) {
                    startedAny = true;
                    try {
                        const playPromise = v.play();
                        if (playPromise && typeof playPromise.catch === "function") {
                            playPromise.catch(function() {
                                if (mediaPausedByApp) return;
                                try {
                                    v.muted = true;
                                    const mutedPromise = v.play();
                                    if (mutedPromise && typeof mutedPromise.then === "function") {
                                        mutedPromise.then(function() {
                                            setTimeout(function() {
                                                try {
                                                    if (mediaPausedByApp) {
                                                        v.pause();
                                                        v.muted = true;
                                                        return;
                                                    }
                                                    v.muted = false;
                                                    v.volume = 1.0;
                                                } catch (e) {}
                                            }, 350);
                                        }).catch(function() {});
                                    }
                                } catch (e) {}
                            });
                        }
                    } catch (e) {}
                }
            }
        } catch (e) {}
        return startedAny;
    }

    function dispatchSyntheticClickSequence(targetEl) {
        if (!targetEl) return;
        try {
            const rect = targetEl.getBoundingClientRect();
            const cx = rect.left + rect.width / 2;
            const cy = rect.top + rect.height / 2;
            const opts = { bubbles: true, cancelable: true, view: window, clientX: cx, clientY: cy, button: 0, buttons: 1 };
            if (typeof PointerEvent === "function") {
                targetEl.dispatchEvent(new PointerEvent("pointerdown", opts));
            }
            targetEl.dispatchEvent(new MouseEvent("mousedown", opts));
            if (typeof PointerEvent === "function") {
                targetEl.dispatchEvent(new PointerEvent("pointerup", opts));
            }
            targetEl.dispatchEvent(new MouseEvent("mouseup", opts));
            targetEl.dispatchEvent(new MouseEvent("click", opts));
            if (typeof targetEl.click === "function") {
                targetEl.click();
            }
        } catch (e) {}
    }

    /**
     * Surgical Player Auto-Start Engine:
     * - NEVER clicks movie posters, navigation links, server tabs, or trailer buttons.
     * - NEVER fires blind viewport-center taps when no player exists on the page.
     * - On Top Frame: only activates verified pre-iframe player gates (when no player iframe is loaded yet)
     *   or delivers at most 1 verified hardware userActivation tap onto an unobstructed loaded player iframe.
     * - Inside Player Iframes (!isTopFrame): directly triggers known player engine play buttons
     *   (JWPlayer, Video.js, Plyr, DPlayer, FluidPlayer, HTML5 <video>) and starts playback.
     */
    function findAndTriggerVisualPlay() {
        const isPlayerFrame = !isTopFrame && (window.innerWidth >= 180 && window.innerHeight >= 100);
        if (!isTopFrame && !isPlayerFrame) {
            return;
        }

        // Stop immediately if an active video stream is already sniffed in this frame or a main video is already playing
        if (seenActiveMediaUrls.size > 0 || isAnyMainVideoPlaying()) {
            return;
        }

        if (tapSequenceCount >= MAX_TAP_SEQUENCES) return;

        try {
            const vp = getZoomedViewportSize();
            const vw = vp.width;
            const vh = vp.height;

            // ── CASE 1: INSIDE EMBEDDED PLAYER IFRAME (!isTopFrame) ──
            if (!isTopFrame) {
                // If this wrapper iframe already contains a loaded nested player iframe (e.g. Dizibox king.php -> molystream),
                // let the inner iframe handle its own playback!
                const nestedIframe = findActiveLoadedPlayerIframe();
                if (nestedIframe) {
                    return;
                }

                const iframePlaySelectors = [
                    ".play-that-video",
                    ".before-player",
                    "#plx",
                    ".hdmv-play-container",
                    "#mPlayerFd",
                    ".removePlayer",
                    ".alertCenter",
                    "#custom_preroll_playbtn",
                    ".vjs-big-play-button",
                    ".jw-display-icon-container",
                    ".jw-icon-display",
                    ".jw-icon-playback",
                    ".plyr__control--overlaid",
                    "[data-plyr='play']",
                    ".dplayer-play-icon",
                    ".dplayer-mobile-play",
                    ".fp-play",
                    ".art-state",
                    "#play-video",
                    ".video-play-button",
                    ".play-wrapper",
                    ".play-button",
                    ".play-btn",
                    ".btn-play",
                    ".player-poster",
                    ".player-overlay",
                    "[aria-label*='Play' i]"
                ];

                let clickedCount = 0;
                for (let i = 0; i < iframePlaySelectors.length; i++) {
                    const candidates = document.querySelectorAll(iframePlaySelectors[i]);
                    for (let c = 0; c < candidates.length; c++) {
                        const el = candidates[c];
                        if (isSafePlayerTarget(el)) {
                            dispatchSyntheticClickSequence(el);
                            clickedCount++;
                            break;
                        }
                    }
                    if (clickedCount >= 2) break;
                }

                const startedVideo = tryStartHtml5VideosInDocument();
                if (clickedCount > 0 || startedVideo) {
                    tapSequenceCount++;
                }
                return;
            }

            // ── CASE 2: TOP FRAME (MAIN WEBSITE PAGE) ──
            tapSequenceCount++;
            // 2A. Try starting any direct top-level HTML5 <video>
            tryStartHtml5VideosInDocument();

            // 2B. Check if an active player <iframe> is already loaded in the top document
            const activeIframe = findActiveLoadedPlayerIframe();
            if (activeIframe) {
                // The child <iframe> already runs content.js in its own context.
                // Do NOT click any buttons on the parent page (which would hit server tabs or other elements).
                // Only send a SINGLE verified hardware tap onto the center of the iframe if needed for Gecko userActivation.
                if (topFrameHardwareTapCount < 1 && tapSequenceCount >= 2) {
                    const rect = activeIframe.getBoundingClientRect();
                    const cx = Math.round(rect.left + rect.width / 2);
                    const cy = Math.round(rect.top + rect.height / 2);

                    // Verify the iframe center is well within the visible viewport and unobstructed
                    if (cx >= 24 && cx <= vw - 24 && cy >= 48 && cy <= vh - 24) {
                        const topElAtPoint = document.elementFromPoint(cx, cy);
                        if (topElAtPoint === activeIframe) {
                            topFrameHardwareTapCount++;
                            sendToBackground({
                                type: "cs_tap_target",
                                x: cx,
                                y: cy,
                                vw: vw,
                                vh: vh,
                                reason: "verified_player_iframe"
                            });
                        }
                    }
                }
                return;
            }

            // 2C. No active player <iframe> is loaded yet.
            // Check ONLY strict, verified pre-iframe player gate overlays (e.g. Dizibox #plx / .play-that-video / .before-player)
            // or known player engine big-play buttons inside a dedicated player container.
            const topFrameGateSelectors = [
                "#plx",
                ".play-that-video",
                ".before-player",
                ".hdmv-play-container",
                "#mPlayerFd",
                ".removePlayer",
                ".alertCenter",
                "#custom_preroll_playbtn",
                ".vjs-big-play-button",
                ".jw-display-icon-container",
                ".jw-icon-display",
                ".jw-icon-playback",
                ".plyr__control--overlaid",
                ".dplayer-play-icon",
                "#video-area .play-icon",
                "#player .play-icon",
                ".video-player .play-icon",
                ".player-container .play-icon"
            ];
            if (remoteTopFrameGateSelectors.length > 0) {
                for (let r = 0; r < remoteTopFrameGateSelectors.length; r++) {
                    const sel = remoteTopFrameGateSelectors[r];
                    if (sel && topFrameGateSelectors.indexOf(sel) === -1) {
                        topFrameGateSelectors.push(sel);
                    }
                }
            }

            let gateTarget = null;
            let gateReason = "";
            for (let i = 0; i < topFrameGateSelectors.length; i++) {
                const candidates = document.querySelectorAll(topFrameGateSelectors[i]);
                for (let c = 0; c < candidates.length; c++) {
                    const el = candidates[c];
                    if (isSafePlayerTarget(el)) {
                        gateTarget = el;
                        gateReason = "gate_selector:" + topFrameGateSelectors[i];
                        break;
                    }
                }
                if (gateTarget) break;
            }

            if (gateTarget) {
                dispatchSyntheticClickSequence(gateTarget);

                // If JS click alone didn't replace the gate by tick 2, send at most 1 verified hardware tap
                if (topFrameHardwareTapCount < 1 && tapSequenceCount >= 2) {
                    const rect = gateTarget.getBoundingClientRect();
                    const cx = Math.round(rect.left + rect.width / 2);
                    const cy = Math.round(rect.top + rect.height / 2);
                    if (cx >= 24 && cx <= vw - 24 && cy >= 48 && cy <= vh - 24) {
                        const topElAtPoint = document.elementFromPoint(cx, cy);
                        if (topElAtPoint && (topElAtPoint === gateTarget || gateTarget.contains(topElAtPoint) || topElAtPoint.contains(gateTarget))) {
                            if (isSafePlayerTarget(topElAtPoint)) {
                                topFrameHardwareTapCount++;
                                sendToBackground({
                                    type: "cs_tap_target",
                                    x: cx,
                                    y: cy,
                                    vw: vw,
                                    vh: vh,
                                    reason: gateReason
                                });
                            }
                        }
                    }
                }
            }
        } catch (e) {}
    }



    function reportPageMetaIfTop() {

        if (!isTopFrame) return;

        try {

            let poster = "";

            const og = document.querySelector("meta[property='og:image']");

            if (og && og.content) poster = og.content;

            if (!poster) {

                const tw = document.querySelector("meta[name='twitter:image']");

                if (tw && tw.content) poster = tw.content;

            }

            if (!poster) {

                const vid = document.querySelector("video[poster]");

                if (vid && vid.poster) poster = vid.poster;

            }

            if (!poster) {

                const img = document.querySelector(".poster img, .film-poster img, .cover img, img[class*='poster' i], img[class*='cover' i]");

                if (img && img.src) poster = img.src;

            }

            if (poster) {

                const cleanPoster = resolveRelativeUrl(poster);

                if (cleanPoster.indexOf("http") === 0 && !seenUrls.has("meta:" + cleanPoster)) {

                    seenUrls.add("meta:" + cleanPoster);

                    sendToBackground({

                        type: "cs_page_meta",

                        pageUrl: location.href,

                        posterUrl: cleanPoster

                    });

                }

            }

        } catch (e) {}

    }



    // ── GÜNEŞ TV SPATIAL NAVIGATION (TV KUMANDA ODAK MOTORU) ──

    // tvCurrentFocusedElement hoisted at top of content script




    function disarmClickjackingOverlays() {
        try {
            var winW = window.innerWidth || document.documentElement.clientWidth || 360;
            var winH = window.innerHeight || document.documentElement.clientHeight || 640;
            var candidates = document.querySelectorAll('a[target="_blank"], div[onclick], a[href*="bet"], a[href*="casino"], a[href*="pop"], a[href*="/ad/"], a[href*="/ads/"]');
            for (var i = 0; i < candidates.length; i++) {
                var el = candidates[i];
                if (checkedOverlayNodes && checkedOverlayNodes.has(el)) continue;
                var rect = el.getBoundingClientRect();
                if (rect.width >= winW * 0.55 && rect.height >= winH * 0.45) {
                    var style = window.getComputedStyle(el);
                    if (style.position === 'fixed' || style.position === 'absolute') {
                        var op = parseFloat(style.opacity || "1");
                        if (op < 0.15 || style.visibility === 'hidden' || style.backgroundColor === 'transparent' || style.backgroundColor === 'rgba(0, 0, 0, 0)') {
                            el.style.pointerEvents = 'none';
                            el.style.display = 'none';
                        }
                    }
                }
                if (checkedOverlayNodes && rect.width > 0 && rect.height > 0) {
                    checkedOverlayNodes.add(el);
                }
            }
        } catch (e) {}
    }

    function autoSkipPlayerAds() {
        try {
            // 0. Dizipal / Next.js Video Preroll kilidini anında kır:
            // Dizipal [id="cstk"] elemanında data-dp-preroll="wait" durumundayken oynatıcı iframe src'sini null tutar.
            // data-dp-preroll="done" yapıldığında veya dp:preroll event'i tetiklendiğinde gerçek iframe derhal yüklenir!
            var cstkEl = document.querySelector('#cstk, [id^="cstk"], [data-preroll-slot]');
            if (cstkEl) {
                var prerollWait = cstkEl.querySelector('[data-dp-preroll]');
                if (prerollWait && prerollWait.getAttribute('data-dp-preroll') !== 'done') {
                    prerollWait.setAttribute('data-dp-preroll', 'done');
                    cstkEl.dispatchEvent(new CustomEvent('dp:preroll', { bubbles: true }));
                }
            }

            // 1. Reklam videolarını tespit et ve sonuna sar
            var videos = document.querySelectorAll("video");
            if (!cstkEl && videos.length === 0 && isTopFrame && document.querySelectorAll("iframe").length === 0) {
                return;
            }
            for (var i = 0; i < videos.length; i++) {
                var v = videos[i];
                var src = (v.currentSrc || v.src || "").toLowerCase();
                var dur = v.duration || 0;
                var isAdVideo = (dur > 0 && dur <= 45) ||
                    /cdnhipter|reklam|banner|\/ad\/|\/ads\/|preroll|midroll|postroll/i.test(src) ||
                    (v.closest && v.closest(".dplayer-ads, .jw-ad, .video-ad, [class*='ad-container'], [id*='ad-container']"));

                if (isAdVideo && !v.paused && isFinite(dur) && dur > 0) {
                    try {
                        v.muted = true;
                        v.playbackRate = 16.0;
                        if (v.currentTime < dur - 0.2) {
                            v.currentTime = dur - 0.1;
                        }
                    } catch (e) {}
                }
            }

            // 2. Reklamı Geç / Skip Ad butonlarını bul ve tıkla (Sayfa linklerine ve menülere ASLA dokunma)
            var baseSkipQuery = ".jw-skip, .jw-ad-skip, .vjs-skip-button, .dplayer-ad-skip, .video-ad-skip, #custom_preroll_skip, " +
                "[class*='ad-skip' i], [class*='skip-ad' i], [id*='ad-skip' i], [id*='skip-ad' i], " +
                "[class*='reklam-gec' i], [id*='reklam-gec' i], " +
                "button, [role='button'], .dplayer-notice, div[onclick], span[onclick]";
            if (remoteAdSkipSelectors.length > 0) {
                baseSkipQuery += ", " + remoteAdSkipSelectors.join(", ");
            }
            var skipCandidates = document.querySelectorAll(baseSkipQuery);

            for (var j = 0; j < skipCandidates.length; j++) {
                var el = skipCandidates[j];
                if (!el) continue;

                // Never click navigation links (<a href="http..."> or <a href="/...">) or WordPress .skip-link
                var anchor = (el.tagName === "A") ? el : (el.closest ? el.closest("a") : null);
                if (anchor) {
                    var href = (anchor.getAttribute("href") || "").trim().toLowerCase();
                    if (href && href !== "#" && !href.startsWith("javascript:")) continue;
                }
                var clsAndId = ((typeof el.className === "string" ? el.className : "") + " " + (el.id || "")).toLowerCase();
                if (clsAndId.indexOf("skip-link") !== -1 || clsAndId.indexOf("screen-reader") !== -1) continue;
                if (el.closest && el.closest("header, nav, footer, aside, .header, .navbar, .menu, .sidebar, .poster, .card")) continue;

                var text = (el.textContent || "").trim().toLowerCase();
                var isExplicitSkipText =
                    /^(?:reklam[ıi]\s*(?:geç|gec|atla|kapat)|skip\s*(?:ad|ads|intro|video)|(?:reklam[ıi]\s*)?(?:geç|gec|atla)\s*[\(\[\d:])/i.test(text);

                var isExplicitSkipClass =
                    /ad-skip|skip-ad|jw-skip|vjs-skip|reklam-gec|reklam_gec|custom_preroll_skip/i.test(clsAndId);

                if (isExplicitSkipText || (isExplicitSkipClass && text.length <= 24)) {
                    el.style.setProperty("display", "block", "important");
                    el.style.setProperty("visibility", "visible", "important");
                    el.style.setProperty("opacity", "1", "important");
                    el.style.setProperty("pointer-events", "auto", "important");
                    el.style.setProperty("z-index", "999999", "important");

                    try {
                        el.click();
                        var evt = new MouseEvent("click", { bubbles: true, cancelable: true, view: window });
                        el.dispatchEvent(evt);
                    } catch (e) {}
                }
            }
        } catch (e) {}
    }



    function hasMediaOrPlayerCandidate() {
        if (!isTopFrame || aggressiveExtractorMode) return true;
        try {
            if (document.querySelector("video, audio, #cstk, [id^='cstk'], [data-preroll-slot], [data-dp-preroll], .jwplayer, .video-js, .plyr, .dplayer, #player, .player-wrapper, .video-player")) {
                return true;
            }
            var iframes = document.querySelectorAll("iframe");
            for (var i = 0; i < iframes.length; i++) {
                var f = iframes[i];
                var raw = (f.getAttribute("src") || f.getAttribute("data-src") || f.getAttribute("data-lazy-src") || f.getAttribute("data-litespeed-src") || "").trim().toLowerCase();
                if (raw && !isAdOrNonPlayerIframeUrl(raw)) {
                    return true;
                }
                var cls = ((typeof f.className === "string" ? f.className : "") + " " + (f.id || "")).toLowerCase();
                if (/player|video|embed|stream|vod|film|dizi|iframe-box/i.test(cls)) {
                    return true;
                }
            }
        } catch (e) {}
        return false;
    }

    function hasActiveAdVideoInDom() {
        try {
            var videos = document.querySelectorAll("video");
            for (var i = 0; i < videos.length; i++) {
                var v = videos[i];
                var dur = v.duration || 0;
                if (!v.paused && isFinite(dur) && dur > 0 && dur <= 45) {
                    return true;
                }
            }
        } catch (e) {}
        return false;
    }

    function activateMediaLifecycle(reason) {
        if (mediaLifecycleActivated) {
            if (reason === "gecko_media_session" || reason === "dom_mutation" || reason === "extractor_mode" || reason === "manual_trigger") {
                try {
                    inspectMediaDom();
                    autoSkipPlayerAds();
                } catch (e) {}
            }
            return;
        }
        mediaLifecycleActivated = true;

        try {
            reportPageMetaIfTop();
            inspectMediaDom();
            disarmClickjackingOverlays();
            autoSkipPlayerAds();

            if (!mediaWatchIntervalId) {
                mediaWatchIntervalId = setInterval(function() {
                    try {
                        if (Date.now() - getLastUserNavTs() < 600) {
                            return;
                        }
                        inspectMediaDom();
                        disarmClickjackingOverlays();
                        autoSkipPlayerAds();
                    } catch (e) {}
                }, 1000);
            }

            // Visual play automation: ONLY run automatically in aggressiveExtractorMode (AutoDispatch).
            // In normal web browsing, do NOT auto-play hidden/embedded videos behind the user's back;
            // passive DOM/config/network sniffing & Native Resolvers still capture streams silently,
            // and manual Play/Download scan triggers findAndTriggerVisualPlay() on demand.
            if (aggressiveExtractorMode) {
                startAutoPlayLoopIfNeeded();
            }
        } catch (e) {}
    }

    function startAutoPlayLoopIfNeeded() {
        if (mediaPausedByApp || playIntervalId) return;
        setTimeout(function() {
            try {
                if (mediaPausedByApp) return;
                findAndTriggerVisualPlay();
                if (!playIntervalId && !mediaPausedByApp) {
                    playIntervalId = setInterval(function() {
                        try {
                            if (mediaPausedByApp || seenActiveMediaUrls.size > 0 || tapSequenceCount >= MAX_TAP_SEQUENCES || isAnyMainVideoPlaying()) {
                                clearInterval(playIntervalId);
                                playIntervalId = null;
                                return;
                            }
                            if (Date.now() - getLastUserNavTs() < 600) {
                                return;
                            }
                            findAndTriggerVisualPlay();
                        } catch (e) {}
                    }, 1000);
                }
            } catch (e) {}
        }, 350);
    }

    function bootstrapMediaDom() {
        try {
            activateMediaLifecycle("always_active_hybrid");
        } catch (e) {}
    }

    document.addEventListener("click", function(ev) {
        try {
            if (ev && ev.isTrusted) {
                mediaPausedByApp = false;
            }
            setTimeout(function() {
                inspectMediaDom();
                autoSkipPlayerAds();
            }, 400);
        } catch (e) {}
    }, true);

    if (document.readyState === "loading") {
        document.addEventListener("DOMContentLoaded", bootstrapMediaDom, { once: true });
    } else {
        bootstrapMediaDom();
    }

    window.addEventListener("pageshow", function(evt) {
        if (evt && evt.persisted) {
            try {
                seenUrls.clear();
                seenMediaRawUrls.clear();
                seenActiveMediaUrls.clear();
                tapSequenceCount = 0;
                scriptsScannedCount = 0;
                if (mediaWatchIntervalId) {
                    clearInterval(mediaWatchIntervalId);
                    mediaWatchIntervalId = null;
                }
                if (playIntervalId) {
                    clearInterval(playIntervalId);
                    playIntervalId = null;
                }
                mediaLifecycleActivated = false;
                bootstrapMediaDom();
            } catch (e) {}
        }
    });
})();
