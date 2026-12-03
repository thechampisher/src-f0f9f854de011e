package com.gunes.tv;

import android.util.Log;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import java.net.URLEncoder;
import java.util.Locale;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.collections.MapsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.random.Random;
import kotlin.ranges.IntRange;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONObject;

/* JADX INFO: compiled from: TurkuvazResolver.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0005\bÇ\u0002\u0018\u00002\u00020\u0001:\u0002\u0012\u0013B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u0005J\u000e\u0010\f\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0005J\u000e\u0010\r\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0005J&\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\u0010\u001a\u00020\u00052\u0014\b\u0002\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u0007R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0014"}, d2 = {"Lcom/gunes/tv/TurkuvazResolver;", "", "<init>", "()V", "TAG", "", "CHANNEL_CONFIGS", "", "Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;", "isSupportedUrl", "", ImagesContract.URL, "isSignedStreamUrl", "isUnsignedAtvDaionManifestUrl", "resolveSync", "Lcom/gunes/tv/TurkuvazResolver$ResolvedMedia;", "inputUrl", "initialHeaders", "ResolvedMedia", "ChannelConfig", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class TurkuvazResolver {
    private static final String TAG = "TurkuvazResolver";
    public static final TurkuvazResolver INSTANCE = new TurkuvazResolver();
    private static final Map<String, ChannelConfig> CHANNEL_CONFIGS = MapsKt.mapOf(TuplesKt.to("atv", new ChannelConfig("https://trkvz.daioncdn.net/atv/atv.m3u8?ce=3&app=d1ce2d40-5256-4550-b02e-e73c185a314e", "https://www.atv.com.tr")), TuplesKt.to("a2tv", new ChannelConfig("https://trkvz.daioncdn.net/a2tv/a2tv.m3u8?ce=3&app=59363a60-be96-4f73-9eff-355d0ff2c758", "https://www.a2tv.com.tr")), TuplesKt.to("aspor", new ChannelConfig("https://trkvz.daioncdn.net/aspor/aspor.m3u8?ce=3&app=b8b7d9ea-0c7b-4029-a1b4-282da5f33333", "https://www.aspor.com.tr")), TuplesKt.to("ahaber", new ChannelConfig("https://trkvz.daioncdn.net/ahaber/ahaber.m3u8?app=b8b7d9ea-0c7b-4029-a1b4-282da5f33333", "https://www.ahaber.com.tr")), TuplesKt.to("minikago", new ChannelConfig("https://trkvz.daioncdn.net/minikago/minikago.m3u8?app=b8b7d9ea-0c7b-4029-a1b4-282da5f33333", "https://www.minika.com.tr")), TuplesKt.to("minikacocuk", new ChannelConfig("https://trkvz.daioncdn.net/minikago_cocuk/minikago_cocuk.m3u8?app=b8b7d9ea-0c7b-4029-a1b4-282da5f33333", "https://www.minika.com.tr")));
    public static final int $stable = 8;

    private TurkuvazResolver() {
    }

    /* JADX INFO: compiled from: TurkuvazResolver.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010$\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B+\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\u0015\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J3\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u0014\b\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u001d\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\n¨\u0006\u0018"}, d2 = {"Lcom/gunes/tv/TurkuvazResolver$ResolvedMedia;", "", "streamUrl", "", "headers", "", "detectedReferer", "<init>", "(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)V", "getStreamUrl", "()Ljava/lang/String;", "getHeaders", "()Ljava/util/Map;", "getDetectedReferer", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class ResolvedMedia {
        public static final int $stable = 8;
        private final String detectedReferer;
        private final Map<String, String> headers;
        private final String streamUrl;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ ResolvedMedia copy$default(ResolvedMedia resolvedMedia, String str, Map map, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = resolvedMedia.streamUrl;
            }
            if ((i & 2) != 0) {
                map = resolvedMedia.headers;
            }
            if ((i & 4) != 0) {
                str2 = resolvedMedia.detectedReferer;
            }
            return resolvedMedia.copy(str, map, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getStreamUrl() {
            return this.streamUrl;
        }

        public final Map<String, String> component2() {
            return this.headers;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getDetectedReferer() {
            return this.detectedReferer;
        }

        public final ResolvedMedia copy(String streamUrl, Map<String, String> headers, String detectedReferer) {
            Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
            Intrinsics.checkNotNullParameter(headers, "headers");
            Intrinsics.checkNotNullParameter(detectedReferer, "detectedReferer");
            return new ResolvedMedia(streamUrl, headers, detectedReferer);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ResolvedMedia)) {
                return false;
            }
            ResolvedMedia resolvedMedia = (ResolvedMedia) other;
            return Intrinsics.areEqual(this.streamUrl, resolvedMedia.streamUrl) && Intrinsics.areEqual(this.headers, resolvedMedia.headers) && Intrinsics.areEqual(this.detectedReferer, resolvedMedia.detectedReferer);
        }

        public int hashCode() {
            return (((this.streamUrl.hashCode() * 31) + this.headers.hashCode()) * 31) + this.detectedReferer.hashCode();
        }

        public String toString() {
            return "ResolvedMedia(streamUrl=" + this.streamUrl + ", headers=" + this.headers + ", detectedReferer=" + this.detectedReferer + ")";
        }

        public ResolvedMedia(String streamUrl, Map<String, String> headers, String detectedReferer) {
            Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
            Intrinsics.checkNotNullParameter(headers, "headers");
            Intrinsics.checkNotNullParameter(detectedReferer, "detectedReferer");
            this.streamUrl = streamUrl;
            this.headers = headers;
            this.detectedReferer = detectedReferer;
        }

        public final String getStreamUrl() {
            return this.streamUrl;
        }

        public final Map<String, String> getHeaders() {
            return this.headers;
        }

        public final String getDetectedReferer() {
            return this.detectedReferer;
        }
    }

    /* JADX INFO: compiled from: TurkuvazResolver.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\t\u0010\n\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000b\u001a\u00020\u0003HÆ\u0003J\u001d\u0010\f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\r\u001a\u00020\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0010\u001a\u00020\u0011HÖ\u0001J\t\u0010\u0012\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\b¨\u0006\u0013"}, d2 = {"Lcom/gunes/tv/TurkuvazResolver$ChannelConfig;", "", "streamUrl", "", "origin", "<init>", "(Ljava/lang/String;Ljava/lang/String;)V", "getStreamUrl", "()Ljava/lang/String;", "getOrigin", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class ChannelConfig {
        public static final int $stable = 0;
        private final String origin;
        private final String streamUrl;

        public static /* synthetic */ ChannelConfig copy$default(ChannelConfig channelConfig, String str, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = channelConfig.streamUrl;
            }
            if ((i & 2) != 0) {
                str2 = channelConfig.origin;
            }
            return channelConfig.copy(str, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getStreamUrl() {
            return this.streamUrl;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getOrigin() {
            return this.origin;
        }

        public final ChannelConfig copy(String streamUrl, String origin) {
            Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
            Intrinsics.checkNotNullParameter(origin, "origin");
            return new ChannelConfig(streamUrl, origin);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ChannelConfig)) {
                return false;
            }
            ChannelConfig channelConfig = (ChannelConfig) other;
            return Intrinsics.areEqual(this.streamUrl, channelConfig.streamUrl) && Intrinsics.areEqual(this.origin, channelConfig.origin);
        }

        public int hashCode() {
            return (this.streamUrl.hashCode() * 31) + this.origin.hashCode();
        }

        public String toString() {
            return "ChannelConfig(streamUrl=" + this.streamUrl + ", origin=" + this.origin + ")";
        }

        public ChannelConfig(String streamUrl, String origin) {
            Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
            Intrinsics.checkNotNullParameter(origin, "origin");
            this.streamUrl = streamUrl;
            this.origin = origin;
        }

        public final String getStreamUrl() {
            return this.streamUrl;
        }

        public final String getOrigin() {
            return this.origin;
        }
    }

    public final boolean isSupportedUrl(String url) {
        String str = url;
        if (str == null || StringsKt.isBlank(str)) {
            return false;
        }
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = url.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str2 = lowerCase;
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "atv.com.tr", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "atvavrupa.tv", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "a2tv.com.tr", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "aspor.com.tr", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "ahaber.com.tr", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "minika.com.tr", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "vavtv.com.tr", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "securevideotoken.tmgrup.com.tr", false, 2, (Object) null)) {
            return true;
        }
        return StringsKt.contains$default((CharSequence) str2, (CharSequence) "daioncdn.net", false, 2, (Object) null) && (StringsKt.contains$default((CharSequence) str2, (CharSequence) "/atv/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/a2tv/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/aspor/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/ahaber/", false, 2, (Object) null));
    }

    public final boolean isSignedStreamUrl(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = url.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str = lowerCase;
        return StringsKt.contains$default((CharSequence) str, (CharSequence) "daioncdn.net", false, 2, (Object) null) && (StringsKt.contains$default((CharSequence) str, (CharSequence) "st=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "&st=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "?st=", false, 2, (Object) null)) && (StringsKt.contains$default((CharSequence) str, (CharSequence) "e=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "&e=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "?e=", false, 2, (Object) null));
    }

    public final boolean isUnsignedAtvDaionManifestUrl(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = url.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str = lowerCase;
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) ".m3u8", false, 2, (Object) null) && StringsKt.contains$default((CharSequence) str, (CharSequence) "daioncdn.net", false, 2, (Object) null) && StringsKt.contains$default((CharSequence) str, (CharSequence) "/atv/", false, 2, (Object) null)) {
            return !isSignedStreamUrl(url);
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ ResolvedMedia resolveSync$default(TurkuvazResolver turkuvazResolver, String str, Map map, int i, Object obj) {
        if ((i & 2) != 0) {
            map = MapsKt.emptyMap();
        }
        return turkuvazResolver.resolveSync(str, map);
    }

    /* JADX WARN: Code duplicated, block: B:100:0x02f3 A[Catch: all -> 0x032b, TryCatch #4 {all -> 0x032b, blocks: (B:101:0x0326, B:91:0x02a8, B:94:0x02af, B:96:0x02bc, B:97:0x02cc, B:99:0x02ec, B:100:0x02f3, B:109:0x0332, B:110:0x0335, B:107:0x0330), top: B:132:0x004b, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:120:0x034e  */
    /* JADX WARN: Code duplicated, block: B:123:0x0369  */
    /* JADX WARN: Code duplicated, block: B:124:0x036b  */
    /* JADX WARN: Code duplicated, block: B:67:0x01c4 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:68:0x01c6 A[Catch: all -> 0x0339, TryCatch #3 {all -> 0x0339, blocks: (B:6:0x004d, B:8:0x0067, B:9:0x006d, B:10:0x007d, B:13:0x0087, B:16:0x0091, B:18:0x0099, B:19:0x00a8, B:21:0x00ba, B:22:0x00c0, B:24:0x00cc, B:29:0x00e0, B:32:0x00f2, B:34:0x0100, B:37:0x0110, B:39:0x011e, B:42:0x012d, B:44:0x013b, B:47:0x014a, B:49:0x0158, B:51:0x0166, B:52:0x016a, B:60:0x01a2, B:64:0x01b3, B:72:0x01dd, B:75:0x01e5, B:77:0x01fc, B:78:0x0202, B:68:0x01c6, B:70:0x01cc, B:53:0x0171, B:55:0x0178, B:56:0x0183, B:57:0x018e, B:58:0x0199), top: B:132:0x004b }] */
    /* JADX WARN: Code duplicated, block: B:70:0x01cc A[Catch: all -> 0x0339, TryCatch #3 {all -> 0x0339, blocks: (B:6:0x004d, B:8:0x0067, B:9:0x006d, B:10:0x007d, B:13:0x0087, B:16:0x0091, B:18:0x0099, B:19:0x00a8, B:21:0x00ba, B:22:0x00c0, B:24:0x00cc, B:29:0x00e0, B:32:0x00f2, B:34:0x0100, B:37:0x0110, B:39:0x011e, B:42:0x012d, B:44:0x013b, B:47:0x014a, B:49:0x0158, B:51:0x0166, B:52:0x016a, B:60:0x01a2, B:64:0x01b3, B:72:0x01dd, B:75:0x01e5, B:77:0x01fc, B:78:0x0202, B:68:0x01c6, B:70:0x01cc, B:53:0x0171, B:55:0x0178, B:56:0x0183, B:57:0x018e, B:58:0x0199), top: B:132:0x004b }] */
    /* JADX WARN: Code duplicated, block: B:74:0x01e3  */
    /* JADX WARN: Code duplicated, block: B:77:0x01fc A[Catch: all -> 0x0339, TryCatch #3 {all -> 0x0339, blocks: (B:6:0x004d, B:8:0x0067, B:9:0x006d, B:10:0x007d, B:13:0x0087, B:16:0x0091, B:18:0x0099, B:19:0x00a8, B:21:0x00ba, B:22:0x00c0, B:24:0x00cc, B:29:0x00e0, B:32:0x00f2, B:34:0x0100, B:37:0x0110, B:39:0x011e, B:42:0x012d, B:44:0x013b, B:47:0x014a, B:49:0x0158, B:51:0x0166, B:52:0x016a, B:60:0x01a2, B:64:0x01b3, B:72:0x01dd, B:75:0x01e5, B:77:0x01fc, B:78:0x0202, B:68:0x01c6, B:70:0x01cc, B:53:0x0171, B:55:0x0178, B:56:0x0183, B:57:0x018e, B:58:0x0199), top: B:132:0x004b }] */
    /* JADX WARN: Code duplicated, block: B:81:0x0282 A[Catch: all -> 0x0296, TRY_ENTER, TRY_LEAVE, TryCatch #1 {all -> 0x0296, blocks: (B:81:0x0282, B:87:0x02a1), top: B:129:0x0280 }] */
    /* JADX WARN: Code duplicated, block: B:85:0x029b A[Catch: all -> 0x032d, TRY_ENTER, TRY_LEAVE, TryCatch #6 {all -> 0x032d, blocks: (B:79:0x0279, B:85:0x029b), top: B:135:0x0279 }] */
    /* JADX WARN: Code duplicated, block: B:87:0x02a1 A[Catch: all -> 0x0296, TRY_ENTER, TRY_LEAVE, TryCatch #1 {all -> 0x0296, blocks: (B:81:0x0282, B:87:0x02a1), top: B:129:0x0280 }] */
    /* JADX WARN: Code duplicated, block: B:93:0x02ad  */
    /* JADX WARN: Code duplicated, block: B:94:0x02af A[Catch: all -> 0x032b, TryCatch #4 {all -> 0x032b, blocks: (B:101:0x0326, B:91:0x02a8, B:94:0x02af, B:96:0x02bc, B:97:0x02cc, B:99:0x02ec, B:100:0x02f3, B:109:0x0332, B:110:0x0335, B:107:0x0330), top: B:132:0x004b, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:96:0x02bc A[Catch: all -> 0x032b, TryCatch #4 {all -> 0x032b, blocks: (B:101:0x0326, B:91:0x02a8, B:94:0x02af, B:96:0x02bc, B:97:0x02cc, B:99:0x02ec, B:100:0x02f3, B:109:0x0332, B:110:0x0335, B:107:0x0330), top: B:132:0x004b, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:97:0x02cc A[Catch: all -> 0x032b, TryCatch #4 {all -> 0x032b, blocks: (B:101:0x0326, B:91:0x02a8, B:94:0x02af, B:96:0x02bc, B:97:0x02cc, B:99:0x02ec, B:100:0x02f3, B:109:0x0332, B:110:0x0335, B:107:0x0330), top: B:132:0x004b, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:99:0x02ec A[Catch: all -> 0x032b, TryCatch #4 {all -> 0x032b, blocks: (B:101:0x0326, B:91:0x02a8, B:94:0x02af, B:96:0x02bc, B:97:0x02cc, B:99:0x02ec, B:100:0x02f3, B:109:0x0332, B:110:0x0335, B:107:0x0330), top: B:132:0x004b, inners: #0 }] */
    /* JADX WARN: Instruction removed from duplicated block: B:100:0x02f3, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:120:0x034e, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:81:0x0282, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:96:0x02bc, please report this as an issue */
    public final ResolvedMedia resolveSync(String inputUrl, Map<String, String> initialHeaders) {
        Object objM11376constructorimpl;
        Throwable thM11379exceptionOrNullimpl;
        Object obj;
        ChannelConfig channelConfig;
        ChannelConfig channelConfig2;
        String str;
        ChannelConfig channelConfig3;
        String streamUrl;
        String origin;
        String str2;
        String strFirefoxMobileUserAgent;
        Response responseExecute;
        Throwable th;
        Response response;
        String strString;
        JSONObject jSONObject;
        String string;
        ResolvedMedia resolvedMedia;
        Map<String, ChannelConfig> map;
        String str3;
        String str4 = "securevideotoken isteği başarısız: HTTP ";
        Intrinsics.checkNotNullParameter(inputUrl, "inputUrl");
        Intrinsics.checkNotNullParameter(initialHeaders, "initialHeaders");
        try {
            Result.Companion companion = Result.INSTANCE;
            TurkuvazResolver turkuvazResolver = this;
            Locale ROOT = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
            String lowerCase = inputUrl.toLowerCase(ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            try {
                try {
                    if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "atvavrupa", false, 2, (Object) null)) {
                        Pair[] pairArr = new Pair[3];
                        pairArr[0] = TuplesKt.to(HttpHeaders.ORIGIN, "https://www.atvavrupa.tv");
                        pairArr[1] = TuplesKt.to(HttpHeaders.REFERER, "https://www.atvavrupa.tv/");
                        String strFirefoxMobileUserAgent2 = initialHeaders.get("User-Agent");
                        if (strFirefoxMobileUserAgent2 == null) {
                            strFirefoxMobileUserAgent2 = BrowserIdentityProfile.INSTANCE.firefoxMobileUserAgent();
                        }
                        pairArr[2] = TuplesKt.to("User-Agent", strFirefoxMobileUserAgent2);
                        resolvedMedia = new ResolvedMedia("https://trkvz-live.ercdn.net/atvavrupahd/atvavrupahd.m3u8", MapsKt.mapOf(pairArr), "https://www.atvavrupa.tv/");
                    } else {
                        if (isSignedStreamUrl(inputUrl)) {
                            String str5 = initialHeaders.get(HttpHeaders.ORIGIN);
                            if (str5 == null) {
                                str5 = "https://www.atv.com.tr";
                            }
                            String str6 = initialHeaders.get(HttpHeaders.REFERER);
                            if (str6 == null) {
                                str6 = str5 + "/";
                            }
                            Map mutableMap = MapsKt.toMutableMap(initialHeaders);
                            mutableMap.put(HttpHeaders.ORIGIN, str5);
                            mutableMap.put(HttpHeaders.REFERER, str6);
                            String strFirefoxMobileUserAgent3 = initialHeaders.get("User-Agent");
                            if (strFirefoxMobileUserAgent3 == null) {
                                strFirefoxMobileUserAgent3 = BrowserIdentityProfile.INSTANCE.firefoxMobileUserAgent();
                            }
                            mutableMap.put("User-Agent", strFirefoxMobileUserAgent3);
                            resolvedMedia = new ResolvedMedia(inputUrl, mutableMap, str6);
                        } else {
                            String str7 = lowerCase;
                            String str8 = null;
                            try {
                                try {
                                    try {
                                        if (StringsKt.contains$default((CharSequence) str7, (CharSequence) "/atv/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "atv.com.tr", false, 2, (Object) null)) {
                                            channelConfig = CHANNEL_CONFIGS.get("atv");
                                        } else if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "/a2tv/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "a2tv.com.tr", false, 2, (Object) null)) {
                                            channelConfig = CHANNEL_CONFIGS.get("a2tv");
                                        } else if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "/aspor/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "aspor.com.tr", false, 2, (Object) null)) {
                                            channelConfig = CHANNEL_CONFIGS.get("aspor");
                                        } else if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "/ahaber/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "ahaber.com.tr", false, 2, (Object) null)) {
                                            channelConfig = CHANNEL_CONFIGS.get("ahaber");
                                        } else {
                                            if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "minika", false, 2, (Object) null)) {
                                                if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) "cocuk", false, 2, (Object) null)) {
                                                    map = CHANNEL_CONFIGS;
                                                    str3 = "minikacocuk";
                                                } else {
                                                    map = CHANNEL_CONFIGS;
                                                    str3 = "minikago";
                                                }
                                                channelConfig = map.get(str3);
                                            } else {
                                                channelConfig2 = null;
                                            }
                                            str = lowerCase;
                                            channelConfig3 = channelConfig2;
                                            str8 = null;
                                            if (!StringsKt.contains$default((CharSequence) str, (CharSequence) "daioncdn.net", false, 2, (Object) null) && StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".m3u8", false, 2, (Object) null)) {
                                                streamUrl = inputUrl;
                                            } else if (channelConfig3 != null || (streamUrl = channelConfig3.getStreamUrl()) == null) {
                                                ChannelConfig channelConfig4 = CHANNEL_CONFIGS.get("atv");
                                                Intrinsics.checkNotNull(channelConfig4);
                                                streamUrl = channelConfig4.getStreamUrl();
                                            }
                                            if (channelConfig3 != null || (origin = channelConfig3.getOrigin()) == null) {
                                                origin = "https://www.atv.com.tr";
                                            }
                                            str2 = origin + "/";
                                            strFirefoxMobileUserAgent = initialHeaders.get("User-Agent");
                                            if (strFirefoxMobileUserAgent == null) {
                                                strFirefoxMobileUserAgent = BrowserIdentityProfile.INSTANCE.firefoxMobileUserAgent();
                                            }
                                            String strEncode = URLEncoder.encode(streamUrl, "UTF-8");
                                            responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(new Request.Builder().url("https://securevideotoken.tmgrup.com.tr/webtv/secure?" + RangesKt.random(new IntRange(100000, 999999), Random.INSTANCE) + "&url=" + strEncode).header(HttpHeaders.ORIGIN, origin).header(HttpHeaders.REFERER, str2).header("User-Agent", strFirefoxMobileUserAgent).header("X-isApp", "false").header("X-Rand", String.valueOf(System.currentTimeMillis())).header("Accept", "application/json, text/plain, */*").build()).execute();
                                            response = responseExecute;
                                            if (!response.getIsSuccessful()) {
                                                Log.w(TAG, "securevideotoken isteği başarısız: HTTP " + response.code());
                                            } else {
                                                ResponseBody responseBodyBody = response.body();
                                                strString = responseBodyBody != null ? responseBodyBody.string() : null;
                                                str4 = null;
                                                CloseableKt.closeFinally(responseExecute, null);
                                                if (strString == null) {
                                                    resolvedMedia = null;
                                                } else {
                                                    jSONObject = new JSONObject(strString);
                                                    if (!jSONObject.optBoolean("Success", false)) {
                                                        Log.w(TAG, "securevideotoken Success=false döndü: " + strString);
                                                    } else {
                                                        String strOptString = jSONObject.optString("Url", "");
                                                        Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                                                        string = StringsKt.trim((CharSequence) strOptString).toString();
                                                        if (StringsKt.isBlank(string)) {
                                                            Log.w(TAG, "securevideotoken boş Url döndü");
                                                        } else {
                                                            Log.i(TAG, "✅ [TurkuvazResolver] İmzalı canlı yayın akışı başarıyla çözüldü: " + StringsKt.take(string, 120));
                                                            resolvedMedia = new ResolvedMedia(string, MapsKt.mapOf(TuplesKt.to(HttpHeaders.ORIGIN, origin), TuplesKt.to(HttpHeaders.REFERER, str2), TuplesKt.to("User-Agent", strFirefoxMobileUserAgent)), str2);
                                                        }
                                                    }
                                                    resolvedMedia = null;
                                                }
                                            }
                                            str4 = null;
                                            CloseableKt.closeFinally(responseExecute, null);
                                            if (strString == null) {
                                                resolvedMedia = null;
                                            } else {
                                                jSONObject = new JSONObject(strString);
                                                if (!jSONObject.optBoolean("Success", false)) {
                                                    Log.w(TAG, "securevideotoken Success=false döndü: " + strString);
                                                } else {
                                                    String strOptString2 = jSONObject.optString("Url", "");
                                                    Intrinsics.checkNotNullExpressionValue(strOptString2, "optString(...)");
                                                    string = StringsKt.trim((CharSequence) strOptString2).toString();
                                                    if (StringsKt.isBlank(string)) {
                                                        Log.w(TAG, "securevideotoken boş Url döndü");
                                                    } else {
                                                        Log.i(TAG, "✅ [TurkuvazResolver] İmzalı canlı yayın akışı başarıyla çözüldü: " + StringsKt.take(string, 120));
                                                        resolvedMedia = new ResolvedMedia(string, MapsKt.mapOf(TuplesKt.to(HttpHeaders.ORIGIN, origin), TuplesKt.to(HttpHeaders.REFERER, str2), TuplesKt.to("User-Agent", strFirefoxMobileUserAgent)), str2);
                                                    }
                                                }
                                                resolvedMedia = null;
                                            }
                                        }
                                        if (!response.getIsSuccessful()) {
                                            Log.w(TAG, "securevideotoken isteği başarısız: HTTP " + response.code());
                                        } else {
                                            ResponseBody responseBodyBody2 = response.body();
                                            if (responseBodyBody2 != null) {
                                            }
                                            str4 = null;
                                            CloseableKt.closeFinally(responseExecute, null);
                                            if (strString == null) {
                                                resolvedMedia = null;
                                            } else {
                                                jSONObject = new JSONObject(strString);
                                                if (!jSONObject.optBoolean("Success", false)) {
                                                    Log.w(TAG, "securevideotoken Success=false döndü: " + strString);
                                                } else {
                                                    String strOptString3 = jSONObject.optString("Url", "");
                                                    Intrinsics.checkNotNullExpressionValue(strOptString3, "optString(...)");
                                                    string = StringsKt.trim((CharSequence) strOptString3).toString();
                                                    if (StringsKt.isBlank(string)) {
                                                        Log.w(TAG, "securevideotoken boş Url döndü");
                                                    } else {
                                                        Log.i(TAG, "✅ [TurkuvazResolver] İmzalı canlı yayın akışı başarıyla çözüldü: " + StringsKt.take(string, 120));
                                                        resolvedMedia = new ResolvedMedia(string, MapsKt.mapOf(TuplesKt.to(HttpHeaders.ORIGIN, origin), TuplesKt.to(HttpHeaders.REFERER, str2), TuplesKt.to("User-Agent", strFirefoxMobileUserAgent)), str2);
                                                    }
                                                }
                                                resolvedMedia = null;
                                            }
                                        }
                                        str4 = null;
                                        CloseableKt.closeFinally(responseExecute, null);
                                        if (strString == null) {
                                            resolvedMedia = null;
                                        } else {
                                            jSONObject = new JSONObject(strString);
                                            if (!jSONObject.optBoolean("Success", false)) {
                                                Log.w(TAG, "securevideotoken Success=false döndü: " + strString);
                                            } else {
                                                String strOptString4 = jSONObject.optString("Url", "");
                                                Intrinsics.checkNotNullExpressionValue(strOptString4, "optString(...)");
                                                string = StringsKt.trim((CharSequence) strOptString4).toString();
                                                if (StringsKt.isBlank(string)) {
                                                    Log.w(TAG, "securevideotoken boş Url döndü");
                                                } else {
                                                    Log.i(TAG, "✅ [TurkuvazResolver] İmzalı canlı yayın akışı başarıyla çözüldü: " + StringsKt.take(string, 120));
                                                    resolvedMedia = new ResolvedMedia(string, MapsKt.mapOf(TuplesKt.to(HttpHeaders.ORIGIN, origin), TuplesKt.to(HttpHeaders.REFERER, str2), TuplesKt.to("User-Agent", strFirefoxMobileUserAgent)), str2);
                                                }
                                            }
                                            resolvedMedia = null;
                                        }
                                    } catch (Throwable th2) {
                                        th = th2;
                                        str4 = null;
                                        try {
                                            throw th;
                                        } catch (Throwable th3) {
                                            CloseableKt.closeFinally(responseExecute, th);
                                            throw th3;
                                        }
                                    }
                                    response = responseExecute;
                                } catch (Throwable th4) {
                                    str4 = null;
                                    th = th4;
                                }
                                channelConfig2 = channelConfig;
                                str = lowerCase;
                                channelConfig3 = channelConfig2;
                                str8 = null;
                                if (!StringsKt.contains$default((CharSequence) str, (CharSequence) "daioncdn.net", false, 2, (Object) null)) {
                                    if (channelConfig3 != null) {
                                        ChannelConfig channelConfig5 = CHANNEL_CONFIGS.get("atv");
                                        Intrinsics.checkNotNull(channelConfig5);
                                        streamUrl = channelConfig5.getStreamUrl();
                                    } else {
                                        ChannelConfig channelConfig6 = CHANNEL_CONFIGS.get("atv");
                                        Intrinsics.checkNotNull(channelConfig6);
                                        streamUrl = channelConfig6.getStreamUrl();
                                    }
                                } else if (channelConfig3 != null) {
                                    ChannelConfig channelConfig7 = CHANNEL_CONFIGS.get("atv");
                                    Intrinsics.checkNotNull(channelConfig7);
                                    streamUrl = channelConfig7.getStreamUrl();
                                } else {
                                    ChannelConfig channelConfig8 = CHANNEL_CONFIGS.get("atv");
                                    Intrinsics.checkNotNull(channelConfig8);
                                    streamUrl = channelConfig8.getStreamUrl();
                                }
                                if (channelConfig3 != null) {
                                    origin = "https://www.atv.com.tr";
                                } else {
                                    origin = "https://www.atv.com.tr";
                                }
                                str2 = origin + "/";
                                strFirefoxMobileUserAgent = initialHeaders.get("User-Agent");
                                if (strFirefoxMobileUserAgent == null) {
                                    strFirefoxMobileUserAgent = BrowserIdentityProfile.INSTANCE.firefoxMobileUserAgent();
                                }
                                String strEncode2 = URLEncoder.encode(streamUrl, "UTF-8");
                                responseExecute = ConfiguredDataSourceFactory.INSTANCE.getHttpClient().newCall(new Request.Builder().url("https://securevideotoken.tmgrup.com.tr/webtv/secure?" + RangesKt.random(new IntRange(100000, 999999), Random.INSTANCE) + "&url=" + strEncode2).header(HttpHeaders.ORIGIN, origin).header(HttpHeaders.REFERER, str2).header("User-Agent", strFirefoxMobileUserAgent).header("X-isApp", "false").header("X-Rand", String.valueOf(System.currentTimeMillis())).header("Accept", "application/json, text/plain, */*").build()).execute();
                            } catch (Throwable th5) {
                                th = th5;
                                str4 = str8;
                                Result.Companion companion2 = Result.INSTANCE;
                                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                            }
                        }
                        objM11376constructorimpl = Result.m11376constructorimpl(resolvedMedia);
                        thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                        if (thM11379exceptionOrNullimpl != null) {
                            Log.w(TAG, "TurkuvazResolver çözümleme hatası: " + thM11379exceptionOrNullimpl.getMessage());
                        }
                        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                            obj = str4;
                        } else {
                            obj = objM11376constructorimpl;
                        }
                        return (ResolvedMedia) obj;
                    }
                    str4 = null;
                    objM11376constructorimpl = Result.m11376constructorimpl(resolvedMedia);
                } catch (Throwable th6) {
                    th = th6;
                    str4 = null;
                }
            } catch (Throwable th7) {
                th = th7;
                Result.Companion companion3 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
                if (thM11379exceptionOrNullimpl != null) {
                    Log.w(TAG, "TurkuvazResolver çözümleme hatası: " + thM11379exceptionOrNullimpl.getMessage());
                }
                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    obj = str4;
                } else {
                    obj = objM11376constructorimpl;
                }
                return (ResolvedMedia) obj;
            }
        } catch (Throwable th8) {
            th = th8;
            str4 = null;
        }
        thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.w(TAG, "TurkuvazResolver çözümleme hatası: " + thM11379exceptionOrNullimpl.getMessage());
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            obj = str4;
        } else {
            obj = objM11376constructorimpl;
        }
        return (ResolvedMedia) obj;
    }
}
