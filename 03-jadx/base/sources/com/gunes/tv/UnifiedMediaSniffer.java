package com.gunes.tv;

import com.google.android.gms.common.internal.ImagesContract;
import com.google.firebase.messaging.Constants;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.mozilla.geckoview.TranslationsController;
import org.mozilla.thirdparty.com.google.android.exoplayer2.offline.DownloadRequest;

/* JADX INFO: compiled from: UnifiedMediaSniffer.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\bÇ\u0002\u0018\u00002\u00020\u0001:\u0001\u000bB\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0006\u0010\u0006\u001a\u00020\u0005J\u0006\u0010\u0007\u001a\u00020\u0005J\u0012\u0010\b\u001a\u0004\u0018\u00010\t2\b\u0010\n\u001a\u0004\u0018\u00010\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\f"}, d2 = {"Lcom/gunes/tv/UnifiedMediaSniffer;", "", "<init>", "()V", "TAG", "", "buildDocumentStartStealthAndBlobHookJs", "buildUniversalSnifferJs", "parseConsoleMessage", "Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent;", "rawMessage", "SnifferEvent", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class UnifiedMediaSniffer {
    public static final int $stable = 0;
    public static final UnifiedMediaSniffer INSTANCE = new UnifiedMediaSniffer();
    private static final String TAG = "UnifiedMediaSniffer";

    private UnifiedMediaSniffer() {
    }

    /* JADX INFO: compiled from: UnifiedMediaSniffer.kt */
    @Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\b7\u0018\u00002\u00020\u0001:\u0003\u0004\u0005\u0006B\t\b\u0004¢\u0006\u0004\b\u0002\u0010\u0003\u0082\u0001\u0003\u0007\b\t¨\u0006\n"}, d2 = {"Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent;", "", "<init>", "()V", "MediaFound", "SubtitleFound", "IframeDetected", "Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent$IframeDetected;", "Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent$MediaFound;", "Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent$SubtitleFound;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static abstract class SnifferEvent {
        public static final int $stable = 0;

        public /* synthetic */ SnifferEvent(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        /* JADX INFO: compiled from: UnifiedMediaSniffer.kt */
        @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0012\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0003\b\u0087\b\u0018\u00002\u00020\u0001B7\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0006\u0012\b\b\u0002\u0010\u0007\u001a\u00020\u0003\u0012\b\b\u0002\u0010\b\u001a\u00020\u0003¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0006HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J;\u0010\u0017\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\u00032\b\b\u0002\u0010\b\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u001bHÖ\u0003J\t\u0010\u001c\u001a\u00020\u0006HÖ\u0001J\t\u0010\u001d\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\fR\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\f¨\u0006\u001e"}, d2 = {"Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent$MediaFound;", "Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent;", ImagesContract.URL, "", "format", "durationSec", "", "resolution", "source", "<init>", "(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V", "getUrl", "()Ljava/lang/String;", "getFormat", "getDurationSec", "()I", "getResolution", "getSource", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final /* data */ class MediaFound extends SnifferEvent {
            public static final int $stable = 0;
            private final int durationSec;
            private final String format;
            private final String resolution;
            private final String source;
            private final String url;

            public static /* synthetic */ MediaFound copy$default(MediaFound mediaFound, String str, String str2, int i, String str3, String str4, int i2, Object obj) {
                if ((i2 & 1) != 0) {
                    str = mediaFound.url;
                }
                if ((i2 & 2) != 0) {
                    str2 = mediaFound.format;
                }
                if ((i2 & 4) != 0) {
                    i = mediaFound.durationSec;
                }
                if ((i2 & 8) != 0) {
                    str3 = mediaFound.resolution;
                }
                if ((i2 & 16) != 0) {
                    str4 = mediaFound.source;
                }
                String str5 = str4;
                int i3 = i;
                return mediaFound.copy(str, str2, i3, str3, str5);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final String getUrl() {
                return this.url;
            }

            /* JADX INFO: renamed from: component2, reason: from getter */
            public final String getFormat() {
                return this.format;
            }

            /* JADX INFO: renamed from: component3, reason: from getter */
            public final int getDurationSec() {
                return this.durationSec;
            }

            /* JADX INFO: renamed from: component4, reason: from getter */
            public final String getResolution() {
                return this.resolution;
            }

            /* JADX INFO: renamed from: component5, reason: from getter */
            public final String getSource() {
                return this.source;
            }

            public final MediaFound copy(String url, String format, int durationSec, String resolution, String source) {
                Intrinsics.checkNotNullParameter(url, "url");
                Intrinsics.checkNotNullParameter(format, "format");
                Intrinsics.checkNotNullParameter(resolution, "resolution");
                Intrinsics.checkNotNullParameter(source, "source");
                return new MediaFound(url, format, durationSec, resolution, source);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                if (!(other instanceof MediaFound)) {
                    return false;
                }
                MediaFound mediaFound = (MediaFound) other;
                return Intrinsics.areEqual(this.url, mediaFound.url) && Intrinsics.areEqual(this.format, mediaFound.format) && this.durationSec == mediaFound.durationSec && Intrinsics.areEqual(this.resolution, mediaFound.resolution) && Intrinsics.areEqual(this.source, mediaFound.source);
            }

            public int hashCode() {
                return (((((((this.url.hashCode() * 31) + this.format.hashCode()) * 31) + Integer.hashCode(this.durationSec)) * 31) + this.resolution.hashCode()) * 31) + this.source.hashCode();
            }

            public String toString() {
                return "MediaFound(url=" + this.url + ", format=" + this.format + ", durationSec=" + this.durationSec + ", resolution=" + this.resolution + ", source=" + this.source + ")";
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public MediaFound(String url, String format, int i, String resolution, String source) {
                super(null);
                Intrinsics.checkNotNullParameter(url, "url");
                Intrinsics.checkNotNullParameter(format, "format");
                Intrinsics.checkNotNullParameter(resolution, "resolution");
                Intrinsics.checkNotNullParameter(source, "source");
                this.url = url;
                this.format = format;
                this.durationSec = i;
                this.resolution = resolution;
                this.source = source;
            }

            public final String getUrl() {
                return this.url;
            }

            public /* synthetic */ MediaFound(String str, String str2, int i, String str3, String str4, int i2, DefaultConstructorMarker defaultConstructorMarker) {
                this(str, (i2 & 2) != 0 ? "video" : str2, (i2 & 4) != 0 ? 0 : i, (i2 & 8) != 0 ? "" : str3, (i2 & 16) != 0 ? "universal_sniffer" : str4);
            }

            public final String getFormat() {
                return this.format;
            }

            public final int getDurationSec() {
                return this.durationSec;
            }

            public final String getResolution() {
                return this.resolution;
            }

            public final String getSource() {
                return this.source;
            }
        }

        private SnifferEvent() {
        }

        /* JADX INFO: compiled from: UnifiedMediaSniffer.kt */
        @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J'\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0013HÖ\u0003J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t¨\u0006\u0017"}, d2 = {"Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent$SubtitleFound;", "Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent;", ImagesContract.URL, "", TranslationsController.RuntimeTranslation.LANGUAGE, Constants.ScionAnalytics.PARAM_LABEL, "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getUrl", "()Ljava/lang/String;", "getLanguage", "getLabel", "component1", "component2", "component3", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final /* data */ class SubtitleFound extends SnifferEvent {
            public static final int $stable = 0;
            private final String label;
            private final String language;
            private final String url;

            public static /* synthetic */ SubtitleFound copy$default(SubtitleFound subtitleFound, String str, String str2, String str3, int i, Object obj) {
                if ((i & 1) != 0) {
                    str = subtitleFound.url;
                }
                if ((i & 2) != 0) {
                    str2 = subtitleFound.language;
                }
                if ((i & 4) != 0) {
                    str3 = subtitleFound.label;
                }
                return subtitleFound.copy(str, str2, str3);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final String getUrl() {
                return this.url;
            }

            /* JADX INFO: renamed from: component2, reason: from getter */
            public final String getLanguage() {
                return this.language;
            }

            /* JADX INFO: renamed from: component3, reason: from getter */
            public final String getLabel() {
                return this.label;
            }

            public final SubtitleFound copy(String url, String language, String label) {
                Intrinsics.checkNotNullParameter(url, "url");
                Intrinsics.checkNotNullParameter(language, "language");
                Intrinsics.checkNotNullParameter(label, "label");
                return new SubtitleFound(url, language, label);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                if (!(other instanceof SubtitleFound)) {
                    return false;
                }
                SubtitleFound subtitleFound = (SubtitleFound) other;
                return Intrinsics.areEqual(this.url, subtitleFound.url) && Intrinsics.areEqual(this.language, subtitleFound.language) && Intrinsics.areEqual(this.label, subtitleFound.label);
            }

            public int hashCode() {
                return (((this.url.hashCode() * 31) + this.language.hashCode()) * 31) + this.label.hashCode();
            }

            public String toString() {
                return "SubtitleFound(url=" + this.url + ", language=" + this.language + ", label=" + this.label + ")";
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public SubtitleFound(String url, String language, String label) {
                super(null);
                Intrinsics.checkNotNullParameter(url, "url");
                Intrinsics.checkNotNullParameter(language, "language");
                Intrinsics.checkNotNullParameter(label, "label");
                this.url = url;
                this.language = language;
                this.label = label;
            }

            public final String getUrl() {
                return this.url;
            }

            public final String getLanguage() {
                return this.language;
            }

            public final String getLabel() {
                return this.label;
            }
        }

        /* JADX INFO: compiled from: UnifiedMediaSniffer.kt */
        @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\t\u0010\b\u001a\u00020\u0003HÆ\u0003J\u0013\u0010\t\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\rHÖ\u0003J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001J\t\u0010\u0010\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0011"}, d2 = {"Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent$IframeDetected;", "Lcom/gunes/tv/UnifiedMediaSniffer$SnifferEvent;", ImagesContract.URL, "", "<init>", "(Ljava/lang/String;)V", "getUrl", "()Ljava/lang/String;", "component1", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final /* data */ class IframeDetected extends SnifferEvent {
            public static final int $stable = 0;
            private final String url;

            public static /* synthetic */ IframeDetected copy$default(IframeDetected iframeDetected, String str, int i, Object obj) {
                if ((i & 1) != 0) {
                    str = iframeDetected.url;
                }
                return iframeDetected.copy(str);
            }

            /* JADX INFO: renamed from: component1, reason: from getter */
            public final String getUrl() {
                return this.url;
            }

            public final IframeDetected copy(String url) {
                Intrinsics.checkNotNullParameter(url, "url");
                return new IframeDetected(url);
            }

            public boolean equals(Object other) {
                if (this == other) {
                    return true;
                }
                return (other instanceof IframeDetected) && Intrinsics.areEqual(this.url, ((IframeDetected) other).url);
            }

            public int hashCode() {
                return this.url.hashCode();
            }

            public String toString() {
                return "IframeDetected(url=" + this.url + ")";
            }

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public IframeDetected(String url) {
                super(null);
                Intrinsics.checkNotNullParameter(url, "url");
                this.url = url;
            }

            public final String getUrl() {
                return this.url;
            }
        }
    }

    public final String buildDocumentStartStealthAndBlobHookJs() {
        return "(function() {\n    if (window.__gunesStealthCloakInstalled) return;\n    window.__gunesStealthCloakInstalled = true;\n\n    // 1. Function.prototype.toString Native Masking Registry\n    try {\n        var origToString = Function.prototype.toString;\n        var maskedFns = typeof WeakMap === 'function' ? new WeakMap() : null;\n        window.__maskAsNative = function(fn, nativeName) {\n            if (typeof fn !== 'function') return fn;\n            try {\n                if (maskedFns) {\n                    var label = nativeName || fn.name || '';\n                    maskedFns.set(fn, 'function ' + label + '() { [native code] }');\n                }\n            } catch (e) {}\n            return fn;\n        };\n        if (maskedFns) {\n            var wrappedToString = function toString() {\n                try {\n                    if (maskedFns.has(this)) {\n                        return maskedFns.get(this);\n                    }\n                } catch (e) {}\n                return origToString.apply(this, arguments);\n            };\n            maskedFns.set(wrappedToString, 'function toString() { [native code] }');\n            Function.prototype.toString = wrappedToString;\n        }\n    } catch (e) {}\n\n    // 2. Chrome Nesnesi, Webdriver ve Görünürlük Maskesi\n    try {\n        Object.defineProperty(navigator, 'webdriver', {\n            get: window.__maskAsNative ? window.__maskAsNative(function webdriver() { return false; }, 'get webdriver') : function() { return false; },\n            configurable: true,\n            enumerable: true\n        });\n    } catch (e) {}\n\n    try {\n        if (!window.chrome) {\n            window.chrome = {};\n        }\n        if (!window.chrome.runtime) {\n            window.chrome.runtime = {\n                PlatformOs: { ANDROID: 'android', CROS: 'cros', LINUX: 'linux', MAC: 'mac', OPENBSD: 'openbsd', WIN: 'win' },\n                PlatformArch: { ARM: 'arm', ARM64: 'arm64', X86_32: 'x86-32', X86_64: 'x86-64' }\n            };\n        }\n        if (!window.chrome.app) {\n            window.chrome.app = { isInstalled: false };\n        }\n    } catch (e) {}\n\n    // Arka katmanda çalışan WebView'ın sayfa tarafından \"gizli sekme\" sanılmasını önle\n    try {\n        Object.defineProperty(document, 'hidden', { get: function() { return false; }, configurable: true });\n        Object.defineProperty(document, 'visibilityState', { get: function() { return 'visible'; }, configurable: true });\n    } catch (e) {}\n\n    // 3. Blob / MediaSource (URL.createObjectURL) Manifest Yakalayıcı\n    try {\n        if (window.URL && typeof window.URL.createObjectURL === 'function') {\n            var origCreateObjectURL = window.URL.createObjectURL;\n            var hookedCreateObjectURL = function createObjectURL(obj) {\n                try {\n                    if (obj && typeof Blob !== 'undefined' && obj instanceof Blob && obj.size > 16 && obj.size < 2097152) {\n                        if (typeof obj.text === 'function') {\n                            obj.text().then(function(txt) {\n                                if (!txt) return;\n                                if (txt.indexOf('#EXTM3U') !== -1 || txt.indexOf('#EXT-X-') !== -1) {\n                                    console.log('xhr_response_body:' + txt.substring(0, 4000));\n                                }\n                            }).catch(function() {});\n                        }\n                    }\n                } catch (e) {}\n                return origCreateObjectURL.apply(this, arguments);\n            };\n            if (window.__maskAsNative) {\n                window.__maskAsNative(hookedCreateObjectURL, 'createObjectURL');\n            }\n            window.URL.createObjectURL = hookedCreateObjectURL;\n        }\n    } catch (e) {}\n})();";
    }

    public final String buildUniversalSnifferJs() {
        return "(function() {\n    if (window.__unifiedMediaSnifferInstalled) return;\n    window.__unifiedMediaSnifferInstalled = true;\n\n    var maskNative = window.__maskAsNative || function(fn) { return fn; };\n\n    // 0. Stealth Anti-Detection & DevTools Neutralization Cloak\n    try {\n        var noop = function() {};\n        var dummyDetector = {\n            isDevToolOpened: function() { return false; },\n            isRunning: false,\n            isDetecting: false,\n            isOpen: false,\n            paused: true,\n            addListener: noop,\n            removeListener: noop,\n            launch: noop,\n            stop: noop,\n            destroy: noop,\n            close: noop,\n            checkWindowSizeUneven: function() { return false; }\n        };\n        window.DisableDevtool = function() { return dummyDetector; };\n        window.DisableDevtool.isDevToolOpened = function() { return false; };\n        window.DisableDevtool.isRunning = false;\n        window.DisableDevtool.stop = noop;\n        window.DisableDevtool.close = noop;\n        window.devtoolsDetector = dummyDetector;\n    } catch(e) {}\n\n    try {\n        window.checkWindowSizeUneven = function() { return false; };\n        var sW = (window.screen && window.screen.width) ? window.screen.width : 1920;\n        var sH = (window.screen && window.screen.height) ? window.screen.height : 1080;\n        Object.defineProperty(window, 'outerWidth', { get: function() { return window.innerWidth || sW; }, configurable: true });\n        Object.defineProperty(window, 'outerHeight', { get: function() { return window.innerHeight || sH; }, configurable: true });\n    } catch(e) {}\n\n    try {\n        Object.defineProperty(navigator, 'webdriver', { get: maskNative(function() { return false; }, 'get webdriver'), configurable: true });\n    } catch(e) {}\n\n    try {\n        window.close = maskNative(function close() {}, 'close');\n        window.history.back = maskNative(function back() {}, 'back');\n    } catch(e) {}\n\n    // 1. TV Kumanda D-Pad Odak Görselleştirici (CSS)\n    try {\n        if (!document.getElementById('gunes-tv-focus-style')) {\n            var style = document.createElement('style');\n            style.id = 'gunes-tv-focus-style';\n            style.innerHTML = '*:focus, a:focus, button:focus, input:focus, select:focus, textarea:focus, [tabindex]:focus { outline: 3.5px solid #00E5FF !important; outline-offset: 2px !important; box-shadow: 0 0 14px rgba(0, 229, 255, 0.9) !important; }';\n            (document.head || document.documentElement).appendChild(style);\n        }\n    } catch(e) {}\n\n    // 2. Audio Guardian: Video oynatıldığında otomatik ses kısılmasını/kesilmesini engelle\n    function ensureMediaUnmuted(el) {\n        if (!el) return;\n        try {\n            if (el.muted) el.muted = false;\n            if (el.volume < 1.0) el.volume = 1.0;\n            if (el.hasAttribute('muted')) el.removeAttribute('muted');\n            try {\n                            }\n                        }\n                    }\n                }\n            } catch(e) {}\n\n            try {\n                        }\n                    }\n                }\n            } catch(e) {}\n        } catch(e) {}\n    }\n\n    try {\n        document.addEventListener('play', function(e) {\n            if (e.target && (e.target.tagName === 'VIDEO' || e.target.tagName === 'AUDIO')) {\n                ensureMediaUnmuted(e.target);\n                setTimeout(function() { ensureMediaUnmuted(e.target); }, 250);\n                setTimeout(function() { ensureMediaUnmuted(e.target); }, 800);\n                inspectMediaElement(e.target, 'play_event');\n            }\n        }, true);\n\n        document.addEventListener('loadedmetadata', function(e) {\n            if (e.target && (e.target.tagName === 'VIDEO' || e.target.tagName === 'AUDIO')) {\n                ensureMediaUnmuted(e.target);\n                inspectMediaElement(e.target, 'loadedmetadata_event');\n            }\n        }, true);\n    } catch(e) {}\n\n    // Evrensel Akış URL Kontrol Fonksiyonu\n    function isStreamingMediaUrl(url) {\n        if (!url || typeof url !== 'string') return false;\n        var l = url.toLowerCase();\n        if (l.indexOf('trafficjunky') !== -1 || l.indexOf('/ad/') !== -1 || l.indexOf('/ads/') !== -1 ||\n            l.indexOf('preview') !== -1 || l.indexOf('sample') !== -1 || l.indexOf('telemetry') !== -1 ||\n            l.indexOf('analytics') !== -1 || l.indexOf('/tracking') !== -1 || l.indexOf('doubleclick') !== -1) {\n            return false;\n        }\n        return l.indexOf('.m3u8') !== -1 || l.indexOf('.mpd') !== -1 ||\n               l.indexOf('.mp4') !== -1 || l.indexOf('.webm') !== -1 || l.indexOf('.mkv') !== -1 ||\n               l.indexOf('dt-switch.akamaized.net') !== -1 || l.indexOf('dt-vod-beinsports') !== -1 ||\n               l.indexOf('master.txt') !== -1 || l.indexOf('playlist.txt') !== -1 ||\n               l.indexOf('manifest.txt') !== -1 || l.indexOf('/txt/master.txt') !== -1 ||\n               l.indexOf('/hls/') !== -1 || l.indexOf('/stream') !== -1 || l.indexOf('m3u8-proxy') !== -1;\n    }\n\n    function isSubtitleUrl(url) {\n        if (!url || typeof url !== 'string') return false;\n        var l = url.toLowerCase();\n        return l.indexOf('.vtt') !== -1 || l.indexOf('.srt') !== -1 ||\n               (l.indexOf('sub') !== -1 && (l.indexOf('.php') !== -1 || l.indexOf('/subtitles/')));\n    }\n\n    function reportMedia(url, format, duration, resolution, source) {\n        if (!url || url.indexOf('blob:') === 0 || url.indexOf('http') !== 0) return;\n        var dur = duration || 0;\n        var res = resolution || '';\n        var fmt = format || 'video';\n        console.log('gunes_media_found:' + url + '|' + fmt + '|' + dur + '|' + res);\n        console.log('xhr_response_video:' + url);\n    }\n\n    function reportSubtitle(url, lang, label) {\n        if (!url || url.indexOf('http') !== 0) return;\n        var sLang = lang || 'tr';\n        var sLabel = label || 'Altyazı';\n        console.log('gunes_subtitle_found:' + url + '|' + sLang + '|' + sLabel);\n        console.log('browser_track_sub:' + sLang + '|' + sLabel + '|' + url);\n    }\n\n    function reportIframe(url) {\n        if (!url || url.indexOf('http') !== 0 || url.indexOf('about:blank') !== -1) return;\n        var l = url.toLowerCase();\n        if (l.indexOf('adtrafficquality.google') !== -1 ||\n            l.indexOf('/sodar/') !== -1 ||\n            l.indexOf('googlesyndication') !== -1 ||\n            l.indexOf('doubleclick') !== -1 ||\n            l.indexOf('facebook.com') !== -1 ||\n            l.indexOf('google.com/recaptcha') !== -1 ||\n            l.indexOf('cloudflare.com') !== -1 ||\n            l.indexOf('challenge-platform') !== -1 ||\n            l.indexOf('/m.php') !== -1) {\n            return;\n        }\n        if ((l.indexOf('youtube.com/embed') !== -1 || l.indexOf('youtube-nocookie.com/embed') !== -1) &&\n            window.location.hostname.indexOf('youtube.com') === -1) {\n            return;\n        }\n        try {\n            var uObj = new URL(url, window.location.href);\n            if ((uObj.pathname === '' || uObj.pathname === '/') && !uObj.search) return;\n        } catch(e) {}\n        console.log('gunes_iframe_detected:' + url);\n        console.log('player_iframe_detected:' + url);\n    }\n\n    function inspectMediaElement(v, sourceTag) {\n        try {\n            if (!v) return;\n            var src = v.currentSrc || v.src || '';\n            if (src && src.indexOf('blob:') !== 0 && src.indexOf('http') === 0) {\n                var dur = Math.round(v.duration || 0);\n                var res = (v.videoWidth || 0) + 'x' + (v.videoHeight || 0);\n                reportMedia(src, 'html5_video', dur, res, sourceTag);\n            }\n            var sources = v.querySelectorAll('source');\n            for (var s = 0; s < sources.length; s++) {\n                var sUrl = sources[s].src || sources[s].getAttribute('src') || '';\n                if (sUrl && sUrl.indexOf('http') === 0 && sUrl.indexOf('blob:') !== 0) {\n                    reportMedia(sUrl, sources[s].type || 'video', 0, '', sourceTag + '_source');\n                }\n            }\n            try {\n                            }\n                        }\n                    }\n                }\n            } catch(e) {}\n\n            try {\n                        }\n                    }\n                }\n            } catch(e) {}\n        } catch(e) {}\n    }\n\n    // 3. XHR (XMLHttpRequest) Ağ Kancası\n    try {\n        var origOpen = XMLHttpRequest.prototype.open;\n        var origSend = XMLHttpRequest.prototype.send;\n        XMLHttpRequest.prototype.open = maskNative(function open(method, url) {\n            this._u = url || '';\n            return origOpen.apply(this, arguments);\n        }, 'open');\n        XMLHttpRequest.prototype.send = maskNative(function send() {\n            var self = this;\n            self.addEventListener('load', function() {\n                try {\n                    var u = self._u || '';\n                    if (isStreamingMediaUrl(u)) {\n                        reportMedia(u, 'xhr', 0, '', 'xhr_network');\n                    }\n                    if (isSubtitleUrl(u)) {\n                        reportSubtitle(u, '', 'Altyazı');\n                    }\n                } catch(e) {}\n            });\n            return origSend.apply(this, arguments);\n        }, 'send');\n    } catch(e) {}\n\n    // 4. Fetch API Ağ Kancası\n    try {\n        var origFetch = window.fetch;\n        if (origFetch) {\n            window.fetch = maskNative(function fetch(input, init) {\n                try {\n                    var u = typeof input === 'string' ? input : (input && input.url ? input.url : '');\n                    if (isStreamingMediaUrl(u)) {\n                        reportMedia(u, 'fetch', 0, '', 'fetch_network');\n                    }\n                    if (isSubtitleUrl(u)) {\n                        reportSubtitle(u, '', 'Altyazı');\n                    }\n                } catch(e) {}\n                return origFetch.apply(this, arguments);\n            }, 'fetch');\n        }\n    } catch(e) {}\n\n    // 5. HTMLMediaElement.src Özellik Kancası\n    try {\n        var origSrcDesc = Object.getOwnPropertyDescriptor(HTMLMediaElement.prototype, 'src');\n        if (origSrcDesc && origSrcDesc.set) {\n            Object.defineProperty(HTMLMediaElement.prototype, 'src', {\n                set: maskNative(function set(val) {\n                    if (val && typeof val === 'string' && val.indexOf('blob:') !== 0 && val.indexOf('http') === 0) {\n                        reportMedia(val, 'src_property', 0, '', 'media_src_prop');\n                    }\n                    return origSrcDesc.set.apply(this, arguments);\n                }, 'set src'),\n                get: origSrcDesc.get,\n                configurable: true\n            });\n        }\n    } catch(e) {}\n\n    // 6. Popüler Video Oynatıcı Kütüphaneleri Derin Kancaları\n    // A) Hls.js Hook\n    try {\n        function hookHls() {\n            if (window.Hls && window.Hls.prototype && !window.__hlsHooked) {\n                window.__hlsHooked = true;\n                var origLoad = window.Hls.prototype.loadSource;\n                window.Hls.prototype.loadSource = function(srcUrl) {\n                    if (srcUrl) {\n                        reportMedia(srcUrl, 'hls', 0, '', 'hls_js_hook');\n                        console.log('hls_load_source:' + srcUrl);\n                    }\n                    return origLoad.apply(this, arguments);\n                };\n            }\n        }\n        hookHls();\n        setInterval(hookHls, 1500);\n    } catch(e) {}\n\n    // B) JWPlayer Hook\n    try {\n        function hookJw() {\n            if (typeof window.jwplayer === 'function' && !window.__jwHooked) {\n                window.__jwHooked = true;\n                var origJw = window.jwplayer;\n                window.jwplayer = function() {\n                    var p = origJw.apply(this, arguments);\n                    if (p && !p.__hooked) {\n                        p.__hooked = true;\n                        var origSetup = p.setup;\n                        if (origSetup) {\n                            p.setup = function(cfg) {\n                                try {\n                                    if (cfg) {\n                                        if (cfg.file) reportMedia(cfg.file, 'jwplayer', 0, '', 'jw_setup');\n                                        if (Array.isArray(cfg.sources)) {\n                                            for (var i = 0; i < cfg.sources.length; i++) {\n                                                if (cfg.sources[i] && cfg.sources[i].file) {\n                                                    reportMedia(cfg.sources[i].file, cfg.sources[i].type || 'jwplayer', 0, '', 'jw_sources');\n                                                }\n                                            }\n                                        }\n                                        if (Array.isArray(cfg.playlist)) {\n                                            for (var j = 0; j < cfg.playlist.length; j++) {\n                                                var item = cfg.playlist[j];\n                                                if (item && item.file) reportMedia(item.file, 'jwplayer', 0, '', 'jw_playlist');\n                                                if (item && Array.isArray(item.sources)) {\n                                                    for (var k = 0; k < item.sources.length; k++) {\n                                                        if (item.sources[k] && item.sources[k].file) {\n                                                            reportMedia(item.sources[k].file, item.sources[k].type || 'jwplayer', 0, '', 'jw_playlist_sources');\n                                                        }\n                                                    }\n                                                }\n                                            }\n                                        }\n                                        if (Array.isArray(cfg.tracks)) {\n                                            for (var t = 0; t < cfg.tracks.length; t++) {\n                                                var trk = cfg.tracks[t];\n                                                if (trk && trk.file) {\n                                                    reportSubtitle(trk.file, trk.label || 'tr', trk.label || 'Altyazı');\n                                                }\n                                            }\n                                        }\n                                    }\n                                } catch(e) {}\n                                return origSetup.apply(this, arguments);\n                            };\n                        }\n                    }\n                    return p;\n                };\n                for (var prop in origJw) {\n                    window.jwplayer[prop] = origJw[prop];\n                }\n            }\n        }\n        hookJw();\n        setInterval(hookJw, 1500);\n    } catch(e) {}\n\n    // C) Video.js Hook\n    try {\n        function hookVideoJs() {\n            if (typeof window.videojs === 'function' && !window.__vjsHooked) {\n                window.__vjsHooked = true;\n                try {\n                    window.videojs.hook('setup', function(player) {\n                        if (!player) return;\n                        try {\n                            var src = player.currentSrc ? player.currentSrc() : (player.src ? player.src() : '');\n                            if (src) reportMedia(src, 'videojs', 0, '', 'vjs_setup_hook');\n                            player.on('loadedmetadata', function() {\n                                var s2 = player.currentSrc ? player.currentSrc() : '';\n                                if (s2) reportMedia(s2, 'videojs', Math.round(player.duration() || 0), '', 'vjs_loadedmetadata');\n                            });\n                        } catch(e) {}\n                    });\n                } catch(e) {}\n            }\n        }\n        hookVideoJs();\n        setInterval(hookVideoJs, 2000);\n    } catch(e) {}\n\n    // D) Clappr & DPlayer Generic Hooks\n    try {\n        function hookGenericPlayers() {\n            // DPlayer\n            if (window.dp && window.dp.options && window.dp.options.video) {\n                var vOpt = window.dp.options.video;\n                if (vOpt.url) reportMedia(vOpt.url, 'dplayer', 0, '', 'dp_url');\n                if (Array.isArray(vOpt.quality)) {\n                    for (var q = 0; q < vOpt.quality.length; q++) {\n                        var qItem = vOpt.quality[q];\n                        if (qItem && qItem.url) {\n                            reportMedia(qItem.url, 'dplayer_quality', 0, qItem.name || '', 'dp_quality');\n                            console.log('player_quality_stream:' + qItem.url + '|' + (qItem.name || '') + '|hls');\n                        }\n                    }\n                }\n            }\n        }\n        hookGenericPlayers();\n        setInterval(hookGenericPlayers, 2000);\n    } catch(e) {}\n\n    // 7. Evrensel DOM ve Iframe Tarayıcı (Generic Scanner)\n    function scanGenericDom() {\n        try {\n            // Videoları tara\n            var vids = document.querySelectorAll('video');\n            for (var i = 0; i < vids.length; i++) {\n                inspectMediaElement(vids[i], 'dom_scan');\n            }\n\n            // Altyazı <track> etiketlerini tara\n            var tracks = document.querySelectorAll('track');\n            for (var t = 0; t < tracks.length; t++) {\n                var trk = tracks[t];\n                var src = trk.src || trk.getAttribute('src');\n                if (src && src.indexOf('http') === 0) {\n                    var lang = trk.srclang || trk.getAttribute('srclang') || '';\n                    var label = trk.label || trk.getAttribute('label') || '';\n                    reportSubtitle(src, lang, label);\n                }\n            }\n\n            // Iframeleri tara (src, data-src, data-lazy-src)\n            var iframes = document.querySelectorAll('iframe');\n            for (var f = 0; f < iframes.length; f++) {\n                var ifr = iframes[f];\n                var ifSrc = ifr.src || ifr.getAttribute('src') || ifr.getAttribute('data-src') ||\n                            ifr.getAttribute('data-lazy-src') || (ifr.dataset ? ifr.dataset.src : '') || '';\n                if (ifSrc && ifSrc.indexOf('http') === 0 && ifSrc.indexOf('about:blank') === -1) {\n                    var lowerIfr = ifSrc.toLowerCase();\n                    if (lowerIfr.indexOf('youtube.com') === -1 && lowerIfr.indexOf('google.com') === -1 &&\n                        lowerIfr.indexOf('facebook.com') === -1 && lowerIfr.indexOf('doubleclick') === -1 &&\n                        lowerIfr.indexOf('/ad/') === -1 && lowerIfr.indexOf('/ads/') === -1) {\n                        reportIframe(ifSrc);\n                    }\n                }\n            }\n            try {\n                            }\n                        }\n                    }\n                }\n            } catch(e) {}\n\n            try {\n                        }\n                    }\n                }\n            } catch(e) {}\n        } catch(e) {}\n    }\n\n    scanGenericDom();\n    setInterval(scanGenericDom, 2500);\n\n    // 8. DOM MutationObserver ile dinamik yüklenen elementleri anında yakala\n    try {\n        var observer = new MutationObserver(function(mutations) {\n            for (var m = 0; m < mutations.length; m++) {\n                var added = mutations[m].addedNodes;\n                for (var a = 0; a < added.length; a++) {\n                    var node = added[a];\n                    if (node.nodeType === 1) {\n                        if (node.tagName === 'VIDEO' || node.tagName === 'AUDIO') {\n                            inspectMediaElement(node, 'mutation_observer');\n                        } else if (node.tagName === 'IFRAME') {\n                            var src = node.src || node.getAttribute('src') || '';\n                            if (src) reportIframe(src);\n                        } else if (node.querySelector) {\n                            var v = node.querySelector('video, audio');\n                            if (v) inspectMediaElement(v, 'mutation_nested_video');\n                            var ifr = node.querySelector('iframe');\n                            if (ifr) {\n                                var ifrSrc = ifr.src || ifr.getAttribute('src') || '';\n                                if (ifrSrc) reportIframe(ifrSrc);\n                            }\n                        }\n                    }\n                }\n            }\n        });\n        observer.observe(document.body || document.documentElement, { childList: true, subtree: true });\n    } catch(e) {}\n\n    // 9. Evrensel Derin JSON / Window Obje Tarayıcı (Site-Bağımsız)\n    // Sayfadaki global nesneleri ve inline script'leri generic olarak tarar\n    function scanGlobalMediaObjects() {\n        try {\n            // window üzerindeki popüler media özellikleri\n            for (var key in window) {\n                try {\n                    if (!window.hasOwnProperty(key)) continue;\n                    var obj = window[key];\n                    if (obj && typeof obj === 'object') {\n                        // .stream, .videoUrl, .source, .manifest özellikleri\n                        var candidate = obj.stream || obj.videoUrl || obj.file || obj.src || obj.playbackUrl || '';\n                        if (candidate && typeof candidate === 'string' && isStreamingMediaUrl(candidate)) {\n                            reportMedia(candidate, 'global_object_' + key, 0, '', 'window_deep_hunt');\n                        }\n                    }\n                } catch(e) {}\n            }\n            // Schema.org VideoObject\n            try {\n                var ldScripts = document.querySelectorAll('script[type=\"application/ld+json\"]');\n                for (var l = 0; l < ldScripts.length; l++) {\n                    var ldText = ldScripts[l].textContent || '';\n                    if (ldText.indexOf('contentUrl') !== -1 || ldText.indexOf('VideoObject') !== -1) {\n                        var ldObj = JSON.parse(ldText);\n                        var items = Array.isArray(ldObj) ? ldObj : [ldObj];\n                        for (var it = 0; it < items.length; it++) {\n                            var o = items[it];\n                            if (o && (o.contentUrl || o.embedUrl)) {\n                                var vUrl = o.contentUrl || o.embedUrl;\n                                if (isStreamingMediaUrl(vUrl)) reportMedia(vUrl, 'schema_video', 0, '', 'ld_json');\n                            }\n                        }\n                    }\n                }\n            } catch(e) {}\n\n            // Next.js __NEXT_DATA__\n            try {\n                var nextEl = document.getElementById('__NEXT_DATA__');\n                if (nextEl && nextEl.textContent) {\n                    var mNext = nextEl.textContent.match(/https?:\\/\\/[^\\s\"'<>\\\\]+?(?:dt-switch\\.akamaized\\.net[^\\s\"'<>\\\\]*|\\.m3u8[^\\s\"'<>\\\\]*|\\.mp4[^\\s\"'<>\\\\]*)/gi);\n                    if (mNext) {\n                        for (var mi = 0; mi < mNext.length; mi++) {\n                            if (isStreamingMediaUrl(mNext[mi])) reportMedia(mNext[mi], 'next_video', 0, '', 'next_data');\n                        }\n                    }\n                }\n            } catch(e) {}\n        } catch(e) {}\n    }\n    scanGlobalMediaObjects();\n    setTimeout(scanGlobalMediaObjects, 1500);\n    setTimeout(scanGlobalMediaObjects, 3500);\n\n    // 10. Evrensel Otomatik Oynatma Tetikleyici (Generic Play Trigger)\n    // Sayfadaki video butonlarını veya elementlerini sessizce tetiklemeye çalışır\n    window.__triggerUniversalVideoPlay = function() {\n        try {\n            var vids = document.querySelectorAll('video');\n            for (var i = 0; i < vids.length; i++) {\n                var v = vids[i];\n                ensureMediaUnmuted(v);\n                var p = v.play();\n                if (p && typeof p.catch === 'function') {\n                    p.catch(function() {\n                        try {\n                            v.muted = true;\n                            var p2 = v.play();\n                            if (p2 && typeof p2.then === 'function') {\n                                p2.then(function() {\n                                    setTimeout(function() { ensureMediaUnmuted(v); }, 300);\n                                });\n                            }\n                        } catch(e) {}\n                    });\n                }\n            }\n            // Genel oynat butonlarına tıkla (.play, .vjs-big-play-button, .jw-display-icon-container, etc.)\n            var playBtns = document.querySelectorAll('.vjs-big-play-button, .jw-display-icon-container, .play-button, .btn-play, [class*=\"play-btn\" i], [class*=\"playbtn\" i], [aria-label*=\"play\" i], [title*=\"play\" i], button.play');\n            for (var b = 0; b < playBtns.length; b++) {\n                try { playBtns[b].click(); } catch(e) {}\n            }\n            try {\n                            }\n                        }\n                    }\n                }\n            } catch(e) {}\n\n            try {\n                        }\n                    }\n                }\n            } catch(e) {}\n        } catch(e) {}\n    };\n\n    window.__triggerUniversalVideoPlay();\n})();";
    }

    public final SnifferEvent parseConsoleMessage(String rawMessage) {
        String string;
        String string2;
        Integer intOrNull;
        String string3 = rawMessage != null ? StringsKt.trim((CharSequence) rawMessage).toString() : null;
        if (string3 == null) {
            string3 = "";
        }
        if (StringsKt.isBlank(string3)) {
            return null;
        }
        int iIntValue = 0;
        if (StringsKt.startsWith$default(string3, "gunes_media_found:", false, 2, (Object) null)) {
            List listSplit$default = StringsKt.split$default((CharSequence) StringsKt.removePrefix(string3, (CharSequence) "gunes_media_found:"), new String[]{"|"}, false, 0, 6, (Object) null);
            String str = (String) CollectionsKt.getOrNull(listSplit$default, 0);
            String string4 = str != null ? StringsKt.trim((CharSequence) str).toString() : null;
            String str2 = string4 == null ? "" : string4;
            if (!StringsKt.isBlank(str2) && !IframeVideoExtractorConstantsKt.isTelemetryOrAnalyticsUrl(str2)) {
                String str3 = (String) CollectionsKt.getOrNull(listSplit$default, 1);
                String string5 = str3 != null ? StringsKt.trim((CharSequence) str3).toString() : null;
                if (string5 == null) {
                    string5 = "";
                }
                String str4 = string5;
                if (StringsKt.isBlank(str4)) {
                    str4 = "video";
                }
                String str5 = str4;
                String str6 = (String) CollectionsKt.getOrNull(listSplit$default, 2);
                if (str6 != null && (string2 = StringsKt.trim((CharSequence) str6).toString()) != null && (intOrNull = StringsKt.toIntOrNull(string2)) != null) {
                    iIntValue = intOrNull.intValue();
                }
                int i = iIntValue;
                String str7 = (String) CollectionsKt.getOrNull(listSplit$default, 3);
                string = str7 != null ? StringsKt.trim((CharSequence) str7).toString() : null;
                return new SnifferEvent.MediaFound(str2, str5, i, string == null ? "" : string, "universal_media");
            }
        } else if (StringsKt.startsWith$default(string3, "gunes_subtitle_found:", false, 2, (Object) null)) {
            List listSplit$default2 = StringsKt.split$default((CharSequence) StringsKt.removePrefix(string3, (CharSequence) "gunes_subtitle_found:"), new String[]{"|"}, false, 0, 6, (Object) null);
            String str8 = (String) CollectionsKt.getOrNull(listSplit$default2, 0);
            String string6 = str8 != null ? StringsKt.trim((CharSequence) str8).toString() : null;
            if (string6 == null) {
                string6 = "";
            }
            if (!StringsKt.isBlank(string6)) {
                String str9 = (String) CollectionsKt.getOrNull(listSplit$default2, 1);
                String string7 = str9 != null ? StringsKt.trim((CharSequence) str9).toString() : null;
                if (string7 == null) {
                    string7 = "";
                }
                String str10 = string7;
                if (StringsKt.isBlank(str10)) {
                    str10 = "tr";
                }
                String str11 = str10;
                String str12 = (String) CollectionsKt.getOrNull(listSplit$default2, 2);
                string = str12 != null ? StringsKt.trim((CharSequence) str12).toString() : null;
                String str13 = string != null ? string : "";
                if (StringsKt.isBlank(str13)) {
                    str13 = "Altyazı";
                }
                return new SnifferEvent.SubtitleFound(string6, str11, str13);
            }
        } else if (StringsKt.startsWith$default(string3, "gunes_iframe_detected:", false, 2, (Object) null)) {
            String string8 = StringsKt.trim((CharSequence) StringsKt.removePrefix(string3, (CharSequence) "gunes_iframe_detected:")).toString();
            if (!StringsKt.isBlank(string8) && !IframeVideoExtractorConstantsKt.isTelemetryOrAnalyticsUrl(string8)) {
                return new SnifferEvent.IframeDetected(string8);
            }
        } else if (StringsKt.startsWith$default(string3, "xhr_response_video:", false, 2, (Object) null) || StringsKt.startsWith$default(string3, "video_src_prop:", false, 2, (Object) null) || StringsKt.startsWith$default(string3, "hls_load_source:", false, 2, (Object) null) || StringsKt.startsWith$default(string3, "player_hook_src:", false, 2, (Object) null)) {
            String string9 = StringsKt.trim((CharSequence) StringsKt.substringAfter$default(string3, ":", (String) null, 2, (Object) null)).toString();
            if (!StringsKt.isBlank(string9) && !IframeVideoExtractorConstantsKt.isTelemetryOrAnalyticsUrl(string9)) {
                return new SnifferEvent.MediaFound(string9, "legacy_hook", 0, "", "console_hook");
            }
        } else if (StringsKt.startsWith$default(string3, "browser_track_sub:", false, 2, (Object) null)) {
            List listSplit$default3 = StringsKt.split$default((CharSequence) StringsKt.removePrefix(string3, (CharSequence) "browser_track_sub:"), new String[]{"|"}, false, 0, 6, (Object) null);
            if (listSplit$default3.size() >= 3) {
                String string10 = StringsKt.trim((CharSequence) listSplit$default3.get(0)).toString();
                String string11 = StringsKt.trim((CharSequence) listSplit$default3.get(1)).toString();
                String string12 = StringsKt.trim((CharSequence) CollectionsKt.joinToString$default(CollectionsKt.drop(listSplit$default3, 2), "|", null, null, 0, null, null, 62, null)).toString();
                if (!StringsKt.isBlank(string12)) {
                    return new SnifferEvent.SubtitleFound(string12, string10, string11);
                }
            }
        } else if (StringsKt.startsWith$default(string3, "player_iframe_detected:", false, 2, (Object) null)) {
            String string13 = StringsKt.trim((CharSequence) StringsKt.removePrefix(string3, (CharSequence) "player_iframe_detected:")).toString();
            if (!StringsKt.isBlank(string13) && !IframeVideoExtractorConstantsKt.isTelemetryOrAnalyticsUrl(string13)) {
                return new SnifferEvent.IframeDetected(string13);
            }
        } else if (StringsKt.startsWith$default(string3, "player_quality_stream:", false, 2, (Object) null)) {
            List listSplit$default4 = StringsKt.split$default((CharSequence) StringsKt.removePrefix(string3, (CharSequence) "player_quality_stream:"), new String[]{"|"}, false, 0, 6, (Object) null);
            String str14 = (String) CollectionsKt.getOrNull(listSplit$default4, 0);
            String string14 = str14 != null ? StringsKt.trim((CharSequence) str14).toString() : null;
            String str15 = string14 == null ? "" : string14;
            if (!StringsKt.isBlank(str15) && !IframeVideoExtractorConstantsKt.isTelemetryOrAnalyticsUrl(str15)) {
                String str16 = (String) CollectionsKt.getOrNull(listSplit$default4, 1);
                String string15 = str16 != null ? StringsKt.trim((CharSequence) str16).toString() : null;
                String str17 = string15 == null ? "" : string15;
                String str18 = (String) CollectionsKt.getOrNull(listSplit$default4, 2);
                string = str18 != null ? StringsKt.trim((CharSequence) str18).toString() : null;
                String str19 = string != null ? string : "";
                if (StringsKt.isBlank(str19)) {
                    str19 = DownloadRequest.TYPE_HLS;
                }
                return new SnifferEvent.MediaFound(str15, str19, 0, str17, "quality_stream");
            }
        }
        return null;
    }
}
