package com.gunes.tv;

import android.net.Uri;
import android.util.Log;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.cast.MediaTrack;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.messaging.Constants;
import java.net.URI;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.TimeUnit;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONArray;
import org.json.JSONObject;
import org.mozilla.geckoview.TranslationsController;
import org.mozilla.thirdparty.com.google.android.exoplayer2.offline.DownloadRequest;

/* JADX INFO: compiled from: MHubEngine.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000n\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0011\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\t\bÇ\u0002\u0018\u00002\u00020\u0001:\u0006IJKLMNB\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u001c\u001a\u00020\u00052\u0006\u0010\u001d\u001a\u00020\u0005J\u0016\u0010\u001e\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020\u00052\u0006\u0010 \u001a\u00020\u0005J\"\u0010!\u001a\u0004\u0018\u00010\u00122\u0006\u0010\"\u001a\u00020\u00052\b\b\u0002\u0010#\u001a\u00020\u001bH\u0086@¢\u0006\u0002\u0010$J\u001a\u0010%\u001a\u0004\u0018\u00010\u00122\u0006\u0010&\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020\u0005H\u0002J$\u0010'\u001a\u0010\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u00112\u0006\u0010(\u001a\u00020\u0005H\u0086@¢\u0006\u0002\u0010)J$\u0010*\u001a\u0010\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u00112\u0006\u0010(\u001a\u00020\u0005H\u0086@¢\u0006\u0002\u0010)J$\u0010+\u001a\u0010\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u00112\u0006\u0010(\u001a\u00020\u0005H\u0086@¢\u0006\u0002\u0010)J\u001c\u0010,\u001a\b\u0012\u0004\u0012\u00020.0-2\u0006\u0010/\u001a\u00020\u0005H\u0086@¢\u0006\u0002\u0010)J\"\u00100\u001a\u0004\u0018\u00010.2\u0006\u00101\u001a\u0002022\u0006\u00103\u001a\u00020\u00052\u0006\u00104\u001a\u00020\u0005H\u0002J \u00105\u001a\u00020\u00052\u0006\u00106\u001a\u00020\u00052\u0006\u00107\u001a\u00020\u00052\u0006\u00108\u001a\u00020\u0005H\u0002J\u000e\u00109\u001a\u00020\u001b2\u0006\u0010:\u001a\u00020\u0005J\u0018\u0010;\u001a\u00020\u001b2\u0006\u0010:\u001a\u00020\u00052\u0006\u0010<\u001a\u00020\u0005H\u0002J\"\u0010=\u001a\u0004\u0018\u00010\u00152\u0006\u0010>\u001a\u00020\u00052\b\b\u0002\u0010#\u001a\u00020\u001bH\u0086@¢\u0006\u0002\u0010$J\u0012\u0010?\u001a\u0004\u0018\u00010\u00052\u0006\u0010>\u001a\u00020\u0005H\u0002J,\u0010@\u001a\b\u0012\u0004\u0012\u00020A0-2\u0006\u0010/\u001a\u00020\u00052\u0006\u0010B\u001a\u00020\u00052\u0006\u0010C\u001a\u00020\u0005H\u0086@¢\u0006\u0002\u0010DJ,\u0010E\u001a\b\u0012\u0004\u0012\u00020F0-2\u0006\u0010/\u001a\u00020\u00052\u0006\u0010B\u001a\u00020\u00052\u0006\u0010C\u001a\u00020\u0005H\u0086@¢\u0006\u0002\u0010DJ\u0018\u0010G\u001a\u0004\u0018\u00010\u00122\u0006\u0010H\u001a\u00020\u0005H\u0086@¢\u0006\u0002\u0010)R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001b\u0010\t\u001a\u00020\n8@X\u0080\u0084\u0002¢\u0006\f\n\u0004\b\r\u0010\u000e\u001a\u0004\b\u000b\u0010\fR&\u0010\u000f\u001a\u001a\u0012\u0004\u0012\u00020\u0005\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u00130\u00110\u0010X\u0082\u0004¢\u0006\u0002\n\u0000R&\u0010\u0014\u001a\u001a\u0012\u0004\u0012\u00020\u0005\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0015\u0012\u0004\u0012\u00020\u00130\u00110\u0010X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0013X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0013X\u0082T¢\u0006\u0002\n\u0000RN\u0010\u0018\u001aB\u0012\f\u0012\n \u001a*\u0004\u0018\u00010\u00050\u0005\u0012\f\u0012\n \u001a*\u0004\u0018\u00010\u001b0\u001b \u001a* \u0012\f\u0012\n \u001a*\u0004\u0018\u00010\u00050\u0005\u0012\f\u0012\n \u001a*\u0004\u0018\u00010\u001b0\u001b\u0018\u00010\u00190\u0019X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006O"}, d2 = {"Lcom/gunes/tv/MHubEngine;", "", "<init>", "()V", "TAG", "", "BROWSER_UA", "JSON_MEDIA_TYPE", "Lokhttp3/MediaType;", "httpClient", "Lokhttp3/OkHttpClient;", "getHttpClient$app_release", "()Lokhttp3/OkHttpClient;", "httpClient$delegate", "Lkotlin/Lazy;", "manifestCache", "Ljava/util/concurrent/ConcurrentHashMap;", "Lkotlin/Pair;", "Lcom/gunes/tv/MHubEngine$MHubAddonManifest;", "", "resolvedCache", "Lcom/gunes/tv/MHubEngine$MHubResolveResult;", "MANIFEST_TTL_MS", "RESOLVED_TTL_MS", "registeredUrlPatterns", "Ljava/util/concurrent/ConcurrentHashMap$KeySetView;", "kotlin.jvm.PlatformType", "", "normalizeUrl", "rawUrl", "resolveRelativeUrl", "baseUrl", "relativeOrAbsolute", "fetchManifest", "rawBaseUrl", "forceRefresh", "(Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "downloadManifest", "manifestUrl", "resolveLiveAddonManifest", "rootBaseUrl", "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "resolveVodAddonManifest", "resolveSubtitleAddonManifest", "fetchChannels", "", "Lcom/gunes/tv/Channel;", "endpointUrl", "parseV2ChannelItem", "itm", "Lorg/json/JSONObject;", "addonBase", "fallbackCatalog", "resolveV2Category", "rawGroup", "rawCountry", "catalogFallback", "isMHubPlayUrl", ImagesContract.URL, "matchesPattern", "pattern", "resolveStream", "playUrl", "buildResolveApiUrl", "fetchVodSources", "Lcom/gunes/tv/MHubEngine$MHubSourceItem;", "itemType", "itemId", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchVodSubtitles", "Lcom/gunes/tv/MHubEngine$MHubSubtitleItem;", "detectMHubSupport", "webPageUrl", "MHubCatalog", "MHubSubAddonRef", "MHubAddonManifest", "MHubSourceItem", "MHubSubtitleItem", "MHubResolveResult", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class MHubEngine {
    public static final int $stable;
    private static final String BROWSER_UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36";
    private static final long MANIFEST_TTL_MS = 1800000;
    private static final long RESOLVED_TTL_MS = 1200000;
    private static final String TAG = "MHubEngine";
    private static final ConcurrentHashMap.KeySetView<String, Boolean> registeredUrlPatterns;
    public static final MHubEngine INSTANCE = new MHubEngine();
    private static final MediaType JSON_MEDIA_TYPE = MediaType.INSTANCE.get("application/json; charset=utf-8");

    /* JADX INFO: renamed from: httpClient$delegate, reason: from kotlin metadata */
    private static final Lazy httpClient = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.MHubEngine$$ExternalSyntheticLambda0
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return MHubEngine.httpClient_delegate$lambda$0();
        }
    });
    private static final ConcurrentHashMap<String, Pair<MHubAddonManifest, Long>> manifestCache = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, Pair<MHubResolveResult, Long>> resolvedCache = new ConcurrentHashMap<>();

    private MHubEngine() {
    }

    static {
        ConcurrentHashMap.KeySetView<String, Boolean> keySetViewNewKeySet = ConcurrentHashMap.newKeySet();
        keySetViewNewKeySet.add("*/live/play/*");
        keySetViewNewKeySet.add("*/play/*");
        keySetViewNewKeySet.add("*//geil.to/live/play/*");
        registeredUrlPatterns = keySetViewNewKeySet;
        $stable = 8;
    }

    public final OkHttpClient getHttpClient$app_release() {
        return (OkHttpClient) httpClient.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final OkHttpClient httpClient_delegate$lambda$0() {
        return AppHttpSecurityKt.newLenientOkHttpBuilder().connectTimeout(15L, TimeUnit.SECONDS).readTimeout(25L, TimeUnit.SECONDS).writeTimeout(15L, TimeUnit.SECONDS).followRedirects(true).followSslRedirects(true).build();
    }

    /* JADX INFO: compiled from: MHubEngine.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J'\u0010\u000f\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/MHubEngine$MHubCatalog;", "", "id", "", "type", "name", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getId", "()Ljava/lang/String;", "getType", "getName", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class MHubCatalog {
        public static final int $stable = 0;
        private final String id;
        private final String name;
        private final String type;

        public static /* synthetic */ MHubCatalog copy$default(MHubCatalog mHubCatalog, String str, String str2, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = mHubCatalog.id;
            }
            if ((i & 2) != 0) {
                str2 = mHubCatalog.type;
            }
            if ((i & 4) != 0) {
                str3 = mHubCatalog.name;
            }
            return mHubCatalog.copy(str, str2, str3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getType() {
            return this.type;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getName() {
            return this.name;
        }

        public final MHubCatalog copy(String id, String type, String name) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(type, "type");
            Intrinsics.checkNotNullParameter(name, "name");
            return new MHubCatalog(id, type, name);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof MHubCatalog)) {
                return false;
            }
            MHubCatalog mHubCatalog = (MHubCatalog) other;
            return Intrinsics.areEqual(this.id, mHubCatalog.id) && Intrinsics.areEqual(this.type, mHubCatalog.type) && Intrinsics.areEqual(this.name, mHubCatalog.name);
        }

        public int hashCode() {
            return (((this.id.hashCode() * 31) + this.type.hashCode()) * 31) + this.name.hashCode();
        }

        public String toString() {
            return "MHubCatalog(id=" + this.id + ", type=" + this.type + ", name=" + this.name + ")";
        }

        public MHubCatalog(String id, String type, String name) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(type, "type");
            Intrinsics.checkNotNullParameter(name, "name");
            this.id = id;
            this.type = type;
            this.name = name;
        }

        public final String getId() {
            return this.id;
        }

        public final String getType() {
            return this.type;
        }

        public final String getName() {
            return this.name;
        }
    }

    /* JADX INFO: compiled from: MHubEngine.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0012\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\b¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0016\u001a\u00020\bHÆ\u0003J;\u0010\u0017\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\bHÆ\u0001J\u0013\u0010\u0018\u001a\u00020\b2\b\u0010\u0019\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001a\u001a\u00020\u001bHÖ\u0001J\t\u0010\u001c\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\fR\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011¨\u0006\u001d"}, d2 = {"Lcom/gunes/tv/MHubEngine$MHubSubAddonRef;", "", ImagesContract.URL, "", "name", "description", "icon", "enabled", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V", "getUrl", "()Ljava/lang/String;", "getName", "getDescription", "getIcon", "getEnabled", "()Z", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class MHubSubAddonRef {
        public static final int $stable = 0;
        private final String description;
        private final boolean enabled;
        private final String icon;
        private final String name;
        private final String url;

        public static /* synthetic */ MHubSubAddonRef copy$default(MHubSubAddonRef mHubSubAddonRef, String str, String str2, String str3, String str4, boolean z, int i, Object obj) {
            if ((i & 1) != 0) {
                str = mHubSubAddonRef.url;
            }
            if ((i & 2) != 0) {
                str2 = mHubSubAddonRef.name;
            }
            if ((i & 4) != 0) {
                str3 = mHubSubAddonRef.description;
            }
            if ((i & 8) != 0) {
                str4 = mHubSubAddonRef.icon;
            }
            if ((i & 16) != 0) {
                z = mHubSubAddonRef.enabled;
            }
            boolean z2 = z;
            String str5 = str3;
            return mHubSubAddonRef.copy(str, str2, str5, str4, z2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getDescription() {
            return this.description;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getIcon() {
            return this.icon;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final boolean getEnabled() {
            return this.enabled;
        }

        public final MHubSubAddonRef copy(String url, String name, String description, String icon, boolean enabled) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(description, "description");
            Intrinsics.checkNotNullParameter(icon, "icon");
            return new MHubSubAddonRef(url, name, description, icon, enabled);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof MHubSubAddonRef)) {
                return false;
            }
            MHubSubAddonRef mHubSubAddonRef = (MHubSubAddonRef) other;
            return Intrinsics.areEqual(this.url, mHubSubAddonRef.url) && Intrinsics.areEqual(this.name, mHubSubAddonRef.name) && Intrinsics.areEqual(this.description, mHubSubAddonRef.description) && Intrinsics.areEqual(this.icon, mHubSubAddonRef.icon) && this.enabled == mHubSubAddonRef.enabled;
        }

        public int hashCode() {
            return (((((((this.url.hashCode() * 31) + this.name.hashCode()) * 31) + this.description.hashCode()) * 31) + this.icon.hashCode()) * 31) + Boolean.hashCode(this.enabled);
        }

        public String toString() {
            return "MHubSubAddonRef(url=" + this.url + ", name=" + this.name + ", description=" + this.description + ", icon=" + this.icon + ", enabled=" + this.enabled + ")";
        }

        public MHubSubAddonRef(String url, String name, String description, String icon, boolean z) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(description, "description");
            Intrinsics.checkNotNullParameter(icon, "icon");
            this.url = url;
            this.name = name;
            this.description = description;
            this.icon = icon;
            this.enabled = z;
        }

        public final String getUrl() {
            return this.url;
        }

        public final String getName() {
            return this.name;
        }

        public final String getDescription() {
            return this.description;
        }

        public final String getIcon() {
            return this.icon;
        }

        public final boolean getEnabled() {
            return this.enabled;
        }
    }

    /* JADX INFO: compiled from: MHubEngine.kt */
    @Metadata(d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b!\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0087\b\u0018\u00002\u00020\u0001B\u008b\u0001\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\b\u001a\u00020\u0003\u0012\f\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u00030\n\u0012\f\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\u00030\n\u0012\f\u0010\f\u001a\b\u0012\u0004\u0012\u00020\r0\n\u0012\f\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u00030\n\u0012\f\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00100\n\u0012\f\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\u00030\n\u0012\u0006\u0010\u0012\u001a\u00020\u0003¢\u0006\u0004\b\u0013\u0010\u0014J\t\u0010$\u001a\u00020\u0003HÆ\u0003J\t\u0010%\u001a\u00020\u0003HÆ\u0003J\t\u0010&\u001a\u00020\u0006HÆ\u0003J\t\u0010'\u001a\u00020\u0003HÆ\u0003J\t\u0010(\u001a\u00020\u0003HÆ\u0003J\u000f\u0010)\u001a\b\u0012\u0004\u0012\u00020\u00030\nHÆ\u0003J\u000f\u0010*\u001a\b\u0012\u0004\u0012\u00020\u00030\nHÆ\u0003J\u000f\u0010+\u001a\b\u0012\u0004\u0012\u00020\r0\nHÆ\u0003J\u000f\u0010,\u001a\b\u0012\u0004\u0012\u00020\u00030\nHÆ\u0003J\u000f\u0010-\u001a\b\u0012\u0004\u0012\u00020\u00100\nHÆ\u0003J\u000f\u0010.\u001a\b\u0012\u0004\u0012\u00020\u00030\nHÆ\u0003J\t\u0010/\u001a\u00020\u0003HÆ\u0003J¥\u0001\u00100\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\u00032\b\b\u0002\u0010\b\u001a\u00020\u00032\u000e\b\u0002\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u00030\n2\u000e\b\u0002\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\u00030\n2\u000e\b\u0002\u0010\f\u001a\b\u0012\u0004\u0012\u00020\r0\n2\u000e\b\u0002\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u00030\n2\u000e\b\u0002\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00100\n2\u000e\b\u0002\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\u00030\n2\b\b\u0002\u0010\u0012\u001a\u00020\u0003HÆ\u0001J\u0013\u00101\u001a\u0002022\b\u00103\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u00104\u001a\u00020\u0006HÖ\u0001J\t\u00105\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0016R\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0019R\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0016R\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0016R\u0017\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u00030\n¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u001dR\u0017\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\u00030\n¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u001dR\u0017\u0010\f\u001a\b\u0012\u0004\u0012\u00020\r0\n¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010\u001dR\u0017\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u00030\n¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u001dR\u0017\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00100\n¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\u001dR\u0017\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\u00030\n¢\u0006\b\n\u0000\u001a\u0004\b\"\u0010\u001dR\u0011\u0010\u0012\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b#\u0010\u0016¨\u00066"}, d2 = {"Lcom/gunes/tv/MHubEngine$MHubAddonManifest;", "", "id", "", "name", "specVersion", "", "description", "icon", "resources", "", "types", "catalogs", "Lcom/gunes/tv/MHubEngine$MHubCatalog;", "urlPatterns", "subAddons", "Lcom/gunes/tv/MHubEngine$MHubSubAddonRef;", "requires", "baseUrl", "<init>", "(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V", "getId", "()Ljava/lang/String;", "getName", "getSpecVersion", "()I", "getDescription", "getIcon", "getResources", "()Ljava/util/List;", "getTypes", "getCatalogs", "getUrlPatterns", "getSubAddons", "getRequires", "getBaseUrl", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "component11", "component12", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class MHubAddonManifest {
        public static final int $stable = 8;
        private final String baseUrl;
        private final List<MHubCatalog> catalogs;
        private final String description;
        private final String icon;
        private final String id;
        private final String name;
        private final List<String> requires;
        private final List<String> resources;
        private final int specVersion;
        private final List<MHubSubAddonRef> subAddons;
        private final List<String> types;
        private final List<String> urlPatterns;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ MHubAddonManifest copy$default(MHubAddonManifest mHubAddonManifest, String str, String str2, int i, String str3, String str4, List list, List list2, List list3, List list4, List list5, List list6, String str5, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                str = mHubAddonManifest.id;
            }
            if ((i2 & 2) != 0) {
                str2 = mHubAddonManifest.name;
            }
            if ((i2 & 4) != 0) {
                i = mHubAddonManifest.specVersion;
            }
            if ((i2 & 8) != 0) {
                str3 = mHubAddonManifest.description;
            }
            if ((i2 & 16) != 0) {
                str4 = mHubAddonManifest.icon;
            }
            if ((i2 & 32) != 0) {
                list = mHubAddonManifest.resources;
            }
            if ((i2 & 64) != 0) {
                list2 = mHubAddonManifest.types;
            }
            if ((i2 & 128) != 0) {
                list3 = mHubAddonManifest.catalogs;
            }
            if ((i2 & 256) != 0) {
                list4 = mHubAddonManifest.urlPatterns;
            }
            if ((i2 & 512) != 0) {
                list5 = mHubAddonManifest.subAddons;
            }
            if ((i2 & 1024) != 0) {
                list6 = mHubAddonManifest.requires;
            }
            if ((i2 & 2048) != 0) {
                str5 = mHubAddonManifest.baseUrl;
            }
            List list7 = list6;
            String str6 = str5;
            List list8 = list4;
            List list9 = list5;
            List list10 = list2;
            List list11 = list3;
            String str7 = str4;
            List list12 = list;
            return mHubAddonManifest.copy(str, str2, i, str3, str7, list12, list10, list11, list8, list9, list7, str6);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getId() {
            return this.id;
        }

        public final List<MHubSubAddonRef> component10() {
            return this.subAddons;
        }

        public final List<String> component11() {
            return this.requires;
        }

        /* JADX INFO: renamed from: component12, reason: from getter */
        public final String getBaseUrl() {
            return this.baseUrl;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final int getSpecVersion() {
            return this.specVersion;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getDescription() {
            return this.description;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getIcon() {
            return this.icon;
        }

        public final List<String> component6() {
            return this.resources;
        }

        public final List<String> component7() {
            return this.types;
        }

        public final List<MHubCatalog> component8() {
            return this.catalogs;
        }

        public final List<String> component9() {
            return this.urlPatterns;
        }

        public final MHubAddonManifest copy(String id, String name, int specVersion, String description, String icon, List<String> resources, List<String> types, List<MHubCatalog> catalogs, List<String> urlPatterns, List<MHubSubAddonRef> subAddons, List<String> requires, String baseUrl) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(description, "description");
            Intrinsics.checkNotNullParameter(icon, "icon");
            Intrinsics.checkNotNullParameter(resources, "resources");
            Intrinsics.checkNotNullParameter(types, "types");
            Intrinsics.checkNotNullParameter(catalogs, "catalogs");
            Intrinsics.checkNotNullParameter(urlPatterns, "urlPatterns");
            Intrinsics.checkNotNullParameter(subAddons, "subAddons");
            Intrinsics.checkNotNullParameter(requires, "requires");
            Intrinsics.checkNotNullParameter(baseUrl, "baseUrl");
            return new MHubAddonManifest(id, name, specVersion, description, icon, resources, types, catalogs, urlPatterns, subAddons, requires, baseUrl);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof MHubAddonManifest)) {
                return false;
            }
            MHubAddonManifest mHubAddonManifest = (MHubAddonManifest) other;
            return Intrinsics.areEqual(this.id, mHubAddonManifest.id) && Intrinsics.areEqual(this.name, mHubAddonManifest.name) && this.specVersion == mHubAddonManifest.specVersion && Intrinsics.areEqual(this.description, mHubAddonManifest.description) && Intrinsics.areEqual(this.icon, mHubAddonManifest.icon) && Intrinsics.areEqual(this.resources, mHubAddonManifest.resources) && Intrinsics.areEqual(this.types, mHubAddonManifest.types) && Intrinsics.areEqual(this.catalogs, mHubAddonManifest.catalogs) && Intrinsics.areEqual(this.urlPatterns, mHubAddonManifest.urlPatterns) && Intrinsics.areEqual(this.subAddons, mHubAddonManifest.subAddons) && Intrinsics.areEqual(this.requires, mHubAddonManifest.requires) && Intrinsics.areEqual(this.baseUrl, mHubAddonManifest.baseUrl);
        }

        public int hashCode() {
            return (((((((((((((((((((((this.id.hashCode() * 31) + this.name.hashCode()) * 31) + Integer.hashCode(this.specVersion)) * 31) + this.description.hashCode()) * 31) + this.icon.hashCode()) * 31) + this.resources.hashCode()) * 31) + this.types.hashCode()) * 31) + this.catalogs.hashCode()) * 31) + this.urlPatterns.hashCode()) * 31) + this.subAddons.hashCode()) * 31) + this.requires.hashCode()) * 31) + this.baseUrl.hashCode();
        }

        public String toString() {
            return "MHubAddonManifest(id=" + this.id + ", name=" + this.name + ", specVersion=" + this.specVersion + ", description=" + this.description + ", icon=" + this.icon + ", resources=" + this.resources + ", types=" + this.types + ", catalogs=" + this.catalogs + ", urlPatterns=" + this.urlPatterns + ", subAddons=" + this.subAddons + ", requires=" + this.requires + ", baseUrl=" + this.baseUrl + ")";
        }

        public MHubAddonManifest(String id, String name, int i, String description, String icon, List<String> resources, List<String> types, List<MHubCatalog> catalogs, List<String> urlPatterns, List<MHubSubAddonRef> subAddons, List<String> requires, String baseUrl) {
            Intrinsics.checkNotNullParameter(id, "id");
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(description, "description");
            Intrinsics.checkNotNullParameter(icon, "icon");
            Intrinsics.checkNotNullParameter(resources, "resources");
            Intrinsics.checkNotNullParameter(types, "types");
            Intrinsics.checkNotNullParameter(catalogs, "catalogs");
            Intrinsics.checkNotNullParameter(urlPatterns, "urlPatterns");
            Intrinsics.checkNotNullParameter(subAddons, "subAddons");
            Intrinsics.checkNotNullParameter(requires, "requires");
            Intrinsics.checkNotNullParameter(baseUrl, "baseUrl");
            this.id = id;
            this.name = name;
            this.specVersion = i;
            this.description = description;
            this.icon = icon;
            this.resources = resources;
            this.types = types;
            this.catalogs = catalogs;
            this.urlPatterns = urlPatterns;
            this.subAddons = subAddons;
            this.requires = requires;
            this.baseUrl = baseUrl;
        }

        public final String getId() {
            return this.id;
        }

        public final String getName() {
            return this.name;
        }

        public final int getSpecVersion() {
            return this.specVersion;
        }

        public final String getDescription() {
            return this.description;
        }

        public final String getIcon() {
            return this.icon;
        }

        public final List<String> getResources() {
            return this.resources;
        }

        public final List<String> getTypes() {
            return this.types;
        }

        public final List<MHubCatalog> getCatalogs() {
            return this.catalogs;
        }

        public final List<String> getUrlPatterns() {
            return this.urlPatterns;
        }

        public final List<MHubSubAddonRef> getSubAddons() {
            return this.subAddons;
        }

        public final List<String> getRequires() {
            return this.requires;
        }

        public final String getBaseUrl() {
            return this.baseUrl;
        }
    }

    /* JADX INFO: compiled from: MHubEngine.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\b\u0011\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B?\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\u000e\b\u0002\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00030\u0007\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000f\u0010\u0015\u001a\b\u0012\u0004\u0012\u00020\u00030\u0007HÆ\u0003J\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0003HÆ\u0003JE\u0010\u0017\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\u000e\b\u0002\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00030\u00072\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\b\u0010\u001a\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001b\u001a\u00020\u001cHÖ\u0001J\t\u0010\u001d\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\fR\u0017\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00030\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\f¨\u0006\u001e"}, d2 = {"Lcom/gunes/tv/MHubEngine$MHubSourceItem;", "", ImagesContract.URL, "", "name", "quality", "languages", "", "format", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V", "getUrl", "()Ljava/lang/String;", "getName", "getQuality", "getLanguages", "()Ljava/util/List;", "getFormat", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class MHubSourceItem {
        public static final int $stable = 8;
        private final String format;
        private final List<String> languages;
        private final String name;
        private final String quality;
        private final String url;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ MHubSourceItem copy$default(MHubSourceItem mHubSourceItem, String str, String str2, String str3, List list, String str4, int i, Object obj) {
            if ((i & 1) != 0) {
                str = mHubSourceItem.url;
            }
            if ((i & 2) != 0) {
                str2 = mHubSourceItem.name;
            }
            if ((i & 4) != 0) {
                str3 = mHubSourceItem.quality;
            }
            if ((i & 8) != 0) {
                list = mHubSourceItem.languages;
            }
            if ((i & 16) != 0) {
                str4 = mHubSourceItem.format;
            }
            String str5 = str4;
            String str6 = str3;
            return mHubSourceItem.copy(str, str2, str6, list, str5);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getQuality() {
            return this.quality;
        }

        public final List<String> component4() {
            return this.languages;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getFormat() {
            return this.format;
        }

        public final MHubSourceItem copy(String url, String name, String quality, List<String> languages, String format) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(languages, "languages");
            return new MHubSourceItem(url, name, quality, languages, format);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof MHubSourceItem)) {
                return false;
            }
            MHubSourceItem mHubSourceItem = (MHubSourceItem) other;
            return Intrinsics.areEqual(this.url, mHubSourceItem.url) && Intrinsics.areEqual(this.name, mHubSourceItem.name) && Intrinsics.areEqual(this.quality, mHubSourceItem.quality) && Intrinsics.areEqual(this.languages, mHubSourceItem.languages) && Intrinsics.areEqual(this.format, mHubSourceItem.format);
        }

        public int hashCode() {
            int iHashCode = ((this.url.hashCode() * 31) + this.name.hashCode()) * 31;
            String str = this.quality;
            int iHashCode2 = (((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + this.languages.hashCode()) * 31;
            String str2 = this.format;
            return iHashCode2 + (str2 != null ? str2.hashCode() : 0);
        }

        public String toString() {
            return "MHubSourceItem(url=" + this.url + ", name=" + this.name + ", quality=" + this.quality + ", languages=" + this.languages + ", format=" + this.format + ")";
        }

        public MHubSourceItem(String url, String name, String str, List<String> languages, String str2) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(languages, "languages");
            this.url = url;
            this.name = name;
            this.quality = str;
            this.languages = languages;
            this.format = str2;
        }

        public final String getUrl() {
            return this.url;
        }

        public final String getName() {
            return this.name;
        }

        public final String getQuality() {
            return this.quality;
        }

        public /* synthetic */ MHubSourceItem(String str, String str2, String str3, List list, String str4, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, str2, (i & 4) != 0 ? null : str3, (i & 8) != 0 ? CollectionsKt.emptyList() : list, (i & 16) != 0 ? null : str4);
        }

        public final List<String> getLanguages() {
            return this.languages;
        }

        public final String getFormat() {
            return this.format;
        }
    }

    /* JADX INFO: compiled from: MHubEngine.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0003HÆ\u0003J5\u0010\u0012\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u0013\u001a\u00020\u00142\b\u0010\u0015\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0016\u001a\u00020\u0017HÖ\u0001J\t\u0010\u0018\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\n¨\u0006\u0019"}, d2 = {"Lcom/gunes/tv/MHubEngine$MHubSubtitleItem;", "", ImagesContract.URL, "", TranslationsController.RuntimeTranslation.LANGUAGE, Constants.ScionAnalytics.PARAM_LABEL, "format", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getUrl", "()Ljava/lang/String;", "getLanguage", "getLabel", "getFormat", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class MHubSubtitleItem {
        public static final int $stable = 0;
        private final String format;
        private final String label;
        private final String language;
        private final String url;

        public static /* synthetic */ MHubSubtitleItem copy$default(MHubSubtitleItem mHubSubtitleItem, String str, String str2, String str3, String str4, int i, Object obj) {
            if ((i & 1) != 0) {
                str = mHubSubtitleItem.url;
            }
            if ((i & 2) != 0) {
                str2 = mHubSubtitleItem.language;
            }
            if ((i & 4) != 0) {
                str3 = mHubSubtitleItem.label;
            }
            if ((i & 8) != 0) {
                str4 = mHubSubtitleItem.format;
            }
            return mHubSubtitleItem.copy(str, str2, str3, str4);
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

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getFormat() {
            return this.format;
        }

        public final MHubSubtitleItem copy(String url, String language, String label, String format) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(language, "language");
            return new MHubSubtitleItem(url, language, label, format);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof MHubSubtitleItem)) {
                return false;
            }
            MHubSubtitleItem mHubSubtitleItem = (MHubSubtitleItem) other;
            return Intrinsics.areEqual(this.url, mHubSubtitleItem.url) && Intrinsics.areEqual(this.language, mHubSubtitleItem.language) && Intrinsics.areEqual(this.label, mHubSubtitleItem.label) && Intrinsics.areEqual(this.format, mHubSubtitleItem.format);
        }

        public int hashCode() {
            int iHashCode = ((this.url.hashCode() * 31) + this.language.hashCode()) * 31;
            String str = this.label;
            int iHashCode2 = (iHashCode + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.format;
            return iHashCode2 + (str2 != null ? str2.hashCode() : 0);
        }

        public String toString() {
            return "MHubSubtitleItem(url=" + this.url + ", language=" + this.language + ", label=" + this.label + ", format=" + this.format + ")";
        }

        public MHubSubtitleItem(String url, String language, String str, String str2) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(language, "language");
            this.url = url;
            this.language = language;
            this.label = str;
            this.format = str2;
        }

        public /* synthetic */ MHubSubtitleItem(String str, String str2, String str3, String str4, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, str2, (i & 4) != 0 ? null : str3, (i & 8) != 0 ? null : str4);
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

        public final String getFormat() {
            return this.format;
        }
    }

    /* JADX INFO: compiled from: MHubEngine.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010$\n\u0002\b\u0016\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001BE\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0012\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\t\u0012\b\b\u0002\u0010\n\u001a\u00020\u0007¢\u0006\u0004\b\u000b\u0010\fJ\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0018\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0007HÆ\u0003J\u0015\u0010\u001a\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\tHÆ\u0003J\t\u0010\u001b\u001a\u00020\u0007HÆ\u0003JQ\u0010\u001c\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00072\u0014\b\u0002\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\t2\b\b\u0002\u0010\n\u001a\u00020\u0007HÆ\u0001J\u0013\u0010\u001d\u001a\u00020\u00072\b\u0010\u001e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001f\u001a\u00020 HÖ\u0001J\t\u0010!\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000eR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u001d\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\t¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0011\u0010\n\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0012¨\u0006\""}, d2 = {"Lcom/gunes/tv/MHubEngine$MHubResolveResult;", "", ImagesContract.URL, "", "name", "format", "live", "", "headers", "", "fromCache", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/util/Map;Z)V", "getUrl", "()Ljava/lang/String;", "getName", "getFormat", "getLive", "()Z", "getHeaders", "()Ljava/util/Map;", "getFromCache", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class MHubResolveResult {
        public static final int $stable = 8;
        private final String format;
        private final boolean fromCache;
        private final Map<String, String> headers;
        private final boolean live;
        private final String name;
        private final String url;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ MHubResolveResult copy$default(MHubResolveResult mHubResolveResult, String str, String str2, String str3, boolean z, Map map, boolean z2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = mHubResolveResult.url;
            }
            if ((i & 2) != 0) {
                str2 = mHubResolveResult.name;
            }
            if ((i & 4) != 0) {
                str3 = mHubResolveResult.format;
            }
            if ((i & 8) != 0) {
                z = mHubResolveResult.live;
            }
            if ((i & 16) != 0) {
                map = mHubResolveResult.headers;
            }
            if ((i & 32) != 0) {
                z2 = mHubResolveResult.fromCache;
            }
            Map map2 = map;
            boolean z3 = z2;
            return mHubResolveResult.copy(str, str2, str3, z, map2, z3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getUrl() {
            return this.url;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getFormat() {
            return this.format;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final boolean getLive() {
            return this.live;
        }

        public final Map<String, String> component5() {
            return this.headers;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final boolean getFromCache() {
            return this.fromCache;
        }

        public final MHubResolveResult copy(String url, String name, String format, boolean live, Map<String, String> headers, boolean fromCache) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(format, "format");
            Intrinsics.checkNotNullParameter(headers, "headers");
            return new MHubResolveResult(url, name, format, live, headers, fromCache);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof MHubResolveResult)) {
                return false;
            }
            MHubResolveResult mHubResolveResult = (MHubResolveResult) other;
            return Intrinsics.areEqual(this.url, mHubResolveResult.url) && Intrinsics.areEqual(this.name, mHubResolveResult.name) && Intrinsics.areEqual(this.format, mHubResolveResult.format) && this.live == mHubResolveResult.live && Intrinsics.areEqual(this.headers, mHubResolveResult.headers) && this.fromCache == mHubResolveResult.fromCache;
        }

        public int hashCode() {
            return (((((((((this.url.hashCode() * 31) + this.name.hashCode()) * 31) + this.format.hashCode()) * 31) + Boolean.hashCode(this.live)) * 31) + this.headers.hashCode()) * 31) + Boolean.hashCode(this.fromCache);
        }

        public String toString() {
            return "MHubResolveResult(url=" + this.url + ", name=" + this.name + ", format=" + this.format + ", live=" + this.live + ", headers=" + this.headers + ", fromCache=" + this.fromCache + ")";
        }

        public MHubResolveResult(String url, String name, String format, boolean z, Map<String, String> headers, boolean z2) {
            Intrinsics.checkNotNullParameter(url, "url");
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(format, "format");
            Intrinsics.checkNotNullParameter(headers, "headers");
            this.url = url;
            this.name = name;
            this.format = format;
            this.live = z;
            this.headers = headers;
            this.fromCache = z2;
        }

        public /* synthetic */ MHubResolveResult(String str, String str2, String str3, boolean z, Map map, boolean z2, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, str2, str3, z, map, (i & 32) != 0 ? false : z2);
        }

        public final String getUrl() {
            return this.url;
        }

        public final String getName() {
            return this.name;
        }

        public final String getFormat() {
            return this.format;
        }

        public final boolean getLive() {
            return this.live;
        }

        public final Map<String, String> getHeaders() {
            return this.headers;
        }

        public final boolean getFromCache() {
            return this.fromCache;
        }
    }

    public final String normalizeUrl(String rawUrl) {
        Intrinsics.checkNotNullParameter(rawUrl, "rawUrl");
        String string = StringsKt.trim((CharSequence) rawUrl).toString();
        if (string.length() == 0) {
            return "";
        }
        if (!StringsKt.startsWith(string, "http://", true) && !StringsKt.startsWith(string, "https://", true)) {
            string = "https://" + string;
        }
        return StringsKt.trimEnd(string, '/');
    }

    public final String resolveRelativeUrl(String baseUrl, String relativeOrAbsolute) {
        Object objM11376constructorimpl;
        String str;
        Intrinsics.checkNotNullParameter(baseUrl, "baseUrl");
        Intrinsics.checkNotNullParameter(relativeOrAbsolute, "relativeOrAbsolute");
        String string = StringsKt.trim((CharSequence) relativeOrAbsolute).toString();
        if (StringsKt.startsWith(string, "http://", true) || StringsKt.startsWith(string, "https://", true)) {
            return string;
        }
        String strTrimEnd = StringsKt.trimEnd(baseUrl, '/');
        if (StringsKt.startsWith$default(string, "/", false, 2, (Object) null)) {
            try {
                Result.Companion companion = Result.INSTANCE;
                MHubEngine mHubEngine = this;
                URI uri = new URI(strTrimEnd);
                String scheme = uri.getScheme();
                String host = uri.getHost();
                if (uri.getPort() != -1) {
                    str = ":" + uri.getPort();
                } else {
                    str = "";
                }
                objM11376constructorimpl = Result.m11376constructorimpl(scheme + "://" + host + str + string);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            String str2 = strTrimEnd + string;
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = str2;
            }
            return (String) objM11376constructorimpl;
        }
        if (StringsKt.startsWith$default(string, "./", false, 2, (Object) null)) {
            return strTrimEnd + "/" + StringsKt.removePrefix(string, (CharSequence) "./");
        }
        return strTrimEnd + "/" + string;
    }

    /* JADX INFO: renamed from: com.gunes.tv.MHubEngine$fetchManifest$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MHubEngine.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/MHubEngine$MHubAddonManifest;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MHubEngine$fetchManifest$2", f = "MHubEngine.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C05922 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super MHubAddonManifest>, Object> {
        final /* synthetic */ boolean $forceRefresh;
        final /* synthetic */ String $rawBaseUrl;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05922(String str, boolean z, Continuation<? super C05922> continuation) {
            super(2, continuation);
            this.$rawBaseUrl = str;
            this.$forceRefresh = z;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C05922(this.$rawBaseUrl, this.$forceRefresh, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super MHubAddonManifest> continuation) {
            return ((C05922) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Pair pair;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            String strNormalizeUrl = MHubEngine.INSTANCE.normalizeUrl(this.$rawBaseUrl);
            if (StringsKt.isBlank(strNormalizeUrl)) {
                return null;
            }
            long jCurrentTimeMillis = System.currentTimeMillis();
            if (!this.$forceRefresh && (pair = (Pair) MHubEngine.manifestCache.get(strNormalizeUrl)) != null) {
                MHubAddonManifest mHubAddonManifest = (MHubAddonManifest) pair.component1();
                if (jCurrentTimeMillis - ((Number) pair.component2()).longValue() < MHubEngine.MANIFEST_TTL_MS) {
                    return mHubAddonManifest;
                }
            }
            MHubAddonManifest mHubAddonManifestDownloadManifest = MHubEngine.INSTANCE.downloadManifest(StringsKt.endsWith$default(strNormalizeUrl, "/mhub-addon.json", false, 2, (Object) null) ? strNormalizeUrl : strNormalizeUrl + "/mhub-addon.json", strNormalizeUrl);
            if (mHubAddonManifestDownloadManifest == null) {
                return null;
            }
            for (String str : mHubAddonManifestDownloadManifest.getUrlPatterns()) {
                Locale ROOT = Locale.ROOT;
                Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
                String lowerCase = str.toLowerCase(ROOT);
                Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                String str2 = lowerCase;
                if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "/play", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "iptv", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/live/", false, 2, (Object) null)) {
                    MHubEngine.registeredUrlPatterns.add(str);
                }
            }
            MHubEngine.manifestCache.put(strNormalizeUrl, new Pair(mHubAddonManifestDownloadManifest, Boxing.boxLong(jCurrentTimeMillis)));
            return mHubAddonManifestDownloadManifest;
        }
    }

    public static /* synthetic */ Object fetchManifest$default(MHubEngine mHubEngine, String str, boolean z, Continuation continuation, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        return mHubEngine.fetchManifest(str, z, continuation);
    }

    public final Object fetchManifest(String str, boolean z, Continuation<? super MHubAddonManifest> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C05922(str, z, null), continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:106:0x0289  */
    /* JADX WARN: Code duplicated, block: B:107:0x028b  */
    public final MHubAddonManifest downloadManifest(String manifestUrl, String baseUrl) {
        Object objM11376constructorimpl;
        Object obj;
        Throwable th;
        String strString;
        MHubAddonManifest mHubAddonManifest;
        String strOptString;
        JSONArray jSONArray;
        String str;
        String str2;
        int i;
        String str3;
        JSONArray jSONArray2;
        String str4 = "icon";
        String str5 = "description";
        String str6 = "id";
        try {
            try {
                Result.Companion companion = Result.INSTANCE;
                MHubEngine mHubEngine = this;
                Response responseExecute = getHttpClient$app_release().newCall(new Request.Builder().url(manifestUrl).addHeader("User-Agent", BROWSER_UA).addHeader("Accept", "application/json, text/plain, */*").build()).execute();
                try {
                    Response response = responseExecute;
                    if (response.getIsSuccessful()) {
                        ResponseBody responseBodyBody = response.body();
                        if (responseBodyBody != null) {
                            try {
                                strString = responseBodyBody.string();
                            } catch (Throwable th2) {
                                th = th2;
                                str5 = null;
                                try {
                                    throw th;
                                } catch (Throwable th3) {
                                    CloseableKt.closeFinally(responseExecute, th);
                                    throw th3;
                                }
                            }
                        } else {
                            strString = null;
                        }
                        if (strString == null) {
                            strString = "";
                        }
                        if (StringsKt.isBlank(strString)) {
                            CloseableKt.closeFinally(responseExecute, null);
                            str5 = null;
                            mHubAddonManifest = null;
                        } else {
                            JSONObject jSONObject = new JSONObject(strString);
                            String strOptString2 = jSONObject.optString("id");
                            String strOptString3 = jSONObject.optString("name", strOptString2);
                            int iOptInt = jSONObject.optInt("specVersion", 2);
                            String strOptString4 = jSONObject.optString("description", "");
                            String strOptString5 = jSONObject.optString("icon", "");
                            ArrayList arrayList = new ArrayList();
                            JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("resources");
                            if (jSONArrayOptJSONArray != null) {
                                try {
                                    int length = jSONArrayOptJSONArray.length();
                                    int i2 = 0;
                                    while (i2 < length) {
                                        int i3 = length;
                                        String strOptString6 = jSONArrayOptJSONArray.optString(i2);
                                        Intrinsics.checkNotNullExpressionValue(strOptString6, "optString(...)");
                                        arrayList.add(strOptString6);
                                        i2++;
                                        length = i3;
                                    }
                                } catch (Throwable th4) {
                                    th = th4;
                                    str5 = null;
                                    throw th;
                                }
                            }
                            try {
                                ArrayList arrayList2 = new ArrayList();
                                JSONArray jSONArrayOptJSONArray2 = jSONObject.optJSONArray("types");
                                if (jSONArrayOptJSONArray2 != null) {
                                    int length2 = jSONArrayOptJSONArray2.length();
                                    int i4 = 0;
                                    while (i4 < length2) {
                                        int i5 = length2;
                                        String strOptString7 = jSONArrayOptJSONArray2.optString(i4);
                                        Intrinsics.checkNotNullExpressionValue(strOptString7, "optString(...)");
                                        arrayList2.add(strOptString7);
                                        i4++;
                                        length2 = i5;
                                    }
                                }
                                ArrayList arrayList3 = new ArrayList();
                                JSONArray jSONArrayOptJSONArray3 = jSONObject.optJSONArray("catalogs");
                                if (jSONArrayOptJSONArray3 != null) {
                                    int length3 = jSONArrayOptJSONArray3.length();
                                    int i6 = 0;
                                    while (i6 < length3) {
                                        int i7 = length3;
                                        JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray3.optJSONObject(i6);
                                        if (jSONObjectOptJSONObject == null) {
                                            str3 = str6;
                                            i = i6;
                                            jSONArray2 = jSONArrayOptJSONArray3;
                                        } else {
                                            i = i6;
                                            String strOptString8 = jSONObjectOptJSONObject.optString(str6);
                                            str3 = str6;
                                            jSONArray2 = jSONArrayOptJSONArray3;
                                            String strOptString9 = jSONObjectOptJSONObject.optString("type", "video");
                                            String strOptString10 = jSONObjectOptJSONObject.optString("name", strOptString8);
                                            Intrinsics.checkNotNull(strOptString8);
                                            if (!StringsKt.isBlank(strOptString8)) {
                                                Intrinsics.checkNotNull(strOptString9);
                                                Intrinsics.checkNotNull(strOptString10);
                                                arrayList3.add(new MHubCatalog(strOptString8, strOptString9, strOptString10));
                                            }
                                        }
                                        i6 = i + 1;
                                        length3 = i7;
                                        str6 = str3;
                                        jSONArrayOptJSONArray3 = jSONArray2;
                                    }
                                }
                                ArrayList arrayList4 = new ArrayList();
                                JSONArray jSONArrayOptJSONArray4 = jSONObject.optJSONArray("urlPatterns");
                                if (jSONArrayOptJSONArray4 != null) {
                                    int length4 = jSONArrayOptJSONArray4.length();
                                    int i8 = 0;
                                    while (i8 < length4) {
                                        ArrayList arrayList5 = arrayList3;
                                        String strOptString11 = jSONArrayOptJSONArray4.optString(i8);
                                        Intrinsics.checkNotNullExpressionValue(strOptString11, "optString(...)");
                                        String string = StringsKt.trim((CharSequence) strOptString11).toString();
                                        if (!StringsKt.isBlank(string)) {
                                            arrayList4.add(string);
                                        }
                                        i8++;
                                        arrayList3 = arrayList5;
                                    }
                                }
                                ArrayList arrayList6 = arrayList3;
                                ArrayList arrayList7 = new ArrayList();
                                JSONArray jSONArrayOptJSONArray5 = jSONObject.optJSONArray("addons");
                                if (jSONArrayOptJSONArray5 != null) {
                                    int length5 = jSONArrayOptJSONArray5.length();
                                    int i9 = 0;
                                    while (i9 < length5) {
                                        ArrayList arrayList8 = arrayList4;
                                        JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray5.optJSONObject(i9);
                                        if (jSONObjectOptJSONObject2 == null) {
                                            str = str4;
                                            str2 = str5;
                                            jSONArray = jSONArrayOptJSONArray5;
                                        } else {
                                            jSONArray = jSONArrayOptJSONArray5;
                                            String strOptString12 = jSONObjectOptJSONObject2.optString(ImagesContract.URL);
                                            String strOptString13 = jSONObjectOptJSONObject2.optString("name", strOptString12);
                                            String strOptString14 = jSONObjectOptJSONObject2.optString(str5, "");
                                            String strOptString15 = jSONObjectOptJSONObject2.optString(str4, "");
                                            str = str4;
                                            str2 = str5;
                                            boolean zOptBoolean = jSONObjectOptJSONObject2.optBoolean("enabled", true);
                                            Intrinsics.checkNotNull(strOptString12);
                                            if (!StringsKt.isBlank(strOptString12)) {
                                                Intrinsics.checkNotNull(strOptString13);
                                                Intrinsics.checkNotNull(strOptString14);
                                                Intrinsics.checkNotNull(strOptString15);
                                                arrayList7.add(new MHubSubAddonRef(strOptString12, strOptString13, strOptString14, strOptString15, zOptBoolean));
                                            }
                                        }
                                        i9++;
                                        arrayList4 = arrayList8;
                                        jSONArrayOptJSONArray5 = jSONArray;
                                        str4 = str;
                                        str5 = str2;
                                    }
                                }
                                ArrayList arrayList9 = arrayList4;
                                ArrayList arrayList10 = new ArrayList();
                                JSONArray jSONArrayOptJSONArray6 = jSONObject.optJSONArray("requires");
                                if (jSONArrayOptJSONArray6 != null) {
                                    int length6 = jSONArrayOptJSONArray6.length();
                                    for (int i10 = 0; i10 < length6; i10++) {
                                        JSONObject jSONObjectOptJSONObject3 = jSONArrayOptJSONArray6.optJSONObject(i10);
                                        if (jSONObjectOptJSONObject3 == null || (strOptString = jSONObjectOptJSONObject3.optString(ImagesContract.URL)) == null) {
                                            strOptString = jSONArrayOptJSONArray6.optString(i10);
                                        }
                                        Intrinsics.checkNotNull(strOptString);
                                        if (!StringsKt.isBlank(strOptString)) {
                                            arrayList10.add(strOptString);
                                        }
                                    }
                                }
                                Intrinsics.checkNotNull(strOptString2);
                                Intrinsics.checkNotNull(strOptString3);
                                Intrinsics.checkNotNull(strOptString4);
                                Intrinsics.checkNotNull(strOptString5);
                                mHubAddonManifest = new MHubAddonManifest(strOptString2, strOptString3, iOptInt, strOptString4, strOptString5, arrayList, arrayList2, arrayList6, arrayList9, arrayList7, arrayList10, baseUrl);
                                str5 = null;
                                CloseableKt.closeFinally(responseExecute, null);
                            } catch (Throwable th5) {
                                th = th5;
                                str5 = null;
                                th = th;
                                throw th;
                            }
                        }
                    } else {
                        CloseableKt.closeFinally(responseExecute, null);
                        str5 = null;
                        mHubAddonManifest = null;
                    }
                    objM11376constructorimpl = Result.m11376constructorimpl(mHubAddonManifest);
                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                        obj = str5;
                    } else {
                        obj = objM11376constructorimpl;
                    }
                    return (MHubAddonManifest) obj;
                } catch (Throwable th6) {
                    th = th6;
                    str5 = null;
                }
            } catch (Throwable th7) {
                th = th7;
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    obj = str5;
                } else {
                    obj = objM11376constructorimpl;
                }
                return (MHubAddonManifest) obj;
            }
        } catch (Throwable th8) {
            th = th8;
            str5 = null;
            Result.Companion companion3 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MHubEngine$resolveLiveAddonManifest$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MHubEngine.kt */
    @Metadata(d1 = {"\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0001*\u00020\u0004H\n"}, d2 = {"<anonymous>", "Lkotlin/Pair;", "Lcom/gunes/tv/MHubEngine$MHubAddonManifest;", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MHubEngine$resolveLiveAddonManifest$2", f = "MHubEngine.kt", i = {1, 1, 1}, l = {284, 300}, m = "invokeSuspend", n = {"root", "liveRef", "subUrl"}, s = {"L$0", "L$1", "L$2"}, v = 1)
    static final class C05952 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Pair<? extends MHubAddonManifest, ? extends String>>, Object> {
        final /* synthetic */ String $rootBaseUrl;
        Object L$0;
        Object L$1;
        Object L$2;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05952(String str, Continuation<? super C05952> continuation) {
            super(2, continuation);
            this.$rootBaseUrl = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C05952(this.$rootBaseUrl, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super Pair<? extends MHubAddonManifest, ? extends String>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super Pair<MHubAddonManifest, String>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super Pair<MHubAddonManifest, String>> continuation) {
            return ((C05952) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:49:0x0103  */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            MHubAddonManifest mHubAddonManifest;
            Object next;
            String str;
            MHubAddonManifest mHubAddonManifest2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i != 0) {
                if (i == 1) {
                    ResultKt.throwOnFailure(obj);
                } else {
                    if (i != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    str = (String) this.L$2;
                    mHubAddonManifest = (MHubAddonManifest) this.L$0;
                    ResultKt.throwOnFailure(obj);
                }
                mHubAddonManifest2 = (MHubAddonManifest) obj;
                if (mHubAddonManifest2 != null) {
                    return new Pair(mHubAddonManifest2, str);
                }
                if (mHubAddonManifest.getCatalogs().isEmpty() || mHubAddonManifest.getResources().contains(TvContractCompat.PARAM_CHANNEL)) {
                    return new Pair(mHubAddonManifest, mHubAddonManifest.getBaseUrl());
                }
                return null;
            }
            ResultKt.throwOnFailure(obj);
            this.label = 1;
            obj = MHubEngine.fetchManifest$default(MHubEngine.INSTANCE, this.$rootBaseUrl, false, this, 2, null);
            if (obj != coroutine_suspended) {
            }
            return coroutine_suspended;
            mHubAddonManifest = (MHubAddonManifest) obj;
            if (mHubAddonManifest == null) {
                return null;
            }
            List<MHubCatalog> catalogs = mHubAddonManifest.getCatalogs();
            if (!(catalogs instanceof Collection) || !catalogs.isEmpty()) {
                Iterator<T> it = catalogs.iterator();
                while (it.hasNext()) {
                    if (Intrinsics.areEqual(((MHubCatalog) it.next()).getType(), "live")) {
                        return new Pair(mHubAddonManifest, mHubAddonManifest.getBaseUrl());
                    }
                }
            }
            Iterator<T> it2 = mHubAddonManifest.getSubAddons().iterator();
            while (true) {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                }
                next = it2.next();
                MHubSubAddonRef mHubSubAddonRef = (MHubSubAddonRef) next;
                if (mHubSubAddonRef.getEnabled() && (StringsKt.contains((CharSequence) mHubSubAddonRef.getUrl(), (CharSequence) "live", true) || StringsKt.contains((CharSequence) mHubSubAddonRef.getName(), (CharSequence) "live", true) || StringsKt.contains((CharSequence) mHubSubAddonRef.getName(), (CharSequence) "tv", true))) {
                    break;
                }
            }
            MHubSubAddonRef mHubSubAddonRef2 = (MHubSubAddonRef) next;
            if (mHubSubAddonRef2 != null) {
                String strResolveRelativeUrl = MHubEngine.INSTANCE.resolveRelativeUrl(mHubAddonManifest.getBaseUrl(), mHubSubAddonRef2.getUrl());
                this.L$0 = mHubAddonManifest;
                this.L$1 = SpillingKt.nullOutSpilledVariable(mHubSubAddonRef2);
                this.L$2 = strResolveRelativeUrl;
                this.label = 2;
                obj = MHubEngine.fetchManifest$default(MHubEngine.INSTANCE, strResolveRelativeUrl, false, this, 2, null);
                if (obj != coroutine_suspended) {
                    str = strResolveRelativeUrl;
                    mHubAddonManifest2 = (MHubAddonManifest) obj;
                    if (mHubAddonManifest2 != null) {
                        return new Pair(mHubAddonManifest2, str);
                    }
                }
                return coroutine_suspended;
            }
            if (mHubAddonManifest.getCatalogs().isEmpty()) {
            }
            return new Pair(mHubAddonManifest, mHubAddonManifest.getBaseUrl());
        }
    }

    public final Object resolveLiveAddonManifest(String str, Continuation<? super Pair<MHubAddonManifest, String>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C05952(str, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MHubEngine$resolveVodAddonManifest$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MHubEngine.kt */
    @Metadata(d1 = {"\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0001*\u00020\u0004H\n"}, d2 = {"<anonymous>", "Lkotlin/Pair;", "Lcom/gunes/tv/MHubEngine$MHubAddonManifest;", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MHubEngine$resolveVodAddonManifest$2", f = "MHubEngine.kt", i = {1, 1, 1}, l = {319, 338}, m = "invokeSuspend", n = {"root", "vodRef", "subUrl"}, s = {"L$0", "L$1", "L$2"}, v = 1)
    static final class C05982 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Pair<? extends MHubAddonManifest, ? extends String>>, Object> {
        final /* synthetic */ String $rootBaseUrl;
        Object L$0;
        Object L$1;
        Object L$2;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05982(String str, Continuation<? super C05982> continuation) {
            super(2, continuation);
            this.$rootBaseUrl = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C05982(this.$rootBaseUrl, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super Pair<? extends MHubAddonManifest, ? extends String>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super Pair<MHubAddonManifest, String>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super Pair<MHubAddonManifest, String>> continuation) {
            return ((C05982) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:33:0x009e  */
        /* JADX WARN: Code duplicated, block: B:36:0x00ae  */
        /* JADX WARN: Code duplicated, block: B:50:0x0100  */
        /* JADX WARN: Code duplicated, block: B:53:0x012d  */
        /* JADX WARN: Code duplicated, block: B:56:0x0132  */
        /* JADX WARN: Code duplicated, block: B:59:0x00fb A[SYNTHETIC] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Iterator<T> it;
            Object next;
            MHubSubAddonRef mHubSubAddonRef;
            String strResolveRelativeUrl;
            String str;
            MHubSubAddonRef mHubSubAddonRef2;
            MHubAddonManifest mHubAddonManifest;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i != 0) {
                if (i == 1) {
                    ResultKt.throwOnFailure(obj);
                } else {
                    if (i != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    str = (String) this.L$2;
                    ResultKt.throwOnFailure(obj);
                }
                mHubAddonManifest = (MHubAddonManifest) obj;
                if (mHubAddonManifest != null) {
                    return new Pair(mHubAddonManifest, str);
                }
                return null;
            }
            ResultKt.throwOnFailure(obj);
            this.label = 1;
            obj = MHubEngine.fetchManifest$default(MHubEngine.INSTANCE, this.$rootBaseUrl, false, this, 2, null);
            if (obj != coroutine_suspended) {
            }
            return coroutine_suspended;
            MHubAddonManifest mHubAddonManifest2 = (MHubAddonManifest) obj;
            if (mHubAddonManifest2 == null) {
                return null;
            }
            List<MHubCatalog> catalogs = mHubAddonManifest2.getCatalogs();
            if ((catalogs instanceof Collection) && catalogs.isEmpty()) {
                if (!mHubAddonManifest2.getResources().contains("source")) {
                    it = mHubAddonManifest2.getSubAddons().iterator();
                    while (true) {
                        if (it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                        mHubSubAddonRef2 = (MHubSubAddonRef) next;
                        if (!mHubSubAddonRef2.getEnabled()) {
                        }
                    }
                    mHubSubAddonRef = (MHubSubAddonRef) next;
                    if (mHubSubAddonRef != null) {
                        strResolveRelativeUrl = MHubEngine.INSTANCE.resolveRelativeUrl(mHubAddonManifest2.getBaseUrl(), mHubSubAddonRef.getUrl());
                        this.L$0 = SpillingKt.nullOutSpilledVariable(mHubAddonManifest2);
                        this.L$1 = SpillingKt.nullOutSpilledVariable(mHubSubAddonRef);
                        this.L$2 = strResolveRelativeUrl;
                        this.label = 2;
                        obj = MHubEngine.fetchManifest$default(MHubEngine.INSTANCE, strResolveRelativeUrl, false, this, 2, null);
                        if (obj != coroutine_suspended) {
                            str = strResolveRelativeUrl;
                            mHubAddonManifest = (MHubAddonManifest) obj;
                            if (mHubAddonManifest != null) {
                                return new Pair(mHubAddonManifest, str);
                            }
                        }
                        return coroutine_suspended;
                    }
                }
                return new Pair(mHubAddonManifest2, mHubAddonManifest2.getBaseUrl());
            }
            for (MHubCatalog mHubCatalog : catalogs) {
                if (Intrinsics.areEqual(mHubCatalog.getType(), "video") || Intrinsics.areEqual(mHubCatalog.getType(), "series")) {
                    return new Pair(mHubAddonManifest2, mHubAddonManifest2.getBaseUrl());
                }
            }
            if (!mHubAddonManifest2.getResources().contains("source")) {
                it = mHubAddonManifest2.getSubAddons().iterator();
                while (true) {
                    if (it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                    mHubSubAddonRef2 = (MHubSubAddonRef) next;
                    if (!mHubSubAddonRef2.getEnabled() && (StringsKt.contains((CharSequence) mHubSubAddonRef2.getUrl(), (CharSequence) "vod", true) || StringsKt.contains((CharSequence) mHubSubAddonRef2.getName(), (CharSequence) "movie", true) || StringsKt.contains((CharSequence) mHubSubAddonRef2.getName(), (CharSequence) "series", true) || StringsKt.contains((CharSequence) mHubSubAddonRef2.getName(), (CharSequence) "vod", true))) {
                        break;
                    }
                }
                mHubSubAddonRef = (MHubSubAddonRef) next;
                if (mHubSubAddonRef != null) {
                    strResolveRelativeUrl = MHubEngine.INSTANCE.resolveRelativeUrl(mHubAddonManifest2.getBaseUrl(), mHubSubAddonRef.getUrl());
                    this.L$0 = SpillingKt.nullOutSpilledVariable(mHubAddonManifest2);
                    this.L$1 = SpillingKt.nullOutSpilledVariable(mHubSubAddonRef);
                    this.L$2 = strResolveRelativeUrl;
                    this.label = 2;
                    obj = MHubEngine.fetchManifest$default(MHubEngine.INSTANCE, strResolveRelativeUrl, false, this, 2, null);
                    if (obj != coroutine_suspended) {
                        str = strResolveRelativeUrl;
                        mHubAddonManifest = (MHubAddonManifest) obj;
                        if (mHubAddonManifest != null) {
                            return new Pair(mHubAddonManifest, str);
                        }
                    }
                    return coroutine_suspended;
                }
            }
            return new Pair(mHubAddonManifest2, mHubAddonManifest2.getBaseUrl());
            return null;
        }
    }

    public final Object resolveVodAddonManifest(String str, Continuation<? super Pair<MHubAddonManifest, String>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C05982(str, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MHubEngine$resolveSubtitleAddonManifest$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MHubEngine.kt */
    @Metadata(d1 = {"\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0001*\u00020\u0004H\n"}, d2 = {"<anonymous>", "Lkotlin/Pair;", "Lcom/gunes/tv/MHubEngine$MHubAddonManifest;", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MHubEngine$resolveSubtitleAddonManifest$2", f = "MHubEngine.kt", i = {1, 1, 1}, l = {352, 365}, m = "invokeSuspend", n = {"root", "subRef", "subUrl"}, s = {"L$0", "L$1", "L$2"}, v = 1)
    static final class C05972 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Pair<? extends MHubAddonManifest, ? extends String>>, Object> {
        final /* synthetic */ String $rootBaseUrl;
        Object L$0;
        Object L$1;
        Object L$2;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05972(String str, Continuation<? super C05972> continuation) {
            super(2, continuation);
            this.$rootBaseUrl = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C05972(this.$rootBaseUrl, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super Pair<? extends MHubAddonManifest, ? extends String>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super Pair<MHubAddonManifest, String>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super Pair<MHubAddonManifest, String>> continuation) {
            return ((C05972) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:39:0x00d2  */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object next;
            String str;
            MHubAddonManifest mHubAddonManifest;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i != 0) {
                if (i == 1) {
                    ResultKt.throwOnFailure(obj);
                } else {
                    if (i != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    str = (String) this.L$2;
                    ResultKt.throwOnFailure(obj);
                }
                mHubAddonManifest = (MHubAddonManifest) obj;
                if (mHubAddonManifest != null) {
                    return new Pair(mHubAddonManifest, str);
                }
                return null;
            }
            ResultKt.throwOnFailure(obj);
            this.label = 1;
            obj = MHubEngine.fetchManifest$default(MHubEngine.INSTANCE, this.$rootBaseUrl, false, this, 2, null);
            if (obj != coroutine_suspended) {
            }
            return coroutine_suspended;
            MHubAddonManifest mHubAddonManifest2 = (MHubAddonManifest) obj;
            if (mHubAddonManifest2 == null) {
                return null;
            }
            if (mHubAddonManifest2.getResources().contains(MediaTrack.ROLE_SUBTITLE)) {
                return new Pair(mHubAddonManifest2, mHubAddonManifest2.getBaseUrl());
            }
            Iterator<T> it = mHubAddonManifest2.getSubAddons().iterator();
            while (true) {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                MHubSubAddonRef mHubSubAddonRef = (MHubSubAddonRef) next;
                if (mHubSubAddonRef.getEnabled() && (StringsKt.contains((CharSequence) mHubSubAddonRef.getUrl(), (CharSequence) MediaTrack.ROLE_SUBTITLE, true) || StringsKt.contains((CharSequence) mHubSubAddonRef.getName(), (CharSequence) MediaTrack.ROLE_SUBTITLE, true))) {
                    break;
                }
            }
            MHubSubAddonRef mHubSubAddonRef2 = (MHubSubAddonRef) next;
            if (mHubSubAddonRef2 != null) {
                String strResolveRelativeUrl = MHubEngine.INSTANCE.resolveRelativeUrl(mHubAddonManifest2.getBaseUrl(), mHubSubAddonRef2.getUrl());
                this.L$0 = SpillingKt.nullOutSpilledVariable(mHubAddonManifest2);
                this.L$1 = SpillingKt.nullOutSpilledVariable(mHubSubAddonRef2);
                this.L$2 = strResolveRelativeUrl;
                this.label = 2;
                obj = MHubEngine.fetchManifest$default(MHubEngine.INSTANCE, strResolveRelativeUrl, false, this, 2, null);
                if (obj != coroutine_suspended) {
                    str = strResolveRelativeUrl;
                    mHubAddonManifest = (MHubAddonManifest) obj;
                    if (mHubAddonManifest != null) {
                        return new Pair(mHubAddonManifest, str);
                    }
                }
                return coroutine_suspended;
            }
            return null;
        }
    }

    public final Object resolveSubtitleAddonManifest(String str, Continuation<? super Pair<MHubAddonManifest, String>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C05972(str, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MHubEngine$fetchChannels$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MHubEngine.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/Channel;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MHubEngine$fetchChannels$2", f = "MHubEngine.kt", i = {0, 0}, l = {382}, m = "invokeSuspend", n = {"$this$withContext", "normalized"}, s = {"L$0", "L$1"}, v = 1)
    static final class C05912 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends Channel>>, Object> {
        final /* synthetic */ String $endpointUrl;
        private /* synthetic */ Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05912(String str, Continuation<? super C05912> continuation) {
            super(2, continuation);
            this.$endpointUrl = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C05912 c05912 = new C05912(this.$endpointUrl, continuation);
            c05912.L$0 = obj;
            return c05912;
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends Channel>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super List<Channel>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<Channel>> continuation) {
            return ((C05912) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:119:0x028d  */
        /* JADX WARN: Code duplicated, block: B:122:0x02a8  */
        /* JADX WARN: Code duplicated, block: B:168:0x02be A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r20v10 */
        /* JADX WARN: Type inference failed for: r20v11 */
        /* JADX WARN: Type inference failed for: r20v12 */
        /* JADX WARN: Type inference failed for: r20v15 */
        /* JADX WARN: Type inference failed for: r20v16 */
        /* JADX WARN: Type inference failed for: r20v17 */
        /* JADX WARN: Type inference failed for: r20v18 */
        /* JADX WARN: Type inference failed for: r20v2 */
        /* JADX WARN: Type inference failed for: r20v3 */
        /* JADX WARN: Type inference failed for: r20v4 */
        /* JADX WARN: Type inference failed for: r20v5 */
        /* JADX WARN: Type inference failed for: r20v6 */
        /* JADX WARN: Type inference failed for: r20v7 */
        /* JADX WARN: Type inference failed for: r20v8 */
        /* JADX WARN: Type inference failed for: r20v9 */
        /* JADX WARN: Type inference failed for: r5v14, types: [boolean, int] */
        /* JADX WARN: Type inference failed for: r5v15 */
        /* JADX WARN: Type inference failed for: r5v7 */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            String strNormalizeUrl;
            Object objResolveLiveAddonManifest;
            String string;
            Iterator it;
            ?? r20;
            Object objM11376constructorimpl;
            ?? r21;
            Object second;
            ?? r22;
            Throwable th;
            Pair pair;
            JSONObject jSONObject;
            JSONArray jSONArrayOptJSONArray;
            int length;
            StringBuilder sb;
            String str;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                strNormalizeUrl = MHubEngine.INSTANCE.normalizeUrl(this.$endpointUrl);
                if (StringsKt.isBlank(strNormalizeUrl)) {
                    return CollectionsKt.emptyList();
                }
                this.L$0 = coroutineScope;
                this.L$1 = strNormalizeUrl;
                this.label = 1;
                objResolveLiveAddonManifest = MHubEngine.INSTANCE.resolveLiveAddonManifest(strNormalizeUrl, this);
                if (objResolveLiveAddonManifest == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                String str2 = (String) this.L$1;
                ResultKt.throwOnFailure(obj);
                strNormalizeUrl = str2;
                objResolveLiveAddonManifest = obj;
            }
            Pair pair2 = (Pair) objResolveLiveAddonManifest;
            if (pair2 == null) {
                Log.w(MHubEngine.TAG, "Canlı TV manifesti bulunamadı: " + strNormalizeUrl);
                return CollectionsKt.emptyList();
            }
            MHubAddonManifest mHubAddonManifest = (MHubAddonManifest) pair2.component1();
            String str3 = (String) pair2.component2();
            ArrayList arrayList = new ArrayList();
            List<MHubCatalog> catalogs = mHubAddonManifest.getCatalogs();
            ArrayList arrayList2 = new ArrayList();
            for (Object obj2 : catalogs) {
                if (StringsKt.equals(((MHubCatalog) obj2).getType(), "live", true)) {
                    arrayList2.add(obj2);
                }
            }
            ArrayList catalogs2 = arrayList2;
            if (catalogs2.isEmpty()) {
                catalogs2 = mHubAddonManifest.getCatalogs();
            }
            Iterator it2 = catalogs2.iterator();
            while (true) {
                ?? r5 = 0;
                if (!it2.hasNext()) {
                    HashSet hashSet = new HashSet();
                    ArrayList arrayList3 = new ArrayList();
                    for (Object obj3 : arrayList) {
                        Channel channel = (Channel) obj3;
                        String url = channel.getUrl();
                        if (StringsKt.isBlank(url)) {
                            url = channel.getId();
                        }
                        if (hashSet.add(url)) {
                            arrayList3.add(obj3);
                        }
                    }
                    final Comparator comparator = new Comparator() { // from class: com.gunes.tv.MHubEngine$fetchChannels$2$invokeSuspend$$inlined$compareBy$1
                        /* JADX WARN: Multi-variable type inference failed */
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            Channel channel2 = (Channel) t;
                            Channel channel3 = (Channel) t2;
                            return ComparisonsKt.compareValues((StringsKt.equals(channel2.getCategory(), "Türkiye", true) || StringsKt.equals(channel2.getCountry(), "Türkiye", true)) ? (Comparable) 0 : (Comparable) 1, (StringsKt.equals(channel3.getCategory(), "Türkiye", true) || StringsKt.equals(channel3.getCountry(), "Türkiye", true)) ? (Comparable) 0 : (Comparable) 1);
                        }
                    };
                    final Comparator comparator2 = new Comparator() { // from class: com.gunes.tv.MHubEngine$fetchChannels$2$invokeSuspend$$inlined$thenBy$1
                        /* JADX WARN: Multi-variable type inference failed */
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            int iCompare = comparator.compare(t, t2);
                            return iCompare != 0 ? iCompare : ComparisonsKt.compareValues(((Channel) t).getCategory(), ((Channel) t2).getCategory());
                        }
                    };
                    List listSortedWith = CollectionsKt.sortedWith(arrayList3, new Comparator() { // from class: com.gunes.tv.MHubEngine$fetchChannels$2$invokeSuspend$$inlined$thenBy$2
                        /* JADX WARN: Multi-variable type inference failed */
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            int iCompare = comparator2.compare(t, t2);
                            return iCompare != 0 ? iCompare : ComparisonsKt.compareValues(((Channel) t).getName(), ((Channel) t2).getName());
                        }
                    });
                    int i2 = 0;
                    for (Object obj4 : listSortedWith) {
                        int i3 = i2 + 1;
                        if (i2 < 0) {
                            CollectionsKt.throwIndexOverflow();
                        }
                        ((Channel) obj4).setP(i3);
                        i2 = i3;
                    }
                    Log.d(MHubEngine.TAG, "mHub v2 üzerinden " + listSortedWith.size() + " kanal başarıyla yüklendi (" + strNormalizeUrl + ")");
                    return listSortedWith;
                }
                MHubCatalog mHubCatalog = (MHubCatalog) it2.next();
                String str4 = str3 + "/catalog/" + mHubCatalog.getType() + "/" + mHubCatalog.getId() + ".json";
                Object objBoxInt = Boxing.boxInt(0);
                int i4 = 0;
                while (i4 < 40) {
                    i4++;
                    if (Intrinsics.areEqual(objBoxInt, Boxing.boxInt(r5)) || Intrinsics.areEqual(objBoxInt, SessionDescription.SUPPORTED_SDP_VERSION)) {
                        string = str4;
                    } else {
                        if (StringsKt.contains$default(str4, "?", (boolean) r5, 2, (Object) null)) {
                            sb = new StringBuilder();
                            sb.append(str4);
                            str = "&cursor=";
                        } else {
                            sb = new StringBuilder();
                            sb.append(str4);
                            str = "?cursor=";
                        }
                        sb.append(str);
                        sb.append(objBoxInt);
                        string = sb.toString();
                    }
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        Response responseExecute = MHubEngine.INSTANCE.getHttpClient$app_release().newCall(new Request.Builder().url(string).addHeader("User-Agent", MHubEngine.BROWSER_UA).addHeader("Accept", "application/json").build()).execute();
                        try {
                            Response response = responseExecute;
                            try {
                                if (response.getIsSuccessful()) {
                                    ResponseBody responseBodyBody = response.body();
                                    String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                                    if (strString == null) {
                                        strString = "";
                                    }
                                    if (StringsKt.isBlank(strString) || (jSONArrayOptJSONArray = (jSONObject = new JSONObject(strString)).optJSONArray(FirebaseAnalytics.Param.ITEMS)) == null || (length = jSONArrayOptJSONArray.length()) == 0) {
                                        pair = new Pair(CollectionsKt.emptyList(), null);
                                    } else {
                                        r22 = r5;
                                        try {
                                            ArrayList arrayList4 = new ArrayList();
                                            int i5 = r22 == true ? 1 : 0;
                                            while (i5 < length) {
                                                Object obj5 = objBoxInt;
                                                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i5);
                                                if (jSONObjectOptJSONObject == null) {
                                                    it = it2;
                                                } else {
                                                    it = it2;
                                                    Channel v2ChannelItem = MHubEngine.INSTANCE.parseV2ChannelItem(jSONObjectOptJSONObject, str3, mHubCatalog.getName());
                                                    if (v2ChannelItem != null) {
                                                        Boxing.boxBoolean(arrayList4.add(v2ChannelItem));
                                                    }
                                                }
                                                try {
                                                    i5++;
                                                    objBoxInt = obj5;
                                                    it2 = it;
                                                } catch (Throwable th2) {
                                                    th = th2;
                                                    th = th;
                                                    r20 = r22;
                                                    throw th;
                                                }
                                            }
                                            Object obj6 = objBoxInt;
                                            it = it2;
                                            Object objOpt = jSONObject.opt("nextCursor");
                                            if (objOpt == null || Intrinsics.areEqual(objOpt, JSONObject.NULL) || Intrinsics.areEqual(objOpt, Boxing.boxInt(r22 == true ? 1 : 0)) || StringsKt.isBlank(objOpt.toString()) || Intrinsics.areEqual(objOpt.toString(), obj6.toString())) {
                                                objOpt = null;
                                            }
                                            Pair pair3 = new Pair(arrayList4, objOpt);
                                            CloseableKt.closeFinally(responseExecute, null);
                                            pair = pair3;
                                            r20 = r22;
                                        } catch (Throwable th3) {
                                            th = th3;
                                            it = it2;
                                        }
                                    }
                                    objM11376constructorimpl = Result.m11376constructorimpl(pair);
                                    r21 = r20;
                                    if (Result.m11379exceptionOrNullimpl(objM11376constructorimpl) != null) {
                                        objM11376constructorimpl = new Pair(CollectionsKt.emptyList(), null);
                                    }
                                    Pair pair4 = (Pair) objM11376constructorimpl;
                                    arrayList.addAll((Collection) pair4.getFirst());
                                    second = pair4.getSecond();
                                    if (second != null || ((List) pair4.getFirst()).isEmpty()) {
                                        it2 = it;
                                        break;
                                    }
                                    r5 = r21;
                                    objBoxInt = second;
                                    it2 = it;
                                } else {
                                    try {
                                        pair = new Pair(CollectionsKt.emptyList(), null);
                                    } catch (Throwable th4) {
                                        th = th4;
                                        it = it2;
                                        r20 = r5;
                                        try {
                                            throw th;
                                        } catch (Throwable th5) {
                                            CloseableKt.closeFinally(responseExecute, th);
                                            throw th5;
                                        }
                                    }
                                }
                                objM11376constructorimpl = Result.m11376constructorimpl(pair);
                                r21 = r20;
                            } catch (Throwable th6) {
                                th = th6;
                                Result.Companion companion2 = Result.INSTANCE;
                                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                r21 = r20;
                                if (Result.m11379exceptionOrNullimpl(objM11376constructorimpl) != null) {
                                    objM11376constructorimpl = new Pair(CollectionsKt.emptyList(), null);
                                }
                                Pair pair5 = (Pair) objM11376constructorimpl;
                                arrayList.addAll((Collection) pair5.getFirst());
                                second = pair5.getSecond();
                                if (second != null) {
                                }
                                it2 = it;
                                break;
                            }
                            CloseableKt.closeFinally(responseExecute, null);
                            it = it2;
                            r20 = r5;
                            if (Result.m11379exceptionOrNullimpl(objM11376constructorimpl) != null) {
                                objM11376constructorimpl = new Pair(CollectionsKt.emptyList(), null);
                            }
                            Pair pair6 = (Pair) objM11376constructorimpl;
                            arrayList.addAll((Collection) pair6.getFirst());
                            second = pair6.getSecond();
                            if (second != null) {
                            }
                            it2 = it;
                            break;
                            break;
                        } catch (Throwable th7) {
                            th = th7;
                            it = it2;
                            r22 = r5;
                        }
                    } catch (Throwable th8) {
                        th = th8;
                        it = it2;
                        r20 = r5;
                    }
                }
            }
        }
    }

    public final Object fetchChannels(String str, Continuation<? super List<Channel>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C05912(str, null), continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:11:0x003f  */
    /* JADX WARN: Code duplicated, block: B:14:0x0050  */
    /* JADX WARN: Code duplicated, block: B:16:0x0053  */
    /* JADX WARN: Code duplicated, block: B:56:0x0103  */
    /* JADX WARN: Code duplicated, block: B:63:0x0117  */
    /* JADX WARN: Code duplicated, block: B:65:0x011a  */
    /* JADX WARN: Code duplicated, block: B:68:0x012b  */
    /* JADX WARN: Code duplicated, block: B:70:0x012e  */
    /* JADX WARN: Code duplicated, block: B:73:0x013f  */
    /* JADX WARN: Code duplicated, block: B:74:0x0141 A[PHI: r3
      0x0141: PHI (r3v15 java.lang.String) = (r3v14 java.lang.String), (r3v17 java.lang.String) binds: [B:64:0x0118, B:69:0x012c] A[DONT_GENERATE, DONT_INLINE]] */
    public final Channel parseV2ChannelItem(JSONObject itm, String addonBase, String fallbackCatalog) {
        String strOptString;
        String strOptString2;
        String strOptString3;
        JSONArray jSONArrayOptJSONArray;
        String strOptString4;
        String strOptString5 = itm.optString("name");
        Intrinsics.checkNotNullExpressionValue(strOptString5, "optString(...)");
        String strCleanMediaHubChannelName = MediaHubClient.INSTANCE.cleanMediaHubChannelName(StringsKt.trim((CharSequence) strOptString5).toString());
        JSONObject jSONObjectOptJSONObject = itm.optJSONObject("ids");
        if (jSONObjectOptJSONObject == null || (strOptString = jSONObjectOptJSONObject.optString("id")) == null) {
            strOptString = itm.optString("id");
            Intrinsics.checkNotNull(strOptString);
            if (StringsKt.isBlank(strOptString)) {
                strOptString = null;
            }
            if (strOptString == null) {
                strOptString = UUID.randomUUID().toString();
                Intrinsics.checkNotNullExpressionValue(strOptString, "toString(...)");
            }
        } else {
            if (StringsKt.isBlank(strOptString)) {
                strOptString = null;
            }
            if (strOptString == null) {
                strOptString = itm.optString("id");
                Intrinsics.checkNotNull(strOptString);
                if (StringsKt.isBlank(strOptString)) {
                    strOptString = null;
                }
                if (strOptString == null) {
                    strOptString = UUID.randomUUID().toString();
                    Intrinsics.checkNotNullExpressionValue(strOptString, "toString(...)");
                }
            }
        }
        JSONObject jSONObjectOptJSONObject2 = itm.optJSONObject("ids");
        String str = (jSONObjectOptJSONObject2 == null || (strOptString4 = jSONObjectOptJSONObject2.optString("tvg")) == null || StringsKt.isBlank(strOptString4)) ? null : strOptString4;
        String strOptString6 = itm.optString(ImagesContract.URL);
        if (StringsKt.isBlank(strOptString6)) {
            strOptString6 = itm.optString("play");
        }
        String strOptString7 = strOptString6;
        if (StringsKt.isBlank(strOptString7)) {
            strOptString7 = itm.optString("href");
        }
        String str2 = strOptString7;
        Intrinsics.checkNotNull(str2);
        String string = "";
        if (StringsKt.isBlank(str2) && (jSONArrayOptJSONArray = itm.optJSONArray("sources")) != null && jSONArrayOptJSONArray.length() > 0) {
            JSONObject jSONObjectOptJSONObject3 = jSONArrayOptJSONArray.optJSONObject(0);
            String strOptString8 = jSONObjectOptJSONObject3 != null ? jSONObjectOptJSONObject3.optString(ImagesContract.URL) : null;
            str2 = strOptString8 == null ? "" : strOptString8;
        }
        Intrinsics.checkNotNull(str2);
        if (StringsKt.isBlank(str2)) {
            return null;
        }
        Intrinsics.checkNotNull(str2);
        String strResolveRelativeUrl = resolveRelativeUrl(addonBase, str2);
        JSONObject jSONObjectOptJSONObject4 = itm.optJSONObject("images");
        if (jSONObjectOptJSONObject4 == null || (strOptString3 = jSONObjectOptJSONObject4.optString(TvContractCompat.Channels.Logo.CONTENT_DIRECTORY)) == null) {
            if (jSONObjectOptJSONObject4 != null || (strOptString2 = jSONObjectOptJSONObject4.optString("poster")) == null || StringsKt.isBlank(strOptString2)) {
                strOptString2 = null;
            }
            if (strOptString2 == null) {
                strOptString2 = itm.optString(TvContractCompat.Channels.Logo.CONTENT_DIRECTORY);
                Intrinsics.checkNotNull(strOptString2);
                if (StringsKt.isBlank(strOptString2)) {
                    strOptString2 = null;
                }
                if (strOptString2 == null) {
                    strOptString3 = itm.optString("poster");
                    Intrinsics.checkNotNull(strOptString3);
                    if (StringsKt.isBlank(strOptString3)) {
                        strOptString3 = null;
                    }
                } else {
                    strOptString3 = strOptString2;
                }
            } else {
                strOptString3 = strOptString2;
            }
        } else {
            if (StringsKt.isBlank(strOptString3)) {
                strOptString3 = null;
            }
            if (strOptString3 == null) {
                if (jSONObjectOptJSONObject4 != null) {
                    strOptString2 = null;
                } else {
                    strOptString2 = null;
                }
                if (strOptString2 == null) {
                    strOptString2 = itm.optString(TvContractCompat.Channels.Logo.CONTENT_DIRECTORY);
                    Intrinsics.checkNotNull(strOptString2);
                    if (StringsKt.isBlank(strOptString2)) {
                        strOptString2 = null;
                    }
                    if (strOptString2 == null) {
                        strOptString3 = itm.optString("poster");
                        Intrinsics.checkNotNull(strOptString3);
                        if (StringsKt.isBlank(strOptString3)) {
                            strOptString3 = null;
                        }
                    } else {
                        strOptString3 = strOptString2;
                    }
                } else {
                    strOptString3 = strOptString2;
                }
            }
        }
        String strResolveRelativeUrl2 = strOptString3 != null ? INSTANCE.resolveRelativeUrl(addonBase, strOptString3) : null;
        JSONArray jSONArrayOptJSONArray2 = itm.optJSONArray("countries");
        if (jSONArrayOptJSONArray2 != null && jSONArrayOptJSONArray2.length() > 0) {
            String strOptString9 = jSONArrayOptJSONArray2.optString(0);
            Intrinsics.checkNotNullExpressionValue(strOptString9, "optString(...)");
            string = StringsKt.trim((CharSequence) strOptString9).toString();
        }
        if (StringsKt.isBlank(string)) {
            String strOptString10 = itm.optString("country");
            Intrinsics.checkNotNullExpressionValue(strOptString10, "optString(...)");
            string = StringsKt.trim((CharSequence) strOptString10).toString();
        }
        String strOptString11 = itm.optString("group");
        if (StringsKt.isBlank(strOptString11)) {
            strOptString11 = itm.optString("category");
        }
        Intrinsics.checkNotNullExpressionValue(strOptString11, "ifBlank(...)");
        String string2 = StringsKt.trim((CharSequence) strOptString11).toString();
        JSONArray jSONArrayOptJSONArray3 = itm.optJSONArray("tags");
        if (jSONArrayOptJSONArray3 != null && jSONArrayOptJSONArray3.length() > 0) {
            String strOptString12 = jSONArrayOptJSONArray3.optString(0);
            Intrinsics.checkNotNullExpressionValue(strOptString12, "optString(...)");
            String string3 = StringsKt.trim((CharSequence) strOptString12).toString();
            if (StringsKt.isBlank(string2)) {
                string2 = string3;
            }
            if (StringsKt.isBlank(string)) {
                string = string3;
            }
        }
        String strResolveV2Category = resolveV2Category(string2, string, fallbackCatalog);
        return new Channel(strOptString, strCleanMediaHubChannelName, strResolveRelativeUrl, !StringsKt.isBlank(string) ? MediaHubClient.INSTANCE.resolveCountryDisplayName(string) : strResolveV2Category, 0, strResolveRelativeUrl2, strResolveV2Category, null, null, null, "live", null, str, !StringsKt.isBlank(string2) ? MediaHubClient.INSTANCE.translateGenre(string2) : strResolveV2Category, null, null, null, null, false, null, null, null, null, 8375168, null);
    }

    private final String resolveV2Category(String rawGroup, String rawCountry, String catalogFallback) {
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = rawGroup.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        Locale ROOT2 = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
        String lowerCase2 = rawCountry.toLowerCase(ROOT2);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        if (Intrinsics.areEqual(lowerCase, "turkey") || Intrinsics.areEqual(lowerCase, "türkiye") || Intrinsics.areEqual(lowerCase2, "tr") || Intrinsics.areEqual(lowerCase2, "turkey")) {
            return "Türkiye";
        }
        if (!StringsKt.isBlank(rawCountry)) {
            String strResolveCountryDisplayName = MediaHubClient.INSTANCE.resolveCountryDisplayName(rawCountry);
            if (!StringsKt.isBlank(strResolveCountryDisplayName) && !Intrinsics.areEqual(strResolveCountryDisplayName, "Genel")) {
                return strResolveCountryDisplayName;
            }
        }
        if (!StringsKt.isBlank(rawGroup)) {
            return MediaHubClient.INSTANCE.translateGenre(rawGroup);
        }
        String str = catalogFallback;
        return StringsKt.isBlank(str) ? "Genel" : str;
    }

    public final boolean isMHubPlayUrl(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        if (StringsKt.isBlank(url)) {
            return false;
        }
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = url.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str = lowerCase;
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "geil.to/live/play/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/live/play/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/vod/play/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "kool.to/play", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "vavoo.to/play", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "oha.to/play", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "huhu.to/play", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/vavoo-iptv/", false, 2, (Object) null)) {
            return true;
        }
        Iterator<String> it = registeredUrlPatterns.iterator();
        Intrinsics.checkNotNullExpressionValue(it, "iterator(...)");
        while (it.hasNext()) {
            String next = it.next();
            Intrinsics.checkNotNull(next);
            Locale ROOT2 = Locale.ROOT;
            Intrinsics.checkNotNullExpressionValue(ROOT2, "ROOT");
            String lowerCase2 = next.toLowerCase(ROOT2);
            Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
            String str2 = lowerCase2;
            if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "/play", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "iptv", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "/live/", false, 2, (Object) null)) {
                if (matchesPattern(url, next)) {
                    return true;
                }
            }
        }
        return false;
    }

    private final boolean matchesPattern(String url, String pattern) {
        Object objM11376constructorimpl;
        String strReplace$default = StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(pattern, ".", "\\.", false, 4, (Object) null), ProxyConfig.MATCH_ALL_SCHEMES, ".*", false, 4, (Object) null), "?", ".", false, 4, (Object) null);
        try {
            Result.Companion companion = Result.INSTANCE;
            MHubEngine mHubEngine = this;
            objM11376constructorimpl = Result.m11376constructorimpl(Boolean.valueOf(new Regex(strReplace$default, RegexOption.IGNORE_CASE).matches(url)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = false;
        }
        return ((Boolean) objM11376constructorimpl).booleanValue();
    }

    /* JADX INFO: renamed from: com.gunes.tv.MHubEngine$resolveStream$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MHubEngine.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/MHubEngine$MHubResolveResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MHubEngine$resolveStream$2", f = "MHubEngine.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C05962 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super MHubResolveResult>, Object> {
        final /* synthetic */ boolean $forceRefresh;
        final /* synthetic */ String $playUrl;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05962(String str, boolean z, Continuation<? super C05962> continuation) {
            super(2, continuation);
            this.$playUrl = str;
            this.$forceRefresh = z;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C05962 c05962 = new C05962(this.$playUrl, this.$forceRefresh, continuation);
            c05962.L$0 = obj;
            return c05962;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super MHubResolveResult> continuation) {
            return ((C05962) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:50:0x016d  */
        /* JADX WARN: Code duplicated, block: B:53:0x0172  */
        /* JADX WARN: Instruction removed from duplicated block: B:53:0x0172, please report this as an issue */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object objM11376constructorimpl;
            MHubResolveResult mHubResolveResult;
            MHubResolveResult mHubResolveResult2;
            Pair pair;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            String string = StringsKt.trim((CharSequence) this.$playUrl).toString();
            if (StringsKt.isBlank(string)) {
                return null;
            }
            long jCurrentTimeMillis = System.currentTimeMillis();
            if (!this.$forceRefresh && (pair = (Pair) MHubEngine.resolvedCache.get(string)) != null) {
                MHubResolveResult mHubResolveResult3 = (MHubResolveResult) pair.component1();
                if (jCurrentTimeMillis - ((Number) pair.component2()).longValue() < MHubEngine.RESOLVED_TTL_MS) {
                    return MHubResolveResult.copy$default(mHubResolveResult3, null, null, null, false, null, true, 31, null);
                }
            }
            String strBuildResolveApiUrl = MHubEngine.INSTANCE.buildResolveApiUrl(string);
            if (strBuildResolveApiUrl != null) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    Response responseExecute = MHubEngine.INSTANCE.getHttpClient$app_release().newCall(new Request.Builder().url(strBuildResolveApiUrl).addHeader("User-Agent", MHubEngine.BROWSER_UA).addHeader("Accept", "application/json, text/plain, */*").build()).execute();
                    try {
                        Response response = responseExecute;
                        if (response.getIsSuccessful()) {
                            ResponseBody responseBodyBody = response.body();
                            String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                            if (strString == null) {
                                strString = "";
                            }
                            if (!StringsKt.isBlank(strString)) {
                                JSONObject jSONObject = new JSONObject(strString);
                                String strOptString = jSONObject.optString(ImagesContract.URL);
                                Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                                String string2 = StringsKt.trim((CharSequence) strOptString).toString();
                                if (!StringsKt.isBlank(string2)) {
                                    String strOptString2 = jSONObject.optString("format", DownloadRequest.TYPE_HLS);
                                    boolean zOptBoolean = jSONObject.optBoolean("live", true);
                                    String strOptString3 = jSONObject.optString("name", "");
                                    Map mapMutableMapOf = MapsKt.mutableMapOf(TuplesKt.to("User-Agent", MHubEngine.BROWSER_UA), TuplesKt.to("Accept", "*/*"));
                                    AppHttpSecurityKt.rememberTrustedResolverHostForTemporaryTlsBypass(string2);
                                    Intrinsics.checkNotNull(strOptString3);
                                    Intrinsics.checkNotNull(strOptString2);
                                    mHubResolveResult2 = new MHubResolveResult(string2, strOptString3, strOptString2, zOptBoolean, mapMutableMapOf, false);
                                    CloseableKt.closeFinally(responseExecute, null);
                                }
                            }
                            objM11376constructorimpl = Result.m11376constructorimpl(mHubResolveResult2);
                            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                objM11376constructorimpl = null;
                            }
                            mHubResolveResult = (MHubResolveResult) objM11376constructorimpl;
                            if (mHubResolveResult != null) {
                                MHubEngine.resolvedCache.put(string, new Pair(mHubResolveResult, Boxing.boxLong(jCurrentTimeMillis)));
                                Log.d(MHubEngine.TAG, "mHub v2 akış çözümlendi: " + mHubResolveResult.getUrl());
                                return mHubResolveResult;
                            }
                        } else {
                            Log.w(MHubEngine.TAG, "mHub v2 resolve başarısız (" + response.code() + "): " + strBuildResolveApiUrl);
                        }
                        CloseableKt.closeFinally(responseExecute, null);
                        mHubResolveResult2 = null;
                        objM11376constructorimpl = Result.m11376constructorimpl(mHubResolveResult2);
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } catch (Throwable th2) {
                            CloseableKt.closeFinally(responseExecute, th);
                            throw th2;
                        }
                    }
                } catch (Throwable th3) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
                }
                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    objM11376constructorimpl = null;
                }
                mHubResolveResult = (MHubResolveResult) objM11376constructorimpl;
                if (mHubResolveResult != null) {
                    MHubEngine.resolvedCache.put(string, new Pair(mHubResolveResult, Boxing.boxLong(jCurrentTimeMillis)));
                    Log.d(MHubEngine.TAG, "mHub v2 akış çözümlendi: " + mHubResolveResult.getUrl());
                    return mHubResolveResult;
                }
            }
            KoolPlaybackResolveResult koolPlaybackResolveResultResolveKoolPlaybackUrl$default = KoolResolverKt.resolveKoolPlaybackUrl$default(string, null, this.$forceRefresh, false, 10, null);
            if (koolPlaybackResolveResultResolveKoolPlaybackUrl$default == null) {
                return null;
            }
            MHubResolveResult mHubResolveResult4 = new MHubResolveResult(koolPlaybackResolveResultResolveKoolPlaybackUrl$default.getUrl(), "", DownloadRequest.TYPE_HLS, true, koolPlaybackResolveResultResolveKoolPlaybackUrl$default.getHeaders(), koolPlaybackResolveResultResolveKoolPlaybackUrl$default.getFromCache());
            MHubEngine.resolvedCache.put(string, new Pair(mHubResolveResult4, Boxing.boxLong(jCurrentTimeMillis)));
            return mHubResolveResult4;
        }
    }

    public static /* synthetic */ Object resolveStream$default(MHubEngine mHubEngine, String str, boolean z, Continuation continuation, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        return mHubEngine.resolveStream(str, z, continuation);
    }

    public final Object resolveStream(String str, boolean z, Continuation<? super MHubResolveResult> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C05962(str, z, null), continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String buildResolveApiUrl(String playUrl) {
        Object objM11376constructorimpl;
        String host;
        try {
            Result.Companion companion = Result.INSTANCE;
            MHubEngine mHubEngine = this;
            objM11376constructorimpl = Result.m11376constructorimpl(new URI(playUrl));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        URI uri = (URI) objM11376constructorimpl;
        if (uri == null || (host = uri.getHost()) == null) {
            return null;
        }
        String scheme = uri.getScheme();
        if (scheme == null) {
            scheme = ProxyConfig.MATCH_HTTPS;
        }
        String path = uri.getPath();
        if (path == null) {
            path = "";
        }
        String str = path;
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "/live/play/", false, 2, (Object) null)) {
            return (scheme + "://" + host + "/live") + "/resolve?url=" + Uri.encode(playUrl);
        }
        if (!StringsKt.contains$default((CharSequence) str, (CharSequence) "/play/", false, 2, (Object) null)) {
            return null;
        }
        return (scheme + "://" + host) + "/resolve?url=" + Uri.encode(playUrl);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MHubEngine$fetchVodSources$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MHubEngine.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/MHubEngine$MHubSourceItem;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MHubEngine$fetchVodSources$2", f = "MHubEngine.kt", i = {0, 0}, l = {727}, m = "invokeSuspend", n = {"$this$withContext", "normalized"}, s = {"L$0", "L$1"}, v = 1)
    static final class C05932 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends MHubSourceItem>>, Object> {
        final /* synthetic */ String $endpointUrl;
        final /* synthetic */ String $itemId;
        final /* synthetic */ String $itemType;
        private /* synthetic */ Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05932(String str, String str2, String str3, Continuation<? super C05932> continuation) {
            super(2, continuation);
            this.$endpointUrl = str;
            this.$itemType = str2;
            this.$itemId = str3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C05932 c05932 = new C05932(this.$endpointUrl, this.$itemType, this.$itemId, continuation);
            c05932.L$0 = obj;
            return c05932;
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends MHubSourceItem>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super List<MHubSourceItem>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<MHubSourceItem>> continuation) {
            return ((C05932) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:105:? A[RETURN, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:92:0x0237  */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object objResolveVodAddonManifest;
            Object objM11376constructorimpl;
            List listEmptyList;
            List listEmptyList2;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                String strNormalizeUrl = MHubEngine.INSTANCE.normalizeUrl(this.$endpointUrl);
                if (StringsKt.isBlank(strNormalizeUrl)) {
                    return CollectionsKt.emptyList();
                }
                this.L$0 = coroutineScope;
                this.L$1 = SpillingKt.nullOutSpilledVariable(strNormalizeUrl);
                this.label = 1;
                objResolveVodAddonManifest = MHubEngine.INSTANCE.resolveVodAddonManifest(strNormalizeUrl, this);
                if (objResolveVodAddonManifest == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                objResolveVodAddonManifest = obj;
            }
            Pair pair = (Pair) objResolveVodAddonManifest;
            if (pair == null) {
                return CollectionsKt.emptyList();
            }
            int i2 = 0;
            String str = ((String) pair.component2()) + "/source/" + (Intrinsics.areEqual(this.$itemType, "series") ? "series" : "video") + "/" + ((StringsKt.startsWith$default(this.$itemId, "tmdb:", false, 2, (Object) null) || StringsKt.startsWith$default(this.$itemId, "imdb:", false, 2, (Object) null)) ? this.$itemId : "tmdb:" + this.$itemId) + ".json";
            Log.d(MHubEngine.TAG, "mHub VOD kaynakları çekiliyor: " + str);
            try {
                Result.Companion companion = Result.INSTANCE;
                Response responseExecute = MHubEngine.INSTANCE.getHttpClient$app_release().newCall(new Request.Builder().url(str).addHeader("User-Agent", MHubEngine.BROWSER_UA).addHeader("Accept", "application/json").build()).execute();
                try {
                    Response response = responseExecute;
                    if (response.getIsSuccessful()) {
                        ResponseBody responseBodyBody = response.body();
                        String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                        if (strString == null) {
                            strString = "";
                        }
                        if (StringsKt.isBlank(strString) || StringsKt.startsWith$default(strString, "{\"error\"", false, 2, (Object) null)) {
                            listEmptyList2 = CollectionsKt.emptyList();
                        } else {
                            JSONArray jSONArrayOptJSONArray = new JSONObject(strString).optJSONArray("sources");
                            if (jSONArrayOptJSONArray == null) {
                                jSONArrayOptJSONArray = new JSONArray();
                            }
                            ArrayList arrayList = new ArrayList();
                            int length = jSONArrayOptJSONArray.length();
                            int i3 = 0;
                            while (i3 < length) {
                                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i3);
                                if (jSONObjectOptJSONObject != null) {
                                    String strOptString = jSONObjectOptJSONObject.optString(ImagesContract.URL);
                                    Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                                    String string = StringsKt.trim((CharSequence) strOptString).toString();
                                    if (!StringsKt.isBlank(string)) {
                                        String strOptString2 = jSONObjectOptJSONObject.optString("name", "Sunucu " + (i3 + 1));
                                        String strOptString3 = jSONObjectOptJSONObject.optString("quality");
                                        Intrinsics.checkNotNull(strOptString3);
                                        String str2 = !StringsKt.isBlank(strOptString3) ? strOptString3 : null;
                                        String strOptString4 = jSONObjectOptJSONObject.optString("format");
                                        Intrinsics.checkNotNull(strOptString4);
                                        String str3 = !StringsKt.isBlank(strOptString4) ? strOptString4 : null;
                                        ArrayList arrayList2 = new ArrayList();
                                        JSONArray jSONArrayOptJSONArray2 = jSONObjectOptJSONObject.optJSONArray("languages");
                                        if (jSONArrayOptJSONArray2 != null) {
                                            int length2 = jSONArrayOptJSONArray2.length();
                                            for (int i4 = i2; i4 < length2; i4++) {
                                                String strOptString5 = jSONArrayOptJSONArray2.optString(i4);
                                                Intrinsics.checkNotNullExpressionValue(strOptString5, "optString(...)");
                                                String string2 = StringsKt.trim((CharSequence) strOptString5).toString();
                                                if (!StringsKt.isBlank(string2)) {
                                                    arrayList2.add(string2);
                                                }
                                            }
                                        }
                                        Intrinsics.checkNotNull(strOptString2);
                                        arrayList.add(new MHubSourceItem(string, strOptString2, str2, arrayList2, str3));
                                    }
                                }
                                i3++;
                                i2 = 0;
                            }
                            CloseableKt.closeFinally(responseExecute, null);
                            listEmptyList2 = arrayList;
                        }
                        objM11376constructorimpl = Result.m11376constructorimpl(listEmptyList2);
                        listEmptyList = CollectionsKt.emptyList();
                        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                            return listEmptyList;
                        }
                        return objM11376constructorimpl;
                    }
                    listEmptyList2 = CollectionsKt.emptyList();
                    CloseableKt.closeFinally(responseExecute, null);
                    objM11376constructorimpl = Result.m11376constructorimpl(listEmptyList2);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(responseExecute, th);
                        throw th2;
                    }
                }
            } catch (Throwable th3) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
            }
            listEmptyList = CollectionsKt.emptyList();
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                return listEmptyList;
            }
            return objM11376constructorimpl;
        }
    }

    public final Object fetchVodSources(String str, String str2, String str3, Continuation<? super List<MHubSourceItem>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C05932(str, str2, str3, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MHubEngine$fetchVodSubtitles$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MHubEngine.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/MHubEngine$MHubSubtitleItem;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MHubEngine$fetchVodSubtitles$2", f = "MHubEngine.kt", i = {0, 0}, l = {787}, m = "invokeSuspend", n = {"$this$withContext", "normalized"}, s = {"L$0", "L$1"}, v = 1)
    static final class C05942 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends MHubSubtitleItem>>, Object> {
        final /* synthetic */ String $endpointUrl;
        final /* synthetic */ String $itemId;
        final /* synthetic */ String $itemType;
        private /* synthetic */ Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C05942(String str, String str2, String str3, Continuation<? super C05942> continuation) {
            super(2, continuation);
            this.$endpointUrl = str;
            this.$itemType = str2;
            this.$itemId = str3;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C05942 c05942 = new C05942(this.$endpointUrl, this.$itemType, this.$itemId, continuation);
            c05942.L$0 = obj;
            return c05942;
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends MHubSubtitleItem>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super List<MHubSubtitleItem>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<MHubSubtitleItem>> continuation) {
            return ((C05942) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:79:0x01c2  */
        /* JADX WARN: Code duplicated, block: B:89:? A[RETURN, SYNTHETIC] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object objM11376constructorimpl;
            List listEmptyList;
            List listEmptyList2;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                String strNormalizeUrl = MHubEngine.INSTANCE.normalizeUrl(this.$endpointUrl);
                if (StringsKt.isBlank(strNormalizeUrl)) {
                    return CollectionsKt.emptyList();
                }
                this.L$0 = coroutineScope;
                this.L$1 = SpillingKt.nullOutSpilledVariable(strNormalizeUrl);
                this.label = 1;
                obj = MHubEngine.INSTANCE.resolveSubtitleAddonManifest(strNormalizeUrl, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            Pair pair = (Pair) obj;
            if (pair == null) {
                return CollectionsKt.emptyList();
            }
            String str = ((String) pair.component2()) + "/subtitle/" + (Intrinsics.areEqual(this.$itemType, "series") ? "series" : "video") + "/" + ((StringsKt.startsWith$default(this.$itemId, "tmdb:", false, 2, (Object) null) || StringsKt.startsWith$default(this.$itemId, "imdb:", false, 2, (Object) null)) ? this.$itemId : "tmdb:" + this.$itemId) + ".json";
            try {
                Result.Companion companion = Result.INSTANCE;
                Response responseExecute = MHubEngine.INSTANCE.getHttpClient$app_release().newCall(new Request.Builder().url(str).addHeader("User-Agent", MHubEngine.BROWSER_UA).addHeader("Accept", "application/json").build()).execute();
                try {
                    Response response = responseExecute;
                    if (response.getIsSuccessful()) {
                        ResponseBody responseBodyBody = response.body();
                        String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                        if (strString == null) {
                            strString = "";
                        }
                        if (StringsKt.isBlank(strString) || StringsKt.startsWith$default(strString, "{\"error\"", false, 2, (Object) null)) {
                            listEmptyList2 = CollectionsKt.emptyList();
                        } else {
                            JSONArray jSONArrayOptJSONArray = new JSONObject(strString).optJSONArray("subtitles");
                            if (jSONArrayOptJSONArray == null) {
                                jSONArrayOptJSONArray = new JSONArray();
                            }
                            ArrayList arrayList = new ArrayList();
                            int length = jSONArrayOptJSONArray.length();
                            for (int i2 = 0; i2 < length; i2++) {
                                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i2);
                                if (jSONObjectOptJSONObject != null) {
                                    String strOptString = jSONObjectOptJSONObject.optString(ImagesContract.URL);
                                    Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
                                    String string = StringsKt.trim((CharSequence) strOptString).toString();
                                    if (!StringsKt.isBlank(string)) {
                                        String strOptString2 = jSONObjectOptJSONObject.optString(TranslationsController.RuntimeTranslation.LANGUAGE, "tr");
                                        String strOptString3 = jSONObjectOptJSONObject.optString(Constants.ScionAnalytics.PARAM_LABEL);
                                        Intrinsics.checkNotNull(strOptString3);
                                        if (StringsKt.isBlank(strOptString3)) {
                                            strOptString3 = null;
                                        }
                                        String strOptString4 = jSONObjectOptJSONObject.optString("format", "vtt");
                                        Intrinsics.checkNotNull(strOptString2);
                                        arrayList.add(new MHubSubtitleItem(string, strOptString2, strOptString3, strOptString4));
                                    }
                                }
                            }
                            CloseableKt.closeFinally(responseExecute, null);
                            listEmptyList2 = arrayList;
                        }
                        objM11376constructorimpl = Result.m11376constructorimpl(listEmptyList2);
                        listEmptyList = CollectionsKt.emptyList();
                        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                            return listEmptyList;
                        }
                        return objM11376constructorimpl;
                    }
                    listEmptyList2 = CollectionsKt.emptyList();
                    CloseableKt.closeFinally(responseExecute, null);
                    objM11376constructorimpl = Result.m11376constructorimpl(listEmptyList2);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(responseExecute, th);
                        throw th2;
                    }
                }
            } catch (Throwable th3) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th3));
            }
            listEmptyList = CollectionsKt.emptyList();
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                return listEmptyList;
            }
            return objM11376constructorimpl;
        }
    }

    public final Object fetchVodSubtitles(String str, String str2, String str3, Continuation<? super List<MHubSubtitleItem>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C05942(str, str2, str3, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MHubEngine$detectMHubSupport$2, reason: invalid class name */
    /* JADX INFO: compiled from: MHubEngine.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/MHubEngine$MHubAddonManifest;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MHubEngine$detectMHubSupport$2", f = "MHubEngine.kt", i = {0, 0, 0, 0, 0}, l = {843}, m = "invokeSuspend", n = {"$this$withContext", "uri", "host", "scheme", "domainRoot"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4"}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super MHubAddonManifest>, Object> {
        final /* synthetic */ String $webPageUrl;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$webPageUrl = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$webPageUrl, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super MHubAddonManifest> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object objM11376constructorimpl;
            String host;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i != 0) {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                return obj;
            }
            ResultKt.throwOnFailure(obj);
            if (StringsKt.isBlank(this.$webPageUrl) || StringsKt.startsWith$default(this.$webPageUrl, "resource://", false, 2, (Object) null) || StringsKt.startsWith$default(this.$webPageUrl, "file://", false, 2, (Object) null)) {
                return null;
            }
            String str = this.$webPageUrl;
            try {
                Result.Companion companion = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(new URI(str));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = null;
            }
            URI uri = (URI) objM11376constructorimpl;
            if (uri == null || (host = uri.getHost()) == null) {
                return null;
            }
            String scheme = uri.getScheme();
            if (scheme == null) {
                scheme = ProxyConfig.MATCH_HTTPS;
            }
            String str2 = scheme + "://" + host;
            this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
            this.L$1 = SpillingKt.nullOutSpilledVariable(uri);
            this.L$2 = SpillingKt.nullOutSpilledVariable(host);
            this.L$3 = SpillingKt.nullOutSpilledVariable(scheme);
            this.L$4 = SpillingKt.nullOutSpilledVariable(str2);
            this.label = 1;
            Object objFetchManifest$default = MHubEngine.fetchManifest$default(MHubEngine.INSTANCE, str2, false, this, 2, null);
            return objFetchManifest$default == coroutine_suspended ? coroutine_suspended : objFetchManifest$default;
        }
    }

    public final Object detectMHubSupport(String str, Continuation<? super MHubAddonManifest> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(str, null), continuation);
    }
}
