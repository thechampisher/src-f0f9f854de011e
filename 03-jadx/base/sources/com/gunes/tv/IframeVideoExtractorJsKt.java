package com.gunes.tv;

import android.net.Uri;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewParent;
import android.webkit.ValueCallback;
import android.webkit.WebView;
import androidx.core.app.NotificationCompat;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.CopyOnWriteArrayList;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.collections.MapsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.IntRange;
import kotlin.ranges.RangesKt;
import kotlin.sequences.Sequence;
import kotlin.sequences.SequencesKt;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import okhttp3.internal.url._UrlKt;
import org.json.JSONArray;
import org.json.JSONTokener;
import org.mozilla.geckoview.TranslationsController;

/* JADX INFO: compiled from: IframeVideoExtractorJs.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000.\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u000e\u001a\f\u0010\u0002\u001a\u00020\u0001*\u00020\u0003H\u0000\u001a\b\u0010\u0004\u001a\u00020\u0001H\u0000\u001a\f\u0010\u0005\u001a\u00020\u0001*\u00020\u0003H\u0000\u001a\f\u0010\u0006\u001a\u00020\u0001*\u00020\u0003H\u0000\u001a\u0014\u0010\u0007\u001a\u00020\b*\u00020\u00032\u0006\u0010\t\u001a\u00020\nH\u0001\u001a$\u0010\u000b\u001a\u00020\b*\u00020\u00032\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\rH\u0000\u001a\u001c\u0010\u000f\u001a\u00020\b*\u00020\u00032\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0010\u001a\u00020\u0001H\u0000\u001a\u0016\u0010\u0011\u001a\u00020\b*\u00020\u00032\b\u0010\t\u001a\u0004\u0018\u00010\nH\u0000\u001a\u0014\u0010\u0012\u001a\u00020\u0013*\u00020\u00032\u0006\u0010\u0014\u001a\u00020\u0001H\u0000\u001a\u0014\u0010\u0015\u001a\u00020\u0013*\u00020\u00032\u0006\u0010\u0014\u001a\u00020\u0001H\u0000\u001a\f\u0010\u0016\u001a\u00020\b*\u00020\u0003H\u0000\u001a\f\u0010\u0017\u001a\u00020\b*\u00020\u0003H\u0000\u001a\f\u0010\u0018\u001a\u00020\b*\u00020\u0003H\u0000\u001a\f\u0010\u0019\u001a\u00020\b*\u00020\u0003H\u0000\u001a\u0012\u0010\u001a\u001a\u00020\u00012\b\u0010\u001b\u001a\u0004\u0018\u00010\u0001H\u0002\u001a\u0014\u0010\u001c\u001a\u00020\b*\u00020\u00032\u0006\u0010\u001d\u001a\u00020\u0001H\u0000\u001a\u0014\u0010\u001e\u001a\u00020\b*\u00020\u00032\u0006\u0010\u001f\u001a\u00020\u0001H\u0000\u001a\u0014\u0010 \u001a\u00020\b*\u00020\u00032\u0006\u0010\u001f\u001a\u00020\u0001H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000¨\u0006!"}, d2 = {"TAG", "", "buildViewportExpansionHelpersJs", "Lcom/gunes/tv/IframeVideoExtractor;", "buildAntiPopUpShieldJs", "buildDeepMediaHooksJs", "buildAutoPlayBypassJs", "installDebugTouchProbe", "", "view", "Landroid/webkit/WebView;", "logTapProbe", "x", "", "y", "logPageStructure", "stage", "inspectForSuspiciousScriptPage", "isSuspiciousTopLevelNavigation", "", ImagesContract.URL, "isTelemetryOrAnalyticsUrl", "handleSuspiciousScriptPage", "startJavaScriptScanning", "scheduleNextJsScan", "executeJsScan", "unquoteEvaluateJsResult", "raw", "onVideoUrlsFound", "jsonResults", "extractUrlsFromString", "text", "extractFollowUpPagesFromString", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class IframeVideoExtractorJsKt {
    private static final String TAG = "IframeExtractor";

    public static final void installDebugTouchProbe(IframeVideoExtractor iframeVideoExtractor, WebView view) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(view, "view");
    }

    public static final String buildViewportExpansionHelpersJs(IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        return "function isViewportVisible(el) {\n    if (!el) return false;\n    try {\n        var style = window.getComputedStyle(el);\n        if (!style || style.display === 'none' || style.visibility === 'hidden' || style.opacity === '0') {\n            return false;\n        }\n        var rect = el.getBoundingClientRect();\n        return rect.width > 3 && rect.height > 3;\n    } catch (e) {\n        return false;\n    }\n}\n\nfunction describeViewportNode(el) {\n    if (!el) return 'null';\n    return [\n        (el.tagName || '').toLowerCase(),\n        el.id ? ('#' + el.id) : '',\n        el.className ? ('.' + String(el.className).replace(/\\s+/g, '.').substring(0, 80)) : ''\n    ].join('');\n}\n\nfunction applyViewportFullscreenShell() {\n    try {\n        document.documentElement.style.margin = '0';\n        document.documentElement.style.padding = '0';\n        document.documentElement.style.width = '100vw';\n        document.documentElement.style.height = '100vh';\n        document.documentElement.style.overflow = 'hidden';\n        document.documentElement.style.background = '#000';\n    } catch (e) {}\n\n    try {\n        document.body.style.margin = '0';\n        document.body.style.padding = '0';\n        document.body.style.width = '100vw';\n        document.body.style.height = '100vh';\n        document.body.style.minHeight = '100vh';\n        document.body.style.overflow = 'hidden';\n        document.body.style.background = '#000';\n    } catch (e) {}\n}\n\nfunction findNestedMediaNode(el) {\n    if (!el) return null;\n\n    var isValidMedia = function(node) {\n        if (!node) return false;\n        var t = (node.tagName || '').toLowerCase();\n        if (t === 'video') return true;\n        if (t === 'iframe' || t === 'embed' || t === 'object') {\n            var s = node.getAttribute('src') || node.src || '';\n            return s.indexOf('http') === 0 || s.indexOf('//') === 0;\n        }\n        return false;\n    };\n\n    if (isValidMedia(el)) return el;\n\n    try {\n        var children = el.querySelectorAll('video, iframe, embed, object');\n        for (var ci = 0; ci < children.length; ci++) {\n            if (isValidMedia(children[ci])) return children[ci];\n        }\n    } catch (e) {}\n\n    return null;\n}\n\nfunction findViewportRoot(el) {\n    if (!el) return null;\n\n    var best = el;\n    var current = el;\n    var depth = 0;\n\n    while (current && current.parentElement && current.parentElement !== document.body &&\n        current.parentElement !== document.documentElement && depth < 6) {\n        var parent = current.parentElement;\n        var descriptor = ((parent.id || '') + ' ' + (parent.className || '')).toLowerCase();\n        var rect = parent.getBoundingClientRect();\n\n        if (/(player|video|live|broadcast|stream|embed|watch|jw|rmp|dplayer|vjs|plyr)/.test(descriptor) ||\n            (rect.width >= window.innerWidth * 0.4 && rect.height >= Math.max(56, window.innerHeight * 0.14))) {\n            best = parent;\n        }\n\n        current = parent;\n        depth++;\n    }\n\n    return best;\n}\n\nfunction tryRequestFullscreenFor(el, reason) {\n    if (!el) return false;\n\n    try {\n        var fullscreenFn = el.requestFullscreen ||\n            el.webkitRequestFullscreen ||\n            el.mozRequestFullScreen ||\n            el.msRequestFullscreen;\n        if (typeof fullscreenFn === 'function') {\n            var result = fullscreenFn.call(el);\n            if (result && typeof result.catch === 'function') {\n                result.catch(function() {});\n            }\n            console.log('auto_action:fullscreen-request:' + reason + ':' + describeViewportNode(el));\n            return true;\n        }\n    } catch (e) {}\n\n    return false;\n}\n\nfunction expandElementTree(el, reason) {\n    if (!el) return null;\n\n    var media = findNestedMediaNode(el);\n    if (!media) return null; // İçi boş/src'siz placeholder elementleri tam ekran yapıp ekranı kilitleme!\n\n    var root = findViewportRoot(media) || media;\n\n    applyViewportFullscreenShell();\n\n    try {\n        root.scrollIntoView({ block: 'center', inline: 'center', behavior: 'instant' });\n    } catch (e) {}\n\n    try {\n        var rootStyle = root.style;\n        rootStyle.position = 'fixed';\n        rootStyle.inset = '0';\n        rootStyle.left = '0';\n        rootStyle.top = '0';\n        rootStyle.width = '100vw';\n        rootStyle.height = '100vh';\n        rootStyle.minWidth = '100vw';\n        rootStyle.minHeight = '100vh';\n        rootStyle.maxWidth = '100vw';\n        rootStyle.maxHeight = '100vh';\n        rootStyle.margin = '0';\n        rootStyle.padding = '0';\n        rootStyle.border = 'none';\n        rootStyle.transform = 'none';\n        rootStyle.display = 'block';\n        rootStyle.visibility = 'visible';\n        rootStyle.opacity = '1';\n        rootStyle.overflow = 'hidden';\n        rootStyle.background = '#000';\n        rootStyle.zIndex = '2147483646';\n        root.setAttribute('data-video-extractor-expanded', '1');\n    } catch (e) {}\n\n    var current = media;\n    var depth = 0;\n    while (current && current !== root && depth < 8) {\n        try {\n            current.style.position = 'absolute';\n            current.style.inset = '0';\n            current.style.left = '0';\n            current.style.top = '0';\n            current.style.width = '100%';\n            current.style.height = '100%';\n            current.style.minWidth = '100%';\n            current.style.minHeight = '100%';\n            current.style.maxWidth = '100%';\n            current.style.maxHeight = '100%';\n            current.style.margin = '0';\n            current.style.padding = '0';\n            current.style.border = 'none';\n            current.style.transform = 'none';\n            current.style.display = 'block';\n            current.style.visibility = 'visible';\n            current.style.opacity = '1';\n            current.style.background = '#000';\n        } catch (e) {}\n\n        current = current.parentElement;\n        depth++;\n    }\n\n    try {\n        media.style.position = 'absolute';\n        media.style.inset = '0';\n        media.style.left = '0';\n        media.style.top = '0';\n        media.style.width = '100%';\n        media.style.height = '100%';\n        media.style.maxWidth = '100%';\n        media.style.maxHeight = '100%';\n        media.style.border = 'none';\n        media.style.background = '#000';\n        media.style.objectFit = 'contain';\n    } catch (e) {}\n\n    if ((media.tagName || '').toLowerCase() === 'video') {\n        try {\n            media.controls = true;\n            media.playsInline = true;\n        } catch (e) {}\n    }\n\n    tryRequestFullscreenFor(media, reason);\n    console.log('auto_action:expand:' + reason + ':' + describeViewportNode(root));\n    return root;\n}\n\nfunction pickLargestViewportMedia() {\n    var selectors = [\n        'video',\n        'iframe[src*=\"player\"]',\n        'iframe[src*=\"stream\"]',\n        'iframe[src*=\"video\"]',\n        'iframe[src*=\"embed\"]',\n        '[id*=\"player\"]',\n        '[class*=\"player\"]',\n        '#live',\n        '[id*=\"live\"]',\n        '[class*=\"broadcast\"]'\n    ];\n    var best = null;\n\n    selectors.forEach(function(selector, index) {\n        try {\n            document.querySelectorAll(selector).forEach(function(el) {\n                if (!isViewportVisible(el)) return;\n                var rect = el.getBoundingClientRect();\n                if (rect.width < window.innerWidth * 0.25 || rect.height < 32) return;\n\n                var area = rect.width * rect.height;\n                var score = (index * 1000000) - area;\n                if (!best || score < best.score) {\n                    best = { el: el, reason: selector, score: score };\n                }\n            });\n        } catch (e) {}\n    });\n\n    return best;\n}";
    }

    public static final String buildAntiPopUpShieldJs() {
        return "(function() {\n    if (window.__antiPopUpShieldInstalled) return;\n    window.__antiPopUpShieldInstalled = true;\n\n    // 0. Stealth Anti-Detection & DevTools Neutralization Cloak\n    try {\n        var noop = function() {};\n        var dummyDetector = {\n            isDevToolOpened: function() { return false; },\n            isRunning: false,\n            isDetecting: false,\n            isOpen: false,\n            paused: true,\n            addListener: noop,\n            removeListener: noop,\n            launch: noop,\n            stop: noop,\n            destroy: noop,\n            close: noop,\n            checkWindowSizeUneven: function() { return false; }\n        };\n        window.DisableDevtool = function() { return dummyDetector; };\n        window.DisableDevtool.isDevToolOpened = function() { return false; };\n        window.DisableDevtool.isRunning = false;\n        window.DisableDevtool.stop = noop;\n        window.DisableDevtool.close = noop;\n        window.devtoolsDetector = dummyDetector;\n    } catch(e) {}\n\n    try {\n        window.checkWindowSizeUneven = function() { return false; };\n        var sW = (window.screen && window.screen.width) ? window.screen.width : 1920;\n        var sH = (window.screen && window.screen.height) ? window.screen.height : 1080;\n        Object.defineProperty(window, 'outerWidth', { get: function() { return window.innerWidth || sW; }, configurable: true });\n        Object.defineProperty(window, 'outerHeight', { get: function() { return window.innerHeight || sH; }, configurable: true });\n    } catch(e) {}\n\n    try {\n        Object.defineProperty(navigator, 'webdriver', { get: function() { return false; }, configurable: true });\n    } catch(e) {}\n\n    try {\n        window.close = function() {};\n        window.history.back = function() {};\n    } catch(e) {}\n\n    // 1. window.open neutralization\n    window.adbon = 0;\n    var originalOpen = window.open;\n    window.open = function(url, target, features) {\n        try {\n            console.log('popup_blocked:' + (url || ''));\n        } catch (e) {}\n        return {\n            closed: false,\n            close: function() { this.closed = true; },\n            focus: function() {},\n            blur: function() {},\n            postMessage: function() {},\n            location: {\n                href: url || '',\n                replace: function() {},\n                assign: function() {}\n            },\n            document: {\n                write: function() {},\n                writeln: function() {},\n                open: function() {},\n                close: function() {}\n            }\n        };\n    };\n\n    // 2. Dialog traps neutralization\n    try {\n        window.alert = function(msg) { console.log('alert_blocked:' + (msg || '')); };\n        window.confirm = function(msg) { console.log('confirm_blocked:' + (msg || '')); return true; };\n        window.prompt = function(msg, def) { console.log('prompt_blocked:' + (msg || '')); return def || null; };\n    } catch (e) {}\n\n    // 3. Unload traps neutralization\n    try {\n        window.onbeforeunload = null;\n        Object.defineProperty(window, 'onbeforeunload', {\n            configurable: true,\n            get: function() { return null; },\n            set: function() {}\n        });\n    } catch (e) {}\n\n    // 4. Clickjacking overlay & target=\"_blank\" hijacking prevention\n    try {\n        document.addEventListener('click', function(e) {\n            var el = e.target;\n            while (el && el !== document) {\n                if (el.tagName === 'A') {\n                    var href = el.href || el.getAttribute('href') || '';\n                    var target = el.getAttribute('target') || el.target || '';\n                    if (target === '_blank') {\n                        console.log('blank_link_intercepted:' + href);\n                        el.removeAttribute('target');\n                        el.target = '_self';\n                    }\n                }\n                el = el.parentElement;\n            }\n        }, true);\n    } catch (e) {}\n\n    // 5. Sweep and remove full-screen invisible overlays\n    function sweepInvisibleOverlays() {\n        try {\n            var candidates = document.querySelectorAll('div, a, span, section');\n            for (var i = 0; i < candidates.length; i++) {\n                var el = candidates[i];\n                var style = window.getComputedStyle(el);\n                if (!style) continue;\n                var pos = style.position;\n                if (pos === 'fixed' || pos === 'absolute') {\n                    var z = parseInt(style.zIndex, 10) || 0;\n                    if (z >= 999) {\n                        var rect = el.getBoundingClientRect();\n                        if (rect.width >= window.innerWidth * 0.75 && rect.height >= window.innerHeight * 0.75) {\n                            if (!el.querySelector('video') && !el.querySelector('iframe') && !el.querySelector('embed')) {\n                                var op = parseFloat(style.opacity);\n                                var bg = style.backgroundColor || '';\n                                var isTransparent = op === 0 || bg.indexOf('rgba(0, 0, 0, 0)') !== -1 || bg === 'transparent';\n                                if (isTransparent || (el.tagName === 'A' && el.getAttribute('target') === '_blank')) {\n                                    el.style.pointerEvents = 'none';\n                                    el.style.display = 'none';\n                                    el.remove();\n                                    console.log('overlay_clickjack_removed:' + (el.tagName || '') + '.' + (el.className || ''));\n                                }\n                            }\n                        }\n                    }\n                }\n            }\n        } catch (e) {}\n    }\n    sweepInvisibleOverlays();\n    setInterval(sweepInvisibleOverlays, 2000);\n})();";
    }

    public static final String buildDeepMediaHooksJs(IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        return "(function() {\n    if (window.__deepMediaHooksInstalled) return;\n    window.__deepMediaHooksInstalled = true;\n\n    // 1. WebSocket Hook\n    try {\n        var OriginalWebSocket = window.WebSocket;\n        if (OriginalWebSocket && !OriginalWebSocket.__hooked) {\n            var HookedWebSocket = function(url, protocols) {\n                try {\n                    console.log('ws_url:' + url);\n                } catch (e) {}\n                var ws = protocols !== undefined ? new OriginalWebSocket(url, protocols) : new OriginalWebSocket(url);\n\n                try {\n                    ws.addEventListener('message', function(event) {\n                        try {\n                            var data = event.data;\n                            if (typeof data === 'string') {\n                                if (data.indexOf('.m3u8') !== -1 || data.indexOf('.mpd') !== -1 ||\n                                    data.indexOf('.mp4') !== -1 || data.indexOf('/hls/') !== -1 ||\n                                    data.indexOf('playlist') !== -1 || data.indexOf('manifest') !== -1) {\n                                    console.log('ws_payload:' + data.substring(0, 1000));\n                                }\n                            }\n                        } catch (e) {}\n                    });\n                } catch (e) {}\n\n                return ws;\n            };\n            HookedWebSocket.prototype = OriginalWebSocket.prototype;\n            HookedWebSocket.CONNECTING = OriginalWebSocket.CONNECTING;\n            HookedWebSocket.OPEN = OriginalWebSocket.OPEN;\n            HookedWebSocket.CLOSING = OriginalWebSocket.CLOSING;\n            HookedWebSocket.CLOSED = OriginalWebSocket.CLOSED;\n            HookedWebSocket.__hooked = true;\n            window.WebSocket = HookedWebSocket;\n        }\n    } catch (e) {}\n\n    // 2. HTMLMediaElement.prototype.src Setter Hook\n    try {\n        var originalMediaSrcDesc = Object.getOwnPropertyDescriptor(HTMLMediaElement.prototype, 'src');\n        if (originalMediaSrcDesc && originalMediaSrcDesc.set && !HTMLMediaElement.prototype.__srcHooked) {\n            var originalSet = originalMediaSrcDesc.set;\n            Object.defineProperty(HTMLMediaElement.prototype, 'src', {\n                get: function() {\n                    return originalMediaSrcDesc.get ? originalMediaSrcDesc.get.call(this) : this.getAttribute('src');\n                },\n                set: function(val) {\n                    try {\n                        if (val && typeof val === 'string' && !val.startsWith('blob:')) {\n                            console.log('video_src_prop:' + val);\n                        }\n                    } catch (e) {}\n                    return originalSet.call(this, val);\n                },\n                configurable: true,\n                enumerable: true\n            });\n            HTMLMediaElement.prototype.__srcHooked = true;\n        }\n\n        var origSetAttribute = HTMLMediaElement.prototype.setAttribute;\n        if (origSetAttribute && !HTMLMediaElement.prototype.__setAttrHooked) {\n            HTMLMediaElement.prototype.setAttribute = function(name, val) {\n                try {\n                    if (name && name.toLowerCase() === 'src' && val && !String(val).startsWith('blob:')) {\n                        console.log('video_src_prop:' + val);\n                    }\n                } catch (e) {}\n                return origSetAttribute.apply(this, arguments);\n            };\n            HTMLMediaElement.prototype.__setAttrHooked = true;\n        }\n\n        // HTMLSourceElement.prototype.src Setter Hook\n        var origSourceSrcDesc = Object.getOwnPropertyDescriptor(HTMLSourceElement.prototype, 'src');\n        if (origSourceSrcDesc && origSourceSrcDesc.set && !HTMLSourceElement.prototype.__srcHooked) {\n            var origSourceSet = origSourceSrcDesc.set;\n            Object.defineProperty(HTMLSourceElement.prototype, 'src', {\n                get: function() {\n                    return origSourceSrcDesc.get ? origSourceSrcDesc.get.call(this) : this.getAttribute('src');\n                },\n                set: function(val) {\n                    try {\n                        if (val && typeof val === 'string' && !val.startsWith('blob:')) {\n                            console.log('video_src_prop:' + val);\n                        }\n                    } catch (e) {}\n                    return origSourceSet.call(this, val);\n                },\n                configurable: true,\n                enumerable: true\n            });\n            HTMLSourceElement.prototype.__srcHooked = true;\n        }\n    } catch (e) {}\n\n    // 3. window.eval Unpacker Hook\n    try {\n        var originalEval = window.eval;\n        if (originalEval && !window.eval.__hooked) {\n            window.eval = function(code) {\n                try {\n                    if (typeof code === 'string' && (\n                        code.indexOf('.m3u8') !== -1 ||\n                        code.indexOf('.mp4') !== -1 ||\n                        code.indexOf('.mpd') !== -1 ||\n                        code.indexOf('/hls/') !== -1 ||\n                        code.indexOf('master') !== -1 ||\n                        code.indexOf('playlist') !== -1 ||\n                        code.indexOf('source') !== -1 ||\n                        code.indexOf('stream') !== -1 ||\n                        code.indexOf('file') !== -1 ||\n                        code.indexOf('p,a,c,k,e,d') !== -1\n                    )) {\n                        console.log('eval_unpacked:' + code.substring(0, 1500));\n                    }\n                } catch (e) {}\n                return originalEval.apply(this, arguments);\n            };\n            window.eval.__hooked = true;\n        }\n    } catch (e) {}\n\n    // 4. URL.createObjectURL MediaSource Hook\n    try {\n        var origCreateObjectURL = URL.createObjectURL;\n        if (origCreateObjectURL && !URL.__createObjectURLHooked) {\n            URL.createObjectURL = function(obj) {\n                var blobUrl = origCreateObjectURL.apply(this, arguments);\n                try {\n                    if (typeof MediaSource !== 'undefined' && obj instanceof MediaSource) {\n                        console.log('mediasource_attached:' + blobUrl);\n                    }\n                } catch (e) {}\n                return blobUrl;\n            };\n            URL.__createObjectURLHooked = true;\n        }\n    } catch (e) {}\n\n    // 5. Third-Party Player Hooks (Hls.js, JWPlayer, Video.js)\n    try {\n        function hookHlsInstance() {\n            if (window.Hls && window.Hls.prototype && !window.Hls.prototype.__hooked) {\n                window.Hls.prototype.__hooked = true;\n                var origLoadSource = window.Hls.prototype.loadSource;\n                window.Hls.prototype.loadSource = function(url) {\n                    try {\n                        if (url && typeof url === 'string') {\n                            console.log('hls_load_source:' + url);\n                        }\n                    } catch (e) {}\n                    return origLoadSource.apply(this, arguments);\n                };\n            }\n        }\n        hookHlsInstance();\n        if (!window.Hls) {\n            var _hls = undefined;\n            try {\n                Object.defineProperty(window, 'Hls', {\n                    configurable: true,\n                    enumerable: true,\n                    get: function() { return _hls; },\n                    set: function(val) {\n                        _hls = val;\n                        hookHlsInstance();\n                    }\n                });\n            } catch (e) {}\n        }\n    } catch (e) {}\n\n    try {\n        function hookJw() {\n            if (typeof window.jwplayer === 'function' && !window.jwplayer.__deepHooked) {\n                var origJw = window.jwplayer;\n                window.jwplayer = function(id) {\n                    var player = origJw.apply(this, arguments);\n                    if (player && player.setup && !player.__setupHooked) {\n                        player.__setupHooked = true;\n                        var origSetup = player.setup;\n                        player.setup = function(config) {\n                            try {\n                                if (config) {\n                                    if (config.file) console.log('player_hook_src:' + config.file);\n                                    if (Array.isArray(config.sources)) {\n                                        config.sources.forEach(function(s) {\n                                            if (s && s.file) console.log('player_hook_src:' + s.file);\n                                        });\n                                    }\n                                    if (Array.isArray(config.playlist)) {\n                                        config.playlist.forEach(function(item) {\n                                            if (item && item.file) console.log('player_hook_src:' + item.file);\n                                            if (item && Array.isArray(item.sources)) {\n                                                item.sources.forEach(function(s) {\n                                                    if (s && s.file) console.log('player_hook_src:' + s.file);\n                                                });\n                                            }\n                                        });\n                                    }\n                                    if (Array.isArray(config.tracks)) {\n                                        config.tracks.forEach(function(t) {\n                                            if (t && t.file) console.log('sub_jw:' + t.file + '|' + (t.label || t.language || ''));\n                                        });\n                                    }\n                                }\n                            } catch (e) {}\n                            return origSetup.apply(this, arguments);\n                        };\n                    }\n                    return player;\n                };\n                window.jwplayer.__deepHooked = true;\n                for (var key in origJw) {\n                    try { window.jwplayer[key] = origJw[key]; } catch(e) {}\n                }\n            }\n        }\n        hookJw();\n        if (!window.jwplayer) {\n            var _jw = undefined;\n            try {\n                Object.defineProperty(window, 'jwplayer', {\n                    configurable: true,\n                    enumerable: true,\n                    get: function() { return _jw; },\n                    set: function(val) {\n                        _jw = val;\n                        hookJw();\n                    }\n                });\n            } catch (e) {}\n        }\n    } catch (e) {}\n\n    try {\n        function hookVideoJs() {\n            if (typeof window.videojs === 'function' && !window.videojs.__deepHooked) {\n                var origVjs = window.videojs;\n                window.videojs = function() {\n                    var player = origVjs.apply(this, arguments);\n                    if (player && player.src && !player.__srcHooked) {\n                        player.__srcHooked = true;\n                        var origSrc = player.src;\n                        player.src = function(newSrc) {\n                            try {\n                                if (typeof newSrc === 'string') {\n                                    console.log('player_hook_src:' + newSrc);\n                                } else if (newSrc && newSrc.src) {\n                                    console.log('player_hook_src:' + newSrc.src);\n                                }\n                            } catch (e) {}\n                            return origSrc.apply(this, arguments);\n                        };\n                    }\n                    return player;\n                };\n                window.videojs.__deepHooked = true;\n                for (var key in origVjs) {\n                    window.videojs[key] = origVjs[key];\n                }\n            }\n        }\n        hookVideoJs();\n    } catch (e) {}\n})();";
    }

    public static final String buildAutoPlayBypassJs(IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        return "(function() {\n    if (window.__autoPlayBypassInstalled) return;\n    window.__autoPlayBypassInstalled = true;\n\n    // 1. Unblock AudioContext\n    try {\n        var AudioContextClass = window.AudioContext || window.webkitAudioContext;\n        if (AudioContextClass) {\n            var origConstructor = AudioContextClass;\n            window.AudioContext = function() {\n                var ctx = new origConstructor();\n                if (ctx.state === 'suspended') {\n                    ctx.resume().catch(function() {});\n                }\n                return ctx;\n            };\n            window.AudioContext.prototype = origConstructor.prototype;\n        }\n    } catch (e) {}\n\n    // 2. Auto Play Bypass Helper (Ses kesintisini engelleyerek başlat)\n    function triggerVideoPlay(video) {\n        if (!video) return;\n        try {\n            video.muted = false;\n            video.volume = 1.0;\n            video.removeAttribute('muted');\n            video.playsInline = true;\n            video.autoplay = true;\n            video.setAttribute('playsinline', '');\n            video.setAttribute('autoplay', '');\n\n            var promise = video.play();\n            if (promise !== undefined) {\n                promise.catch(function(err) {\n                    console.log('play_promise_err:' + (err && err.message ? err.message : err));\n                    try {\n                        video.muted = true;\n                        var p2 = video.play();\n                        if (p2 && typeof p2.then === 'function') {\n                            p2.then(function() {\n                                setTimeout(function() {\n                                    try {\n                                        video.muted = false;\n                                        video.volume = 1.0;\n                                        video.removeAttribute('muted');\n                                    } catch(e) {}\n                                }, 400);\n                            }).catch(function() {});\n                        }\n                    } catch(e) {}\n                    ['mouseover', 'mousedown', 'mouseup', 'click'].forEach(function(evName) {\n                        var ev = new MouseEvent(evName, { bubbles: true, cancelable: true, view: window });\n                        video.dispatchEvent(ev);\n                    });\n                });\n            }\n        } catch (e) {}\n    }\n\n    // Apply to any video found\n    var videos = document.querySelectorAll('video');\n    for (var i = 0; i < videos.length; i++) {\n        triggerVideoPlay(videos[i]);\n    }\n\n    // 3. Bilinen popüler video oynatıcı kütüphanelerini tetikle\n    try {\n        if (typeof window.jwplayer === 'function') {\n            try { window.jwplayer().play(); } catch(e) {}\n        }\n        if (typeof window.videojs === 'function') {\n            try {\n                var vjsEls = document.querySelectorAll('.video-js');\n                for (var j = 0; j < vjsEls.length; j++) {\n                    var player = window.videojs(vjsEls[j]);\n                    if (player && typeof player.play === 'function') player.play();\n                }\n            } catch(e) {}\n        }\n        if (window.player && typeof window.player.play === 'function') {\n            try { window.player.play(); } catch(e) {}\n        }\n        if (window.dp && typeof window.dp.play === 'function') {\n            try { window.dp.play(); } catch(e) {}\n        }\n        if (window.fluidPlayer && typeof window.fluidPlayer.play === 'function') {\n            try { window.fluidPlayer.play(); } catch(e) {}\n        }\n    } catch(e) {}\n\n    // 4. Oynatıcı butonları ve başlatma katmanlarına tıkla\n    try {\n        var playSelectors = [\n            '.removePlayer',\n            '.alertCenter',\n            '.alertCenter div',\n            '.removePlayer svg',\n            '#cstk',\n            '#cstk iframe',\n            'iframe[src*=\"dplayer\"]',\n            'iframe[src*=\"iframe.php\"]',\n            '[onclick*=\"openPlayer\"]',\n            '[onclick*=\"removePlayer\"]',\n            '[class*=\"removePlayer\" i]',\n            '[class*=\"alertCenter\" i]',\n            '.vjs-big-play-button',\n            '.jw-display-icon-container',\n            '.dplayer-play-icon',\n            '.fp-play',\n            '.plyr__control--overlaid',\n            '#mPlayerFd',\n            '.before-player',\n            '.play-wrapper',\n            '.play-btn',\n            '.play-button',\n            '.btn-play',\n            '.jw-icon-playback',\n            'button[aria-label*=\"Play\" i]',\n            'button[aria-label*=\"Oynat\" i]',\n            'button[title*=\"Play\" i]',\n            'button[title*=\"Oynat\" i]',\n            '[class*=\"play-button\" i]',\n            '[class*=\"big-play\" i]',\n            '[id*=\"play\" i]',\n            '.play-trigger',\n            '.click-to-play',\n            '.player-poster',\n            '.player-overlay'\n        ];\n        for (var s = 0; s < playSelectors.length; s++) {\n            var btns = document.querySelectorAll(playSelectors[s]);\n            for (var b = 0; b < btns.length; b++) {\n                try {\n                    btns[b].click();\n                    var evt = new MouseEvent('click', { bubbles: true, cancelable: true, view: window });\n                    btns[b].dispatchEvent(evt);\n                } catch(e) {}\n            }\n        }\n\n        // 5. Iframe'lere oynatma mesajı ilet\n        var iframes = document.querySelectorAll('iframe');\n        for (var m = 0; m < iframes.length; m++) {\n            try {\n                if (iframes[m].contentWindow) {\n                    iframes[m].contentWindow.postMessage('{\"event\":\"command\",\"func\":\"playVideo\",\"args\":\"\"}', '*');\n                    iframes[m].contentWindow.postMessage({ type: 'play' }, '*');\n                    iframes[m].contentWindow.postMessage({ action: 'play' }, '*');\n                }\n            } catch(e) {}\n        }\n    } catch(e) {}\n})();";
    }

    private static final boolean installDebugTouchProbe$lambda$0(IframeVideoExtractor iframeVideoExtractor, WebView webView, View view, MotionEvent motionEvent) {
        ViewParent parent;
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            ViewParent parent2 = view.getParent();
            if (parent2 != null) {
                parent2.requestDisallowInterceptTouchEvent(true);
            }
            Log.d(TAG, "Touch probe DOWN x=" + ((int) motionEvent.getX()) + " y=" + ((int) motionEvent.getY()) + " page=" + StringsKt.take(iframeVideoExtractor.getCurrentPageUrl(), 120));
        } else if ((actionMasked == 1 || actionMasked == 3) && (parent = view.getParent()) != null) {
            parent.requestDisallowInterceptTouchEvent(false);
        }
        return false;
    }

    public static final void logTapProbe(IframeVideoExtractor iframeVideoExtractor, WebView view, float f, float f2) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(view, "view");
        view.evaluateJavascript(StringsKt.trimIndent("\n            (function(rawX, rawY) {\n                function describe(el) {\n                    if (!el) return null;\n                    var rect = el.getBoundingClientRect();\n                    return {\n                        tag: (el.tagName || '').toLowerCase(),\n                        id: el.id || '',\n                        cls: (el.className || '').toString().trim().substring(0, 140),\n                        text: (el.innerText || el.textContent || '').trim().replace(/\\s+/g, ' ').substring(0, 100),\n                        pointer: (window.getComputedStyle(el).pointerEvents || ''),\n                        z: (window.getComputedStyle(el).zIndex || ''),\n                        rect: {\n                            l: Math.round(rect.left),\n                            t: Math.round(rect.top),\n                            w: Math.round(rect.width),\n                            h: Math.round(rect.height)\n                        }\n                    };\n                }\n\n                var x = rawX;\n                var y = rawY;\n                var top = document.elementFromPoint(x, y);\n                var stack = [];\n                if (document.elementsFromPoint) {\n                    stack = document.elementsFromPoint(x, y).slice(0, 6).map(describe);\n                }\n\n                console.log('tap_probe:' + JSON.stringify({\n                    x: Math.round(x),\n                    y: Math.round(y),\n                    top: describe(top),\n                    stack: stack\n                }));\n            })(" + f + ", " + f2 + ");\n        "), null);
    }

    public static final void logPageStructure(IframeVideoExtractor iframeVideoExtractor, WebView view, String stage) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(view, "view");
        Intrinsics.checkNotNullParameter(stage, "stage");
        view.evaluateJavascript(StringsKt.trimIndent("\n            (function(stageName) {\n                function isVisible(el) {\n                    if (!el) return false;\n                    var style = window.getComputedStyle(el);\n                    if (!style || style.display === 'none' || style.visibility === 'hidden' || style.opacity === '0') {\n                        return false;\n                    }\n                    var rect = el.getBoundingClientRect();\n                    return rect.width > 3 && rect.height > 3;\n                }\n\n                function describe(el) {\n                    if (!el) return null;\n                    var rect = el.getBoundingClientRect();\n                    var style = window.getComputedStyle(el);\n                    return {\n                        tag: (el.tagName || '').toLowerCase(),\n                        id: el.id || '',\n                        cls: (el.className || '').toString().trim().substring(0, 120),\n                        src: (el.src || '').substring(0, 180),\n                        text: (el.innerText || el.textContent || '').trim().replace(/\\s+/g, ' ').substring(0, 80),\n                        z: style.zIndex || '',\n                        pos: style.position || '',\n                        pointer: style.pointerEvents || '',\n                        rect: {\n                            l: Math.round(rect.left),\n                            t: Math.round(rect.top),\n                            w: Math.round(rect.width),\n                            h: Math.round(rect.height)\n                        }\n                    };\n                }\n\n                var overlays = Array.from(document.querySelectorAll('div, section, aside, dialog, iframe'))\n                    .filter(function(el) {\n                        if (!isVisible(el)) return false;\n                        var style = window.getComputedStyle(el);\n                        var rect = el.getBoundingClientRect();\n                        var zIndex = parseInt(style.zIndex || '0', 10) || 0;\n                        var coversScreen = rect.width >= window.innerWidth * 0.45 && rect.height >= window.innerHeight * 0.2;\n                        return coversScreen && (style.position === 'fixed' || style.position === 'absolute' || zIndex >= 999);\n                    })\n                    .slice(0, 8)\n                    .map(describe);\n\n                var iframes = Array.from(document.querySelectorAll('iframe'))\n                    .filter(isVisible)\n                    .slice(0, 8)\n                    .map(describe);\n\n                var buttons = Array.from(document.querySelectorAll('button, a, [role=\"button\"], input[type=\"button\"], input[type=\"submit\"]'))\n                    .filter(isVisible)\n                    .slice(0, 12)\n                    .map(describe);\n\n                var centerStack = [];\n                if (document.elementsFromPoint) {\n                    centerStack = document.elementsFromPoint(window.innerWidth / 2, window.innerHeight / 2)\n                        .slice(0, 6)\n                        .map(describe);\n                }\n\n                console.log('dom_summary:' + JSON.stringify({\n                    stage: stageName,\n                    url: location.href,\n                    title: document.title,\n                    iframeCount: document.querySelectorAll('iframe').length,\n                    buttonCount: buttons.length,\n                    iframes: iframes,\n                    overlays: overlays,\n                    center: centerStack\n                }));\n            })('" + StringsKt.replace$default(StringsKt.replace$default(stage, "\\", "\\\\", false, 4, (Object) null), "'", "\\'", false, 4, (Object) null) + "');\n        "), null);
    }

    public static final void inspectForSuspiciousScriptPage(IframeVideoExtractor iframeVideoExtractor, WebView webView) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        if (webView != null) {
            webView.evaluateJavascript("(function() {\n    try {\n        var body = document.body;\n        if (!body) return;\n\n        var text = (body.innerText || body.textContent || '')\n            .trim()\n            .replace(/\\s+/g, ' ');\n        var preview = text.slice(0, 600);\n        var iframeCount = document.querySelectorAll('iframe').length;\n        var videoCount = document.querySelectorAll('video').length;\n        var preLikeCount = document.querySelectorAll('pre, code, textarea').length;\n        var bodyChildren = body.children ? body.children.length : 0;\n\n        var rawScriptPrefix =\n            /^(\\(?function\\b|!\\s*function\\b|\\(\\(\\)\\s*=>|\\(\\s*function\\s*\\()/.test(preview) ||\n            preview.indexOf(\"var c={\") >= 0;\n        var popupTerms =\n            /(popup_enabled|bar_enabled|overlay_enabled|cookie_days|limited-time deal|claim your discount|custom_css|elz-bar|document\\.createElement|window\\.open)/i\n                .test(preview);\n\n        var looksLikeScriptPage =\n            iframeCount === 0 &&\n            videoCount === 0 &&\n            preview.length > 160 &&\n            (rawScriptPrefix && (popupTerms || preLikeCount > 0 || bodyChildren <= 3));\n\n        if (looksLikeScriptPage) {\n            console.log('script_page:' + JSON.stringify({\n                url: location.href,\n                iframeCount: iframeCount,\n                videoCount: videoCount,\n                preLikeCount: preLikeCount,\n                bodyChildren: bodyChildren,\n                preview: preview\n            }));\n        }\n    } catch (e) {}\n})();", null);
        }
    }

    public static final boolean isSuspiciousTopLevelNavigation(IframeVideoExtractor iframeVideoExtractor, String url) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (IframeVideoExtractorWebViewKt.isAdUrl(iframeVideoExtractor, lowerCase)) {
            return true;
        }
        List<String> ad_video_domains = IframeVideoExtractorConstantsKt.getAD_VIDEO_DOMAINS();
        if (!(ad_video_domains instanceof Collection) || !ad_video_domains.isEmpty()) {
            Iterator<T> it = ad_video_domains.iterator();
            while (it.hasNext()) {
                if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) it.next(), false, 2, (Object) null)) {
                    return true;
                }
            }
        }
        if (isTelemetryOrAnalyticsUrl(iframeVideoExtractor, url)) {
            return true;
        }
        String str = lowerCase;
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "/cdn-cgi/content?id=", false, 2, (Object) null)) {
            return true;
        }
        List<String> non_video_extensions = IframeVideoExtractorConstantsKt.getNON_VIDEO_EXTENSIONS();
        if (!(non_video_extensions instanceof Collection) || !non_video_extensions.isEmpty()) {
            for (String str2 : non_video_extensions) {
                if (!StringsKt.endsWith$default(lowerCase, str2, false, 2, (Object) null)) {
                    if (!StringsKt.contains$default((CharSequence) str, (CharSequence) (str2 + "?"), false, 2, (Object) null)) {
                        if (StringsKt.contains$default((CharSequence) str, (CharSequence) (str2 + "&"), false, 2, (Object) null)) {
                        }
                    }
                }
                return true;
            }
        }
        String lowerCase2 = IframeVideoExtractorWebViewKt.extractDomain(iframeVideoExtractor, iframeVideoExtractor.getCurrentPageUrl()).toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        String lowerCase3 = IframeVideoExtractorWebViewKt.extractDomain(iframeVideoExtractor, url).toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
        boolean z = (StringsKt.isBlank(lowerCase2) || StringsKt.isBlank(lowerCase3) || Intrinsics.areEqual(lowerCase2, lowerCase3)) ? false : true;
        boolean z2 = StringsKt.contains$default((CharSequence) str, (CharSequence) "/embed", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/player", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/watch", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "stream", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "iframe", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "relay.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "source", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) ".m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) ".mpd", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) ".mp4", false, 2, (Object) null);
        List listListOf = CollectionsKt.listOf((Object[]) new String[]{FirebaseAnalytics.Param.DISCOUNT, "claim", NotificationCompat.CATEGORY_PROMO, TranslationsController.RuntimeTranslation.OFFER, "deal", "sales", "popup", "interstitial", "banner", "subscribe", "push", "notification", "click"});
        if (z && !z2) {
            List list = listListOf;
            if (!(list instanceof Collection) || !list.isEmpty()) {
                Iterator it2 = list.iterator();
                while (it2.hasNext()) {
                    if (StringsKt.contains$default((CharSequence) str, (CharSequence) it2.next(), false, 2, (Object) null)) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    public static final boolean isTelemetryOrAnalyticsUrl(IframeVideoExtractor iframeVideoExtractor, String url) {
        String lowerCase;
        String str = "";
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        String lowerCase2 = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        try {
            String host = Uri.parse(url).getHost();
            if (host != null) {
                lowerCase = host.toLowerCase(Locale.ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            } else {
                lowerCase = null;
            }
            if (lowerCase != null) {
                str = lowerCase;
            }
        } catch (Exception unused) {
        }
        String str2 = str;
        if (StringsKt.isBlank(str2)) {
            return false;
        }
        List<String> telemetry_host_keywords = IframeVideoExtractorConstantsKt.getTELEMETRY_HOST_KEYWORDS();
        if (!(telemetry_host_keywords instanceof Collection) || !telemetry_host_keywords.isEmpty()) {
            Iterator<T> it = telemetry_host_keywords.iterator();
            while (it.hasNext()) {
                if (StringsKt.contains$default((CharSequence) str2, (CharSequence) it.next(), false, 2, (Object) null)) {
                    return true;
                }
            }
        }
        String str3 = lowerCase2;
        if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "/partnerpixels", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/analytics.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "analytics.php?", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/sodar/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/gampad/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/pagead/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/rmkt/collect", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/ccm/collect", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/bao-csm/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/aps-comm/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/trc/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "fundingchoices", false, 2, (Object) null)) {
            return true;
        }
        return (StringsKt.contains$default((CharSequence) str2, (CharSequence) "analytics", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "tracker", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "metrics", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "telemetry", false, 2, (Object) null)) && (StringsKt.contains$default((CharSequence) str3, (CharSequence) "/collect", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/watch/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/watch?", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/clmap/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/pixel", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "/tag.js", false, 2, (Object) null));
    }

    public static final void handleSuspiciousScriptPage(final IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        if (iframeVideoExtractor.getIsExtracted()) {
            return;
        }
        final String currentPageUrl = iframeVideoExtractor.getCurrentPageUrl();
        if (StringsKt.isBlank(currentPageUrl) || StringsKt.equals(currentPageUrl, iframeVideoExtractor.getLastBlockedScriptPageUrl(), true)) {
            return;
        }
        iframeVideoExtractor.setLastBlockedScriptPageUrl$app_release(currentPageUrl);
        IframeVideoExtractorNavigationKt.markFollowUpUrlAsBlocked(iframeVideoExtractor, currentPageUrl, "script_page");
        String activeFollowUpTargetUrl = iframeVideoExtractor.getActiveFollowUpTargetUrl();
        if (activeFollowUpTargetUrl != null) {
            if (StringsKt.equals(activeFollowUpTargetUrl, currentPageUrl, true)) {
                activeFollowUpTargetUrl = null;
            }
            if (activeFollowUpTargetUrl != null) {
                IframeVideoExtractorNavigationKt.markFollowUpUrlAsBlocked(iframeVideoExtractor, activeFollowUpTargetUrl, "script_page:source");
            }
        }
        iframeVideoExtractor.setActiveFollowUpTargetUrl$app_release(null);
        Log.w(TAG, "ğŸš« Script benzeri popup sayfasi tespit edildi: " + StringsKt.take(currentPageUrl, 160));
        iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorJsKt$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                IframeVideoExtractorJsKt.handleSuspiciousScriptPage$lambda$2(iframeVideoExtractor, currentPageUrl);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleSuspiciousScriptPage$lambda$2(IframeVideoExtractor iframeVideoExtractor, String str) {
        Object next;
        WebView webView = iframeVideoExtractor.getWebView();
        if (webView == null) {
            return;
        }
        try {
            webView.stopLoading();
            if (webView.canGoBack()) {
                Log.d(TAG, "â†©ï¸\u008f Script sayfasindan geri donuluyor");
                webView.goBack();
                return;
            }
            Iterator it = CollectionsKt.asReversedMutable(iframeVideoExtractor.getVisitedPageUrls$app_release()).iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (StringsKt.equals((String) next, str, true));
            String iframeUrl = (String) next;
            if (iframeUrl == null) {
                iframeUrl = iframeVideoExtractor.getIframeUrl();
            }
            if (StringsKt.isBlank(iframeUrl) || StringsKt.equals(iframeUrl, str, true)) {
                return;
            }
            Log.d(TAG, "â†©ï¸\u008f Script sayfasindan fallback URL'e donuluyor: " + StringsKt.take(iframeUrl, 160));
            if (StringsKt.equals(iframeUrl, iframeVideoExtractor.getIframeUrl(), true) && !iframeVideoExtractor.getInitialRequestHeaders$app_release().isEmpty()) {
                webView.loadUrl(iframeUrl, iframeVideoExtractor.getInitialRequestHeaders$app_release());
            } else {
                webView.loadUrl(iframeUrl);
            }
        } catch (Exception e) {
            Log.e(TAG, "âš ï¸\u008f Script sayfasindan geri donus hatasi: " + e.getMessage(), e);
        }
    }

    public static final void startJavaScriptScanning(final IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        if (iframeVideoExtractor.getIsExtracted() || iframeVideoExtractor.getJavascriptScanningStarted()) {
            return;
        }
        iframeVideoExtractor.setJavascriptScanningStarted$app_release(true);
        iframeVideoExtractor.setJsScanCount$app_release(0);
        iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorJsKt$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                IframeVideoExtractorJsKt.startJavaScriptScanning$lambda$0(iframeVideoExtractor);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startJavaScriptScanning$lambda$0(IframeVideoExtractor iframeVideoExtractor) {
        if (iframeVideoExtractor.getIsExtracted()) {
            return;
        }
        iframeVideoExtractor.setJsScanCount$app_release(iframeVideoExtractor.getJsScanCount() + 1);
        Log.d(TAG, "🔎 JavaScript tarama #" + iframeVideoExtractor.getJsScanCount() + "/45");
        executeJsScan(iframeVideoExtractor);
        scheduleNextJsScan(iframeVideoExtractor);
    }

    public static final void scheduleNextJsScan(final IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        if (iframeVideoExtractor.getIsExtracted() || iframeVideoExtractor.getJsScanCount() >= 45) {
            return;
        }
        iframeVideoExtractor.getMainHandler().postDelayed(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorJsKt$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                IframeVideoExtractorJsKt.scheduleNextJsScan$lambda$0(iframeVideoExtractor);
            }
        }, 2000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void scheduleNextJsScan$lambda$0(IframeVideoExtractor iframeVideoExtractor) {
        if (iframeVideoExtractor.getIsExtracted()) {
            return;
        }
        iframeVideoExtractor.setJsScanCount$app_release(iframeVideoExtractor.getJsScanCount() + 1);
        Log.d(TAG, "🔎 JavaScript tarama #" + iframeVideoExtractor.getJsScanCount() + "/45");
        executeJsScan(iframeVideoExtractor);
        scheduleNextJsScan(iframeVideoExtractor);
    }

    public static final void executeJsScan(final IframeVideoExtractor iframeVideoExtractor) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        WebView webView = iframeVideoExtractor.getWebView();
        if (webView != null) {
            webView.evaluateJavascript("(function() {\n    var results = [];\n\n    function decodeUnicodeEscapes(str) {\n        if (!str || typeof str !== \"string\") return \"\";\n        try {\n            return str.replace(/\\\\u([0-9a-fA-F]{4})/g, function(match, grp) {\n                return String.fromCharCode(parseInt(grp, 16));\n            });\n        } catch (e) {\n            return str;\n        }\n    }\n\n    function emitLabeledSubtitle(rawUrl, label, source) {\n        if (!rawUrl) return;\n        var cleaned = String(rawUrl).replace(/\\\\\\//g, '/').trim();\n        if (!/\\.(vtt|srt|ass)(?:\\?|$)/i.test(cleaned)) return;\n\n        try {\n            cleaned = new URL(cleaned, location.href).href;\n        } catch (e) {\n            if (cleaned.indexOf('//') === 0) cleaned = 'https:' + cleaned;\n        }\n\n        results.push((source || 'sub_jw') + ':' + cleaned + '|' + (decodeUnicodeEscapes(label) || 'Unknown'));\n    }\n\n    function extractPlayerjsSubtitleConfig(text) {\n        if (!text) return;\n\n        var configRegex = /[\"']subtitle[\"']\\s*:\\s*[\"']([^\"']+)[\"']/gi;\n        var configMatch;\n        while ((configMatch = configRegex.exec(text)) !== null) {\n            var configValue = configMatch[1] || '';\n            configValue.split(',').forEach(function(item) {\n                var part = String(item || '').trim();\n                if (!part) return;\n\n                var label = 'Unknown';\n                var rawUrl = part;\n                var labelMatch = part.match(/^\\s*\\[([^\\]]+)\\]\\s*(.+)$/);\n                if (labelMatch) {\n                    label = labelMatch[1] || label;\n                    rawUrl = labelMatch[2] || rawUrl;\n                }\n\n                emitLabeledSubtitle(rawUrl, label, 'sub_jw');\n            });\n        }\n    }\n\n    function extractJsonTracks(text) {\n        if (!text) return;\n        var trackPairRegex1 = /[\"'](?:file|src)[\"']\\s*:\\s*[\"']([^\"']+\\.(?:vtt|srt|ass)[^\"']*)[\"'][\\s\\S]{0,160}?[\"']label[\"']\\s*:\\s*[\"']([^\"']+)[\"']/gi;\n        var m1;\n        while ((m1 = trackPairRegex1.exec(text)) !== null) {\n            emitLabeledSubtitle(m1[1], m1[2], 'sub_track');\n        }\n        var trackPairRegex2 = /[\"']label[\"']\\s*:\\s*[\"']([^\"']+)[\"'][\\s\\S]{0,160}?[\"'](?:file|src)[\"']\\s*:\\s*[\"']([^\"']+\\.(?:vtt|srt|ass)[^\"']*)[\"']/gi;\n        var m2;\n        while ((m2 = trackPairRegex2.exec(text)) !== null) {\n            emitLabeledSubtitle(m2[2], m2[1], 'sub_track');\n        }\n    }\n\n    // JSON Sayfası / Raw JSON Tespiti (DPlayer / Playlist API Yanıtı)\n    try {\n        var bodyEl = document.body;\n        var rawBodyText = ((bodyEl && (bodyEl.innerText || bodyEl.textContent)) || '').trim();\n        if (rawBodyText.length > 20 && (rawBodyText.charAt(0) === '{' || rawBodyText.indexOf('\"playlist\"') !== -1 || rawBodyText.indexOf('\"sources\"') !== -1)) {\n            try {\n                var parsedJson = JSON.parse(rawBodyText);\n                function scanJsonObj(node) {\n                    if (!node) return;\n                    if (typeof node === 'string') {\n                        if (node.indexOf('http') === 0 && (node.indexOf('.m3u8') !== -1 || node.indexOf('.mp4') !== -1 || node.indexOf('m.php') !== -1 || node.indexOf('.php?') !== -1)) {\n                            results.push('dplayer_json:' + node);\n                        }\n                        return;\n                    }\n                    if (Array.isArray(node)) {\n                        for (var ni = 0; ni < node.length; ni++) scanJsonObj(node[ni]);\n                        return;\n                    }\n                    if (typeof node === 'object') {\n                        if (node.file && typeof node.file === 'string') {\n                            results.push('dplayer_json:' + node.file);\n                        }\n                        if (node.url && typeof node.url === 'string') {\n                            results.push('dplayer_json:' + node.url);\n                        }\n                        if (node.src && typeof node.src === 'string') {\n                            results.push('dplayer_json:' + node.src);\n                        }\n                        for (var k in node) {\n                            if (typeof node[k] === 'object') scanJsonObj(node[k]);\n                        }\n                    }\n                }\n                scanJsonObj(parsedJson);\n            } catch(jsonErr) {\n                var fileRegex = /\"file\"\\s*:\\s*\"([^\"]+)\"/gi;\n                var fileM;\n                while ((fileM = fileRegex.exec(rawBodyText)) !== null) {\n                    var fVal = (fileM[1] || '').replace(/\\\\\\//g, '/');\n                    if (fVal.indexOf('http') === 0) {\n                        results.push('dplayer_json:' + fVal);\n                    }\n                }\n            }\n        }\n    } catch(e) {}\n\n    // Orijinal kapsamlı video tarama (hiç dokunulmadı)\n    var videos = document.querySelectorAll('video');\n    for (var i = 0; i < videos.length; i++) {\n        var v = videos[i];\n        if (v.src && v.src.length > 0 && !v.src.startsWith('blob:')) {\n            results.push('video_src:' + v.src);\n        }\n        if (v.currentSrc && v.currentSrc.length > 0 && !v.currentSrc.startsWith('blob:')) {\n            results.push('video_currentSrc:' + v.currentSrc);\n        }\n    }\n\n    var sources = document.querySelectorAll('source');\n    for (var i = 0; i < sources.length; i++) {\n        var s = sources[i];\n        if (s.src && s.src.length > 0 && !s.src.startsWith('blob:')) {\n            results.push('source_src:' + s.src);\n        }\n    }\n\n\n\n    var iframes = document.querySelectorAll('iframe');\n    for (var i = 0; i < iframes.length; i++) {\n        var f = iframes[i];\n        var ifSrc = f.src || f.getAttribute('data-src') || f.getAttribute('data-lazy-src') || f.getAttribute('data-original') || f.getAttribute('data-url') || (f.dataset ? f.dataset.src : '');\n        if (ifSrc && ifSrc.length > 0 && ifSrc.indexOf('about:blank') === -1) {\n            if (f.tagName === 'IFRAME' && (!f.src || f.src.indexOf('http') !== 0) && ifSrc.indexOf('http') === 0) {\n                try { f.src = ifSrc; } catch(e) {}\n            }\n            if (ifSrc.indexOf('http') === 0) {\n                console.log('player_iframe_detected:' + ifSrc);\n            }\n            results.push('iframe_src:' + ifSrc);\n        }\n    }\n\n    // Değişken tarama\n    try { if (typeof file_code !== 'undefined') results.push('var_file_code:' + file_code); } catch(e) {}\n    try { if (typeof video_url !== 'undefined') results.push('var_video_url:' + video_url); } catch(e) {}\n    try { if (typeof source !== 'undefined' && typeof source === 'string' && source.indexOf('http') === 0) results.push('var_source:' + source); } catch(e) {}\n    try { if (typeof vidUrl !== 'undefined') results.push('var_vidUrl:' + vidUrl); } catch(e) {}\n    try { if (typeof streamUrl !== 'undefined') results.push('var_streamUrl:' + streamUrl); } catch(e) {}\n    try { if (typeof videoSrc !== 'undefined') results.push('var_videoSrc:' + videoSrc); } catch(e) {}\n    try { if (typeof hlsUrl !== 'undefined') results.push('var_hlsUrl:' + hlsUrl); } catch(e) {}\n    try { if (typeof mp4Url !== 'undefined') results.push('var_mp4Url:' + mp4Url); } catch(e) {}\n\n    // Universal __PLAYER__ config çözücü\n    try {\n        if (typeof window.__PLAYER__ === 'object' && window.__PLAYER__ !== null) {\n            if (window.__PLAYER__.stream && typeof window.__PLAYER__.stream === 'string' && window.__PLAYER__.stream.indexOf('http') === 0) {\n                console.log('xhr_response_video:' + window.__PLAYER__.stream);\n                results.push('var_streamUrl:' + window.__PLAYER__.stream);\n            }\n            if (Array.isArray(window.__PLAYER__.subs)) {\n                for (var si = 0; si < window.__PLAYER__.subs.length; si++) {\n                    var sItem = window.__PLAYER__.subs[si];\n                    if (sItem && sItem.src) {\n                        console.log('browser_track_sub:' + (sItem.lang || '') + '|' + (sItem.label || '') + '|' + sItem.src);\n                        results.push('sub_jw:' + sItem.src + '|' + (sItem.label || sItem.lang || ''));\n                    }\n                }\n            }\n        }\n    } catch(e) {}\n\n    // RapidVid / Imgscdn _p8 çözücü\n    try {\n        if (typeof window._p8 === 'string' && window._p8.length > 20) {\n            var rev = atob(window._p8.split('').reverse().join(''));\n            var key = \"K9L\";\n            var n = \"\";\n            for (var i = 0; i < rev.length; i++) {\n                var diff = (key.charCodeAt(i % 3) % 5) + 1;\n                n += String.fromCharCode(rev.charCodeAt(i) - diff);\n            }\n            var p8Data = JSON.parse(atob(n));\n            if (p8Data) {\n                var p8Stream = p8Data.tm || p8Data.cm;\n                if (p8Stream && p8Stream.indexOf('http') === 0) {\n                    results.push('var_streamUrl:' + p8Stream);\n                }\n                if (Array.isArray(p8Data.ct)) {\n                    for (var c = 0; c < p8Data.ct.length; c++) {\n                        var sub = p8Data.ct[c];\n                        if (sub && sub.file) results.push('sub_jw:' + sub.file + '|' + (sub.label || sub.language || ''));\n                    }\n                }\n            }\n        }\n    } catch(e) {}\n\n    // Evrensel global medya nesneleri tarayıcı\n    try {\n        for (var prop in window) {\n            try {\n                if (!window.hasOwnProperty(prop)) continue;\n                var obj = window[prop];\n                if (obj && typeof obj === 'object') {\n                    var streamCand = obj.stream || obj.videoUrl || obj.file || obj.src || obj.playbackUrl || '';\n                    if (streamCand && typeof streamCand === 'string' && streamCand.indexOf('http') === 0) {\n                        results.push('var_streamUrl:' + streamCand);\n                    }\n                }\n            } catch(e) {}\n        }\n    } catch(e) {}\n\n    // Dean Edwards Packer / Obfuscated Video Scripts Scanner (Tokvoy, Engifuosi, Fembed, Dood, etc.)\n    try {\n        function unpackDeanEdwards(scriptText) {\n            if (!scriptText || scriptText.indexOf('eval(function(p,a,c,k,e,') === -1) return null;\n            var match = scriptText.match(/eval\\(function\\(p,a,c,k,e,[rd]\\)\\{.+?return p\\}\\s*\\(\\s*'((?:[^'\\\\]|\\\\.)*)'\\s*,\\s*(\\d+)\\s*,\\s*(\\d+)\\s*,\\s*'((?:[^'\\\\]|\\\\.)*)'\\.split\\('\\|'\\)/);\n            if (!match) return null;\n            var p = match[1].replace(/\\\\'/g, \"'\").replace(/\\\\\\\\/g, \"\\\\\");\n            var a = parseInt(match[2], 10);\n            var c = parseInt(match[3], 10);\n            var k = match[4].split('|');\n            function encodeToken(c) {\n                return (c < a ? '' : encodeToken(Math.floor(c / a))) + ((c = c % a) > 35 ? String.fromCharCode(c + 29) : c.toString(36));\n            }\n            while (c--) {\n                if (k[c]) {\n                    p = p.replace(new RegExp('\\\\b' + encodeToken(c) + '\\\\b', 'g'), k[c]);\n                }\n            }\n            return p;\n        }\n\n        function extractStreamsFromUnpacked(unpackedText) {\n            if (!unpackedText) return;\n            var mediaMatches = unpackedText.match(/https?:\\/\\/[^\\s\"'\\\\]+\\.(?:m3u8|mp4)[^\\s\"'\\\\]*/gi);\n            if (mediaMatches) {\n                for (var mi = 0; mi < mediaMatches.length; mi++) {\n                    var cleanMedia = mediaMatches[mi].replace(/\\\\/g, '');\n                    results.push('unpacked_stream:' + cleanMedia);\n                }\n            }\n            var fileRegex = /[\"']?(?:file|src|stream)[\"']?\\s*:\\s*[\"']([^\"']+)[\"']/gi;\n            var fm;\n            while ((fm = fileRegex.exec(unpackedText)) !== null) {\n                var fVal = (fm[1] || '').replace(/\\\\/g, '').trim();\n                if (fVal.indexOf('http') === 0 && (fVal.indexOf('.m3u8') !== -1 || fVal.indexOf('.mp4') !== -1 || fVal.indexOf('master') !== -1 || fVal.indexOf('index') !== -1)) {\n                    results.push('unpacked_stream:' + fVal);\n                }\n            }\n        }\n\n        var allScripts = document.getElementsByTagName('script');\n        for (var si = 0; si < allScripts.length; si++) {\n            var sCode = allScripts[si].textContent || allScripts[si].innerText || '';\n            if (sCode.indexOf('eval(function(p,a,c,k,e,') !== -1) {\n                var unpacked = unpackDeanEdwards(sCode);\n                if (unpacked) {\n                    extractStreamsFromUnpacked(unpacked);\n                }\n            }\n        }\n    } catch(e) {}\n\n    // JW Player kapsamlı tarama & autoplay tetikleme\n    try {\n        if (typeof jwplayer !== 'undefined' && typeof jwplayer === 'function') {\n            var jwCandidates = [];\n            try { jwCandidates.push(jwplayer()); } catch(e) {}\n            try { jwCandidates.push(jwplayer(0)); } catch(e) {}\n            var pEls = document.querySelectorAll('[id*=\"player\"], [id*=\"video\"], .jwplayer, [data-jwplayer-id]');\n            for (var pi = 0; pi < pEls.length; pi++) {\n                if (pEls[pi].id) {\n                    try { jwCandidates.push(jwplayer(pEls[pi].id)); } catch(e) {}\n                }\n            }\n\n            for (var ji = 0; ji < jwCandidates.length; ji++) {\n                var jw = jwCandidates[ji];\n                if (!jw) continue;\n\n                if (typeof jw.play === 'function') {\n                    var jwState = typeof jw.getState === 'function' ? jw.getState() : '';\n                    if (jwState !== 'playing' && jwState !== 'buffering') {\n                        try { jw.play(); } catch(e) {}\n                    }\n                }\n\n                if (typeof jw.getPlaylistItem === 'function') {\n                    var item = jw.getPlaylistItem();\n                    if (item && item.file) results.push('jwplayer_file:' + item.file);\n                    if (item && Array.isArray(item.sources)) {\n                        for (var sj = 0; sj < item.sources.length; sj++) {\n                            if (item.sources[sj] && item.sources[sj].file) results.push('jwplayer_source:' + item.sources[sj].file);\n                        }\n                    }\n                }\n\n                if (typeof jw.getConfig === 'function') {\n                    var cfg = jw.getConfig();\n                    if (cfg) {\n                        if (cfg.file) results.push('jwplayer_file:' + cfg.file);\n                        if (Array.isArray(cfg.sources)) {\n                            for (var cs = 0; cs < cfg.sources.length; cs++) {\n                                if (cfg.sources[cs] && cfg.sources[cs].file) results.push('jwplayer_source:' + cfg.sources[cs].file);\n                            }\n                        }\n                        if (Array.isArray(cfg.playlist)) {\n                            for (var cp = 0; cp < cfg.playlist.length; cp++) {\n                                var pItem = cfg.playlist[cp];\n                                if (pItem && pItem.file) results.push('jwplayer_file:' + pItem.file);\n                                if (pItem && Array.isArray(pItem.sources)) {\n                                    for (var ps = 0; ps < pItem.sources.length; ps++) {\n                                        if (pItem.sources[ps] && pItem.sources[ps].file) results.push('jwplayer_source:' + pItem.sources[ps].file);\n                                    }\n                                }\n                            }\n                        }\n                    }\n                }\n            }\n        }\n    } catch(e) {}\n\n    // Universal play butonu tıklama (JWPlayer, VideoJS, genel play ikonları)\n    try {\n        var playBtns = document.querySelectorAll('.jw-display-icon-container, .jw-icon-display, .jw-preview, [aria-label=\"Play\"], .vjs-big-play-button');\n        playBtns.forEach(function(btn) {\n            try { btn.click(); } catch(e) {}\n        });\n    } catch(e) {}\n\n    // Video.js, Flowplayer, Plyr tarama\n    try {\n        if (typeof videojs !== 'undefined') {\n            var players = videojs.getAllPlayers();\n            for (var k = 0; k < players.length; k++) {\n                var tech = players[k].currentSrc();\n                if (tech && !tech.startsWith('blob:')) results.push('videojs_src:' + tech);\n            }\n        }\n    } catch(e) {}\n\n    try {\n        if (typeof flowplayer !== 'undefined') {\n            var fp = flowplayer();\n            if (fp && fp.video && fp.video.src) results.push('flowplayer_src:' + fp.video.src);\n        }\n    } catch(e) {}\n\n    try {\n        if (typeof Plyr !== 'undefined') {\n            var plyrInstances = document.querySelectorAll('.plyr');\n            plyrInstances.forEach(function(el) {\n                if (el.plyr && el.plyr.source) results.push('plyr_src:' + el.plyr.source);\n            });\n        }\n    } catch(e) {}\n\n    // Script içinden regex tarama\n    var scripts = document.querySelectorAll('script:not([src])');\n    for (var i = 0; i < scripts.length; i++) {\n        var text = scripts[i].textContent || '';\n        extractPlayerjsSubtitleConfig(text);\n        var m3u8Matches = text.match(/https?:\\/\\/[^\\s\"'<>\\]]+\\.m3u8[^\\s\"'<>\\]]*/gi);\n        if (m3u8Matches) {\n            for (var m = 0; m < m3u8Matches.length; m++) {\n                results.push('script_m3u8:' + m3u8Matches[m]);\n            }\n        }\n        var txtHlsMatches = text.match(/https?:\\/\\/[^\\s\"'<>\\]]+(?:\\/hls\\/[^\\s\"'<>\\]]+\\.txt|master\\.txt|playlist\\.txt|index\\.txt)[^\\s\"'<>\\]]*/gi);\n        if (txtHlsMatches) {\n            for (var th = 0; th < txtHlsMatches.length; th++) {\n                results.push('script_hls:' + txtHlsMatches[th]);\n            }\n        }\n        var mp4Matches = text.match(/https?:\\/\\/[^\\s\"'<>\\]]+\\.mp4[^\\s\"'<>\\]]*/gi);\n        if (mp4Matches) {\n            for (var n = 0; n < mp4Matches.length; n++) {\n                results.push('script_mp4:' + mp4Matches[n]);\n            }\n        }\n        var mpdMatches = text.match(/https?:\\/\\/[^\\s\"'<>\\]]+\\.mpd[^\\s\"'<>\\]]*/gi);\n        if (mpdMatches) {\n            for (var p = 0; p < mpdMatches.length; p++) {\n                results.push('script_mpd:' + mpdMatches[p]);\n            }\n        }\n\n        // Inline player config'lerinde escape edilmis altyazi objeleri olabilir:\n        // {\"file\":\"https:\\/\\/...\\/sub.vtt\",\"label\":\"Turkce\"}\n        var subtitlePairRegex = /[\"']file[\"']\\s*:\\s*[\"']((?:https?:)?(?:\\\\\\/\\\\\\/|\\/\\/)[^\"'<>]+\\.(?:vtt|srt)(?:\\?[^\"'<>]*)?)[\"'][\\s\\S]{0,160}?[\"']label[\"']\\s*:\\s*[\"']([^\"']+)[\"']/gi;\n        var subtitlePairMatch;\n        while ((subtitlePairMatch = subtitlePairRegex.exec(text)) !== null) {\n            var pairUrl = subtitlePairMatch[1] || '';\n            var pairLabel = subtitlePairMatch[2] || 'Unknown';\n            pairUrl = pairUrl.replace(/\\\\\\//g, '/');\n            if (pairUrl.indexOf('//') === 0) pairUrl = 'https:' + pairUrl;\n            results.push('sub_jw:' + pairUrl + '|' + pairLabel);\n        }\n\n        // file/label ciftini kacirsak bile escape edilmis ham .vtt/.srt linklerini yine yakala\n        var escapedSubtitleMatches = text.match(/(?:https?:)?(?:\\\\\\/\\\\\\/|\\/\\/)[^\\s\"'<>]+\\.(?:vtt|srt)(?:\\?[^\"'\\s<>]*)?/gi);\n        if (escapedSubtitleMatches) {\n            for (var q = 0; q < escapedSubtitleMatches.length; q++) {\n                var subUrl = escapedSubtitleMatches[q].replace(/\\\\\\//g, '/');\n                if (subUrl.indexOf('//') === 0) subUrl = 'https:' + subUrl;\n                results.push('sub_html:' + subUrl);\n            }\n        }\n    }\n\n    // data-* attribute tarama\n    var allElements = document.querySelectorAll('[data-src], [data-url], [data-video], [data-video_url], [data-embed], [data-frame], [data-file], [data-stream]');\n    allElements.forEach(function(el) {\n        ['data-src', 'data-url', 'data-video', 'data-video_url', 'data-embed', 'data-frame', 'data-file', 'data-stream'].forEach(function(attr) {\n            var val_x = el.getAttribute(attr);\n            if (val_x && val_x.indexOf('http') === 0) {\n                results.push('data_attr_' + attr + ':' + val_x);\n            }\n        });\n    });\n\n    // EK: JWPlayer tracks (altyazı için)\n    try {\n        if (typeof jwplayer !== 'undefined') {\n            var jw2 = jwplayer();\n            // 1. Playlist tracks\n            var pl = jw2.getPlaylist ? jw2.getPlaylist() : null;\n            if (pl && pl[0] && pl[0].tracks) {\n                pl[0].tracks.forEach(function(t) {\n                    if (t.file && (t.kind === 'captions' || t.kind === 'subtitles' || t.file.includes('.vtt') || t.file.includes('.srt') || t.file.includes('subtitle') || t.file.includes('caption'))) {\n                        var label = t.label || 'Unknown';\n                        results.push('sub_jw:' + t.file + '|' + label);\n                    }\n                });\n            }\n            // 2. getCaptionsList API — JWPlayer'ın yüklediği altyazıları doğrudan sorgula\n            if (jw2.getCaptionsList) {\n                var capList = jw2.getCaptionsList();\n                if (capList && capList.length > 0) {\n                    capList.forEach(function(c) {\n                        if (c.id && c.id !== 'off') {\n                            results.push('sub_jw_cap:' + (c.id || '') + '|' + (c.label || 'Unknown'));\n                        }\n                    });\n                }\n            }\n            // 3. getConfig tracks — setup config'inden oku\n            if (jw2.getConfig) {\n                   if (cfg && cfg.tracks) {\n                    cfg.tracks.forEach(function(t) {\n                        if (t.file && (t.kind === 'captions' || t.kind === 'subtitles' || t.file.includes('.vtt') || t.file.includes('.srt') || t.file.includes('subtitle') || t.file.includes('caption') || t.file.includes('.php'))) {\n                            var label = t.label || 'Unknown';\n                            results.push('sub_jw:' + t.file + '|' + label);\n                        }\n                    });\n                }\n            }\n        }\n    } catch(e) {}\n\n    // EK: <track> tag'leri tarama (HTML5 video altyazıları)\n    var tracks = document.querySelectorAll('track');\n    for (var ti = 0; ti < tracks.length; ti++) {\n        var tr = tracks[ti];\n        if (tr.src) {\n            emitLabeledSubtitle(tr.src, tr.label || tr.srclang || 'Unknown', 'sub_track');\n        }\n    }\n\n    // EK: HTML içinde gizli altyazı linkleri (escape edilmiş ve normal)\n    var html = (document.body && document.body.innerHTML) ||\n        (document.documentElement && document.documentElement.innerHTML) ||\n        '';\n    extractPlayerjsSubtitleConfig(html);\n    extractJsonTracks(html);\n    // 1. Normal (escape edilmemiş) .vtt/.srt URL'leri\n    var subtitleRegex = /(https?:)?\\/\\/[^\"'\\s<>]+\\.(vtt|srt)(\\?[^\"'\\s<>]+)?/gi;\n    var matches = html.match(subtitleRegex);\n    if (matches) {\n        matches.forEach(function(u) {\n            var full = u.startsWith('http') ? u : 'https:' + u;\n            results.push('sub_html:' + full);\n        });\n    }\n    // 2. Escape edilmiş (https:\\/\\/...\\/sub.vtt) formatındaki URL'ler — innerHTML'de\n    var escapedHtmlSubMatches = html.match(/(?:https?:)?(?:\\\\\\/\\\\\\/|\\\\\\/)[^\\s\"'<>]*\\.(?:vtt|srt)(?:\\?[^\"'\\s<>]*)?/gi);\n    if (escapedHtmlSubMatches) {\n        for (var eh = 0; eh < escapedHtmlSubMatches.length; eh++) {\n            var ehUrl = escapedHtmlSubMatches[eh].replace(/\\\\\\//g, '/');\n            if (ehUrl.indexOf('//') === 0) ehUrl = 'https:' + ehUrl;\n            if (ehUrl.indexOf('/') === 0 && ehUrl.indexOf('//') !== 0) continue;\n            results.push('sub_html:' + ehUrl);\n        }\n    }\n\n    // DPlayer / Raw JSON playlist tespiti (sayfada doğrudan JSON görünüyorsa veya DOM'da mevcutsa)\n    try {\n        var rawText = ((document.body && (document.body.innerText || document.body.textContent)) || '').trim();\n        if (rawText.indexOf('\"playlist\"') !== -1 || rawText.indexOf('\"sources\"') !== -1 || rawText.indexOf('m.php?v=') !== -1) {\n            var fileMatches = rawText.match(/\"file\"\\s*:\\s*\"(https?:\\\\?\\/\\\\?[^\"]+)\"/g);\n            if (fileMatches) {\n                for (var fmi = 0; fmi < fileMatches.length; fmi++) {\n                    var u = fileMatches[fmi].replace(/\"file\"\\s*:\\s*\"/, '').replace(/\"$/, '').replace(/\\\\/g, '');\n                    if (u && u.indexOf('http') === 0) {\n                        results.push('dplayer_json:' + u);\n                    }\n                }\n            }\n            var mPhpMatches = rawText.match(/https?:\\/\\/[^\\s\"'<>]+\\/m\\.php\\?[^\\s\"'<>]+/gi);\n            if (mPhpMatches) {\n                for (var mpi = 0; mpi < mPhpMatches.length; mpi++) {\n                    results.push('dplayer_json:' + mPhpMatches[mpi].replace(/\\\\/g, ''));\n                }\n            }\n        }\n    } catch(e) {}\n\n    // Medya Bulunamadı (Bunu bulamadık / Couldn't find this) kontrolü\n    try {\n        // SADECE görünür metni kontrol et (textContent KESİNLİKLE kullanılmamalı, script/bundle içeriğini okur!)\n        var bodyText = (document.body && typeof document.body.innerText === 'string') ? document.body.innerText.replace(/\\s+/g, ' ').trim() : '';\n        if (bodyText.length > 0) {\n            var isTrNotFound = (bodyText.indexOf('Bunu bulamadık') >= 0 || bodyText.indexOf('aradığınız medyayı bulamadık') >= 0) &&\n                               bodyText.indexOf('Sağlayıcılarımız arasında') >= 0;\n            var isEnNotFound = /searched across our providers and could(?:n'?t| not) find/i.test(bodyText);\n\n            if (isTrNotFound || isEnNotFound) {\n                var notFoundMsg = isTrNotFound ?\n                    'Sağlayıcılarımız arasında arama yaptık ve aradığınız medyayı bulamadık!' :\n                    'We searched across our providers and could not find the media you were looking for.';\n                results.push('media_not_found:' + notFoundMsg);\n            }\n        }\n    } catch(e) {}\n\n    return JSON.stringify(results);\n})();", new ValueCallback() { // from class: com.gunes.tv.IframeVideoExtractorJsKt$$ExternalSyntheticLambda8
                @Override // android.webkit.ValueCallback
                public final void onReceiveValue(Object obj) {
                    IframeVideoExtractorJsKt.executeJsScan$lambda$0(iframeVideoExtractor, (String) obj);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void executeJsScan$lambda$0(IframeVideoExtractor iframeVideoExtractor, String str) {
        String strUnquoteEvaluateJsResult = unquoteEvaluateJsResult(str);
        if (StringsKt.isBlank(strUnquoteEvaluateJsResult) || Intrinsics.areEqual(strUnquoteEvaluateJsResult, _UrlKt.PATH_SEGMENT_ENCODE_SET_URI) || Intrinsics.areEqual(strUnquoteEvaluateJsResult, AbstractJsonLexerKt.NULL)) {
            return;
        }
        onVideoUrlsFound(iframeVideoExtractor, strUnquoteEvaluateJsResult);
    }

    private static final String unquoteEvaluateJsResult(String str) {
        Object objM11376constructorimpl;
        String str2 = str;
        String str3 = "";
        if (str2 == null || StringsKt.isBlank(str2) || Intrinsics.areEqual(str, AbstractJsonLexerKt.NULL)) {
            return "";
        }
        if (!StringsKt.startsWith$default(str, "\"", false, 2, (Object) null) || !StringsKt.endsWith$default(str, "\"", false, 2, (Object) null) || str.length() < 2) {
            return str;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            Object objNextValue = new JSONTokener(str).nextValue();
            String string = objNextValue != null ? objNextValue.toString() : null;
            if (string != null) {
                str3 = string;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(str3);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        String strSubstring = str.substring(1, str.length() - 1);
        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = strSubstring;
        }
        return (String) objM11376constructorimpl;
    }

    public static final void onVideoUrlsFound(final IframeVideoExtractor iframeVideoExtractor, String jsonResults) {
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        String string;
        String str6;
        String str7;
        final String strSubstring;
        String str8 = "sub_html:";
        String str9 = "sub_track:";
        String str10 = "sub_jw_cap:";
        String str11 = "sub_jw:";
        String str12 = "media_not_found:";
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(jsonResults, "jsonResults");
        try {
            Log.d(TAG, "📨 JS'den URL'ler geldi: " + StringsKt.take(jsonResults, 500));
            JSONArray jSONArray = new JSONArray(jsonResults);
            boolean z = false;
            IntRange intRangeUntil = RangesKt.until(0, jSONArray.length());
            ArrayList arrayList = new ArrayList();
            Iterator<Integer> it = intRangeUntil.iterator();
            while (true) {
                str = null;
                if (!it.hasNext()) {
                    break;
                }
                String strOptString = jSONArray.optString(((IntIterator) it).nextInt());
                Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                String string2 = StringsKt.trim((CharSequence) strOptString).toString();
                str = StringsKt.isBlank(string2) ? null : string2;
                if (str != null) {
                    arrayList.add(str);
                }
            }
            ArrayList arrayList2 = arrayList;
            if (arrayList2.isEmpty()) {
                return;
            }
            Iterator it2 = arrayList2.iterator();
            while (it2.hasNext()) {
                String str13 = (String) it2.next();
                if (StringsKt.startsWith$default(str13, "dplayer_json:", z, 2, (Object) str)) {
                    final String string3 = StringsKt.trim((CharSequence) StringsKt.removePrefix(str13, (CharSequence) "dplayer_json:")).toString();
                    if (!StringsKt.isBlank(string3) && !isTelemetryOrAnalyticsUrl(iframeVideoExtractor, string3)) {
                        Log.d(TAG, "🎯 DPlayer/JSON video URL yakalandı: " + StringsKt.take(string3, 200));
                        iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorJsKt$$ExternalSyntheticLambda4
                            @Override // java.lang.Runnable
                            public final void run() {
                                IframeVideoExtractorJsKt.onVideoUrlsFound$lambda$1(string3, iframeVideoExtractor);
                            }
                        });
                    }
                } else if (StringsKt.startsWith$default(str13, "unpacked_stream:", z, 2, (Object) str)) {
                    final String string4 = StringsKt.trim((CharSequence) StringsKt.removePrefix(str13, (CharSequence) "unpacked_stream:")).toString();
                    if (!StringsKt.isBlank(string4) && !isTelemetryOrAnalyticsUrl(iframeVideoExtractor, string4)) {
                        Log.d(TAG, "🎯 Deobfuscated/Unpacked stream URL yakalandı: " + StringsKt.take(string4, 200));
                        iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorJsKt$$ExternalSyntheticLambda5
                            @Override // java.lang.Runnable
                            public final void run() {
                                IframeVideoExtractorJsKt.onVideoUrlsFound$lambda$2(iframeVideoExtractor, string4);
                            }
                        });
                    }
                } else if (StringsKt.startsWith$default(str13, str12, z, 2, (Object) str)) {
                    final String string5 = StringsKt.trim((CharSequence) StringsKt.removePrefix(str13, (CharSequence) str12)).toString();
                    Log.w(TAG, "🔍 Medya bulunamadı ekranı tespit edildi (tarama: " + iframeVideoExtractor.getJsScanCount() + "): " + string5);
                    if (iframeVideoExtractor.getJsScanCount() >= 12 && iframeVideoExtractor.getCapturedVideoUrls$app_release().isEmpty() && !iframeVideoExtractor.getCandidateValidationInProgress()) {
                        iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorJsKt$$ExternalSyntheticLambda6
                            @Override // java.lang.Runnable
                            public final void run() {
                                IframeVideoExtractorJsKt.onVideoUrlsFound$lambda$3(iframeVideoExtractor, string5);
                            }
                        });
                        z = false;
                    } else {
                        Log.d(TAG, "⏳ Medya bulunamadı sinyali ertelendi (tarama: " + iframeVideoExtractor.getJsScanCount() + "/12, yakalanan: " + iframeVideoExtractor.getCapturedVideoUrls$app_release().size() + ", doğrulama: " + iframeVideoExtractor.getCandidateValidationInProgress() + ")");
                        z = false;
                        str = null;
                    }
                } else {
                    it2 = it2;
                    if (StringsKt.startsWith$default(str13, str11, z, 2, (Object) str)) {
                        List listSplit$default = StringsKt.split$default((CharSequence) StringsKt.removePrefix(str13, (CharSequence) str11), new String[]{"|"}, false, 0, 6, (Object) null);
                        if (!listSplit$default.isEmpty()) {
                            str2 = str11;
                            str3 = str12;
                            if (StringsKt.startsWith$default((String) listSplit$default.get(0), "//", false, 2, (Object) null)) {
                                str4 = "https:" + listSplit$default.get(0);
                            } else {
                                str4 = (String) listSplit$default.get(0);
                            }
                            String str14 = (String) CollectionsKt.getOrNull(listSplit$default, 1);
                            String string6 = str14 != null ? StringsKt.trim((CharSequence) str14).toString() : null;
                            Pair pairGuessSubtitleLanguage$default = IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(str4, string6, null, 4, null);
                            String str15 = (String) pairGuessSubtitleLanguage$default.component1();
                            String str16 = (String) pairGuessSubtitleLanguage$default.component2();
                            String str17 = string6;
                            if (str17 == null || StringsKt.isBlank(str17) || IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(string6)) {
                                string6 = str16;
                            }
                            CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> capturedSubtitles$app_release = iframeVideoExtractor.getCapturedSubtitles$app_release();
                            if (!(capturedSubtitles$app_release instanceof Collection) || !capturedSubtitles$app_release.isEmpty()) {
                                Iterator<T> it3 = capturedSubtitles$app_release.iterator();
                                do {
                                    if (it3.hasNext()) {
                                    }
                                } while (!Intrinsics.areEqual(((IframeVideoExtractor.ExtractedSubtitle) it3.next()).getUrl(), str4));
                            }
                            IframeVideoExtractorNavigationKt.addSubtitleIfNew(iframeVideoExtractor, str4, string6, str15, "JWPlayer altyazı yakalandı");
                            Log.d(TAG, "📝 JWPlayer altyazı yakalandı: " + str4 + " (" + string6 + " / " + str15 + ")");
                            break;
                        }
                        it2 = it2;
                        z = false;
                        str = null;
                    } else {
                        str2 = str11;
                        str3 = str12;
                        String str18 = "Unknown";
                        if (StringsKt.startsWith$default(str13, str10, false, 2, (Object) null)) {
                            List listSplit$default2 = StringsKt.split$default((CharSequence) StringsKt.removePrefix(str13, (CharSequence) str10), new String[]{"|"}, false, 2, 2, (Object) null);
                            String str19 = (String) listSplit$default2.get(0);
                            String str20 = (String) CollectionsKt.getOrNull(listSplit$default2, 1);
                            if (str20 != null) {
                                str18 = str20;
                            }
                            Log.d(TAG, "📝 JWPlayer caption listesi: id=" + str19 + " label=" + str18);
                        } else if (StringsKt.startsWith$default(str13, str9, false, 2, (Object) null)) {
                            List listSplit$default3 = StringsKt.split$default((CharSequence) StringsKt.removePrefix(str13, (CharSequence) str9), new String[]{"|"}, false, 2, 2, (Object) null);
                            if (!listSplit$default3.isEmpty()) {
                                String str21 = str9;
                                if (StringsKt.startsWith$default((String) listSplit$default3.get(0), "//", false, 2, (Object) null)) {
                                    str5 = "https:" + listSplit$default3.get(0);
                                } else {
                                    str5 = (String) listSplit$default3.get(0);
                                }
                                String str22 = (String) CollectionsKt.getOrNull(listSplit$default3, 1);
                                if (str22 != null && (string = StringsKt.trim((CharSequence) str22).toString()) != null) {
                                    str18 = string;
                                }
                                Pair pairGuessSubtitleLanguage$default2 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(str5, str18, null, 4, null);
                                String str23 = (String) pairGuessSubtitleLanguage$default2.component1();
                                String str24 = (String) pairGuessSubtitleLanguage$default2.component2();
                                if (IframeVideoExtractorNavigationKt.isGenericSubtitleLabel(str18)) {
                                    str18 = str24;
                                }
                                if (IframeVideoExtractorNavigationKt.addSubtitleIfNew(iframeVideoExtractor, str5, str18, str23, "Track altyazı yakalandı")) {
                                    Log.d(TAG, "📝 Track altyazı yakalandı: " + str5 + " (" + str18 + " / " + str23 + ")");
                                }
                                str9 = str21;
                            }
                        } else {
                            String str25 = str9;
                            if (StringsKt.startsWith$default(str13, str8, false, 2, (Object) null)) {
                                String string7 = StringsKt.trim((CharSequence) new Regex("\\[.*?\\]").replace(StringsKt.trim((CharSequence) StringsKt.removePrefix(str13, (CharSequence) str8)).toString(), "")).toString();
                                str6 = str8;
                                Sequence sequenceFindAll$default = Regex.findAll$default(new Regex("(https?:)?//[^\\s,\"'<>]+\\.(vtt|srt)(\\?[^\\s,\"'<>]+)?"), string7, 0, 2, null);
                                Iterator it4 = sequenceFindAll$default.iterator();
                                while (it4.hasNext()) {
                                    String string8 = StringsKt.trim((CharSequence) ((MatchResult) it4.next()).getValue()).toString();
                                    it4 = it4;
                                    if (StringsKt.startsWith$default(string8, "//", false, 2, (Object) null)) {
                                        string8 = "https:" + ((Object) string8);
                                    }
                                    CopyOnWriteArrayList<IframeVideoExtractor.ExtractedSubtitle> capturedSubtitles$app_release2 = iframeVideoExtractor.getCapturedSubtitles$app_release();
                                    if (!(capturedSubtitles$app_release2 instanceof Collection) || !capturedSubtitles$app_release2.isEmpty()) {
                                        Iterator<T> it5 = capturedSubtitles$app_release2.iterator();
                                        do {
                                            if (it5.hasNext()) {
                                            }
                                        } while (!Intrinsics.areEqual(((IframeVideoExtractor.ExtractedSubtitle) it5.next()).getUrl(), string8));
                                    }
                                    Pair pairGuessSubtitleLanguage$default3 = IframeVideoExtractorNavigationKt.guessSubtitleLanguage$default(string8, null, null, 6, null);
                                    String str26 = (String) pairGuessSubtitleLanguage$default3.component1();
                                    String str27 = (String) pairGuessSubtitleLanguage$default3.component2();
                                    IframeVideoExtractorNavigationKt.addSubtitleIfNew(iframeVideoExtractor, string8, str27, str26, "HTML altyazı ayrıştırıldı");
                                    Log.d(TAG, "📝 HTML altyazı ayrıştırıldı: " + ((Object) string8) + " → " + str27 + " (" + str26 + ")");
                                    str10 = str10;
                                }
                                str7 = str10;
                                if (SequencesKt.none(sequenceFindAll$default)) {
                                    IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, string7, "js_html_fallback", MapsKt.emptyMap());
                                }
                            } else {
                                str6 = str8;
                                str7 = str10;
                                int iIndexOf$default = StringsKt.indexOf$default((CharSequence) str13, AbstractJsonLexerKt.COLON, 0, false, 6, (Object) null);
                                if (iIndexOf$default > 0) {
                                    if (StringsKt.contains$default((CharSequence) str13, (CharSequence) ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                        strSubstring = str13.substring(StringsKt.indexOf$default((CharSequence) str13, ProxyConfig.MATCH_HTTP, 0, false, 6, (Object) null));
                                        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                                    } else {
                                        strSubstring = str13.substring(iIndexOf$default + 1);
                                        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                                    }
                                    if (!StringsKt.isBlank(strSubstring)) {
                                        if (StringsKt.startsWith$default(strSubstring, "blob:", false, 2, (Object) null)) {
                                            z = false;
                                            str8 = str6;
                                            str9 = str25;
                                            it2 = it2;
                                            str10 = str7;
                                            str11 = str2;
                                            str12 = str3;
                                            str = null;
                                        } else {
                                            final String strSubstring2 = str13.substring(0, iIndexOf$default);
                                            Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
                                            if (!IframeVideoExtractorPlayerScenariosKt.handleKnownPlayerVideoCandidate(iframeVideoExtractor, strSubstring2, strSubstring)) {
                                                Log.d(TAG, "   JS Kaynak: " + strSubstring2 + " → " + StringsKt.take(strSubstring, 200));
                                                String lowerCase = strSubstring.toLowerCase(Locale.ROOT);
                                                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                                                boolean z2 = StringsKt.startsWith$default(strSubstring2, "iframe", false, 2, (Object) null) || StringsKt.startsWith$default(strSubstring2, "video_iframe", false, 2, (Object) null) || StringsKt.startsWith$default(strSubstring2, "data_attr_", false, 2, (Object) null);
                                                if (RapidVidResolver.INSTANCE.isRapidVidUrl(strSubstring)) {
                                                    Log.d(TAG, "⚡ JS taramasında RapidVid tespit edildi, doğrudan OkHttp çözücü deneniyor: " + strSubstring);
                                                    Function1<String, Unit> progressCallback$app_release = iframeVideoExtractor.getProgressCallback$app_release();
                                                    if (progressCallback$app_release != null) {
                                                        progressCallback$app_release.invoke("RapidVid video akışı çözülüyor...");
                                                    }
                                                    String currentPageUrl = iframeVideoExtractor.getCurrentPageUrl();
                                                    if (StringsKt.isBlank(currentPageUrl)) {
                                                        currentPageUrl = iframeVideoExtractor.getIframeUrl();
                                                    }
                                                    final String str28 = currentPageUrl;
                                                    new Thread(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorJsKt$$ExternalSyntheticLambda7
                                                        @Override // java.lang.Runnable
                                                        public final void run() {
                                                            IframeVideoExtractorJsKt.onVideoUrlsFound$lambda$7(strSubstring, str28, iframeVideoExtractor, strSubstring2);
                                                        }
                                                    }).start();
                                                } else {
                                                    boolean zStartsWith$default = StringsKt.startsWith$default(strSubstring2, "jwplayer_", false, 2, (Object) null);
                                                    if (z2) {
                                                        IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, strSubstring, "js_" + strSubstring2, MapsKt.emptyMap());
                                                    } else if (zStartsWith$default && IframeVideoExtractorResultKt.isApiStyleVideoEndpoint(iframeVideoExtractor, lowerCase)) {
                                                        Log.d(TAG, "🔗 JWPlayer API endpoint tespit edildi, resolve ediliyor: " + StringsKt.take(strSubstring, 200));
                                                        IframeVideoExtractorResultKt.resolvePhpVideoUrl(iframeVideoExtractor, strSubstring);
                                                    } else {
                                                        str = null;
                                                        if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".php?", false, 2, (Object) null) || StringsKt.endsWith$default(lowerCase, ".php", false, 2, (Object) null)) {
                                                            IframeVideoExtractorResultKt.resolvePhpVideoUrl(iframeVideoExtractor, strSubstring);
                                                        } else {
                                                            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, strSubstring, "js_" + strSubstring2, MapsKt.emptyMap());
                                                        }
                                                        z = false;
                                                        str8 = str6;
                                                        str9 = str25;
                                                        it2 = it2;
                                                        str10 = str7;
                                                        str11 = str2;
                                                        str12 = str3;
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            str8 = str6;
                            str9 = str25;
                            str10 = str7;
                            str11 = str2;
                            str12 = str3;
                            z = false;
                            str = null;
                        }
                    }
                    str11 = str2;
                    str12 = str3;
                    z = false;
                    str = null;
                }
            }
        } catch (Exception e) {
            Log.e(TAG, "JS sonuç parse hatası: " + e.getMessage(), e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onVideoUrlsFound$lambda$1(String str, IframeVideoExtractor iframeVideoExtractor) {
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = str.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str2 = lowerCase;
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) ".m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) ".mpd", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) ".mp4", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "stream.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "m.php", false, 2, (Object) null)) {
            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, str, "dplayer_json", MapsKt.emptyMap());
        } else {
            IframeVideoExtractorResultKt.resolvePhpVideoUrl(iframeVideoExtractor, str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onVideoUrlsFound$lambda$2(IframeVideoExtractor iframeVideoExtractor, String str) {
        IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, str, "unpacked_stream", MapsKt.emptyMap());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onVideoUrlsFound$lambda$3(IframeVideoExtractor iframeVideoExtractor, String str) {
        if (iframeVideoExtractor.getIsExtracted() || !iframeVideoExtractor.getCapturedVideoUrls$app_release().isEmpty()) {
            return;
        }
        Log.w(TAG, "🚫 Medya sağlayıcılarda bulunamadı, sonuçlandırılıyor (tarama: " + iframeVideoExtractor.getJsScanCount() + ")...");
        String str2 = str;
        if (StringsKt.isBlank(str2)) {
            str2 = "Sağlayıcılarımız arasında arama yaptık ve aradığınız medyayı bulamadık!";
        }
        iframeVideoExtractor.deliverResult$app_release(new IframeVideoExtractor.ExtractionResult.MediaNotFound("Bunu Bulamadık", str2));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onVideoUrlsFound$lambda$7(final String str, String str2, final IframeVideoExtractor iframeVideoExtractor, final String str3) {
        Object objM11376constructorimpl;
        RapidVidResolver.ResolvedMedia resolvedMediaResolveSync = RapidVidResolver.INSTANCE.resolveSync(str, str2);
        if (resolvedMediaResolveSync != null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                Uri uri = Uri.parse(str);
                objM11376constructorimpl = Result.m11376constructorimpl(uri.getScheme() + "://" + uri.getHost());
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = null;
            }
            String str4 = (String) objM11376constructorimpl;
            if (str4 == null) {
                str4 = "https://rapidvid.org";
            }
            iframeVideoExtractor.deliverResult$app_release(new IframeVideoExtractor.ExtractionResult.Success(resolvedMediaResolveSync.getStreamUrl(), resolvedMediaResolveSync.getHeaders(), str4 + "/", MediaSourceType.HLS, resolvedMediaResolveSync.getSubtitles()));
            return;
        }
        iframeVideoExtractor.getMainHandler().post(new Runnable() { // from class: com.gunes.tv.IframeVideoExtractorJsKt$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                IframeVideoExtractorJsKt.onVideoUrlsFound$lambda$7$1(iframeVideoExtractor, str, str3);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onVideoUrlsFound$lambda$7$1(IframeVideoExtractor iframeVideoExtractor, String str, String str2) {
        IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, str, "js_" + str2, MapsKt.emptyMap());
    }

    public static final void extractUrlsFromString(IframeVideoExtractor iframeVideoExtractor, String text) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(text, "text");
        String str = text;
        Iterator it = Regex.findAll$default(new Regex("https?://[^\\s\"'<>|]+\\.(m3u8|mp4|mpd|vtt|srt|txt)[^\\s\"'<>|]*"), str, 0, 2, null).iterator();
        while (it.hasNext()) {
            String value = ((MatchResult) it.next()).getValue();
            String lowerCase = value.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            if (StringsKt.endsWith$default(lowerCase, ".txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".txt?", false, 2, (Object) null)) {
                String str2 = lowerCase;
                if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "master.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "playlist.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "index.txt", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/hls/", false, 2, (Object) null)) {
                    IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, value, "console", MapsKt.emptyMap());
                }
            } else {
                IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, value, "console", MapsKt.emptyMap());
            }
        }
        Iterator it2 = Regex.findAll$default(new Regex("https?://[^\\s\"'<>|]+/m\\.php\\?[^\\s\"'<>|]+"), str, 0, 2, null).iterator();
        while (it2.hasNext()) {
            IframeVideoExtractorResultKt.resolvePhpVideoUrl(iframeVideoExtractor, ((MatchResult) it2.next()).getValue());
        }
        MatchResult matchResultFind$default = Regex.find$default(new Regex("(?:window\\.)?_econfig\\s*=\\s*['\"]([^'\"]+)['\"]"), str, 0, 2, null);
        if (matchResultFind$default != null) {
            String strDecodeEconfig = IframeVideoExtractorWebViewKt.decodeEconfig(iframeVideoExtractor, matchResultFind$default.getGroupValues().get(1));
            String str3 = strDecodeEconfig;
            if (str3 == null || StringsKt.isBlank(str3)) {
                return;
            }
            String currentPageUrl = iframeVideoExtractor.getCurrentPageUrl();
            if (StringsKt.isBlank(currentPageUrl)) {
                currentPageUrl = iframeVideoExtractor.getIframeUrl();
            }
            String strExtractDomain = IframeVideoExtractorWebViewKt.extractDomain(iframeVideoExtractor, currentPageUrl);
            IframeVideoExtractorNavigationKt.checkForVideoUrl(iframeVideoExtractor, strDecodeEconfig, "js_econfig", MapsKt.mapOf(TuplesKt.to("User-Agent", IframeVideoExtractorWebViewKt.effectiveIframeUserAgent(iframeVideoExtractor)), TuplesKt.to(HttpHeaders.ORIGIN, strExtractDomain), TuplesKt.to(HttpHeaders.REFERER, strExtractDomain + "/")));
        }
    }

    public static final void extractFollowUpPagesFromString(IframeVideoExtractor iframeVideoExtractor, String text) {
        Intrinsics.checkNotNullParameter(iframeVideoExtractor, "<this>");
        Intrinsics.checkNotNullParameter(text, "text");
        Iterator it = Regex.findAll$default(new Regex("https?://[^\\s\"'<>]+"), text, 0, 2, null).iterator();
        while (it.hasNext()) {
            IframeVideoExtractorNavigationKt.maybeQueueFollowUpPage(iframeVideoExtractor, ((MatchResult) it.next()).getValue(), "console", MapsKt.emptyMap());
        }
    }
}
