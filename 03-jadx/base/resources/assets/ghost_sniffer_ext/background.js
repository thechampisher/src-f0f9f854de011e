(function() {
    "use strict";

    const NATIVE_APP_ID = "gunesGhostBridge";

    // Request metadata cache: requestId -> { url, originUrl, documentUrl, headers }
    const requestMetaById = new Map();
    const reportedMediaUrls = new Set();
    const reportedSubUrls = new Set();
    const capturedSubtitles = new Map();
    const cookieByHost = new Map();
    const gateParamByHost = new Map();
    let currentMainHost = "";
    let currentMainPageUrl = "";

    function resetSnifferSession() {
        capturedSubtitles.clear();
        reportedMediaUrls.clear();
        reportedSubUrls.clear();
        requestMetaById.clear();
        refererByHost.clear();
        gateParamByHost.clear();
    }

    let currentAdBlockLevel = "standard";
    let currentZoomPercent = 80;
    let aggressiveExtractorMode = false;
    let activeMediaContextUntilTs = 0;
    let latestRemoteBrowserConfig = null;
    let remoteSubtitleGateParamKeys = ["p", "token", "gate", "sig", "key", "auth", "t"];
    let remoteExtraSubtitleKeywords = ["nsub.php", "sub.php", "subtitle.php", "captions.php", "/subtitles/", "/subtitle/"];
    let nativePort = null;
    let nativeReconnectTimer = null;
    function connectNativePort() {
        if (nativeReconnectTimer) {
            clearTimeout(nativeReconnectTimer);
            nativeReconnectTimer = null;
        }
        try {
            nativePort = browser.runtime.connectNative(NATIVE_APP_ID);
            nativePort.onMessage.addListener(function(msg) {
                if (!msg) return;
                if (msg.type === "reset_session" || msg.action === "reset") {
                    resetSnifferSession();
                } else if (msg.type === "set_adblock_level") {
                    currentAdBlockLevel = (msg.level || "standard").toLowerCase();
                } else if (msg.type === "set_zoom_level") {
                    if (typeof msg.zoomPercent === "number" && msg.zoomPercent >= 30 && msg.zoomPercent <= 150) {
                        currentZoomPercent = msg.zoomPercent;
                        if (latestRemoteBrowserConfig) {
                            latestRemoteBrowserConfig.browser_zoom_percent = currentZoomPercent;
                        }
                        try {
                            browser.tabs.query({}).then(function(tabs) {
                                if (!tabs) return;
                                tabs.forEach(function(tab) {
                                    browser.tabs.sendMessage(tab.id, {
                                        type: "cs_set_zoom",
                                        zoomPercent: currentZoomPercent
                                    }).catch(function() {});
                                });
                            }).catch(function() {});
                        } catch (e) {}
                    }
                } else if (msg.type === "set_remote_config") {
                    latestRemoteBrowserConfig = msg;
                    if (typeof msg.browser_zoom_percent === "number" && msg.browser_zoom_percent >= 30 && msg.browser_zoom_percent <= 150) {
                        currentZoomPercent = msg.browser_zoom_percent;
                    }
                    if (Array.isArray(msg.extra_blocked_hosts)) {
                        for (let h = 0; h < msg.extra_blocked_hosts.length; h++) {
                            const bh = (msg.extra_blocked_hosts[h] || "").trim().toLowerCase();
                            if (bh && BLOCKED_HOSTS.indexOf(bh) === -1) {
                                BLOCKED_HOSTS.push(bh);
                            }
                        }
                    }
                    if (Array.isArray(msg.subtitle_gate_param_keys)) {
                        for (let i = 0; i < msg.subtitle_gate_param_keys.length; i++) {
                            const k = (msg.subtitle_gate_param_keys[i] || "").trim();
                            if (k && remoteSubtitleGateParamKeys.indexOf(k) === -1) {
                                remoteSubtitleGateParamKeys.push(k);
                            }
                        }
                    }
                    if (Array.isArray(msg.extra_subtitle_keywords)) {
                        for (let i = 0; i < msg.extra_subtitle_keywords.length; i++) {
                            const kw = (msg.extra_subtitle_keywords[i] || "").trim().toLowerCase();
                            if (kw && remoteExtraSubtitleKeywords.indexOf(kw) === -1) {
                                remoteExtraSubtitleKeywords.push(kw);
                            }
                        }
                    }
                    try {
                        browser.tabs.query({}).then(function(tabs) {
                            if (!tabs) return;
                            tabs.forEach(function(tab) {
                                browser.tabs.sendMessage(tab.id, {
                                    type: "cs_set_remote_config",
                                    config: latestRemoteBrowserConfig
                                }).catch(function() {});
                            });
                        }).catch(function() {});
                    } catch (e) {}
                } else if (msg.type === "pause_all_media") {
                    try {
                        browser.tabs.query({}).then(function(tabs) {
                            if (!tabs) return;
                            tabs.forEach(function(tab) {
                                browser.tabs.sendMessage(tab.id, { type: "cs_pause_media" }).catch(function() {});
                            });
                        }).catch(function() {});
                    } catch (e) {}
                } else if (msg.type === "set_extractor_mode") {
                    aggressiveExtractorMode = !!msg.aggressive;
                    if (aggressiveExtractorMode) {
                        activeMediaContextUntilTs = Date.now() + 120000;
                    }
                    try {
                        browser.tabs.query({}).then(function(tabs) {
                            if (!tabs) return;
                            tabs.forEach(function(tab) {
                                browser.tabs.sendMessage(tab.id, {
                                    type: "cs_set_extractor_mode",
                                    aggressive: aggressiveExtractorMode
                                }).catch(function() {});
                            });
                        }).catch(function() {});
                    } catch (e) {}
                } else if (msg.type === "media_session_active") {
                    activeMediaContextUntilTs = Date.now() + 60000;
                    try {
                        browser.tabs.query({}).then(function(tabs) {
                            if (!tabs) return;
                            tabs.forEach(function(tab) {
                                browser.tabs.sendMessage(tab.id, {
                                    type: "cs_media_session_active",
                                    pageUrl: msg.pageUrl || "",
                                    durationSec: msg.durationSec || 0
                                }).catch(function() {});
                            });
                        }).catch(function() {});
                    } catch (e) {}
                } else if (msg.type === "trigger_media_scan") {
                    activeMediaContextUntilTs = Date.now() + 60000;
                    try {
                        browser.tabs.query({}).then(function(tabs) {
                            if (!tabs) return;
                            tabs.forEach(function(tab) {
                                browser.tabs.sendMessage(tab.id, {
                                    type: "cs_trigger_media_scan"
                                }).catch(function() {});
                            });
                        }).catch(function() {});
                    } catch (e) {}
                }
            });
            nativePort.onDisconnect.addListener(function() {
                nativePort = null;
                if (!nativeReconnectTimer) {
                    nativeReconnectTimer = setTimeout(function() {
                        nativeReconnectTimer = null;
                        connectNativePort();
                    }, 500);
                }
            });
        } catch (e) {
            nativePort = null;
        }
    }
    connectNativePort();

    function sendToNative(payload) {
        if (!nativePort) {
            connectNativePort();
        }
        try {
            if (nativePort) {
                nativePort.postMessage(payload);
                return;
            }
        } catch (e) {
            connectNativePort();
        }
        try {
            browser.runtime.sendNativeMessage(NATIVE_APP_ID, payload).catch(function() {});
        } catch (e) {}
    }

    const DEVTOOLS_STUB_URL = "data:application/javascript;charset=utf-8," + encodeURIComponent(
        "(function(){var n=function(){};window.devtoolsDetector={addListener:n,removeListener:n,launch:n,stop:n,isLaunch:function(){return false},setDetectDelay:n};window.DisableDevtool=n;})();"
    );

    const ANTI_BOT_DETECTOR_HOSTS = [
        "disable-devtool",
        "devtools-detector",
        "devtools-detect",
        "devtools-console-detect",
        "console-ban",
        "theajack.github.io"
    ];

    const BLOCKED_HOSTS = [
        "adtrafficquality.google",
        "doubleclick.net",
        "googlesyndication.com",
        "google-analytics.com",
        "googletagmanager.com",
        "exoclick.com",
        "juicyads.com",
        "trafficjunky.net",
        "popads.net",
        "popcash.net",
        "adsterra.com",
        "acscdn.com",
        "histats.com",
        "mc.yandex.ru",
        "cdnhipter.xyz",
        "grandvv",
        "propellerads.com",
        "monetag.com",
        "hilltopads.com",
        "clickadu.com",
        "adkeeper.co",
        "trafficstars.com",
        "richpush.co",
        "adsco.re",
        "directrev.com",
        "statbest.in",
        "statbest.com",
        "perfectadd.art",
        "provokepulse.com",
        "kralbet",
        "marsbet",
        "luxbet",
        "1xbet"
    ];

    function isAntiBotDetectorScript(lowerUrl) {
        for (let i = 0; i < ANTI_BOT_DETECTOR_HOSTS.length; i++) {
            if (lowerUrl.indexOf(ANTI_BOT_DETECTOR_HOSTS[i]) !== -1) return true;
        }
        return false;
    }

    function isBlockedAdOrAntiBotUrl(lowerUrl) {
        if (currentAdBlockLevel === "off") return false;
        for (let i = 0; i < BLOCKED_HOSTS.length; i++) {
            if (lowerUrl.indexOf(BLOCKED_HOSTS[i]) !== -1) return true;
        }
        if (lowerUrl.indexOf("/404/check") !== -1 ||
            lowerUrl.indexOf("/embed/404") !== -1 ||
            lowerUrl.indexOf("/video/embed/404") !== -1) {
            return true;
        }
        return false;
    }

    function hasExt(url, ext) {
        const clean = url.split("?")[0].split("#")[0];
        return clean.endsWith(ext) || url.indexOf(ext + "?") !== -1 || url.indexOf(ext + "&") !== -1 || url.indexOf(ext + "/") !== -1;
    }

    function isSegmentOrStaticAsset(lowerUrl) {
        const clean = lowerUrl.split("?")[0].split("#")[0];
        if (clean.endsWith(".ts") ||
            clean.endsWith(".m4s") ||
            clean.endsWith(".aac") ||
            clean.endsWith(".mp3") ||
            clean.endsWith(".js") ||
            clean.endsWith(".css") ||
            clean.endsWith(".png") ||
            clean.endsWith(".jpg") ||
            clean.endsWith(".jpeg") ||
            clean.endsWith(".webp") ||
            clean.endsWith(".gif") ||
            clean.endsWith(".svg") ||
            clean.endsWith(".ico") ||
            clean.endsWith(".woff") ||
            clean.endsWith(".woff2") ||
            clean.endsWith(".ttf") ||
            clean.endsWith(".webmanifest") ||
            clean.endsWith(".manifest") ||
            clean.endsWith(".json")) {
            return true;
        }
        if (lowerUrl.indexOf("manifest.webmanifest") !== -1) {
            return true;
        }
        if (lowerUrl.indexOf("stream.php") === -1 &&
            (lowerUrl.indexOf("/stream_v") !== -1 ||
             lowerUrl.indexOf("/stream_a") !== -1 ||
             lowerUrl.indexOf("filmakinesimp4-f9gx1m12bwc") !== -1 ||
             (lowerUrl.indexOf("/sublist_") !== -1 && lowerUrl.indexOf("?") === -1) ||
             /\/\d{3,6}\.(?:txt|ts|m4s|aac)$/i.test(clean))) {
            return true;
        }
        if (lowerUrl.indexOf("seg-") !== -1 ||
            lowerUrl.indexOf("segment-") !== -1 ||
            lowerUrl.indexOf("chunk-") !== -1 ||
            lowerUrl.indexOf("frag-") !== -1) {
            return true;
        }
        return false;
    }

    function isSubtitleUrl(lowerUrl) {
        const clean = lowerUrl.split("?")[0].split("#")[0];
        if (clean.endsWith(".vtt") || clean.endsWith(".srt") || clean.endsWith(".ass")) return true;
        for (let i = 0; i < remoteExtraSubtitleKeywords.length; i++) {
            const kw = remoteExtraSubtitleKeywords[i];
            if (kw && lowerUrl.indexOf(kw) !== -1) {
                if (!clean.endsWith(".js") && !clean.endsWith(".css") && !clean.endsWith(".png") &&
                    !clean.endsWith(".jpg") && !clean.endsWith(".ts") && !clean.endsWith(".m3u8") && !clean.endsWith(".html")) {
                    return true;
                }
            }
        }
        if (lowerUrl.indexOf("/api/sub.php") !== -1 ||
            lowerUrl.indexOf("nsub.php") !== -1 ||
            lowerUrl.indexOf("/nsub.php") !== -1 ||
            lowerUrl.indexOf("subtitle.php") !== -1 ||
            lowerUrl.indexOf("subtitles.php") !== -1 ||
            lowerUrl.indexOf("format=vtt") !== -1 ||
            lowerUrl.indexOf("format=srt") !== -1 ||
            lowerUrl.indexOf("/subtitles/") !== -1 ||
            lowerUrl.indexOf("/subtitle/") !== -1) {
            if (!clean.endsWith(".js") && !clean.endsWith(".css") && !clean.endsWith(".png") &&
                !clean.endsWith(".jpg") && !clean.endsWith(".ts") && !clean.endsWith(".m3u8") && !clean.endsWith(".html")) {
                return true;
            }
        }
        return false;
    }

    function detectFormatFromUrl(lowerUrl) {
        if (lowerUrl.indexOf("manifest.webmanifest") !== -1 ||
            lowerUrl.indexOf(".webmanifest") !== -1 ||
            lowerUrl.endsWith(".json") ||
            lowerUrl.indexOf(".json?") !== -1) {
            return "";
        }
        if (lowerUrl.indexOf(".m3u8") !== -1 ||
            lowerUrl.indexOf("/hls/") !== -1 ||
            lowerUrl.indexOf("master.txt") !== -1 ||
            lowerUrl.indexOf("playlist.txt") !== -1 ||
            lowerUrl.indexOf("m.php?v=") !== -1 ||
            lowerUrl.indexOf("stream.php") !== -1 ||
            lowerUrl.indexOf("/my/") !== -1 ||
            lowerUrl.indexOf("/mh/") !== -1 ||
            lowerUrl.indexOf("/mm/") !== -1) {
            return "HLS";
        }
        if (hasExt(lowerUrl, ".mpd")) {
            return "DASH";
        }
        if (hasExt(lowerUrl, ".mp4") ||
            hasExt(lowerUrl, ".mkv") ||
            hasExt(lowerUrl, ".webm") ||
            hasExt(lowerUrl, ".avi") ||
            hasExt(lowerUrl, ".flv") ||
            lowerUrl.indexOf("dt-switch.akamaized.net") !== -1 ||
            lowerUrl.indexOf("dt-vod-beinsports") !== -1) {
            return "PROGRESSIVE";
        }
        return "";
    }

    function detectFormatFromContentType(ct) {
        if (!ct) return "";
        const lower = ct.toLowerCase();
        if (lower.indexOf("mpegurl") !== -1 ||
            lower.indexOf("apple.mpegurl") !== -1 ||
            lower.indexOf("x-mpegurl") !== -1) {
            return "HLS";
        }
        if (lower.indexOf("dash+xml") !== -1) {
            return "DASH";
        }
        if (lower.indexOf("video/mp2t") !== -1 || lower.indexOf("video/mp2ts") !== -1) {
            return "";
        }
        if (lower.indexOf("video/mp4") !== -1 ||
            lower.indexOf("video/webm") !== -1 ||
            lower.indexOf("video/x-matroska") !== -1 ||
            lower.indexOf("video/ogg") !== -1 ||
            lower.indexOf("video/") === 0) {
            return "PROGRESSIVE";
        }
        return "";
    }

    function extractOrigin(urlStr) {
        try {
            const u = new URL(urlStr);
            return u.protocol + "//" + u.host;
        } catch (e) {
            return "";
        }
    }

    function headersArrayToMap(headersArr, fallbackReferer) {
        const map = {};
        if (Array.isArray(headersArr)) {
            for (let i = 0; i < headersArr.length; i++) {
                const h = headersArr[i];
                if (h && h.name && h.value) {
                    map[h.name] = h.value;
                }
            }
        }
        if (!map["Referer"] && !map["referer"] && fallbackReferer && fallbackReferer.indexOf("http") === 0) {
            map["Referer"] = fallbackReferer;
        }
        const refVal = map["Referer"] || map["referer"] || "";
        if (!map["Origin"] && !map["origin"] && refVal) {
            const orig = extractOrigin(refVal);
            if (orig) map["Origin"] = orig;
        }
        return map;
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
        if (lower.indexOf("/txt/sublist") !== -1 || lower.indexOf("/sublist_aud") !== -1 || lower.indexOf("/sublist_vid") !== -1 || lower.indexOf("/sublist_") !== -1) {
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
               lower.indexOf("_audio2.") !== -1;
    }

    function extractGateParam(urlStr) {
        if (!urlStr) return null;
        for (let i = 0; i < remoteSubtitleGateParamKeys.length; i++) {
            const k = remoteSubtitleGateParamKeys[i];
            const rx = new RegExp("[?&]" + k + "=([a-zA-Z0-9_.-]+)", "i");
            const m = urlStr.match(rx);
            if (m && m[1]) {
                return { key: k, value: m[1] };
            }
        }
        return null;
    }

    function attachGateIfPresent(urlStr) {
        if (!urlStr) return urlStr;
        const h = extractHost(urlStr);
        if (!h) return urlStr;
        const gateInfo = gateParamByHost.get(h);
        if (gateInfo && gateInfo.key && gateInfo.value) {
            const hasKey = new RegExp("[?&]" + gateInfo.key + "=", "i").test(urlStr);
            if (!hasKey) {
                return urlStr + (urlStr.indexOf("?") !== -1 ? "&" : "?") + gateInfo.key + "=" + gateInfo.value;
            }
        }
        return urlStr;
    }

    function reportMedia(url, format, headers, source, frameUrl, pageUrl) {
        if (!url || url.indexOf("http") !== 0) return;
        const finalUrl = normalizeMediaUrl(url);
        if (isAudioOnlyUrl(finalUrl)) return;
        for (const existingKey of reportedMediaUrls) {
            const existingUrl = existingKey.split("|")[0];
            if (existingUrl !== finalUrl && (existingUrl.indexOf(finalUrl + "&") === 0 || existingUrl.indexOf(finalUrl + "?") === 0)) {
                return;
            }
        }
        const key = finalUrl + "|" + format;
        if (reportedMediaUrls.has(key)) return;
        reportedMediaUrls.add(key);

        const host = extractHost(finalUrl);
        const gateInfo = extractGateParam(finalUrl);
        if (gateInfo && host) {
            gateParamByHost.set(host, gateInfo);
            // Geriye dönük: Bu host'a ait daha önce yakalanmış ve kapı parametresi eksik olan altyazıları güncelle
            for (const [sKey, subObj] of Array.from(capturedSubtitles.entries())) {
                const sHost = extractHost(subObj.url);
                if (sHost === host) {
                    const updatedSubUrl = attachGateIfPresent(subObj.url);
                    if (updatedSubUrl !== subObj.url) {
                        capturedSubtitles.delete(sKey);
                        subObj.url = updatedSubUrl;
                        capturedSubtitles.set(updatedSubUrl, subObj);
                        sendToNative({
                            type: "subtitle_found",
                            url: updatedSubUrl,
                            lang: subObj.lang,
                            label: subObj.label
                        });
                    }
                }
            }
        }

        const effectiveHeaders = Object.assign({}, headers || {});
        if (!effectiveHeaders["Cookie"] && !effectiveHeaders["cookie"] && host && cookieByHost.has(host)) {
            effectiveHeaders["Cookie"] = cookieByHost.get(host);
        }
        if (!effectiveHeaders["User-Agent"] && !effectiveHeaders["user-agent"] && navigator.userAgent) {
            effectiveHeaders["User-Agent"] = navigator.userAgent;
        }

        const effectiveSubs = Array.from(capturedSubtitles.values()).map(function(s) {
            return Object.assign({}, s, { url: attachGateIfPresent(s.url) });
        });

        sendToNative({
            type: "media_found",
            url: finalUrl,
            format: format || "HLS",
            headers: effectiveHeaders,
            source: source || "gecko_webrequest",
            frameUrl: frameUrl || "",
            pageUrl: pageUrl || "",
            subtitles: effectiveSubs
        });
    }

    function reportSubtitle(url, lang, label) {
        if (!url || url.indexOf("http") !== 0) return;
        const gateInfo = extractGateParam(url);
        const host = extractHost(url);
        if (gateInfo && host) {
            gateParamByHost.set(host, gateInfo);
        }
        const effectiveUrl = attachGateIfPresent(url);

        for (const existingUrl of Array.from(capturedSubtitles.keys())) {
            if (existingUrl !== effectiveUrl) {
                if (existingUrl.indexOf(effectiveUrl + "&") === 0 || existingUrl.indexOf(effectiveUrl + "?") === 0) {
                    return;
                }
                if (effectiveUrl.indexOf(existingUrl + "&") === 0 || effectiveUrl.indexOf(existingUrl + "?") === 0) {
                    capturedSubtitles.delete(existingUrl);
                }
            }
        }
        const cleanLabel = (label || "").trim();
        const cleanLang = (lang || "").trim();
        const existing = capturedSubtitles.get(effectiveUrl);
        if (existing) {
            if ((!existing.label || existing.label === "Bilinmeyen") && cleanLabel) {
                existing.label = cleanLabel;
                if (cleanLang) existing.lang = cleanLang;
                sendToNative({
                    type: "subtitle_found",
                    url: effectiveUrl,
                    lang: existing.lang,
                    label: existing.label
                });
            }
            return;
        }
        reportedSubUrls.add(effectiveUrl);

        const subObj = {
            url: effectiveUrl,
            lang: cleanLang,
            label: cleanLabel
        };
        capturedSubtitles.set(effectiveUrl, subObj);

        sendToNative({
            type: "subtitle_found",
            url: effectiveUrl,
            lang: subObj.lang,
            label: subObj.label
        });
    }

    // Host -> Referer mapping for child iframes so they never get 404 Not Found
    const refererByHost = new Map();

    function extractHost(urlStr) {
        try {
            return new URL(urlStr).hostname.toLowerCase();
        } catch (e) {
            return "";
        }
    }

    function rememberIframeReferer(iframeUrl, parentUrl) {
        const ifHost = extractHost(iframeUrl);
        if (ifHost && parentUrl && parentUrl.indexOf("http") === 0) {
            refererByHost.set(ifHost, parentUrl);
        }
    }

    function isYouTubeOrGoogleUrl(lower) {
        return (
            lower.indexOf("youtube.com") !== -1 ||
            lower.indexOf("youtu.be") !== -1 ||
            lower.indexOf("googlevideo.com") !== -1 ||
            lower.indexOf("ytimg.com") !== -1 ||
            lower.indexOf("ggpht.com") !== -1 ||
            lower.indexOf("google.") !== -1 ||
            lower.indexOf("gstatic.com") !== -1
        );
    }

    function recordRequestMetaAndDetectPassive(details, reqHeaders, fallbackRef) {
        const url = details.url || "";
        const lower = url.toLowerCase();
        const reqHost = extractHost(url);

        for (let i = 0; i < reqHeaders.length; i++) {
            const hName = reqHeaders[i] && reqHeaders[i].name ? reqHeaders[i].name.toLowerCase() : "";
            if (hName === "cookie" && reqHost && reqHeaders[i].value) {
                cookieByHost.set(reqHost, reqHeaders[i].value);
                break;
            }
        }

        const headersMap = headersArrayToMap(reqHeaders, fallbackRef);
        if (requestMetaById.size > 400) {
            const firstKey = requestMetaById.keys().next().value;
            if (firstKey !== undefined) requestMetaById.delete(firstKey);
        }
        requestMetaById.set(details.requestId, {
            url: url,
            originUrl: details.originUrl || "",
            documentUrl: details.documentUrl || "",
            headers: headersMap
        });

        if (isSubtitleUrl(lower)) {
            reportSubtitle(url, "", "");
            return headersMap;
        }

        if (!isSegmentOrStaticAsset(lower)) {
            const fmt = detectFormatFromUrl(lower);
            if (fmt) {
                activeMediaContextUntilTs = Date.now() + 60000;
                reportMedia(
                    url,
                    fmt,
                    headersMap,
                    "webrequest_url",
                    details.originUrl || "",
                    details.documentUrl || ""
                );
            }
        }

        return headersMap;
    }

    // 1. Unified Blocking Outgoing Interceptor: main_frame, sub_frame, script, xmlhttprequest, media, object, other
    // (Excludes image/imageset/font/stylesheet so poster scrolling runs at full native C++ Necko speed)
    browser.webRequest.onBeforeSendHeaders.addListener(
        function(details) {
            const url = details.url || "";
            const lower = url.toLowerCase();

            if (isAntiBotDetectorScript(lower)) {
                return { cancel: true };
            }

            if (isBlockedAdOrAntiBotUrl(lower)) {
                return { cancel: true };
            }

            const reqHost = extractHost(url);
            const rememberedRef = reqHost ? (refererByHost.get(reqHost) || "") : "";
            if (details.type === "main_frame") {
                const cleanMainUrl = url.split("#")[0]
                    .replace(/[?&]__cf_chl_[a-zA-Z0-9_]+=[^&]*/g, "")
                    .replace(/[?&\/]+$/, "")
                    .toLowerCase();
                if ((reqHost && currentMainHost && reqHost !== currentMainHost) ||
                    (cleanMainUrl && currentMainPageUrl && cleanMainUrl !== currentMainPageUrl)) {
                    resetSnifferSession();
                    if (rememberedRef) {
                        refererByHost.set(reqHost, rememberedRef);
                    }
                }
                if (reqHost) {
                    currentMainHost = reqHost;
                }
                if (cleanMainUrl) {
                    currentMainPageUrl = cleanMainUrl;
                }
            }
            const fallbackRef = details.originUrl || details.documentUrl || rememberedRef || (reqHost ? (refererByHost.get(reqHost) || "") : "");
            const reqHeaders = Array.isArray(details.requestHeaders) ? details.requestHeaders.slice() : [];
            let headersModified = false;

            // Ensure sub_frame, main_frame, or XHR/media from remembered iframe hosts always carry their expected Referer
            if (fallbackRef && fallbackRef.indexOf("http") === 0) {
                let hasReferer = false;
                for (let i = 0; i < reqHeaders.length; i++) {
                    if (reqHeaders[i] && reqHeaders[i].name && reqHeaders[i].name.toLowerCase() === "referer") {
                        hasReferer = true;
                        break;
                    }
                }
                if (!hasReferer && (details.type === "sub_frame" || details.type === "main_frame" || refererByHost.has(reqHost))) {
                    reqHeaders.push({ name: "Referer", value: fallbackRef });
                    headersModified = true;
                }
            }

            const headersMap = recordRequestMetaAndDetectPassive(details, reqHeaders, fallbackRef);

            if (details.type === "sub_frame" && url.indexOf("http") === 0) {
                if (fallbackRef) {
                    rememberIframeReferer(url, fallbackRef);
                }
                if (!isYouTubeOrGoogleUrl(lower)) {
                    activeMediaContextUntilTs = Date.now() + 60000;
                }
                sendToNative({
                    type: "iframe_detected",
                    url: url,
                    parentUrl: fallbackRef,
                    source: "sub_frame",
                    headers: headersMap
                });
            }

            return headersModified ? { requestHeaders: reqHeaders } : {};
        },
        {
            urls: ["<all_urls>"],
            types: ["main_frame", "sub_frame", "script", "xmlhttprequest", "media", "object", "other"]
        },
        ["blocking", "requestHeaders"]
    );

    // 2. Unified Blocking Incoming Response Sniffer & Subframe Header Unblocker
    browser.webRequest.onHeadersReceived.addListener(
        function(details) {
            const url = details.url || "";
            const lower = url.toLowerCase();
            const status = details.statusCode || 0;
            const respHeaders = Array.isArray(details.responseHeaders) ? details.responseHeaders.slice() : [];
            let headersModified = false;

            if (details.type === "sub_frame") {
                for (let i = respHeaders.length - 1; i >= 0; i--) {
                    const hName = (respHeaders[i].name || "").toLowerCase();
                    if (hName === "x-frame-options") {
                        respHeaders.splice(i, 1);
                        headersModified = true;
                    } else if (hName === "content-security-policy" || hName === "content-security-policy-report-only") {
                        const val = respHeaders[i].value || "";
                        if (/frame-ancestors/i.test(val)) {
                            respHeaders[i] = Object.assign({}, respHeaders[i], {
                                value: val.replace(/frame-ancestors[^;]+;?/gi, "").trim()
                            });
                            headersModified = true;
                        }
                    }
                }
            }

            if (status >= 300 && status < 400) {
                let locationHeader = "";
                for (let i = 0; i < respHeaders.length; i++) {
                    const h = respHeaders[i];
                    if (h && h.name && h.name.toLowerCase() === "location") {
                        locationHeader = h.value || "";
                        break;
                    }
                }
                if (locationHeader) {
                    try {
                        const targetUrl = new URL(locationHeader, url).href;
                        const targetLower = targetUrl.toLowerCase();
                        const targetFmt = detectFormatFromUrl(targetLower);
                        if (targetFmt) {
                            const saved = requestMetaById.get(details.requestId);
                            const fallbackRef = details.originUrl || details.documentUrl || url;
                            const headersMap = saved ? saved.headers : headersArrayToMap([], fallbackRef);
                            activeMediaContextUntilTs = Date.now() + 60000;
                            reportMedia(
                                targetUrl,
                                targetFmt,
                                headersMap,
                                "redirect_location",
                                details.originUrl || "",
                                details.documentUrl || ""
                            );
                        }
                    } catch (e) {}
                }
                return headersModified ? { responseHeaders: respHeaders } : {};
            }

            if (status < 200 || status >= 300) {
                return headersModified ? { responseHeaders: respHeaders } : {};
            }

            if (isSubtitleUrl(lower)) {
                reportSubtitle(url, "", "");
                return headersModified ? { responseHeaders: respHeaders } : {};
            }

            if (isSegmentOrStaticAsset(lower) || isYouTubeOrGoogleUrl(lower)) {
                return headersModified ? { responseHeaders: respHeaders } : {};
            }

            let contentType = "";
            let contentLength = -1;
            for (let i = 0; i < respHeaders.length; i++) {
                const h = respHeaders[i];
                if (h && h.name) {
                    const hLower = h.name.toLowerCase();
                    if (hLower === "content-type") {
                        contentType = h.value || "";
                    } else if (hLower === "content-length") {
                        const parsedLen = parseInt(h.value || "", 10);
                        if (!isNaN(parsedLen)) contentLength = parsedLen;
                    }
                }
            }

            const lowerCt = contentType.toLowerCase();
            const fmtByCt = detectFormatFromContentType(contentType);
            const fmtByUrl = detectFormatFromUrl(lower);
            let finalFmt = fmtByCt || fmtByUrl;

            if (!finalFmt && details.type === "media" && lowerCt.indexOf("text/html") === -1) {
                finalFmt = "PROGRESSIVE";
            }

            const saved = requestMetaById.get(details.requestId);
            const fallbackRef = details.originUrl || details.documentUrl || "";
            const headersMap = saved ? saved.headers : headersArrayToMap([], fallbackRef);

            if (finalFmt) {
                activeMediaContextUntilTs = Date.now() + 60000;
                reportMedia(
                    url,
                    finalFmt,
                    headersMap,
                    fmtByCt ? "webrequest_content_type" : (details.type === "media" ? "webrequest_media_tag" : "webrequest_response_url"),
                    details.originUrl || "",
                    details.documentUrl || ""
                );
                return headersModified ? { responseHeaders: respHeaders } : {};
            }

            // Magic-bytes fallback for extensionless disguised XHR / other / media manifests (runs unconditionally)
            if (browser.webRequest.filterResponseData &&
                (details.type === "xmlhttprequest" || details.type === "other" || details.type === "media")) {
                const isNonMediaTextOrStructured =
                    lowerCt.indexOf("json") !== -1 ||
                    lowerCt.indexOf("javascript") !== -1 ||
                    lowerCt.indexOf("ecmascript") !== -1 ||
                    lowerCt.indexOf("text/css") !== -1 ||
                    lowerCt.indexOf("text/xml") !== -1 ||
                    lowerCt.indexOf("text/html") !== -1 ||
                    lowerCt.indexOf("font/") !== -1 ||
                    lowerCt.indexOf("image/") !== -1 ||
                    lowerCt.indexOf("protobuf") !== -1 ||
                    lowerCt.indexOf("woff") !== -1;

                if (!isNonMediaTextOrStructured && (contentLength < 0 || contentLength <= 2097152)) {
                    try {
                        const filter = browser.webRequest.filterResponseData(details.requestId);
                        let inspected = false;

                        filter.ondata = function(event) {
                            try {
                                if (!inspected && event.data && event.data.byteLength > 0) {
                                    inspected = true;
                                    const sampleLen = Math.min(event.data.byteLength, 128);
                                    const u8 = new Uint8Array(event.data, 0, sampleLen);
                                    const snippet = new TextDecoder("utf-8").decode(u8);

                                    if (snippet.trimStart().startsWith("#EXTM3U")) {
                                        reportMedia(url, "HLS", headersMap, "webrequest_m3u8_magic", details.originUrl || "", details.documentUrl || "");
                                    } else if (snippet.indexOf("<MPD") !== -1) {
                                        reportMedia(url, "DASH", headersMap, "webrequest_mpd_magic", details.originUrl || "", details.documentUrl || "");
                                    } else if (sampleLen >= 8 && u8[4] === 0x66 && u8[5] === 0x74 && u8[6] === 0x79 && u8[7] === 0x70) {
                                        reportMedia(url, "PROGRESSIVE", headersMap, "webrequest_mp4_magic", details.originUrl || "", details.documentUrl || "");
                                    }
                                }
                            } catch (e) {}
                            try {
                                filter.write(event.data);
                                filter.disconnect();
                            } catch (e) {
                                try { filter.close(); } catch (e2) {}
                            }
                        };

                        filter.onstop = function() {
                            try { filter.close(); } catch (e) {}
                        };

                        filter.onerror = function() {
                            try { filter.close(); } catch (e) {}
                        };
                    } catch (e) {}
                }
            }

            return headersModified ? { responseHeaders: respHeaders } : {};
        },
        {
            urls: ["<all_urls>"],
            types: ["main_frame", "sub_frame", "xmlhttprequest", "media", "object", "other"]
        },
        ["blocking", "responseHeaders"]
    );

    // 3. Messages from Isolated Content Script Sandbox
    browser.runtime.onMessage.addListener(function(msg, sender) {
        if (!msg || !msg.type) return;

        if (msg.type === "reset_session" || msg.action === "reset") {
            resetSnifferSession();
            return;
        }

        if (msg.type === "cs_get_remote_config") {
            if (latestRemoteBrowserConfig) {
                if (sender && sender.tab && sender.tab.id) {
                    browser.tabs.sendMessage(sender.tab.id, {
                        type: "cs_set_remote_config",
                        config: latestRemoteBrowserConfig,
                        zoomPercent: currentZoomPercent
                    }).catch(function() {});
                }
            } else {
                sendToNative({ type: "get_remote_config" });
            }
            return Promise.resolve({
                config: latestRemoteBrowserConfig,
                zoomPercent: currentZoomPercent,
                aggressiveExtractorMode: aggressiveExtractorMode
            });
        }

        if (msg.type === "cs_media_found") {
            const rawUrl = msg.url || "";
            const finalUrl = normalizeMediaUrl(rawUrl);
            if (isAudioOnlyUrl(finalUrl)) {
                return;
            }
            const ref = msg.pageUrl || (sender && sender.url) || "";
            const orig = extractOrigin(ref);
            const headers = {};
            if (ref) headers["Referer"] = ref;
            if (orig) headers["Origin"] = orig;
            if (navigator.userAgent) headers["User-Agent"] = navigator.userAgent;
            if (msg.cookie) {
                headers["Cookie"] = msg.cookie;
            } else {
                const host = extractHost(ref);
                if (host && cookieByHost.has(host)) {
                    headers["Cookie"] = cookieByHost.get(host);
                }
            }

            sendToNative({
                type: "media_found",
                url: finalUrl,
                format: msg.format || detectFormatFromUrl(finalUrl.toLowerCase()) || "HLS",
                source: msg.source || "content_script",
                originUrl: ref,
                documentUrl: ref,
                durationSec: msg.durationSec || 0,
                resolution: msg.resolution || "",
                headers: headers,
                subtitles: Array.from(capturedSubtitles.values())
            });
        } else if (msg.type === "cs_subtitle_found") {
            reportSubtitle(msg.url, msg.lang || "", msg.label || "");
        } else if (msg.type === "cs_iframe_detected") {
            const ref = msg.pageUrl || (sender && sender.url) || "";
            const orig = extractOrigin(ref);
            if (ref && msg.url) {
                rememberIframeReferer(msg.url, ref);
            }
            const headers = {};
            if (ref) headers["Referer"] = ref;
            if (orig) headers["Origin"] = orig;
            if (navigator.userAgent) headers["User-Agent"] = navigator.userAgent;

            const ifHost = extractHost(msg.url);
            const refHost = extractHost(ref);
            const fallbackCookie = msg.cookie ||
                (ifHost && cookieByHost.get(ifHost)) ||
                (refHost && cookieByHost.get(refHost)) ||
                "";

            const dispatchIframe = function(cookieStr) {
                if (cookieStr) {
                    headers["Cookie"] = cookieStr;
                }
                sendToNative({
                    type: "iframe_detected",
                    url: msg.url,
                    parentUrl: ref,
                    source: msg.source || "dom_iframe",
                    headers: headers
                });
            };

            if (msg.url && browser.cookies && typeof browser.cookies.getAll === "function") {
                try {
                    browser.cookies.getAll({ url: msg.url }).then(function(cookies) {
                        const pairs = [];
                        if (Array.isArray(cookies)) {
                            for (let i = 0; i < cookies.length; i++) {
                                const c = cookies[i];
                                if (c && c.name) {
                                    pairs.push(c.name + "=" + (c.value || ""));
                                }
                            }
                        }
                        const joined = pairs.join("; ");
                        dispatchIframe(joined || fallbackCookie);
                    }).catch(function() {
                        dispatchIframe(fallbackCookie);
                    });
                } catch (e) {
                    dispatchIframe(fallbackCookie);
                }
            } else {
                dispatchIframe(fallbackCookie);
            }
        } else if (msg.type === "cs_page_meta") {
            sendToNative({
                type: "page_meta",
                pageUrl: msg.pageUrl || (sender && sender.url) || "",
                posterUrl: msg.posterUrl || ""
            });
        } else if (msg.type === "cs_tap_target") {
            sendToNative({
                type: "tap_target",
                x: msg.x,
                y: msg.y,
                vw: msg.vw,
                vh: msg.vh,
                reason: msg.reason || "visual_play"
            });
        } else if (msg.type === "cs_ui_action" && msg.action) {
            sendToNative({
                type: "ui_action",
                action: String(msg.action)
            });
        } else if (msg.type === "cs_yt_open" && msg.videoId) {
            sendToNative({
                type: "yt_open",
                videoId: String(msg.videoId),
                title: String(msg.title || ""),
                channelName: String(msg.channelName || ""),
                queue: Array.isArray(msg.queue) ? msg.queue : []
            });
        }
    });

    sendToNative({ type: "ext_ready", ts: Date.now() });
})();

