package com.gunes.tv;

import android.net.Uri;
import android.util.Log;
import androidx.compose.ui.spatial.RectListKt;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.media3.exoplayer.RendererCapabilities;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.actions.SearchIntents;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.net.HttpHeaders;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.concurrent.TimeUnit;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Deferred;
import kotlinx.coroutines.Dispatchers;
import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.conscrypt.metrics.ConscryptStatsLog;
import org.json.JSONArray;
import org.json.JSONObject;
import org.mozilla.geckoview.TranslationsController;

/* JADX INFO: compiled from: MainActivityMediaHubVod.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000x\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0007\n\u0002\u0010\b\n\u0002\b\r\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002\u001a\"\u0010\r\u001a\u00020\u000e*\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013H\u0080@¢\u0006\u0002\u0010\u0014\u001a4\u0010\u0015\u001a\b\u0012\u0004\u0012\u00020\u00170\u00162\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u00012\u0006\u0010\u001b\u001a\u00020\u001cH\u0082@¢\u0006\u0002\u0010\u001d\u001a`\u0010\u001e\u001a\b\u0012\u0004\u0012\u00020\u00170\u00162\u0006\u0010\u001f\u001a\u00020\u00012\u0006\u0010 \u001a\u00020\u00012\u0006\u0010!\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u00012\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020$2\n\b\u0002\u0010&\u001a\u0004\u0018\u00010\u0001H\u0082@¢\u0006\u0002\u0010'\u001a$\u0010(\u001a\b\u0012\u0004\u0012\u00020\u00170\u00162\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010)\u001a\u00020\u0001H\u0080@¢\u0006\u0002\u0010*\u001a`\u0010+\u001a\b\u0012\u0004\u0012\u00020\u00170\u00162\u0006\u0010,\u001a\u00020\u00012\u0006\u0010-\u001a\u00020\u00012\u0006\u0010.\u001a\u00020\u00012\u0006\u0010\"\u001a\u00020\u00012\u0006\u0010\u0010\u001a\u00020\u00112\b\u0010/\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010#\u001a\u00020$2\b\b\u0002\u0010%\u001a\u00020$H\u0082@¢\u0006\u0002\u00100\u001a0\u00101\u001a\u0004\u0018\u000102*\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u00103\u001a\u00020\u00012\n\b\u0002\u00104\u001a\u0004\u0018\u00010\u0001H\u0080@¢\u0006\u0002\u00105\u001a0\u00106\u001a\u0004\u0018\u000107*\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u00103\u001a\u00020\u00012\n\b\u0002\u00108\u001a\u0004\u0018\u00010\u0001H\u0080@¢\u0006\u0002\u00105\u001a\"\u00109\u001a\u00020\u00012\u0006\u0010:\u001a\u00020\u00012\n\u0010;\u001a\u00060<j\u0002`=H\u0080@¢\u0006\u0002\u0010>\u001aH\u0010?\u001a\u00020\u00012\u0006\u0010@\u001a\u00020\u00172\u0006\u0010A\u001a\u00020\u00112\u0006\u0010B\u001a\u00020\u00012 \b\u0002\u0010C\u001a\u001a\u0012\u000e\u0012\f\u0012\b\u0012\u00060<j\u0002`=0\u0016\u0012\u0004\u0012\u00020E\u0018\u00010DH\u0080@¢\u0006\u0002\u0010F\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000\"\u001b\u0010\u0004\u001a\u00020\u00058BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\b\u0010\t\u001a\u0004\b\u0006\u0010\u0007\"\u001b\u0010\n\u001a\u00020\u00058BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\f\u0010\t\u001a\u0004\b\u000b\u0010\u0007¨\u0006G"}, d2 = {"TAG_MEDIAHUB_VOD", "", "JSON_MEDIA_TYPE", "Lokhttp3/MediaType;", "mediaHubHttpClient", "Lokhttp3/OkHttpClient;", "getMediaHubHttpClient", "()Lokhttp3/OkHttpClient;", "mediaHubHttpClient$delegate", "Lkotlin/Lazy;", "mediaHubResolveHttpClient", "getMediaHubResolveHttpClient", "mediaHubResolveHttpClient$delegate", "fetchMediaHubVod", "", "Lcom/gunes/tv/MainActivity;", "source", "Lcom/gunes/tv/VodSource;", "dao", "Lcom/gunes/tv/VodDao;", "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchMHubV2CatalogItems", "", "Lcom/gunes/tv/VodItem;", "manifest", "Lcom/gunes/tv/MHubEngine$MHubAddonManifest;", "addonBase", "baseTimestamp", "", "(Lcom/gunes/tv/VodSource;Lcom/gunes/tv/MHubEngine$MHubAddonManifest;Ljava/lang/String;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchMHubV2CatalogForType", "catalogBaseUrl", "catalogType", "catalogId", "itemType", TypedValues.CycleType.S_WAVE_OFFSET, "", "maxPages", "searchQuery", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/VodSource;JIILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "searchMHubVodOnline", SearchIntents.EXTRA_QUERY, "(Lcom/gunes/tv/VodSource;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchCatalogItems", "endpoint", "catalog", "catalogPath", "sig", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/VodSource;Ljava/lang/String;JIILkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchMediaHubMovieInfo", "Lcom/gunes/tv/MovieInfo;", "streamId", "movieName", "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchMediaHubSeriesInfo", "Lcom/gunes/tv/ParsedSeriesData;", "seriesName", "resolveSingleMHubSource", "serverUrl", "sourceItem", "Lcom/gunes/tv/MHubEngine$MHubSourceItem;", "Lcom/gunes/tv/MHubSourceItem;", "(Ljava/lang/String;Lcom/gunes/tv/MHubEngine$MHubSourceItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "resolveMediaHubVodUrl", "vodItem", "vodSource", "currentPlaybackStreamId", "onSourcesLoaded", "Lkotlin/Function1;", "", "(Lcom/gunes/tv/VodItem;Lcom/gunes/tv/VodSource;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MainActivityMediaHubVodKt {
    private static final String TAG_MEDIAHUB_VOD = "MediaHubVod";
    private static final MediaType JSON_MEDIA_TYPE = MediaType.INSTANCE.get("application/json; charset=utf-8");
    private static final Lazy mediaHubHttpClient$delegate = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.MainActivityMediaHubVodKt$$ExternalSyntheticLambda0
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return MainActivityMediaHubVodKt.mediaHubHttpClient_delegate$lambda$0();
        }
    });
    private static final Lazy mediaHubResolveHttpClient$delegate = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.MainActivityMediaHubVodKt$$ExternalSyntheticLambda1
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return MainActivityMediaHubVodKt.mediaHubResolveHttpClient_delegate$lambda$0();
        }
    });

    public static final /* synthetic */ MediaType access$getJSON_MEDIA_TYPE$p() {
        return JSON_MEDIA_TYPE;
    }

    public static final /* synthetic */ OkHttpClient access$getMediaHubHttpClient() {
        return getMediaHubHttpClient();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final OkHttpClient getMediaHubHttpClient() {
        return (OkHttpClient) mediaHubHttpClient$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final OkHttpClient mediaHubHttpClient_delegate$lambda$0() {
        return AppHttpSecurityKt.newLenientOkHttpBuilder().connectTimeout(30L, TimeUnit.SECONDS).readTimeout(45L, TimeUnit.SECONDS).writeTimeout(30L, TimeUnit.SECONDS).build();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final OkHttpClient getMediaHubResolveHttpClient() {
        return (OkHttpClient) mediaHubResolveHttpClient$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final OkHttpClient mediaHubResolveHttpClient_delegate$lambda$0() {
        return AppHttpSecurityKt.newLenientOkHttpBuilder().connectTimeout(15L, TimeUnit.SECONDS).readTimeout(20L, TimeUnit.SECONDS).build();
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMediaHubVodKt$fetchMediaHubVod$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityMediaHubVod.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMediaHubVodKt$fetchMediaHubVod$2", f = "MainActivityMediaHubVod.kt", i = {0, 0, 0, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7}, l = {47, 52, 61, ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_256_CBC_SHA, 142, 143, 144, 173}, m = "invokeSuspend", n = {"$this$coroutineScope", "serverUrl", "baseTimestamp", "$this$coroutineScope", "serverUrl", "v2VodPair", "manifest", "addonBase", "baseTimestamp", "$this$coroutineScope", "serverUrl", "v2VodPair", "manifest", "addonBase", "v2Items", "baseTimestamp", "$this$coroutineScope", "serverUrl", "v2VodPair", "catalogEndpoint", "sig", FirebaseAnalytics.Param.ITEMS, "seenStreamIds", "popularMoviesJob", "trendingMoviesJob", "popularSeriesJob", "trendingSeriesJob", "baseTimestamp", "$this$coroutineScope", "serverUrl", "v2VodPair", "catalogEndpoint", "sig", FirebaseAnalytics.Param.ITEMS, "seenStreamIds", "popularMoviesJob", "trendingMoviesJob", "popularSeriesJob", "trendingSeriesJob", "trendingMovies", "baseTimestamp", "$this$coroutineScope", "serverUrl", "v2VodPair", "catalogEndpoint", "sig", FirebaseAnalytics.Param.ITEMS, "seenStreamIds", "popularMoviesJob", "trendingMoviesJob", "popularSeriesJob", "trendingSeriesJob", "trendingMovies", "popularMovies", "baseTimestamp", "$this$coroutineScope", "serverUrl", "v2VodPair", "catalogEndpoint", "sig", FirebaseAnalytics.Param.ITEMS, "seenStreamIds", "popularMoviesJob", "trendingMoviesJob", "popularSeriesJob", "trendingSeriesJob", "trendingMovies", "popularMovies", "trendingSeries", "baseTimestamp", "$this$coroutineScope", "serverUrl", "v2VodPair", "catalogEndpoint", "sig", FirebaseAnalytics.Param.ITEMS, "seenStreamIds", "popularMoviesJob", "trendingMoviesJob", "popularSeriesJob", "trendingSeriesJob", "trendingMovies", "popularMovies", "trendingSeries", "popularSeries", "baseTimestamp"}, s = {"L$0", "L$1", "J$0", "L$0", "L$1", "L$2", "L$3", "L$4", "J$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "J$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "J$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "J$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "J$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$13", "J$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$13", "L$14", "J$0"}, v = 1)
    static final class C06242 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
        final /* synthetic */ VodDao $dao;
        final /* synthetic */ VodSource $source;
        final /* synthetic */ MainActivity $this_fetchMediaHubVod;
        long J$0;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$10;
        Object L$11;
        Object L$12;
        Object L$13;
        Object L$14;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06242(VodSource vodSource, MainActivity mainActivity, VodDao vodDao, Continuation<? super C06242> continuation) {
            super(2, continuation);
            this.$source = vodSource;
            this.$this_fetchMediaHubVod = mainActivity;
            this.$dao = vodDao;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06242 c06242 = new C06242(this.$source, this.$this_fetchMediaHubVod, this.$dao, continuation);
            c06242.L$0 = obj;
            return c06242;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
            return ((C06242) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:106:0x0545 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:108:0x0507 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:113:0x0568 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:115:0x0550 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:118:0x05c0 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:120:0x05a8 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:123:0x0618 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:125:0x0600 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:28:0x021c  */
        /* JADX WARN: Code duplicated, block: B:31:0x027b  */
        /* JADX WARN: Code duplicated, block: B:34:0x028b A[Catch: Exception -> 0x01bb, TRY_ENTER, TryCatch #1 {Exception -> 0x01bb, blocks: (B:16:0x01b6, B:38:0x02d2, B:34:0x028b), top: B:102:0x0013 }] */
        /* JADX WARN: Code duplicated, block: B:36:0x02cf  */
        /* JADX WARN: Code duplicated, block: B:37:0x02d1  */
        /* JADX WARN: Code duplicated, block: B:43:0x0307  */
        /* JADX WARN: Code duplicated, block: B:44:0x030a  */
        /* JADX WARN: Code duplicated, block: B:48:0x03e4  */
        /* JADX WARN: Code duplicated, block: B:52:0x042f  */
        /* JADX WARN: Code duplicated, block: B:56:0x047e  */
        /* JADX WARN: Code duplicated, block: B:60:0x04dd  */
        /* JADX WARN: Code duplicated, block: B:64:0x04f3  */
        /* JADX WARN: Code duplicated, block: B:71:0x0556  */
        /* JADX WARN: Code duplicated, block: B:77:0x05ae  */
        /* JADX WARN: Code duplicated, block: B:83:0x0606  */
        /* JADX WARN: Code duplicated, block: B:88:0x065a  */
        /* JADX WARN: Code duplicated, block: B:90:0x0674  */
        /* JADX WARN: Code restructure failed: missing block: B:92:0x06f7, code lost:
        
            if (androidx.room.RoomDatabaseKt.withTransaction(r51.$this_fetchMediaHubVod.getVodDatabase$app_release(), new com.gunes.tv.MainActivityMediaHubVodKt.C06242.C01482(r51.$dao, r51.$source, r0, null), r51) == r2) goto L93;
         */
        /* JADX WARN: Instruction removed from duplicated block: B:28:0x021c, please report this as an issue */
        /* JADX WARN: Instruction removed from duplicated block: B:88:0x065a, please report this as an issue */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r52) {
            /*
                Method dump skipped, instruction units count: 1868
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityMediaHubVodKt.C06242.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityMediaHubVodKt$fetchMediaHubVod$2$1, reason: invalid class name */
        /* JADX INFO: compiled from: MainActivityMediaHubVod.kt */
        @Metadata(d1 = {"\u0000\u0006\n\u0000\n\u0002\u0010\u0002\u0010\u0000\u001a\u00020\u0001H\n"}, d2 = {"<anonymous>", ""}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivityMediaHubVodKt$fetchMediaHubVod$2$1", f = "MainActivityMediaHubVod.kt", i = {1, 1, 1, 1, 1}, l = {RectListKt.BitOffsetForGesturable, 64}, m = "invokeSuspend", n = {"$this$forEach$iv", "element$iv", "batch", "$i$f$forEach", "$i$a$-forEach-MainActivityMediaHubVodKt$fetchMediaHubVod$2$1$1"}, s = {"L$0", "L$3", "L$4", "I$0", "I$1"}, v = 1)
        static final class AnonymousClass1 extends SuspendLambda implements Function1<Continuation<? super Unit>, Object> {
            final /* synthetic */ VodDao $dao;
            final /* synthetic */ VodSource $source;
            final /* synthetic */ List<VodItem> $v2Items;
            int I$0;
            int I$1;
            Object L$0;
            Object L$1;
            Object L$2;
            Object L$3;
            Object L$4;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass1(VodDao vodDao, VodSource vodSource, List<VodItem> list, Continuation<? super AnonymousClass1> continuation) {
                super(1, continuation);
                this.$dao = vodDao;
                this.$source = vodSource;
                this.$v2Items = list;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Continuation<?> continuation) {
                return new AnonymousClass1(this.$dao, this.$source, this.$v2Items, continuation);
            }

            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Continuation<? super Unit> continuation) {
                return ((AnonymousClass1) create(continuation)).invokeSuspend(Unit.INSTANCE);
            }

            /* JADX WARN: Code duplicated, block: B:16:0x0063  */
            /* JADX WARN: Code duplicated, block: B:21:0x008c A[SYNTHETIC] */
            /* JADX WARN: Code duplicated, block: B:24:? A[LOOP:0: B:14:0x005d->B:24:?, LOOP_END, SYNTHETIC] */
            /* JADX WARN: Code restructure failed: missing block: B:11:0x0045, code lost:
            
                if (r9.$dao.deleteItemsBySourceId(r9.$source.getId(), r9) == r0) goto L18;
             */
            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            /*
                Code decompiled incorrectly, please refer to instructions dump.
                To view partially-correct add '--show-bad-code' argument
            */
            public final java.lang.Object invokeSuspend(java.lang.Object r10) {
                /*
                    r9 = this;
                    java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                    int r1 = r9.label
                    r2 = 0
                    r3 = 2
                    r4 = 1
                    if (r1 == 0) goto L31
                    if (r1 == r4) goto L2d
                    if (r1 != r3) goto L25
                    int r1 = r9.I$0
                    java.lang.Object r4 = r9.L$4
                    java.util.List r4 = (java.util.List) r4
                    java.lang.Object r4 = r9.L$2
                    java.util.Iterator r4 = (java.util.Iterator) r4
                    java.lang.Object r5 = r9.L$1
                    com.gunes.tv.VodDao r5 = (com.gunes.tv.VodDao) r5
                    java.lang.Object r6 = r9.L$0
                    java.lang.Iterable r6 = (java.lang.Iterable) r6
                    kotlin.ResultKt.throwOnFailure(r10)
                    goto L5d
                L25:
                    java.lang.IllegalStateException r10 = new java.lang.IllegalStateException
                    java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                    r10.<init>(r0)
                    throw r10
                L2d:
                    kotlin.ResultKt.throwOnFailure(r10)
                    goto L48
                L31:
                    kotlin.ResultKt.throwOnFailure(r10)
                    com.gunes.tv.VodDao r10 = r9.$dao
                    com.gunes.tv.VodSource r1 = r9.$source
                    int r1 = r1.getId()
                    r5 = r9
                    kotlin.coroutines.Continuation r5 = (kotlin.coroutines.Continuation) r5
                    r9.label = r4
                    java.lang.Object r10 = r10.deleteItemsBySourceId(r1, r5)
                    if (r10 != r0) goto L48
                    goto L8c
                L48:
                    java.util.List<com.gunes.tv.VodItem> r10 = r9.$v2Items
                    java.lang.Iterable r10 = (java.lang.Iterable) r10
                    r1 = 250(0xfa, float:3.5E-43)
                    java.util.List r10 = kotlin.collections.CollectionsKt.chunked(r10, r1)
                    java.lang.Iterable r10 = (java.lang.Iterable) r10
                    com.gunes.tv.VodDao r1 = r9.$dao
                    java.util.Iterator r4 = r10.iterator()
                    r6 = r10
                    r5 = r1
                    r1 = r2
                L5d:
                    boolean r10 = r4.hasNext()
                    if (r10 == 0) goto L8d
                    java.lang.Object r10 = r4.next()
                    r7 = r10
                    java.util.List r7 = (java.util.List) r7
                    java.lang.Object r8 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r6)
                    r9.L$0 = r8
                    r9.L$1 = r5
                    r9.L$2 = r4
                    java.lang.Object r10 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r10)
                    r9.L$3 = r10
                    java.lang.Object r10 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r7)
                    r9.L$4 = r10
                    r9.I$0 = r1
                    r9.I$1 = r2
                    r9.label = r3
                    java.lang.Object r10 = r5.insertAllItems(r7, r9)
                    if (r10 != r0) goto L5d
                L8c:
                    return r0
                L8d:
                    kotlin.Unit r10 = kotlin.Unit.INSTANCE
                    return r10
                */
                throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityMediaHubVodKt.C06242.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityMediaHubVodKt$fetchMediaHubVod$2$2, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: MainActivityMediaHubVod.kt */
        @Metadata(d1 = {"\u0000\u0006\n\u0000\n\u0002\u0010\u0002\u0010\u0000\u001a\u00020\u0001H\n"}, d2 = {"<anonymous>", ""}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.MainActivityMediaHubVodKt$fetchMediaHubVod$2$2", f = "MainActivityMediaHubVod.kt", i = {1, 1, 1, 1, 1}, l = {174, 177}, m = "invokeSuspend", n = {"$this$forEach$iv", "element$iv", "batch", "$i$f$forEach", "$i$a$-forEach-MainActivityMediaHubVodKt$fetchMediaHubVod$2$2$1"}, s = {"L$0", "L$3", "L$4", "I$0", "I$1"}, v = 1)
        static final class C01482 extends SuspendLambda implements Function1<Continuation<? super Unit>, Object> {
            final /* synthetic */ VodDao $dao;
            final /* synthetic */ List<VodItem> $items;
            final /* synthetic */ VodSource $source;
            int I$0;
            int I$1;
            Object L$0;
            Object L$1;
            Object L$2;
            Object L$3;
            Object L$4;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01482(VodDao vodDao, VodSource vodSource, List<VodItem> list, Continuation<? super C01482> continuation) {
                super(1, continuation);
                this.$dao = vodDao;
                this.$source = vodSource;
                this.$items = list;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Continuation<?> continuation) {
                return new C01482(this.$dao, this.$source, this.$items, continuation);
            }

            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Continuation<? super Unit> continuation) {
                return ((C01482) create(continuation)).invokeSuspend(Unit.INSTANCE);
            }

            /* JADX WARN: Code duplicated, block: B:16:0x0063  */
            /* JADX WARN: Code duplicated, block: B:21:0x008c A[SYNTHETIC] */
            /* JADX WARN: Code duplicated, block: B:24:? A[LOOP:0: B:14:0x005d->B:24:?, LOOP_END, SYNTHETIC] */
            /* JADX WARN: Code restructure failed: missing block: B:11:0x0045, code lost:
            
                if (r9.$dao.deleteItemsBySourceId(r9.$source.getId(), r9) == r0) goto L18;
             */
            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            /*
                Code decompiled incorrectly, please refer to instructions dump.
                To view partially-correct add '--show-bad-code' argument
            */
            public final java.lang.Object invokeSuspend(java.lang.Object r10) {
                /*
                    r9 = this;
                    java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                    int r1 = r9.label
                    r2 = 0
                    r3 = 2
                    r4 = 1
                    if (r1 == 0) goto L31
                    if (r1 == r4) goto L2d
                    if (r1 != r3) goto L25
                    int r1 = r9.I$0
                    java.lang.Object r4 = r9.L$4
                    java.util.List r4 = (java.util.List) r4
                    java.lang.Object r4 = r9.L$2
                    java.util.Iterator r4 = (java.util.Iterator) r4
                    java.lang.Object r5 = r9.L$1
                    com.gunes.tv.VodDao r5 = (com.gunes.tv.VodDao) r5
                    java.lang.Object r6 = r9.L$0
                    java.lang.Iterable r6 = (java.lang.Iterable) r6
                    kotlin.ResultKt.throwOnFailure(r10)
                    goto L5d
                L25:
                    java.lang.IllegalStateException r10 = new java.lang.IllegalStateException
                    java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                    r10.<init>(r0)
                    throw r10
                L2d:
                    kotlin.ResultKt.throwOnFailure(r10)
                    goto L48
                L31:
                    kotlin.ResultKt.throwOnFailure(r10)
                    com.gunes.tv.VodDao r10 = r9.$dao
                    com.gunes.tv.VodSource r1 = r9.$source
                    int r1 = r1.getId()
                    r5 = r9
                    kotlin.coroutines.Continuation r5 = (kotlin.coroutines.Continuation) r5
                    r9.label = r4
                    java.lang.Object r10 = r10.deleteItemsBySourceId(r1, r5)
                    if (r10 != r0) goto L48
                    goto L8c
                L48:
                    java.util.List<com.gunes.tv.VodItem> r10 = r9.$items
                    java.lang.Iterable r10 = (java.lang.Iterable) r10
                    r1 = 250(0xfa, float:3.5E-43)
                    java.util.List r10 = kotlin.collections.CollectionsKt.chunked(r10, r1)
                    java.lang.Iterable r10 = (java.lang.Iterable) r10
                    com.gunes.tv.VodDao r1 = r9.$dao
                    java.util.Iterator r4 = r10.iterator()
                    r6 = r10
                    r5 = r1
                    r1 = r2
                L5d:
                    boolean r10 = r4.hasNext()
                    if (r10 == 0) goto L8d
                    java.lang.Object r10 = r4.next()
                    r7 = r10
                    java.util.List r7 = (java.util.List) r7
                    java.lang.Object r8 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r6)
                    r9.L$0 = r8
                    r9.L$1 = r5
                    r9.L$2 = r4
                    java.lang.Object r10 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r10)
                    r9.L$3 = r10
                    java.lang.Object r10 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r7)
                    r9.L$4 = r10
                    r9.I$0 = r1
                    r9.I$1 = r2
                    r9.label = r3
                    java.lang.Object r10 = r5.insertAllItems(r7, r9)
                    if (r10 != r0) goto L5d
                L8c:
                    return r0
                L8d:
                    kotlin.Unit r10 = kotlin.Unit.INSTANCE
                    return r10
                */
                throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityMediaHubVodKt.C06242.C01482.invokeSuspend(java.lang.Object):java.lang.Object");
            }
        }
    }

    public static final Object fetchMediaHubVod(MainActivity mainActivity, VodSource vodSource, VodDao vodDao, Continuation<? super Boolean> continuation) {
        return CoroutineScopeKt.coroutineScope(new C06242(vodSource, mainActivity, vodDao, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityMediaHubVod.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/VodItem;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2", f = "MainActivityMediaHubVod.kt", i = {0, 0, 0, 0, 1, 1, 1, 1, 1}, l = {231, 232}, m = "invokeSuspend", n = {"$this$coroutineScope", "catalogBaseUrl", "moviesJob", "seriesJob", "$this$coroutineScope", "catalogBaseUrl", "moviesJob", "seriesJob", "movies"}, s = {"L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$4"}, v = 1)
    static final class C06212 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<VodItem>>, Object> {
        final /* synthetic */ String $addonBase;
        final /* synthetic */ long $baseTimestamp;
        final /* synthetic */ MHubEngine.MHubAddonManifest $manifest;
        final /* synthetic */ VodSource $source;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06212(MHubEngine.MHubAddonManifest mHubAddonManifest, String str, VodSource vodSource, long j, Continuation<? super C06212> continuation) {
            super(2, continuation);
            this.$manifest = mHubAddonManifest;
            this.$addonBase = str;
            this.$source = vodSource;
            this.$baseTimestamp = j;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06212 c06212 = new C06212(this.$manifest, this.$addonBase, this.$source, this.$baseTimestamp, continuation);
            c06212.L$0 = obj;
            return c06212;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super List<VodItem>> continuation) {
            return ((C06212) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:35:0x012f  */
        /* JADX WARN: Code duplicated, block: B:41:0x014d  */
        /* JADX WARN: Code duplicated, block: B:46:0x013f A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:48:0x0129 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:51:0x015d A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:53:0x0147 A[SYNTHETIC] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            String str;
            Deferred deferredAsync$default;
            Deferred deferredAsync$default2;
            Object objAwait;
            String str2;
            Object objAwait2;
            List<VodItem> list;
            ArrayList arrayList;
            LinkedHashSet linkedHashSet;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i != 0) {
                if (i == 1) {
                    deferredAsync$default2 = (Deferred) this.L$3;
                    Deferred deferred = (Deferred) this.L$2;
                    str2 = (String) this.L$1;
                    ResultKt.throwOnFailure(obj);
                    deferredAsync$default = deferred;
                    objAwait = obj;
                } else {
                    if (i != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    list = (List) this.L$4;
                    ResultKt.throwOnFailure(obj);
                    objAwait2 = obj;
                }
                List<VodItem> list2 = (List) objAwait2;
                arrayList = new ArrayList();
                linkedHashSet = new LinkedHashSet();
                for (VodItem vodItem : list) {
                    if (linkedHashSet.add(vodItem.getStreamId())) {
                        arrayList.add(vodItem);
                    }
                }
                for (VodItem vodItem2 : list2) {
                    if (linkedHashSet.add(vodItem2.getStreamId())) {
                        arrayList.add(vodItem2);
                    }
                }
                return arrayList;
            }
            ResultKt.throwOnFailure(obj);
            List<MHubEngine.MHubCatalog> catalogs = this.$manifest.getCatalogs();
            if ((catalogs instanceof Collection) && catalogs.isEmpty()) {
                str = "https://www.mhub.mx/tmdb";
            } else {
                Iterator<T> it = catalogs.iterator();
                while (true) {
                    if (it.hasNext()) {
                        MHubEngine.MHubCatalog mHubCatalog = (MHubEngine.MHubCatalog) it.next();
                        if (Intrinsics.areEqual(mHubCatalog.getType(), "video") || Intrinsics.areEqual(mHubCatalog.getType(), "series")) {
                            str = this.$addonBase;
                        }
                    } else {
                        str = "https://www.mhub.mx/tmdb";
                    }
                }
            }
            String str3 = str;
            Log.d(MainActivityMediaHubVodKt.TAG_MEDIAHUB_VOD, "mHub v2 katalog kaynağı: " + str3);
            deferredAsync$default = BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2$moviesJob$1(str3, this.$source, this.$baseTimestamp, null), 3, null);
            deferredAsync$default2 = BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new MainActivityMediaHubVodKt$fetchMHubV2CatalogItems$2$seriesJob$1(str3, this.$source, this.$baseTimestamp, null), 3, null);
            this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
            this.L$1 = SpillingKt.nullOutSpilledVariable(str3);
            this.L$2 = SpillingKt.nullOutSpilledVariable(deferredAsync$default);
            this.L$3 = deferredAsync$default2;
            this.label = 1;
            objAwait = deferredAsync$default.await(this);
            if (objAwait != coroutine_suspended) {
                str2 = str3;
            }
            return coroutine_suspended;
            List list3 = (List) objAwait;
            this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
            this.L$1 = SpillingKt.nullOutSpilledVariable(str2);
            this.L$2 = SpillingKt.nullOutSpilledVariable(deferredAsync$default);
            this.L$3 = SpillingKt.nullOutSpilledVariable(deferredAsync$default2);
            this.L$4 = list3;
            this.label = 2;
            objAwait2 = deferredAsync$default2.await(this);
            if (objAwait2 != coroutine_suspended) {
                list = list3;
                List<VodItem> list4 = (List) objAwait2;
                arrayList = new ArrayList();
                linkedHashSet = new LinkedHashSet();
                while (r1.hasNext()) {
                    if (linkedHashSet.add(vodItem.getStreamId())) {
                        arrayList.add(vodItem);
                    }
                }
                while (r1.hasNext()) {
                    if (linkedHashSet.add(vodItem2.getStreamId())) {
                        arrayList.add(vodItem2);
                    }
                }
                return arrayList;
            }
            return coroutine_suspended;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Object fetchMHubV2CatalogItems(VodSource vodSource, MHubEngine.MHubAddonManifest mHubAddonManifest, String str, long j, Continuation<? super List<VodItem>> continuation) {
        return CoroutineScopeKt.coroutineScope(new C06212(mHubAddonManifest, str, vodSource, j, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityMediaHubVod.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/VodItem;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMediaHubVodKt$fetchMHubV2CatalogForType$2", f = "MainActivityMediaHubVod.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06202 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<VodItem>>, Object> {
        final /* synthetic */ long $baseTimestamp;
        final /* synthetic */ String $catalogBaseUrl;
        final /* synthetic */ String $catalogId;
        final /* synthetic */ String $catalogType;
        final /* synthetic */ String $itemType;
        final /* synthetic */ int $maxPages;
        final /* synthetic */ int $offset;
        final /* synthetic */ String $searchQuery;
        final /* synthetic */ VodSource $source;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06202(String str, String str2, String str3, String str4, int i, String str5, VodSource vodSource, long j, int i2, Continuation<? super C06202> continuation) {
            super(2, continuation);
            this.$catalogBaseUrl = str;
            this.$catalogType = str2;
            this.$catalogId = str3;
            this.$searchQuery = str4;
            this.$maxPages = i;
            this.$itemType = str5;
            this.$source = vodSource;
            this.$baseTimestamp = j;
            this.$offset = i2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06202 c06202 = new C06202(this.$catalogBaseUrl, this.$catalogType, this.$catalogId, this.$searchQuery, this.$maxPages, this.$itemType, this.$source, this.$baseTimestamp, this.$offset, continuation);
            c06202.L$0 = obj;
            return c06202;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super List<VodItem>> continuation) {
            return ((C06202) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:102:0x025f  */
        /* JADX WARN: Code duplicated, block: B:105:0x0269  */
        /* JADX WARN: Code duplicated, block: B:108:0x0272 A[Catch: all -> 0x0298, TryCatch #13 {all -> 0x0298, blocks: (B:106:0x026c, B:108:0x0272, B:125:0x029c, B:127:0x02b2, B:129:0x02c5, B:131:0x02d4, B:133:0x02dd, B:135:0x02fa, B:136:0x02fd, B:138:0x0304, B:141:0x030f, B:143:0x032d, B:147:0x0337, B:149:0x0340, B:154:0x035b, B:157:0x0382, B:159:0x038c, B:161:0x0399, B:165:0x03bc, B:167:0x03c5, B:169:0x03ee, B:168:0x03da, B:160:0x0391, B:117:0x0286, B:119:0x028e), top: B:259:0x026c }] */
        /* JADX WARN: Code duplicated, block: B:110:0x027b  */
        /* JADX WARN: Code duplicated, block: B:111:0x027c  */
        /* JADX WARN: Code duplicated, block: B:113:0x027f  */
        /* JADX WARN: Code duplicated, block: B:114:0x0280  */
        /* JADX WARN: Code duplicated, block: B:117:0x0286 A[Catch: all -> 0x0298, TryCatch #13 {all -> 0x0298, blocks: (B:106:0x026c, B:108:0x0272, B:125:0x029c, B:127:0x02b2, B:129:0x02c5, B:131:0x02d4, B:133:0x02dd, B:135:0x02fa, B:136:0x02fd, B:138:0x0304, B:141:0x030f, B:143:0x032d, B:147:0x0337, B:149:0x0340, B:154:0x035b, B:157:0x0382, B:159:0x038c, B:161:0x0399, B:165:0x03bc, B:167:0x03c5, B:169:0x03ee, B:168:0x03da, B:160:0x0391, B:117:0x0286, B:119:0x028e), top: B:259:0x026c }] */
        /* JADX WARN: Code duplicated, block: B:124:0x029b  */
        /* JADX WARN: Code duplicated, block: B:127:0x02b2 A[Catch: all -> 0x0298, TryCatch #13 {all -> 0x0298, blocks: (B:106:0x026c, B:108:0x0272, B:125:0x029c, B:127:0x02b2, B:129:0x02c5, B:131:0x02d4, B:133:0x02dd, B:135:0x02fa, B:136:0x02fd, B:138:0x0304, B:141:0x030f, B:143:0x032d, B:147:0x0337, B:149:0x0340, B:154:0x035b, B:157:0x0382, B:159:0x038c, B:161:0x0399, B:165:0x03bc, B:167:0x03c5, B:169:0x03ee, B:168:0x03da, B:160:0x0391, B:117:0x0286, B:119:0x028e), top: B:259:0x026c }] */
        /* JADX WARN: Code duplicated, block: B:128:0x02c3  */
        /* JADX WARN: Code duplicated, block: B:131:0x02d4 A[Catch: all -> 0x0298, TryCatch #13 {all -> 0x0298, blocks: (B:106:0x026c, B:108:0x0272, B:125:0x029c, B:127:0x02b2, B:129:0x02c5, B:131:0x02d4, B:133:0x02dd, B:135:0x02fa, B:136:0x02fd, B:138:0x0304, B:141:0x030f, B:143:0x032d, B:147:0x0337, B:149:0x0340, B:154:0x035b, B:157:0x0382, B:159:0x038c, B:161:0x0399, B:165:0x03bc, B:167:0x03c5, B:169:0x03ee, B:168:0x03da, B:160:0x0391, B:117:0x0286, B:119:0x028e), top: B:259:0x026c }] */
        /* JADX WARN: Code duplicated, block: B:133:0x02dd A[Catch: all -> 0x0298, TryCatch #13 {all -> 0x0298, blocks: (B:106:0x026c, B:108:0x0272, B:125:0x029c, B:127:0x02b2, B:129:0x02c5, B:131:0x02d4, B:133:0x02dd, B:135:0x02fa, B:136:0x02fd, B:138:0x0304, B:141:0x030f, B:143:0x032d, B:147:0x0337, B:149:0x0340, B:154:0x035b, B:157:0x0382, B:159:0x038c, B:161:0x0399, B:165:0x03bc, B:167:0x03c5, B:169:0x03ee, B:168:0x03da, B:160:0x0391, B:117:0x0286, B:119:0x028e), top: B:259:0x026c }] */
        /* JADX WARN: Code duplicated, block: B:135:0x02fa A[Catch: all -> 0x0298, TryCatch #13 {all -> 0x0298, blocks: (B:106:0x026c, B:108:0x0272, B:125:0x029c, B:127:0x02b2, B:129:0x02c5, B:131:0x02d4, B:133:0x02dd, B:135:0x02fa, B:136:0x02fd, B:138:0x0304, B:141:0x030f, B:143:0x032d, B:147:0x0337, B:149:0x0340, B:154:0x035b, B:157:0x0382, B:159:0x038c, B:161:0x0399, B:165:0x03bc, B:167:0x03c5, B:169:0x03ee, B:168:0x03da, B:160:0x0391, B:117:0x0286, B:119:0x028e), top: B:259:0x026c }] */
        /* JADX WARN: Code duplicated, block: B:137:0x0302  */
        /* JADX WARN: Code duplicated, block: B:141:0x030f A[Catch: all -> 0x0298, TRY_ENTER, TryCatch #13 {all -> 0x0298, blocks: (B:106:0x026c, B:108:0x0272, B:125:0x029c, B:127:0x02b2, B:129:0x02c5, B:131:0x02d4, B:133:0x02dd, B:135:0x02fa, B:136:0x02fd, B:138:0x0304, B:141:0x030f, B:143:0x032d, B:147:0x0337, B:149:0x0340, B:154:0x035b, B:157:0x0382, B:159:0x038c, B:161:0x0399, B:165:0x03bc, B:167:0x03c5, B:169:0x03ee, B:168:0x03da, B:160:0x0391, B:117:0x0286, B:119:0x028e), top: B:259:0x026c }] */
        /* JADX WARN: Code duplicated, block: B:142:0x032c  */
        /* JADX WARN: Code duplicated, block: B:145:0x0335  */
        /* JADX WARN: Code duplicated, block: B:146:0x0336  */
        /* JADX WARN: Code duplicated, block: B:149:0x0340 A[Catch: all -> 0x0298, TryCatch #13 {all -> 0x0298, blocks: (B:106:0x026c, B:108:0x0272, B:125:0x029c, B:127:0x02b2, B:129:0x02c5, B:131:0x02d4, B:133:0x02dd, B:135:0x02fa, B:136:0x02fd, B:138:0x0304, B:141:0x030f, B:143:0x032d, B:147:0x0337, B:149:0x0340, B:154:0x035b, B:157:0x0382, B:159:0x038c, B:161:0x0399, B:165:0x03bc, B:167:0x03c5, B:169:0x03ee, B:168:0x03da, B:160:0x0391, B:117:0x0286, B:119:0x028e), top: B:259:0x026c }] */
        /* JADX WARN: Code duplicated, block: B:151:0x0357  */
        /* JADX WARN: Code duplicated, block: B:152:0x0358  */
        /* JADX WARN: Code duplicated, block: B:154:0x035b A[Catch: all -> 0x0298, TryCatch #13 {all -> 0x0298, blocks: (B:106:0x026c, B:108:0x0272, B:125:0x029c, B:127:0x02b2, B:129:0x02c5, B:131:0x02d4, B:133:0x02dd, B:135:0x02fa, B:136:0x02fd, B:138:0x0304, B:141:0x030f, B:143:0x032d, B:147:0x0337, B:149:0x0340, B:154:0x035b, B:157:0x0382, B:159:0x038c, B:161:0x0399, B:165:0x03bc, B:167:0x03c5, B:169:0x03ee, B:168:0x03da, B:160:0x0391, B:117:0x0286, B:119:0x028e), top: B:259:0x026c }] */
        /* JADX WARN: Code duplicated, block: B:155:0x037e  */
        /* JADX WARN: Code duplicated, block: B:159:0x038c A[Catch: all -> 0x0298, TryCatch #13 {all -> 0x0298, blocks: (B:106:0x026c, B:108:0x0272, B:125:0x029c, B:127:0x02b2, B:129:0x02c5, B:131:0x02d4, B:133:0x02dd, B:135:0x02fa, B:136:0x02fd, B:138:0x0304, B:141:0x030f, B:143:0x032d, B:147:0x0337, B:149:0x0340, B:154:0x035b, B:157:0x0382, B:159:0x038c, B:161:0x0399, B:165:0x03bc, B:167:0x03c5, B:169:0x03ee, B:168:0x03da, B:160:0x0391, B:117:0x0286, B:119:0x028e), top: B:259:0x026c }] */
        /* JADX WARN: Code duplicated, block: B:160:0x0391 A[Catch: all -> 0x0298, TryCatch #13 {all -> 0x0298, blocks: (B:106:0x026c, B:108:0x0272, B:125:0x029c, B:127:0x02b2, B:129:0x02c5, B:131:0x02d4, B:133:0x02dd, B:135:0x02fa, B:136:0x02fd, B:138:0x0304, B:141:0x030f, B:143:0x032d, B:147:0x0337, B:149:0x0340, B:154:0x035b, B:157:0x0382, B:159:0x038c, B:161:0x0399, B:165:0x03bc, B:167:0x03c5, B:169:0x03ee, B:168:0x03da, B:160:0x0391, B:117:0x0286, B:119:0x028e), top: B:259:0x026c }] */
        /* JADX WARN: Code duplicated, block: B:163:0x03b7  */
        /* JADX WARN: Code duplicated, block: B:164:0x03ba  */
        /* JADX WARN: Code duplicated, block: B:167:0x03c5 A[Catch: all -> 0x0298, TryCatch #13 {all -> 0x0298, blocks: (B:106:0x026c, B:108:0x0272, B:125:0x029c, B:127:0x02b2, B:129:0x02c5, B:131:0x02d4, B:133:0x02dd, B:135:0x02fa, B:136:0x02fd, B:138:0x0304, B:141:0x030f, B:143:0x032d, B:147:0x0337, B:149:0x0340, B:154:0x035b, B:157:0x0382, B:159:0x038c, B:161:0x0399, B:165:0x03bc, B:167:0x03c5, B:169:0x03ee, B:168:0x03da, B:160:0x0391, B:117:0x0286, B:119:0x028e), top: B:259:0x026c }] */
        /* JADX WARN: Code duplicated, block: B:168:0x03da A[Catch: all -> 0x0298, TryCatch #13 {all -> 0x0298, blocks: (B:106:0x026c, B:108:0x0272, B:125:0x029c, B:127:0x02b2, B:129:0x02c5, B:131:0x02d4, B:133:0x02dd, B:135:0x02fa, B:136:0x02fd, B:138:0x0304, B:141:0x030f, B:143:0x032d, B:147:0x0337, B:149:0x0340, B:154:0x035b, B:157:0x0382, B:159:0x038c, B:161:0x0399, B:165:0x03bc, B:167:0x03c5, B:169:0x03ee, B:168:0x03da, B:160:0x0391, B:117:0x0286, B:119:0x028e), top: B:259:0x026c }] */
        /* JADX WARN: Code duplicated, block: B:222:0x04d2  */
        /* JADX WARN: Code duplicated, block: B:223:0x04d4  */
        /* JADX WARN: Code duplicated, block: B:243:0x020e A[EXC_TOP_SPLITTER, PHI: r0 r39
          0x020e: PHI (r0v55 java.lang.String) = (r0v53 java.lang.String), (r0v68 java.lang.String) binds: [B:76:0x01e0, B:83:0x020a] A[DONT_GENERATE, DONT_INLINE]
          0x020e: PHI (r39v1 org.json.JSONArray) = (r39v0 org.json.JSONArray), (r39v3 org.json.JSONArray) binds: [B:76:0x01e0, B:83:0x020a] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:270:0x02fd A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:79:0x01e9 A[Catch: all -> 0x0432, TRY_ENTER, TryCatch #5 {all -> 0x0432, blocks: (B:85:0x020e, B:79:0x01e9), top: B:243:0x020e }] */
        /* JADX WARN: Code duplicated, block: B:81:0x0208  */
        /* JADX WARN: Code duplicated, block: B:82:0x0209  */
        /* JADX WARN: Code duplicated, block: B:84:0x020c  */
        /* JADX WARN: Code duplicated, block: B:87:0x0214  */
        /* JADX WARN: Code duplicated, block: B:91:0x0234  */
        /* JADX WARN: Code duplicated, block: B:94:0x023e A[Catch: all -> 0x0251, TRY_LEAVE, TryCatch #4 {all -> 0x0251, blocks: (B:92:0x0236, B:94:0x023e), top: B:241:0x0236 }] */
        /* JADX WARN: Code duplicated, block: B:99:0x0255  */
        /* JADX WARN: Instruction removed from duplicated block: B:167:0x03c5, please report this as an issue */
        /* JADX WARN: Instruction removed from duplicated block: B:168:0x03da, please report this as an issue */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r10v8 */
        /* JADX WARN: Type inference failed for: r34v0 */
        /* JADX WARN: Type inference failed for: r34v1 */
        /* JADX WARN: Type inference failed for: r34v10 */
        /* JADX WARN: Type inference failed for: r34v19 */
        /* JADX WARN: Type inference failed for: r34v2 */
        /* JADX WARN: Type inference failed for: r34v20 */
        /* JADX WARN: Type inference failed for: r34v21 */
        /* JADX WARN: Type inference failed for: r34v22 */
        /* JADX WARN: Type inference failed for: r34v3 */
        /* JADX WARN: Type inference failed for: r34v6 */
        /* JADX WARN: Type inference failed for: r34v7 */
        /* JADX WARN: Type inference failed for: r34v8 */
        /* JADX WARN: Type inference failed for: r34v9 */
        /* JADX WARN: Type inference failed for: r7v0 */
        /* JADX WARN: Type inference failed for: r7v1, types: [boolean, int] */
        /* JADX WARN: Type inference failed for: r7v10 */
        /* JADX WARN: Type inference failed for: r7v11 */
        /* JADX WARN: Type inference failed for: r7v12, types: [java.lang.String] */
        /* JADX WARN: Type inference failed for: r7v2 */
        /* JADX WARN: Type inference failed for: r7v42, types: [java.lang.String] */
        /* JADX WARN: Type inference failed for: r7v44 */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            String string;
            String str;
            String str2;
            ?? r34;
            int i;
            Object objM11376constructorimpl;
            ?? r35;
            Throwable th;
            Object second;
            boolean z;
            Throwable th2;
            Pair pair;
            JSONObject jSONObject;
            JSONArray jSONArrayOptJSONArray;
            boolean z2;
            boolean z3;
            int i2;
            String strOptString;
            JSONArray jSONArray;
            String string2;
            JSONObject jSONObjectOptJSONObject;
            String str3;
            String str4;
            String str5;
            VodSource vodSource;
            String strOptString2;
            String strOptString3;
            String str6;
            String str7;
            JSONArray jSONArrayOptJSONArray2;
            ArrayList arrayList;
            String str8;
            String strJoinToString$default;
            String str9;
            JSONObject jSONObjectOptJSONObject2;
            long j;
            String str10;
            Integer intOrNull;
            int iAbs;
            long j2;
            String str11;
            String str12;
            String str13;
            VodSource vodSource2;
            Double dBoxDouble;
            int length;
            int i3;
            String string3;
            JSONArray jSONArrayOptJSONArray3;
            String strOptString4;
            StringBuilder sb;
            String str14;
            StringBuilder sb2;
            String str15;
            C06202 c06202 = this;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (c06202.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            ArrayList arrayList2 = new ArrayList();
            LinkedHashSet linkedHashSet = new LinkedHashSet();
            String string4 = c06202.$catalogBaseUrl + "/catalog/" + c06202.$catalogType + "/" + c06202.$catalogId + ".json";
            String str16 = c06202.$searchQuery;
            int i4 = 2;
            String str17 = "?";
            ?? r7 = 0;
            Throwable th3 = null;
            if (str16 != null && !StringsKt.isBlank(str16)) {
                String strEncode = Uri.encode(StringsKt.trim((CharSequence) c06202.$searchQuery).toString());
                if (StringsKt.contains$default((CharSequence) string4, (CharSequence) "?", false, 2, (Object) null)) {
                    sb2 = new StringBuilder();
                    sb2.append(string4);
                    str15 = "&search=";
                } else {
                    sb2 = new StringBuilder();
                    sb2.append(string4);
                    str15 = "?search=";
                }
                sb2.append(str15);
                sb2.append(strEncode);
                string4 = sb2.toString();
            }
            String str18 = string4;
            Object objBoxInt = Boxing.boxInt(0);
            int i5 = 0;
            while (i5 < c06202.$maxPages) {
                int i6 = i5 + 1;
                if (Intrinsics.areEqual(objBoxInt, Boxing.boxInt(r7)) || Intrinsics.areEqual(objBoxInt, SessionDescription.SUPPORTED_SDP_VERSION)) {
                    string = str18;
                } else {
                    if (StringsKt.contains$default(str18, str17, (boolean) r7, i4, th3)) {
                        sb = new StringBuilder();
                        sb.append(str18);
                        str14 = "&cursor=";
                    } else {
                        sb = new StringBuilder();
                        sb.append(str18);
                        str14 = "?cursor=";
                    }
                    sb.append(str14);
                    sb.append(objBoxInt);
                    string = sb.toString();
                }
                String str19 = c06202.$itemType;
                VodSource vodSource3 = c06202.$source;
                long j3 = c06202.$baseTimestamp;
                int i7 = c06202.$offset;
                try {
                    Result.Companion companion = Result.INSTANCE;
                    try {
                        Response responseExecute = MainActivityMediaHubVodKt.getMediaHubHttpClient().newCall(new Request.Builder().url(string).addHeader("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36").addHeader("Accept", "application/json").build()).execute();
                        try {
                            Response response = responseExecute;
                            if (response.getIsSuccessful()) {
                                ResponseBody responseBodyBody = response.body();
                                ?? String = responseBodyBody != null ? responseBodyBody.string() : th3;
                                if (String == 0) {
                                    String = "";
                                }
                                if (StringsKt.isBlank((CharSequence) String) || (jSONArrayOptJSONArray = (jSONObject = new JSONObject((String) String)).optJSONArray(FirebaseAnalytics.Param.ITEMS)) == null) {
                                    pair = new Pair(CollectionsKt.emptyList(), th3);
                                } else {
                                    VodSource vodSource4 = vodSource3;
                                    int length2 = jSONArrayOptJSONArray.length();
                                    if (length2 == 0) {
                                        pair = new Pair(CollectionsKt.emptyList(), th3);
                                    } else {
                                        ArrayList arrayList3 = new ArrayList();
                                        Object obj2 = objBoxInt;
                                        int i8 = 0;
                                        while (i8 < length2) {
                                            try {
                                                JSONObject jSONObjectOptJSONObject3 = jSONArrayOptJSONArray.optJSONObject(i8);
                                                if (jSONObjectOptJSONObject3 == null) {
                                                    i2 = i8;
                                                    str = str18;
                                                    str2 = str17;
                                                    jSONArray = jSONArrayOptJSONArray;
                                                } else {
                                                    i2 = i8;
                                                    JSONObject jSONObjectOptJSONObject4 = jSONObjectOptJSONObject3.optJSONObject("ids");
                                                    str = str18;
                                                    str2 = str17;
                                                    if (jSONObjectOptJSONObject4 != null) {
                                                        try {
                                                            strOptString = jSONObjectOptJSONObject4.optString("tmdb");
                                                            if (strOptString == null) {
                                                                String strOptString5 = jSONObjectOptJSONObject3.optString("id");
                                                                Intrinsics.checkNotNullExpressionValue(strOptString5, "optString(...)");
                                                                jSONArray = jSONArrayOptJSONArray;
                                                                strOptString = StringsKt.removePrefix(strOptString5, (CharSequence) "tmdb:");
                                                                if (StringsKt.isBlank(strOptString)) {
                                                                    strOptString = null;
                                                                }
                                                                if (strOptString == null) {
                                                                    try {
                                                                        if (linkedHashSet.add(strOptString)) {
                                                                            linkedHashSet = linkedHashSet;
                                                                            try {
                                                                                String strOptString6 = jSONObjectOptJSONObject3.optString("name", "İsimsiz");
                                                                                Intrinsics.checkNotNullExpressionValue(strOptString6, "optString(...)");
                                                                                string2 = StringsKt.trim((CharSequence) strOptString6).toString();
                                                                                jSONObjectOptJSONObject = jSONObjectOptJSONObject3.optJSONObject("images");
                                                                                if (jSONObjectOptJSONObject != null) {
                                                                                    str3 = string2;
                                                                                    try {
                                                                                        strOptString4 = jSONObjectOptJSONObject.optString("poster");
                                                                                        if (strOptString4 == null && !StringsKt.isBlank(strOptString4)) {
                                                                                            str5 = strOptString4;
                                                                                            str4 = str3;
                                                                                        }
                                                                                        if (jSONObjectOptJSONObject != null) {
                                                                                            vodSource = vodSource4;
                                                                                            jSONArrayOptJSONArray3 = jSONObjectOptJSONObject.optJSONArray("backdrops");
                                                                                            if (jSONArrayOptJSONArray3 != null) {
                                                                                                i = i6;
                                                                                                try {
                                                                                                    strOptString2 = jSONArrayOptJSONArray3.optString(0);
                                                                                                    if (strOptString2 == null) {
                                                                                                        if (!StringsKt.isBlank(strOptString2)) {
                                                                                                            strOptString2 = null;
                                                                                                        }
                                                                                                        if (strOptString2 == null) {
                                                                                                        }
                                                                                                    }
                                                                                                    String strOptString7 = jSONObjectOptJSONObject3.optString("description");
                                                                                                    strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                                                                                    str6 = strOptString2;
                                                                                                    if (strOptString3.length() >= 4) {
                                                                                                        Intrinsics.checkNotNull(strOptString3);
                                                                                                        String strSubstring = strOptString3.substring(0, 4);
                                                                                                        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                                                                                                        str7 = strSubstring;
                                                                                                    } else {
                                                                                                        str7 = null;
                                                                                                    }
                                                                                                    jSONArrayOptJSONArray2 = jSONObjectOptJSONObject3.optJSONArray("genres");
                                                                                                    arrayList = new ArrayList();
                                                                                                    if (jSONArrayOptJSONArray2 != null) {
                                                                                                        length = jSONArrayOptJSONArray2.length();
                                                                                                        i3 = 0;
                                                                                                        while (i3 < length) {
                                                                                                            int i9 = length;
                                                                                                            String strOptString8 = jSONArrayOptJSONArray2.optString(i3);
                                                                                                            Intrinsics.checkNotNullExpressionValue(strOptString8, "optString(...)");
                                                                                                            string3 = StringsKt.trim((CharSequence) strOptString8).toString();
                                                                                                            if (string3.length() > 0) {
                                                                                                                arrayList.add(string3);
                                                                                                            }
                                                                                                            i3++;
                                                                                                            length = i9;
                                                                                                        }
                                                                                                    }
                                                                                                    str8 = "Genel";
                                                                                                    if (arrayList.isEmpty()) {
                                                                                                        strJoinToString$default = "Genel";
                                                                                                    } else {
                                                                                                        strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                                                                                    }
                                                                                                    str9 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                                                                                    if (str9 == null) {
                                                                                                        str8 = str9;
                                                                                                    }
                                                                                                    jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                                                                                    if (jSONObjectOptJSONObject2 != null) {
                                                                                                        j = j3;
                                                                                                        dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                                                                        if (dBoxDouble.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                                                                            dBoxDouble = null;
                                                                                                        }
                                                                                                        if (dBoxDouble != null) {
                                                                                                            double dDoubleValue = dBoxDouble.doubleValue();
                                                                                                            StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                                                                                                            String str20 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue)}, 1));
                                                                                                            Intrinsics.checkNotNullExpressionValue(str20, "format(...)");
                                                                                                            str10 = str20;
                                                                                                        }
                                                                                                        String strBuildMediaHubVodStreamId = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                                                        intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                                                        if (intOrNull != null) {
                                                                                                            iAbs = intOrNull.intValue();
                                                                                                        } else {
                                                                                                            iAbs = Math.abs(strOptString.hashCode());
                                                                                                        }
                                                                                                        int id = vodSource.getId();
                                                                                                        j2 = j;
                                                                                                        String str21 = strJoinToString$default;
                                                                                                        long size = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                                                        if (str6 == null) {
                                                                                                            str11 = str5;
                                                                                                        } else {
                                                                                                            str11 = str6;
                                                                                                        }
                                                                                                        if (Intrinsics.areEqual(str19, "series")) {
                                                                                                            str12 = "tmdb_tv_" + strOptString;
                                                                                                        } else {
                                                                                                            str12 = "tmdb_movie_" + strOptString;
                                                                                                        }
                                                                                                        VodSource vodSource5 = vodSource;
                                                                                                        str13 = str19;
                                                                                                        vodSource2 = vodSource5;
                                                                                                        arrayList3.add(new VodItem(0, id, strBuildMediaHubVodStreamId, iAbs, str4, str5, str13, str21, strOptString7, null, "m3u8", size, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                                                    } else {
                                                                                                        j = j3;
                                                                                                    }
                                                                                                    str10 = null;
                                                                                                    String strBuildMediaHubVodStreamId2 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                                                    intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                                                    if (intOrNull != null) {
                                                                                                        iAbs = intOrNull.intValue();
                                                                                                    } else {
                                                                                                        iAbs = Math.abs(strOptString.hashCode());
                                                                                                    }
                                                                                                    int id2 = vodSource.getId();
                                                                                                    j2 = j;
                                                                                                    String str22 = strJoinToString$default;
                                                                                                    long size2 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                                                    if (str6 == null) {
                                                                                                        str11 = str5;
                                                                                                    } else {
                                                                                                        str11 = str6;
                                                                                                    }
                                                                                                    if (Intrinsics.areEqual(str19, "series")) {
                                                                                                        str12 = "tmdb_tv_" + strOptString;
                                                                                                    } else {
                                                                                                        str12 = "tmdb_movie_" + strOptString;
                                                                                                    }
                                                                                                    VodSource vodSource6 = vodSource;
                                                                                                    str13 = str19;
                                                                                                    vodSource2 = vodSource6;
                                                                                                    arrayList3.add(new VodItem(0, id2, strBuildMediaHubVodStreamId2, iAbs, str4, str5, str13, str22, strOptString7, null, "m3u8", size2, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                                                } catch (Throwable th4) {
                                                                                                    th = th4;
                                                                                                    th2 = th;
                                                                                                    r34 = 0;
                                                                                                    throw th2;
                                                                                                }
                                                                                            }
                                                                                            if (jSONObjectOptJSONObject != null || (strOptString2 = jSONObjectOptJSONObject.optString("backdrop")) == null || StringsKt.isBlank(strOptString2)) {
                                                                                                strOptString2 = null;
                                                                                            }
                                                                                            String strOptString9 = jSONObjectOptJSONObject3.optString("description");
                                                                                            strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                                                                            str6 = strOptString2;
                                                                                            if (strOptString3.length() >= 4) {
                                                                                                Intrinsics.checkNotNull(strOptString3);
                                                                                                String strSubstring2 = strOptString3.substring(0, 4);
                                                                                                Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
                                                                                                str7 = strSubstring2;
                                                                                            } else {
                                                                                                str7 = null;
                                                                                            }
                                                                                            jSONArrayOptJSONArray2 = jSONObjectOptJSONObject3.optJSONArray("genres");
                                                                                            arrayList = new ArrayList();
                                                                                            if (jSONArrayOptJSONArray2 != null) {
                                                                                                length = jSONArrayOptJSONArray2.length();
                                                                                                i3 = 0;
                                                                                                while (i3 < length) {
                                                                                                    int i10 = length;
                                                                                                    String strOptString10 = jSONArrayOptJSONArray2.optString(i3);
                                                                                                    Intrinsics.checkNotNullExpressionValue(strOptString10, "optString(...)");
                                                                                                    string3 = StringsKt.trim((CharSequence) strOptString10).toString();
                                                                                                    if (string3.length() > 0) {
                                                                                                        arrayList.add(string3);
                                                                                                    }
                                                                                                    i3++;
                                                                                                    length = i10;
                                                                                                }
                                                                                            }
                                                                                            str8 = "Genel";
                                                                                            if (arrayList.isEmpty()) {
                                                                                                strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                                                                            } else {
                                                                                                strJoinToString$default = "Genel";
                                                                                            }
                                                                                            str9 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                                                                            if (str9 == null) {
                                                                                                str8 = str9;
                                                                                            }
                                                                                            jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                                                                            if (jSONObjectOptJSONObject2 != null) {
                                                                                                j = j3;
                                                                                                dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                                                                if (dBoxDouble.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                                                                    dBoxDouble = null;
                                                                                                }
                                                                                                if (dBoxDouble != null) {
                                                                                                    double dDoubleValue2 = dBoxDouble.doubleValue();
                                                                                                    StringCompanionObject stringCompanionObject2 = StringCompanionObject.INSTANCE;
                                                                                                    String str23 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue2)}, 1));
                                                                                                    Intrinsics.checkNotNullExpressionValue(str23, "format(...)");
                                                                                                    str10 = str23;
                                                                                                }
                                                                                                String strBuildMediaHubVodStreamId3 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                                                intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                                                if (intOrNull != null) {
                                                                                                    iAbs = intOrNull.intValue();
                                                                                                } else {
                                                                                                    iAbs = Math.abs(strOptString.hashCode());
                                                                                                }
                                                                                                int id3 = vodSource.getId();
                                                                                                j2 = j;
                                                                                                String str24 = strJoinToString$default;
                                                                                                long size3 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                                                if (str6 == null) {
                                                                                                    str11 = str5;
                                                                                                } else {
                                                                                                    str11 = str6;
                                                                                                }
                                                                                                if (Intrinsics.areEqual(str19, "series")) {
                                                                                                    str12 = "tmdb_tv_" + strOptString;
                                                                                                } else {
                                                                                                    str12 = "tmdb_movie_" + strOptString;
                                                                                                }
                                                                                                VodSource vodSource7 = vodSource;
                                                                                                str13 = str19;
                                                                                                vodSource2 = vodSource7;
                                                                                                arrayList3.add(new VodItem(0, id3, strBuildMediaHubVodStreamId3, iAbs, str4, str5, str13, str24, strOptString9, null, "m3u8", size3, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                                            } else {
                                                                                                j = j3;
                                                                                            }
                                                                                            str10 = null;
                                                                                            String strBuildMediaHubVodStreamId4 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                                            intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                                            if (intOrNull != null) {
                                                                                                iAbs = intOrNull.intValue();
                                                                                            } else {
                                                                                                iAbs = Math.abs(strOptString.hashCode());
                                                                                            }
                                                                                            int id4 = vodSource.getId();
                                                                                            j2 = j;
                                                                                            String str25 = strJoinToString$default;
                                                                                            long size4 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                                            if (str6 == null) {
                                                                                                str11 = str5;
                                                                                            } else {
                                                                                                str11 = str6;
                                                                                            }
                                                                                            if (Intrinsics.areEqual(str19, "series")) {
                                                                                                str12 = "tmdb_tv_" + strOptString;
                                                                                            } else {
                                                                                                str12 = "tmdb_movie_" + strOptString;
                                                                                            }
                                                                                            VodSource vodSource8 = vodSource;
                                                                                            str13 = str19;
                                                                                            vodSource2 = vodSource8;
                                                                                            arrayList3.add(new VodItem(0, id4, strBuildMediaHubVodStreamId4, iAbs, str4, str5, str13, str25, strOptString9, null, "m3u8", size4, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                                        } else {
                                                                                            vodSource = vodSource4;
                                                                                        }
                                                                                        i = i6;
                                                                                        if (jSONObjectOptJSONObject != null) {
                                                                                            strOptString2 = null;
                                                                                        } else {
                                                                                            strOptString2 = null;
                                                                                        }
                                                                                        String strOptString11 = jSONObjectOptJSONObject3.optString("description");
                                                                                        strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                                                                        str6 = strOptString2;
                                                                                        if (strOptString3.length() >= 4) {
                                                                                            Intrinsics.checkNotNull(strOptString3);
                                                                                            String strSubstring3 = strOptString3.substring(0, 4);
                                                                                            Intrinsics.checkNotNullExpressionValue(strSubstring3, "substring(...)");
                                                                                            str7 = strSubstring3;
                                                                                        } else {
                                                                                            str7 = null;
                                                                                        }
                                                                                        jSONArrayOptJSONArray2 = jSONObjectOptJSONObject3.optJSONArray("genres");
                                                                                        arrayList = new ArrayList();
                                                                                        if (jSONArrayOptJSONArray2 != null) {
                                                                                            length = jSONArrayOptJSONArray2.length();
                                                                                            i3 = 0;
                                                                                            while (i3 < length) {
                                                                                                int i11 = length;
                                                                                                String strOptString12 = jSONArrayOptJSONArray2.optString(i3);
                                                                                                Intrinsics.checkNotNullExpressionValue(strOptString12, "optString(...)");
                                                                                                string3 = StringsKt.trim((CharSequence) strOptString12).toString();
                                                                                                if (string3.length() > 0) {
                                                                                                    arrayList.add(string3);
                                                                                                }
                                                                                                i3++;
                                                                                                length = i11;
                                                                                            }
                                                                                        }
                                                                                        str8 = "Genel";
                                                                                        if (arrayList.isEmpty()) {
                                                                                            strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                                                                        } else {
                                                                                            strJoinToString$default = "Genel";
                                                                                        }
                                                                                        str9 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                                                                        if (str9 == null) {
                                                                                            str8 = str9;
                                                                                        }
                                                                                        jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                                                                        if (jSONObjectOptJSONObject2 != null) {
                                                                                            j = j3;
                                                                                            dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                                                            if (dBoxDouble.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                                                                dBoxDouble = null;
                                                                                            }
                                                                                            if (dBoxDouble != null) {
                                                                                                double dDoubleValue3 = dBoxDouble.doubleValue();
                                                                                                StringCompanionObject stringCompanionObject3 = StringCompanionObject.INSTANCE;
                                                                                                String str26 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue3)}, 1));
                                                                                                Intrinsics.checkNotNullExpressionValue(str26, "format(...)");
                                                                                                str10 = str26;
                                                                                            }
                                                                                            String strBuildMediaHubVodStreamId5 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                                            intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                                            if (intOrNull != null) {
                                                                                                iAbs = intOrNull.intValue();
                                                                                            } else {
                                                                                                iAbs = Math.abs(strOptString.hashCode());
                                                                                            }
                                                                                            int id5 = vodSource.getId();
                                                                                            j2 = j;
                                                                                            String str27 = strJoinToString$default;
                                                                                            long size5 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                                            if (str6 == null) {
                                                                                                str11 = str5;
                                                                                            } else {
                                                                                                str11 = str6;
                                                                                            }
                                                                                            if (Intrinsics.areEqual(str19, "series")) {
                                                                                                str12 = "tmdb_tv_" + strOptString;
                                                                                            } else {
                                                                                                str12 = "tmdb_movie_" + strOptString;
                                                                                            }
                                                                                            VodSource vodSource9 = vodSource;
                                                                                            str13 = str19;
                                                                                            vodSource2 = vodSource9;
                                                                                            arrayList3.add(new VodItem(0, id5, strBuildMediaHubVodStreamId5, iAbs, str4, str5, str13, str27, strOptString11, null, "m3u8", size5, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                                        } else {
                                                                                            j = j3;
                                                                                        }
                                                                                        str10 = null;
                                                                                        String strBuildMediaHubVodStreamId6 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                                        intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                                        if (intOrNull != null) {
                                                                                            iAbs = intOrNull.intValue();
                                                                                        } else {
                                                                                            iAbs = Math.abs(strOptString.hashCode());
                                                                                        }
                                                                                        int id6 = vodSource.getId();
                                                                                        j2 = j;
                                                                                        String str28 = strJoinToString$default;
                                                                                        long size6 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                                        if (str6 == null) {
                                                                                            str11 = str5;
                                                                                        } else {
                                                                                            str11 = str6;
                                                                                        }
                                                                                        if (Intrinsics.areEqual(str19, "series")) {
                                                                                            str12 = "tmdb_tv_" + strOptString;
                                                                                        } else {
                                                                                            str12 = "tmdb_movie_" + strOptString;
                                                                                        }
                                                                                        VodSource vodSource10 = vodSource;
                                                                                        str13 = str19;
                                                                                        vodSource2 = vodSource10;
                                                                                        arrayList3.add(new VodItem(0, id6, strBuildMediaHubVodStreamId6, iAbs, str4, str5, str13, str28, strOptString11, null, "m3u8", size6, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                                    } catch (Throwable th5) {
                                                                                        th2 = th5;
                                                                                        i = i6;
                                                                                        r34 = 0;
                                                                                        throw th2;
                                                                                    }
                                                                                } else {
                                                                                    str3 = string2;
                                                                                }
                                                                                str4 = str3;
                                                                                str5 = null;
                                                                                if (jSONObjectOptJSONObject != null) {
                                                                                    vodSource = vodSource4;
                                                                                    jSONArrayOptJSONArray3 = jSONObjectOptJSONObject.optJSONArray("backdrops");
                                                                                    if (jSONArrayOptJSONArray3 != null) {
                                                                                        i = i6;
                                                                                        strOptString2 = jSONArrayOptJSONArray3.optString(0);
                                                                                        if (strOptString2 == null) {
                                                                                            if (!StringsKt.isBlank(strOptString2)) {
                                                                                                strOptString2 = null;
                                                                                            }
                                                                                            if (strOptString2 == null) {
                                                                                            }
                                                                                        }
                                                                                        String strOptString13 = jSONObjectOptJSONObject3.optString("description");
                                                                                        strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                                                                        str6 = strOptString2;
                                                                                        if (strOptString3.length() >= 4) {
                                                                                            Intrinsics.checkNotNull(strOptString3);
                                                                                            String strSubstring4 = strOptString3.substring(0, 4);
                                                                                            Intrinsics.checkNotNullExpressionValue(strSubstring4, "substring(...)");
                                                                                            str7 = strSubstring4;
                                                                                        } else {
                                                                                            str7 = null;
                                                                                        }
                                                                                        jSONArrayOptJSONArray2 = jSONObjectOptJSONObject3.optJSONArray("genres");
                                                                                        arrayList = new ArrayList();
                                                                                        if (jSONArrayOptJSONArray2 != null) {
                                                                                            length = jSONArrayOptJSONArray2.length();
                                                                                            i3 = 0;
                                                                                            while (i3 < length) {
                                                                                                int i12 = length;
                                                                                                String strOptString14 = jSONArrayOptJSONArray2.optString(i3);
                                                                                                Intrinsics.checkNotNullExpressionValue(strOptString14, "optString(...)");
                                                                                                string3 = StringsKt.trim((CharSequence) strOptString14).toString();
                                                                                                if (string3.length() > 0) {
                                                                                                    arrayList.add(string3);
                                                                                                }
                                                                                                i3++;
                                                                                                length = i12;
                                                                                            }
                                                                                        }
                                                                                        str8 = "Genel";
                                                                                        if (arrayList.isEmpty()) {
                                                                                            strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                                                                        } else {
                                                                                            strJoinToString$default = "Genel";
                                                                                        }
                                                                                        str9 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                                                                        if (str9 == null) {
                                                                                            str8 = str9;
                                                                                        }
                                                                                        jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                                                                        if (jSONObjectOptJSONObject2 != null) {
                                                                                            j = j3;
                                                                                            dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                                                            if (dBoxDouble.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                                                                dBoxDouble = null;
                                                                                            }
                                                                                            if (dBoxDouble != null) {
                                                                                                double dDoubleValue4 = dBoxDouble.doubleValue();
                                                                                                StringCompanionObject stringCompanionObject4 = StringCompanionObject.INSTANCE;
                                                                                                String str29 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue4)}, 1));
                                                                                                Intrinsics.checkNotNullExpressionValue(str29, "format(...)");
                                                                                                str10 = str29;
                                                                                            }
                                                                                            String strBuildMediaHubVodStreamId7 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                                            intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                                            if (intOrNull != null) {
                                                                                                iAbs = intOrNull.intValue();
                                                                                            } else {
                                                                                                iAbs = Math.abs(strOptString.hashCode());
                                                                                            }
                                                                                            int id7 = vodSource.getId();
                                                                                            j2 = j;
                                                                                            String str210 = strJoinToString$default;
                                                                                            long size7 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                                            if (str6 == null) {
                                                                                                str11 = str5;
                                                                                            } else {
                                                                                                str11 = str6;
                                                                                            }
                                                                                            if (Intrinsics.areEqual(str19, "series")) {
                                                                                                str12 = "tmdb_tv_" + strOptString;
                                                                                            } else {
                                                                                                str12 = "tmdb_movie_" + strOptString;
                                                                                            }
                                                                                            VodSource vodSource11 = vodSource;
                                                                                            str13 = str19;
                                                                                            vodSource2 = vodSource11;
                                                                                            arrayList3.add(new VodItem(0, id7, strBuildMediaHubVodStreamId7, iAbs, str4, str5, str13, str210, strOptString13, null, "m3u8", size7, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                                        } else {
                                                                                            j = j3;
                                                                                        }
                                                                                        str10 = null;
                                                                                        String strBuildMediaHubVodStreamId8 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                                        intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                                        if (intOrNull != null) {
                                                                                            iAbs = intOrNull.intValue();
                                                                                        } else {
                                                                                            iAbs = Math.abs(strOptString.hashCode());
                                                                                        }
                                                                                        int id8 = vodSource.getId();
                                                                                        j2 = j;
                                                                                        String str211 = strJoinToString$default;
                                                                                        long size8 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                                        if (str6 == null) {
                                                                                            str11 = str5;
                                                                                        } else {
                                                                                            str11 = str6;
                                                                                        }
                                                                                        if (Intrinsics.areEqual(str19, "series")) {
                                                                                            str12 = "tmdb_tv_" + strOptString;
                                                                                        } else {
                                                                                            str12 = "tmdb_movie_" + strOptString;
                                                                                        }
                                                                                        VodSource vodSource12 = vodSource;
                                                                                        str13 = str19;
                                                                                        vodSource2 = vodSource12;
                                                                                        arrayList3.add(new VodItem(0, id8, strBuildMediaHubVodStreamId8, iAbs, str4, str5, str13, str211, strOptString13, null, "m3u8", size8, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                                    }
                                                                                    if (jSONObjectOptJSONObject != null) {
                                                                                        strOptString2 = null;
                                                                                    } else {
                                                                                        strOptString2 = null;
                                                                                    }
                                                                                    String strOptString15 = jSONObjectOptJSONObject3.optString("description");
                                                                                    strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                                                                    str6 = strOptString2;
                                                                                    if (strOptString3.length() >= 4) {
                                                                                        Intrinsics.checkNotNull(strOptString3);
                                                                                        String strSubstring5 = strOptString3.substring(0, 4);
                                                                                        Intrinsics.checkNotNullExpressionValue(strSubstring5, "substring(...)");
                                                                                        str7 = strSubstring5;
                                                                                    } else {
                                                                                        str7 = null;
                                                                                    }
                                                                                    jSONArrayOptJSONArray2 = jSONObjectOptJSONObject3.optJSONArray("genres");
                                                                                    arrayList = new ArrayList();
                                                                                    if (jSONArrayOptJSONArray2 != null) {
                                                                                        length = jSONArrayOptJSONArray2.length();
                                                                                        i3 = 0;
                                                                                        while (i3 < length) {
                                                                                            int i13 = length;
                                                                                            String strOptString16 = jSONArrayOptJSONArray2.optString(i3);
                                                                                            Intrinsics.checkNotNullExpressionValue(strOptString16, "optString(...)");
                                                                                            string3 = StringsKt.trim((CharSequence) strOptString16).toString();
                                                                                            if (string3.length() > 0) {
                                                                                                arrayList.add(string3);
                                                                                            }
                                                                                            i3++;
                                                                                            length = i13;
                                                                                        }
                                                                                    }
                                                                                    str8 = "Genel";
                                                                                    if (arrayList.isEmpty()) {
                                                                                        strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                                                                    } else {
                                                                                        strJoinToString$default = "Genel";
                                                                                    }
                                                                                    str9 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                                                                    if (str9 == null) {
                                                                                        str8 = str9;
                                                                                    }
                                                                                    jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                                                                    if (jSONObjectOptJSONObject2 != null) {
                                                                                        j = j3;
                                                                                        dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                                                        if (dBoxDouble.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                                                            dBoxDouble = null;
                                                                                        }
                                                                                        if (dBoxDouble != null) {
                                                                                            double dDoubleValue5 = dBoxDouble.doubleValue();
                                                                                            StringCompanionObject stringCompanionObject5 = StringCompanionObject.INSTANCE;
                                                                                            String str212 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue5)}, 1));
                                                                                            Intrinsics.checkNotNullExpressionValue(str212, "format(...)");
                                                                                            str10 = str212;
                                                                                        }
                                                                                        String strBuildMediaHubVodStreamId9 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                                        intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                                        if (intOrNull != null) {
                                                                                            iAbs = intOrNull.intValue();
                                                                                        } else {
                                                                                            iAbs = Math.abs(strOptString.hashCode());
                                                                                        }
                                                                                        int id9 = vodSource.getId();
                                                                                        j2 = j;
                                                                                        String str213 = strJoinToString$default;
                                                                                        long size9 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                                        if (str6 == null) {
                                                                                            str11 = str5;
                                                                                        } else {
                                                                                            str11 = str6;
                                                                                        }
                                                                                        if (Intrinsics.areEqual(str19, "series")) {
                                                                                            str12 = "tmdb_tv_" + strOptString;
                                                                                        } else {
                                                                                            str12 = "tmdb_movie_" + strOptString;
                                                                                        }
                                                                                        VodSource vodSource13 = vodSource;
                                                                                        str13 = str19;
                                                                                        vodSource2 = vodSource13;
                                                                                        arrayList3.add(new VodItem(0, id9, strBuildMediaHubVodStreamId9, iAbs, str4, str5, str13, str213, strOptString15, null, "m3u8", size9, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                                    } else {
                                                                                        j = j3;
                                                                                    }
                                                                                    str10 = null;
                                                                                    String strBuildMediaHubVodStreamId10 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                                    intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                                    if (intOrNull != null) {
                                                                                        iAbs = intOrNull.intValue();
                                                                                    } else {
                                                                                        iAbs = Math.abs(strOptString.hashCode());
                                                                                    }
                                                                                    int id10 = vodSource.getId();
                                                                                    j2 = j;
                                                                                    String str214 = strJoinToString$default;
                                                                                    long size10 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                                    if (str6 == null) {
                                                                                        str11 = str5;
                                                                                    } else {
                                                                                        str11 = str6;
                                                                                    }
                                                                                    if (Intrinsics.areEqual(str19, "series")) {
                                                                                        str12 = "tmdb_tv_" + strOptString;
                                                                                    } else {
                                                                                        str12 = "tmdb_movie_" + strOptString;
                                                                                    }
                                                                                    VodSource vodSource14 = vodSource;
                                                                                    str13 = str19;
                                                                                    vodSource2 = vodSource14;
                                                                                    arrayList3.add(new VodItem(0, id10, strBuildMediaHubVodStreamId10, iAbs, str4, str5, str13, str214, strOptString15, null, "m3u8", size10, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                                } else {
                                                                                    vodSource = vodSource4;
                                                                                }
                                                                                i = i6;
                                                                                if (jSONObjectOptJSONObject != null) {
                                                                                    strOptString2 = null;
                                                                                } else {
                                                                                    strOptString2 = null;
                                                                                }
                                                                                String strOptString17 = jSONObjectOptJSONObject3.optString("description");
                                                                                strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                                                                str6 = strOptString2;
                                                                                if (strOptString3.length() >= 4) {
                                                                                    Intrinsics.checkNotNull(strOptString3);
                                                                                    String strSubstring6 = strOptString3.substring(0, 4);
                                                                                    Intrinsics.checkNotNullExpressionValue(strSubstring6, "substring(...)");
                                                                                    str7 = strSubstring6;
                                                                                } else {
                                                                                    str7 = null;
                                                                                }
                                                                                jSONArrayOptJSONArray2 = jSONObjectOptJSONObject3.optJSONArray("genres");
                                                                                arrayList = new ArrayList();
                                                                                if (jSONArrayOptJSONArray2 != null) {
                                                                                    length = jSONArrayOptJSONArray2.length();
                                                                                    i3 = 0;
                                                                                    while (i3 < length) {
                                                                                        int i14 = length;
                                                                                        String strOptString18 = jSONArrayOptJSONArray2.optString(i3);
                                                                                        Intrinsics.checkNotNullExpressionValue(strOptString18, "optString(...)");
                                                                                        string3 = StringsKt.trim((CharSequence) strOptString18).toString();
                                                                                        if (string3.length() > 0) {
                                                                                            arrayList.add(string3);
                                                                                        }
                                                                                        i3++;
                                                                                        length = i14;
                                                                                    }
                                                                                }
                                                                                str8 = "Genel";
                                                                                if (arrayList.isEmpty()) {
                                                                                    strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                                                                } else {
                                                                                    strJoinToString$default = "Genel";
                                                                                }
                                                                                str9 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                                                                if (str9 == null) {
                                                                                    str8 = str9;
                                                                                }
                                                                                jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                                                                if (jSONObjectOptJSONObject2 != null) {
                                                                                    j = j3;
                                                                                    dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                                                    if (dBoxDouble.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                                                        dBoxDouble = null;
                                                                                    }
                                                                                    if (dBoxDouble != null) {
                                                                                        double dDoubleValue6 = dBoxDouble.doubleValue();
                                                                                        StringCompanionObject stringCompanionObject6 = StringCompanionObject.INSTANCE;
                                                                                        String str215 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue6)}, 1));
                                                                                        Intrinsics.checkNotNullExpressionValue(str215, "format(...)");
                                                                                        str10 = str215;
                                                                                    }
                                                                                    String strBuildMediaHubVodStreamId11 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                                    intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                                    if (intOrNull != null) {
                                                                                        iAbs = intOrNull.intValue();
                                                                                    } else {
                                                                                        iAbs = Math.abs(strOptString.hashCode());
                                                                                    }
                                                                                    int id11 = vodSource.getId();
                                                                                    j2 = j;
                                                                                    String str216 = strJoinToString$default;
                                                                                    long size11 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                                    if (str6 == null) {
                                                                                        str11 = str5;
                                                                                    } else {
                                                                                        str11 = str6;
                                                                                    }
                                                                                    if (Intrinsics.areEqual(str19, "series")) {
                                                                                        str12 = "tmdb_tv_" + strOptString;
                                                                                    } else {
                                                                                        str12 = "tmdb_movie_" + strOptString;
                                                                                    }
                                                                                    VodSource vodSource15 = vodSource;
                                                                                    str13 = str19;
                                                                                    vodSource2 = vodSource15;
                                                                                    arrayList3.add(new VodItem(0, id11, strBuildMediaHubVodStreamId11, iAbs, str4, str5, str13, str216, strOptString17, null, "m3u8", size11, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                                } else {
                                                                                    j = j3;
                                                                                }
                                                                                str10 = null;
                                                                                String strBuildMediaHubVodStreamId12 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                                intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                                if (intOrNull != null) {
                                                                                    iAbs = intOrNull.intValue();
                                                                                } else {
                                                                                    iAbs = Math.abs(strOptString.hashCode());
                                                                                }
                                                                                int id12 = vodSource.getId();
                                                                                j2 = j;
                                                                                String str217 = strJoinToString$default;
                                                                                long size12 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                                if (str6 == null) {
                                                                                    str11 = str5;
                                                                                } else {
                                                                                    str11 = str6;
                                                                                }
                                                                                if (Intrinsics.areEqual(str19, "series")) {
                                                                                    str12 = "tmdb_tv_" + strOptString;
                                                                                } else {
                                                                                    str12 = "tmdb_movie_" + strOptString;
                                                                                }
                                                                                VodSource vodSource16 = vodSource;
                                                                                str13 = str19;
                                                                                vodSource2 = vodSource16;
                                                                                arrayList3.add(new VodItem(0, id12, strBuildMediaHubVodStreamId12, iAbs, str4, str5, str13, str217, strOptString17, null, "m3u8", size12, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                            } catch (Throwable th6) {
                                                                                th = th6;
                                                                                i = i6;
                                                                                th2 = th;
                                                                                r34 = 0;
                                                                                throw th2;
                                                                            }
                                                                        }
                                                                        i7 = i7;
                                                                        length2 = length2;
                                                                        vodSource4 = vodSource2;
                                                                        i8 = i2 + 1;
                                                                        j3 = j2;
                                                                        str19 = str13;
                                                                        str18 = str;
                                                                        str17 = str2;
                                                                        jSONArrayOptJSONArray = jSONArray;
                                                                        linkedHashSet = linkedHashSet;
                                                                        i6 = i;
                                                                    } catch (Throwable th7) {
                                                                        th = th7;
                                                                        linkedHashSet = linkedHashSet;
                                                                    }
                                                                }
                                                            } else {
                                                                if (StringsKt.isBlank(strOptString)) {
                                                                    strOptString = null;
                                                                }
                                                                if (strOptString == null) {
                                                                    String strOptString19 = jSONObjectOptJSONObject3.optString("id");
                                                                    Intrinsics.checkNotNullExpressionValue(strOptString19, "optString(...)");
                                                                    jSONArray = jSONArrayOptJSONArray;
                                                                    strOptString = StringsKt.removePrefix(strOptString19, (CharSequence) "tmdb:");
                                                                    if (StringsKt.isBlank(strOptString)) {
                                                                        strOptString = null;
                                                                    }
                                                                    if (strOptString == null) {
                                                                    }
                                                                } else {
                                                                    jSONArray = jSONArrayOptJSONArray;
                                                                }
                                                                if (linkedHashSet.add(strOptString)) {
                                                                    linkedHashSet = linkedHashSet;
                                                                    String strOptString20 = jSONObjectOptJSONObject3.optString("name", "İsimsiz");
                                                                    Intrinsics.checkNotNullExpressionValue(strOptString20, "optString(...)");
                                                                    string2 = StringsKt.trim((CharSequence) strOptString20).toString();
                                                                    jSONObjectOptJSONObject = jSONObjectOptJSONObject3.optJSONObject("images");
                                                                    if (jSONObjectOptJSONObject != null) {
                                                                        str3 = string2;
                                                                        strOptString4 = jSONObjectOptJSONObject.optString("poster");
                                                                        if (strOptString4 == null) {
                                                                        }
                                                                        if (jSONObjectOptJSONObject != null) {
                                                                            vodSource = vodSource4;
                                                                            jSONArrayOptJSONArray3 = jSONObjectOptJSONObject.optJSONArray("backdrops");
                                                                            if (jSONArrayOptJSONArray3 != null) {
                                                                                i = i6;
                                                                                strOptString2 = jSONArrayOptJSONArray3.optString(0);
                                                                                if (strOptString2 == null) {
                                                                                    if (!StringsKt.isBlank(strOptString2)) {
                                                                                        strOptString2 = null;
                                                                                    }
                                                                                    if (strOptString2 == null) {
                                                                                    }
                                                                                }
                                                                                String strOptString110 = jSONObjectOptJSONObject3.optString("description");
                                                                                strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                                                                str6 = strOptString2;
                                                                                if (strOptString3.length() >= 4) {
                                                                                    Intrinsics.checkNotNull(strOptString3);
                                                                                    String strSubstring7 = strOptString3.substring(0, 4);
                                                                                    Intrinsics.checkNotNullExpressionValue(strSubstring7, "substring(...)");
                                                                                    str7 = strSubstring7;
                                                                                } else {
                                                                                    str7 = null;
                                                                                }
                                                                                jSONArrayOptJSONArray2 = jSONObjectOptJSONObject3.optJSONArray("genres");
                                                                                arrayList = new ArrayList();
                                                                                if (jSONArrayOptJSONArray2 != null) {
                                                                                    length = jSONArrayOptJSONArray2.length();
                                                                                    i3 = 0;
                                                                                    while (i3 < length) {
                                                                                        int i15 = length;
                                                                                        String strOptString111 = jSONArrayOptJSONArray2.optString(i3);
                                                                                        Intrinsics.checkNotNullExpressionValue(strOptString111, "optString(...)");
                                                                                        string3 = StringsKt.trim((CharSequence) strOptString111).toString();
                                                                                        if (string3.length() > 0) {
                                                                                            arrayList.add(string3);
                                                                                        }
                                                                                        i3++;
                                                                                        length = i15;
                                                                                    }
                                                                                }
                                                                                str8 = "Genel";
                                                                                if (arrayList.isEmpty()) {
                                                                                    strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                                                                } else {
                                                                                    strJoinToString$default = "Genel";
                                                                                }
                                                                                str9 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                                                                if (str9 == null) {
                                                                                    str8 = str9;
                                                                                }
                                                                                jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                                                                if (jSONObjectOptJSONObject2 != null) {
                                                                                    j = j3;
                                                                                    dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                                                    if (dBoxDouble.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                                                        dBoxDouble = null;
                                                                                    }
                                                                                    if (dBoxDouble != null) {
                                                                                        double dDoubleValue7 = dBoxDouble.doubleValue();
                                                                                        StringCompanionObject stringCompanionObject7 = StringCompanionObject.INSTANCE;
                                                                                        String str218 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue7)}, 1));
                                                                                        Intrinsics.checkNotNullExpressionValue(str218, "format(...)");
                                                                                        str10 = str218;
                                                                                    }
                                                                                    String strBuildMediaHubVodStreamId13 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                                    intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                                    if (intOrNull != null) {
                                                                                        iAbs = intOrNull.intValue();
                                                                                    } else {
                                                                                        iAbs = Math.abs(strOptString.hashCode());
                                                                                    }
                                                                                    int id13 = vodSource.getId();
                                                                                    j2 = j;
                                                                                    String str219 = strJoinToString$default;
                                                                                    long size13 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                                    if (str6 == null) {
                                                                                        str11 = str5;
                                                                                    } else {
                                                                                        str11 = str6;
                                                                                    }
                                                                                    if (Intrinsics.areEqual(str19, "series")) {
                                                                                        str12 = "tmdb_tv_" + strOptString;
                                                                                    } else {
                                                                                        str12 = "tmdb_movie_" + strOptString;
                                                                                    }
                                                                                    VodSource vodSource17 = vodSource;
                                                                                    str13 = str19;
                                                                                    vodSource2 = vodSource17;
                                                                                    arrayList3.add(new VodItem(0, id13, strBuildMediaHubVodStreamId13, iAbs, str4, str5, str13, str219, strOptString110, null, "m3u8", size13, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                                } else {
                                                                                    j = j3;
                                                                                }
                                                                                str10 = null;
                                                                                String strBuildMediaHubVodStreamId14 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                                intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                                if (intOrNull != null) {
                                                                                    iAbs = intOrNull.intValue();
                                                                                } else {
                                                                                    iAbs = Math.abs(strOptString.hashCode());
                                                                                }
                                                                                int id14 = vodSource.getId();
                                                                                j2 = j;
                                                                                String str2110 = strJoinToString$default;
                                                                                long size14 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                                if (str6 == null) {
                                                                                    str11 = str5;
                                                                                } else {
                                                                                    str11 = str6;
                                                                                }
                                                                                if (Intrinsics.areEqual(str19, "series")) {
                                                                                    str12 = "tmdb_tv_" + strOptString;
                                                                                } else {
                                                                                    str12 = "tmdb_movie_" + strOptString;
                                                                                }
                                                                                VodSource vodSource18 = vodSource;
                                                                                str13 = str19;
                                                                                vodSource2 = vodSource18;
                                                                                arrayList3.add(new VodItem(0, id14, strBuildMediaHubVodStreamId14, iAbs, str4, str5, str13, str2110, strOptString110, null, "m3u8", size14, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                            }
                                                                            if (jSONObjectOptJSONObject != null) {
                                                                                strOptString2 = null;
                                                                            } else {
                                                                                strOptString2 = null;
                                                                            }
                                                                            String strOptString112 = jSONObjectOptJSONObject3.optString("description");
                                                                            strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                                                            str6 = strOptString2;
                                                                            if (strOptString3.length() >= 4) {
                                                                                Intrinsics.checkNotNull(strOptString3);
                                                                                String strSubstring8 = strOptString3.substring(0, 4);
                                                                                Intrinsics.checkNotNullExpressionValue(strSubstring8, "substring(...)");
                                                                                str7 = strSubstring8;
                                                                            } else {
                                                                                str7 = null;
                                                                            }
                                                                            jSONArrayOptJSONArray2 = jSONObjectOptJSONObject3.optJSONArray("genres");
                                                                            arrayList = new ArrayList();
                                                                            if (jSONArrayOptJSONArray2 != null) {
                                                                                length = jSONArrayOptJSONArray2.length();
                                                                                i3 = 0;
                                                                                while (i3 < length) {
                                                                                    int i16 = length;
                                                                                    String strOptString113 = jSONArrayOptJSONArray2.optString(i3);
                                                                                    Intrinsics.checkNotNullExpressionValue(strOptString113, "optString(...)");
                                                                                    string3 = StringsKt.trim((CharSequence) strOptString113).toString();
                                                                                    if (string3.length() > 0) {
                                                                                        arrayList.add(string3);
                                                                                    }
                                                                                    i3++;
                                                                                    length = i16;
                                                                                }
                                                                            }
                                                                            str8 = "Genel";
                                                                            if (arrayList.isEmpty()) {
                                                                                strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                                                            } else {
                                                                                strJoinToString$default = "Genel";
                                                                            }
                                                                            str9 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                                                            if (str9 == null) {
                                                                                str8 = str9;
                                                                            }
                                                                            jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                                                            if (jSONObjectOptJSONObject2 != null) {
                                                                                j = j3;
                                                                                dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                                                if (dBoxDouble.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                                                    dBoxDouble = null;
                                                                                }
                                                                                if (dBoxDouble != null) {
                                                                                    double dDoubleValue8 = dBoxDouble.doubleValue();
                                                                                    StringCompanionObject stringCompanionObject8 = StringCompanionObject.INSTANCE;
                                                                                    String str2111 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue8)}, 1));
                                                                                    Intrinsics.checkNotNullExpressionValue(str2111, "format(...)");
                                                                                    str10 = str2111;
                                                                                }
                                                                                String strBuildMediaHubVodStreamId15 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                                intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                                if (intOrNull != null) {
                                                                                    iAbs = intOrNull.intValue();
                                                                                } else {
                                                                                    iAbs = Math.abs(strOptString.hashCode());
                                                                                }
                                                                                int id15 = vodSource.getId();
                                                                                j2 = j;
                                                                                String str2112 = strJoinToString$default;
                                                                                long size15 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                                if (str6 == null) {
                                                                                    str11 = str5;
                                                                                } else {
                                                                                    str11 = str6;
                                                                                }
                                                                                if (Intrinsics.areEqual(str19, "series")) {
                                                                                    str12 = "tmdb_tv_" + strOptString;
                                                                                } else {
                                                                                    str12 = "tmdb_movie_" + strOptString;
                                                                                }
                                                                                VodSource vodSource19 = vodSource;
                                                                                str13 = str19;
                                                                                vodSource2 = vodSource19;
                                                                                arrayList3.add(new VodItem(0, id15, strBuildMediaHubVodStreamId15, iAbs, str4, str5, str13, str2112, strOptString112, null, "m3u8", size15, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                            } else {
                                                                                j = j3;
                                                                            }
                                                                            str10 = null;
                                                                            String strBuildMediaHubVodStreamId16 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                            intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                            if (intOrNull != null) {
                                                                                iAbs = intOrNull.intValue();
                                                                            } else {
                                                                                iAbs = Math.abs(strOptString.hashCode());
                                                                            }
                                                                            int id16 = vodSource.getId();
                                                                            j2 = j;
                                                                            String str2113 = strJoinToString$default;
                                                                            long size16 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                            if (str6 == null) {
                                                                                str11 = str5;
                                                                            } else {
                                                                                str11 = str6;
                                                                            }
                                                                            if (Intrinsics.areEqual(str19, "series")) {
                                                                                str12 = "tmdb_tv_" + strOptString;
                                                                            } else {
                                                                                str12 = "tmdb_movie_" + strOptString;
                                                                            }
                                                                            VodSource vodSource110 = vodSource;
                                                                            str13 = str19;
                                                                            vodSource2 = vodSource110;
                                                                            arrayList3.add(new VodItem(0, id16, strBuildMediaHubVodStreamId16, iAbs, str4, str5, str13, str2113, strOptString112, null, "m3u8", size16, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                        } else {
                                                                            vodSource = vodSource4;
                                                                        }
                                                                        i = i6;
                                                                        if (jSONObjectOptJSONObject != null) {
                                                                            strOptString2 = null;
                                                                        } else {
                                                                            strOptString2 = null;
                                                                        }
                                                                        String strOptString114 = jSONObjectOptJSONObject3.optString("description");
                                                                        strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                                                        str6 = strOptString2;
                                                                        if (strOptString3.length() >= 4) {
                                                                            Intrinsics.checkNotNull(strOptString3);
                                                                            String strSubstring9 = strOptString3.substring(0, 4);
                                                                            Intrinsics.checkNotNullExpressionValue(strSubstring9, "substring(...)");
                                                                            str7 = strSubstring9;
                                                                        } else {
                                                                            str7 = null;
                                                                        }
                                                                        jSONArrayOptJSONArray2 = jSONObjectOptJSONObject3.optJSONArray("genres");
                                                                        arrayList = new ArrayList();
                                                                        if (jSONArrayOptJSONArray2 != null) {
                                                                            length = jSONArrayOptJSONArray2.length();
                                                                            i3 = 0;
                                                                            while (i3 < length) {
                                                                                int i17 = length;
                                                                                String strOptString115 = jSONArrayOptJSONArray2.optString(i3);
                                                                                Intrinsics.checkNotNullExpressionValue(strOptString115, "optString(...)");
                                                                                string3 = StringsKt.trim((CharSequence) strOptString115).toString();
                                                                                if (string3.length() > 0) {
                                                                                    arrayList.add(string3);
                                                                                }
                                                                                i3++;
                                                                                length = i17;
                                                                            }
                                                                        }
                                                                        str8 = "Genel";
                                                                        if (arrayList.isEmpty()) {
                                                                            strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                                                        } else {
                                                                            strJoinToString$default = "Genel";
                                                                        }
                                                                        str9 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                                                        if (str9 == null) {
                                                                            str8 = str9;
                                                                        }
                                                                        jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                                                        if (jSONObjectOptJSONObject2 != null) {
                                                                            j = j3;
                                                                            dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                                            if (dBoxDouble.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                                                dBoxDouble = null;
                                                                            }
                                                                            if (dBoxDouble != null) {
                                                                                double dDoubleValue9 = dBoxDouble.doubleValue();
                                                                                StringCompanionObject stringCompanionObject9 = StringCompanionObject.INSTANCE;
                                                                                String str2114 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue9)}, 1));
                                                                                Intrinsics.checkNotNullExpressionValue(str2114, "format(...)");
                                                                                str10 = str2114;
                                                                            }
                                                                            String strBuildMediaHubVodStreamId17 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                            intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                            if (intOrNull != null) {
                                                                                iAbs = intOrNull.intValue();
                                                                            } else {
                                                                                iAbs = Math.abs(strOptString.hashCode());
                                                                            }
                                                                            int id17 = vodSource.getId();
                                                                            j2 = j;
                                                                            String str2115 = strJoinToString$default;
                                                                            long size17 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                            if (str6 == null) {
                                                                                str11 = str5;
                                                                            } else {
                                                                                str11 = str6;
                                                                            }
                                                                            if (Intrinsics.areEqual(str19, "series")) {
                                                                                str12 = "tmdb_tv_" + strOptString;
                                                                            } else {
                                                                                str12 = "tmdb_movie_" + strOptString;
                                                                            }
                                                                            VodSource vodSource111 = vodSource;
                                                                            str13 = str19;
                                                                            vodSource2 = vodSource111;
                                                                            arrayList3.add(new VodItem(0, id17, strBuildMediaHubVodStreamId17, iAbs, str4, str5, str13, str2115, strOptString114, null, "m3u8", size17, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                        } else {
                                                                            j = j3;
                                                                        }
                                                                        str10 = null;
                                                                        String strBuildMediaHubVodStreamId18 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                        intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                        if (intOrNull != null) {
                                                                            iAbs = intOrNull.intValue();
                                                                        } else {
                                                                            iAbs = Math.abs(strOptString.hashCode());
                                                                        }
                                                                        int id18 = vodSource.getId();
                                                                        j2 = j;
                                                                        String str2116 = strJoinToString$default;
                                                                        long size18 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                        if (str6 == null) {
                                                                            str11 = str5;
                                                                        } else {
                                                                            str11 = str6;
                                                                        }
                                                                        if (Intrinsics.areEqual(str19, "series")) {
                                                                            str12 = "tmdb_tv_" + strOptString;
                                                                        } else {
                                                                            str12 = "tmdb_movie_" + strOptString;
                                                                        }
                                                                        VodSource vodSource112 = vodSource;
                                                                        str13 = str19;
                                                                        vodSource2 = vodSource112;
                                                                        arrayList3.add(new VodItem(0, id18, strBuildMediaHubVodStreamId18, iAbs, str4, str5, str13, str2116, strOptString114, null, "m3u8", size18, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                    } else {
                                                                        str3 = string2;
                                                                    }
                                                                    str4 = str3;
                                                                    str5 = null;
                                                                    if (jSONObjectOptJSONObject != null) {
                                                                        vodSource = vodSource4;
                                                                        jSONArrayOptJSONArray3 = jSONObjectOptJSONObject.optJSONArray("backdrops");
                                                                        if (jSONArrayOptJSONArray3 != null) {
                                                                            i = i6;
                                                                            strOptString2 = jSONArrayOptJSONArray3.optString(0);
                                                                            if (strOptString2 == null) {
                                                                                if (!StringsKt.isBlank(strOptString2)) {
                                                                                    strOptString2 = null;
                                                                                }
                                                                                if (strOptString2 == null) {
                                                                                }
                                                                            }
                                                                            String strOptString116 = jSONObjectOptJSONObject3.optString("description");
                                                                            strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                                                            str6 = strOptString2;
                                                                            if (strOptString3.length() >= 4) {
                                                                                Intrinsics.checkNotNull(strOptString3);
                                                                                String strSubstring10 = strOptString3.substring(0, 4);
                                                                                Intrinsics.checkNotNullExpressionValue(strSubstring10, "substring(...)");
                                                                                str7 = strSubstring10;
                                                                            } else {
                                                                                str7 = null;
                                                                            }
                                                                            jSONArrayOptJSONArray2 = jSONObjectOptJSONObject3.optJSONArray("genres");
                                                                            arrayList = new ArrayList();
                                                                            if (jSONArrayOptJSONArray2 != null) {
                                                                                length = jSONArrayOptJSONArray2.length();
                                                                                i3 = 0;
                                                                                while (i3 < length) {
                                                                                    int i18 = length;
                                                                                    String strOptString117 = jSONArrayOptJSONArray2.optString(i3);
                                                                                    Intrinsics.checkNotNullExpressionValue(strOptString117, "optString(...)");
                                                                                    string3 = StringsKt.trim((CharSequence) strOptString117).toString();
                                                                                    if (string3.length() > 0) {
                                                                                        arrayList.add(string3);
                                                                                    }
                                                                                    i3++;
                                                                                    length = i18;
                                                                                }
                                                                            }
                                                                            str8 = "Genel";
                                                                            if (arrayList.isEmpty()) {
                                                                                strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                                                            } else {
                                                                                strJoinToString$default = "Genel";
                                                                            }
                                                                            str9 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                                                            if (str9 == null) {
                                                                                str8 = str9;
                                                                            }
                                                                            jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                                                            if (jSONObjectOptJSONObject2 != null) {
                                                                                j = j3;
                                                                                dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                                                if (dBoxDouble.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                                                    dBoxDouble = null;
                                                                                }
                                                                                if (dBoxDouble != null) {
                                                                                    double dDoubleValue10 = dBoxDouble.doubleValue();
                                                                                    StringCompanionObject stringCompanionObject10 = StringCompanionObject.INSTANCE;
                                                                                    String str2117 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue10)}, 1));
                                                                                    Intrinsics.checkNotNullExpressionValue(str2117, "format(...)");
                                                                                    str10 = str2117;
                                                                                }
                                                                                String strBuildMediaHubVodStreamId19 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                                intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                                if (intOrNull != null) {
                                                                                    iAbs = intOrNull.intValue();
                                                                                } else {
                                                                                    iAbs = Math.abs(strOptString.hashCode());
                                                                                }
                                                                                int id19 = vodSource.getId();
                                                                                j2 = j;
                                                                                String str2118 = strJoinToString$default;
                                                                                long size19 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                                if (str6 == null) {
                                                                                    str11 = str5;
                                                                                } else {
                                                                                    str11 = str6;
                                                                                }
                                                                                if (Intrinsics.areEqual(str19, "series")) {
                                                                                    str12 = "tmdb_tv_" + strOptString;
                                                                                } else {
                                                                                    str12 = "tmdb_movie_" + strOptString;
                                                                                }
                                                                                VodSource vodSource113 = vodSource;
                                                                                str13 = str19;
                                                                                vodSource2 = vodSource113;
                                                                                arrayList3.add(new VodItem(0, id19, strBuildMediaHubVodStreamId19, iAbs, str4, str5, str13, str2118, strOptString116, null, "m3u8", size19, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                            } else {
                                                                                j = j3;
                                                                            }
                                                                            str10 = null;
                                                                            String strBuildMediaHubVodStreamId110 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                            intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                            if (intOrNull != null) {
                                                                                iAbs = intOrNull.intValue();
                                                                            } else {
                                                                                iAbs = Math.abs(strOptString.hashCode());
                                                                            }
                                                                            int id110 = vodSource.getId();
                                                                            j2 = j;
                                                                            String str2119 = strJoinToString$default;
                                                                            long size110 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                            if (str6 == null) {
                                                                                str11 = str5;
                                                                            } else {
                                                                                str11 = str6;
                                                                            }
                                                                            if (Intrinsics.areEqual(str19, "series")) {
                                                                                str12 = "tmdb_tv_" + strOptString;
                                                                            } else {
                                                                                str12 = "tmdb_movie_" + strOptString;
                                                                            }
                                                                            VodSource vodSource114 = vodSource;
                                                                            str13 = str19;
                                                                            vodSource2 = vodSource114;
                                                                            arrayList3.add(new VodItem(0, id110, strBuildMediaHubVodStreamId110, iAbs, str4, str5, str13, str2119, strOptString116, null, "m3u8", size110, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                        }
                                                                        if (jSONObjectOptJSONObject != null) {
                                                                            strOptString2 = null;
                                                                        } else {
                                                                            strOptString2 = null;
                                                                        }
                                                                        String strOptString118 = jSONObjectOptJSONObject3.optString("description");
                                                                        strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                                                        str6 = strOptString2;
                                                                        if (strOptString3.length() >= 4) {
                                                                            Intrinsics.checkNotNull(strOptString3);
                                                                            String strSubstring11 = strOptString3.substring(0, 4);
                                                                            Intrinsics.checkNotNullExpressionValue(strSubstring11, "substring(...)");
                                                                            str7 = strSubstring11;
                                                                        } else {
                                                                            str7 = null;
                                                                        }
                                                                        jSONArrayOptJSONArray2 = jSONObjectOptJSONObject3.optJSONArray("genres");
                                                                        arrayList = new ArrayList();
                                                                        if (jSONArrayOptJSONArray2 != null) {
                                                                            length = jSONArrayOptJSONArray2.length();
                                                                            i3 = 0;
                                                                            while (i3 < length) {
                                                                                int i19 = length;
                                                                                String strOptString119 = jSONArrayOptJSONArray2.optString(i3);
                                                                                Intrinsics.checkNotNullExpressionValue(strOptString119, "optString(...)");
                                                                                string3 = StringsKt.trim((CharSequence) strOptString119).toString();
                                                                                if (string3.length() > 0) {
                                                                                    arrayList.add(string3);
                                                                                }
                                                                                i3++;
                                                                                length = i19;
                                                                            }
                                                                        }
                                                                        str8 = "Genel";
                                                                        if (arrayList.isEmpty()) {
                                                                            strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                                                        } else {
                                                                            strJoinToString$default = "Genel";
                                                                        }
                                                                        str9 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                                                        if (str9 == null) {
                                                                            str8 = str9;
                                                                        }
                                                                        jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                                                        if (jSONObjectOptJSONObject2 != null) {
                                                                            j = j3;
                                                                            dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                                            if (dBoxDouble.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                                                dBoxDouble = null;
                                                                            }
                                                                            if (dBoxDouble != null) {
                                                                                double dDoubleValue11 = dBoxDouble.doubleValue();
                                                                                StringCompanionObject stringCompanionObject11 = StringCompanionObject.INSTANCE;
                                                                                String str21110 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue11)}, 1));
                                                                                Intrinsics.checkNotNullExpressionValue(str21110, "format(...)");
                                                                                str10 = str21110;
                                                                            }
                                                                            String strBuildMediaHubVodStreamId111 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                            intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                            if (intOrNull != null) {
                                                                                iAbs = intOrNull.intValue();
                                                                            } else {
                                                                                iAbs = Math.abs(strOptString.hashCode());
                                                                            }
                                                                            int id111 = vodSource.getId();
                                                                            j2 = j;
                                                                            String str21111 = strJoinToString$default;
                                                                            long size111 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                            if (str6 == null) {
                                                                                str11 = str5;
                                                                            } else {
                                                                                str11 = str6;
                                                                            }
                                                                            if (Intrinsics.areEqual(str19, "series")) {
                                                                                str12 = "tmdb_tv_" + strOptString;
                                                                            } else {
                                                                                str12 = "tmdb_movie_" + strOptString;
                                                                            }
                                                                            VodSource vodSource115 = vodSource;
                                                                            str13 = str19;
                                                                            vodSource2 = vodSource115;
                                                                            arrayList3.add(new VodItem(0, id111, strBuildMediaHubVodStreamId111, iAbs, str4, str5, str13, str21111, strOptString118, null, "m3u8", size111, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                        } else {
                                                                            j = j3;
                                                                        }
                                                                        str10 = null;
                                                                        String strBuildMediaHubVodStreamId112 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                        intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                        if (intOrNull != null) {
                                                                            iAbs = intOrNull.intValue();
                                                                        } else {
                                                                            iAbs = Math.abs(strOptString.hashCode());
                                                                        }
                                                                        int id112 = vodSource.getId();
                                                                        j2 = j;
                                                                        String str21112 = strJoinToString$default;
                                                                        long size112 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                        if (str6 == null) {
                                                                            str11 = str5;
                                                                        } else {
                                                                            str11 = str6;
                                                                        }
                                                                        if (Intrinsics.areEqual(str19, "series")) {
                                                                            str12 = "tmdb_tv_" + strOptString;
                                                                        } else {
                                                                            str12 = "tmdb_movie_" + strOptString;
                                                                        }
                                                                        VodSource vodSource116 = vodSource;
                                                                        str13 = str19;
                                                                        vodSource2 = vodSource116;
                                                                        arrayList3.add(new VodItem(0, id112, strBuildMediaHubVodStreamId112, iAbs, str4, str5, str13, str21112, strOptString118, null, "m3u8", size112, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                    } else {
                                                                        vodSource = vodSource4;
                                                                    }
                                                                    i = i6;
                                                                    if (jSONObjectOptJSONObject != null) {
                                                                        strOptString2 = null;
                                                                    } else {
                                                                        strOptString2 = null;
                                                                    }
                                                                    String strOptString1110 = jSONObjectOptJSONObject3.optString("description");
                                                                    strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                                                    str6 = strOptString2;
                                                                    if (strOptString3.length() >= 4) {
                                                                        Intrinsics.checkNotNull(strOptString3);
                                                                        String strSubstring12 = strOptString3.substring(0, 4);
                                                                        Intrinsics.checkNotNullExpressionValue(strSubstring12, "substring(...)");
                                                                        str7 = strSubstring12;
                                                                    } else {
                                                                        str7 = null;
                                                                    }
                                                                    jSONArrayOptJSONArray2 = jSONObjectOptJSONObject3.optJSONArray("genres");
                                                                    arrayList = new ArrayList();
                                                                    if (jSONArrayOptJSONArray2 != null) {
                                                                        length = jSONArrayOptJSONArray2.length();
                                                                        i3 = 0;
                                                                        while (i3 < length) {
                                                                            int i110 = length;
                                                                            String strOptString1111 = jSONArrayOptJSONArray2.optString(i3);
                                                                            Intrinsics.checkNotNullExpressionValue(strOptString1111, "optString(...)");
                                                                            string3 = StringsKt.trim((CharSequence) strOptString1111).toString();
                                                                            if (string3.length() > 0) {
                                                                                arrayList.add(string3);
                                                                            }
                                                                            i3++;
                                                                            length = i110;
                                                                        }
                                                                    }
                                                                    str8 = "Genel";
                                                                    if (arrayList.isEmpty()) {
                                                                        strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                                                    } else {
                                                                        strJoinToString$default = "Genel";
                                                                    }
                                                                    str9 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                                                    if (str9 == null) {
                                                                        str8 = str9;
                                                                    }
                                                                    jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                                                    if (jSONObjectOptJSONObject2 != null) {
                                                                        j = j3;
                                                                        dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                                        if (dBoxDouble.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                                            dBoxDouble = null;
                                                                        }
                                                                        if (dBoxDouble != null) {
                                                                            double dDoubleValue12 = dBoxDouble.doubleValue();
                                                                            StringCompanionObject stringCompanionObject12 = StringCompanionObject.INSTANCE;
                                                                            String str21113 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue12)}, 1));
                                                                            Intrinsics.checkNotNullExpressionValue(str21113, "format(...)");
                                                                            str10 = str21113;
                                                                        }
                                                                        String strBuildMediaHubVodStreamId113 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                        intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                        if (intOrNull != null) {
                                                                            iAbs = intOrNull.intValue();
                                                                        } else {
                                                                            iAbs = Math.abs(strOptString.hashCode());
                                                                        }
                                                                        int id113 = vodSource.getId();
                                                                        j2 = j;
                                                                        String str21114 = strJoinToString$default;
                                                                        long size113 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                        if (str6 == null) {
                                                                            str11 = str5;
                                                                        } else {
                                                                            str11 = str6;
                                                                        }
                                                                        if (Intrinsics.areEqual(str19, "series")) {
                                                                            str12 = "tmdb_tv_" + strOptString;
                                                                        } else {
                                                                            str12 = "tmdb_movie_" + strOptString;
                                                                        }
                                                                        VodSource vodSource117 = vodSource;
                                                                        str13 = str19;
                                                                        vodSource2 = vodSource117;
                                                                        arrayList3.add(new VodItem(0, id113, strBuildMediaHubVodStreamId113, iAbs, str4, str5, str13, str21114, strOptString1110, null, "m3u8", size113, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                    } else {
                                                                        j = j3;
                                                                    }
                                                                    str10 = null;
                                                                    String strBuildMediaHubVodStreamId114 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                    intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                    if (intOrNull != null) {
                                                                        iAbs = intOrNull.intValue();
                                                                    } else {
                                                                        iAbs = Math.abs(strOptString.hashCode());
                                                                    }
                                                                    int id114 = vodSource.getId();
                                                                    j2 = j;
                                                                    String str21115 = strJoinToString$default;
                                                                    long size114 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                    if (str6 == null) {
                                                                        str11 = str5;
                                                                    } else {
                                                                        str11 = str6;
                                                                    }
                                                                    if (Intrinsics.areEqual(str19, "series")) {
                                                                        str12 = "tmdb_tv_" + strOptString;
                                                                    } else {
                                                                        str12 = "tmdb_movie_" + strOptString;
                                                                    }
                                                                    VodSource vodSource118 = vodSource;
                                                                    str13 = str19;
                                                                    vodSource2 = vodSource118;
                                                                    arrayList3.add(new VodItem(0, id114, strBuildMediaHubVodStreamId114, iAbs, str4, str5, str13, str21115, strOptString1110, null, "m3u8", size114, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                }
                                                                i7 = i7;
                                                                length2 = length2;
                                                                vodSource4 = vodSource2;
                                                                i8 = i2 + 1;
                                                                j3 = j2;
                                                                str19 = str13;
                                                                str18 = str;
                                                                str17 = str2;
                                                                jSONArrayOptJSONArray = jSONArray;
                                                                linkedHashSet = linkedHashSet;
                                                                i6 = i;
                                                            }
                                                        } catch (Throwable th8) {
                                                            th2 = th8;
                                                            linkedHashSet = linkedHashSet;
                                                            i = i6;
                                                            r34 = 0;
                                                            throw th2;
                                                        }
                                                    } else {
                                                        String strOptString120 = jSONObjectOptJSONObject3.optString("id");
                                                        Intrinsics.checkNotNullExpressionValue(strOptString120, "optString(...)");
                                                        jSONArray = jSONArrayOptJSONArray;
                                                        strOptString = StringsKt.removePrefix(strOptString120, (CharSequence) "tmdb:");
                                                        if (StringsKt.isBlank(strOptString)) {
                                                            strOptString = null;
                                                        }
                                                        if (strOptString == null) {
                                                            if (linkedHashSet.add(strOptString)) {
                                                                linkedHashSet = linkedHashSet;
                                                                String strOptString21 = jSONObjectOptJSONObject3.optString("name", "İsimsiz");
                                                                Intrinsics.checkNotNullExpressionValue(strOptString21, "optString(...)");
                                                                string2 = StringsKt.trim((CharSequence) strOptString21).toString();
                                                                jSONObjectOptJSONObject = jSONObjectOptJSONObject3.optJSONObject("images");
                                                                if (jSONObjectOptJSONObject != null) {
                                                                    str3 = string2;
                                                                    strOptString4 = jSONObjectOptJSONObject.optString("poster");
                                                                    if (strOptString4 == null) {
                                                                    }
                                                                    if (jSONObjectOptJSONObject != null) {
                                                                        vodSource = vodSource4;
                                                                        jSONArrayOptJSONArray3 = jSONObjectOptJSONObject.optJSONArray("backdrops");
                                                                        if (jSONArrayOptJSONArray3 != null) {
                                                                            i = i6;
                                                                            strOptString2 = jSONArrayOptJSONArray3.optString(0);
                                                                            if (strOptString2 == null) {
                                                                                if (!StringsKt.isBlank(strOptString2)) {
                                                                                    strOptString2 = null;
                                                                                }
                                                                                if (strOptString2 == null) {
                                                                                }
                                                                            }
                                                                            String strOptString1112 = jSONObjectOptJSONObject3.optString("description");
                                                                            strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                                                            str6 = strOptString2;
                                                                            if (strOptString3.length() >= 4) {
                                                                                Intrinsics.checkNotNull(strOptString3);
                                                                                String strSubstring13 = strOptString3.substring(0, 4);
                                                                                Intrinsics.checkNotNullExpressionValue(strSubstring13, "substring(...)");
                                                                                str7 = strSubstring13;
                                                                            } else {
                                                                                str7 = null;
                                                                            }
                                                                            jSONArrayOptJSONArray2 = jSONObjectOptJSONObject3.optJSONArray("genres");
                                                                            arrayList = new ArrayList();
                                                                            if (jSONArrayOptJSONArray2 != null) {
                                                                                length = jSONArrayOptJSONArray2.length();
                                                                                i3 = 0;
                                                                                while (i3 < length) {
                                                                                    int i111 = length;
                                                                                    String strOptString1113 = jSONArrayOptJSONArray2.optString(i3);
                                                                                    Intrinsics.checkNotNullExpressionValue(strOptString1113, "optString(...)");
                                                                                    string3 = StringsKt.trim((CharSequence) strOptString1113).toString();
                                                                                    if (string3.length() > 0) {
                                                                                        arrayList.add(string3);
                                                                                    }
                                                                                    i3++;
                                                                                    length = i111;
                                                                                }
                                                                            }
                                                                            str8 = "Genel";
                                                                            if (arrayList.isEmpty()) {
                                                                                strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                                                            } else {
                                                                                strJoinToString$default = "Genel";
                                                                            }
                                                                            str9 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                                                            if (str9 == null) {
                                                                                str8 = str9;
                                                                            }
                                                                            jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                                                            if (jSONObjectOptJSONObject2 != null) {
                                                                                j = j3;
                                                                                dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                                                if (dBoxDouble.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                                                    dBoxDouble = null;
                                                                                }
                                                                                if (dBoxDouble != null) {
                                                                                    double dDoubleValue13 = dBoxDouble.doubleValue();
                                                                                    StringCompanionObject stringCompanionObject13 = StringCompanionObject.INSTANCE;
                                                                                    String str21116 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue13)}, 1));
                                                                                    Intrinsics.checkNotNullExpressionValue(str21116, "format(...)");
                                                                                    str10 = str21116;
                                                                                }
                                                                                String strBuildMediaHubVodStreamId115 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                                intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                                if (intOrNull != null) {
                                                                                    iAbs = intOrNull.intValue();
                                                                                } else {
                                                                                    iAbs = Math.abs(strOptString.hashCode());
                                                                                }
                                                                                int id115 = vodSource.getId();
                                                                                j2 = j;
                                                                                String str21117 = strJoinToString$default;
                                                                                long size115 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                                if (str6 == null) {
                                                                                    str11 = str5;
                                                                                } else {
                                                                                    str11 = str6;
                                                                                }
                                                                                if (Intrinsics.areEqual(str19, "series")) {
                                                                                    str12 = "tmdb_tv_" + strOptString;
                                                                                } else {
                                                                                    str12 = "tmdb_movie_" + strOptString;
                                                                                }
                                                                                VodSource vodSource119 = vodSource;
                                                                                str13 = str19;
                                                                                vodSource2 = vodSource119;
                                                                                arrayList3.add(new VodItem(0, id115, strBuildMediaHubVodStreamId115, iAbs, str4, str5, str13, str21117, strOptString1112, null, "m3u8", size115, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                            } else {
                                                                                j = j3;
                                                                            }
                                                                            str10 = null;
                                                                            String strBuildMediaHubVodStreamId116 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                            intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                            if (intOrNull != null) {
                                                                                iAbs = intOrNull.intValue();
                                                                            } else {
                                                                                iAbs = Math.abs(strOptString.hashCode());
                                                                            }
                                                                            int id116 = vodSource.getId();
                                                                            j2 = j;
                                                                            String str21118 = strJoinToString$default;
                                                                            long size116 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                            if (str6 == null) {
                                                                                str11 = str5;
                                                                            } else {
                                                                                str11 = str6;
                                                                            }
                                                                            if (Intrinsics.areEqual(str19, "series")) {
                                                                                str12 = "tmdb_tv_" + strOptString;
                                                                            } else {
                                                                                str12 = "tmdb_movie_" + strOptString;
                                                                            }
                                                                            VodSource vodSource1110 = vodSource;
                                                                            str13 = str19;
                                                                            vodSource2 = vodSource1110;
                                                                            arrayList3.add(new VodItem(0, id116, strBuildMediaHubVodStreamId116, iAbs, str4, str5, str13, str21118, strOptString1112, null, "m3u8", size116, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                        }
                                                                        if (jSONObjectOptJSONObject != null) {
                                                                            strOptString2 = null;
                                                                        } else {
                                                                            strOptString2 = null;
                                                                        }
                                                                        String strOptString1114 = jSONObjectOptJSONObject3.optString("description");
                                                                        strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                                                        str6 = strOptString2;
                                                                        if (strOptString3.length() >= 4) {
                                                                            Intrinsics.checkNotNull(strOptString3);
                                                                            String strSubstring14 = strOptString3.substring(0, 4);
                                                                            Intrinsics.checkNotNullExpressionValue(strSubstring14, "substring(...)");
                                                                            str7 = strSubstring14;
                                                                        } else {
                                                                            str7 = null;
                                                                        }
                                                                        jSONArrayOptJSONArray2 = jSONObjectOptJSONObject3.optJSONArray("genres");
                                                                        arrayList = new ArrayList();
                                                                        if (jSONArrayOptJSONArray2 != null) {
                                                                            length = jSONArrayOptJSONArray2.length();
                                                                            i3 = 0;
                                                                            while (i3 < length) {
                                                                                int i112 = length;
                                                                                String strOptString1115 = jSONArrayOptJSONArray2.optString(i3);
                                                                                Intrinsics.checkNotNullExpressionValue(strOptString1115, "optString(...)");
                                                                                string3 = StringsKt.trim((CharSequence) strOptString1115).toString();
                                                                                if (string3.length() > 0) {
                                                                                    arrayList.add(string3);
                                                                                }
                                                                                i3++;
                                                                                length = i112;
                                                                            }
                                                                        }
                                                                        str8 = "Genel";
                                                                        if (arrayList.isEmpty()) {
                                                                            strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                                                        } else {
                                                                            strJoinToString$default = "Genel";
                                                                        }
                                                                        str9 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                                                        if (str9 == null) {
                                                                            str8 = str9;
                                                                        }
                                                                        jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                                                        if (jSONObjectOptJSONObject2 != null) {
                                                                            j = j3;
                                                                            dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                                            if (dBoxDouble.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                                                dBoxDouble = null;
                                                                            }
                                                                            if (dBoxDouble != null) {
                                                                                double dDoubleValue14 = dBoxDouble.doubleValue();
                                                                                StringCompanionObject stringCompanionObject14 = StringCompanionObject.INSTANCE;
                                                                                String str21119 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue14)}, 1));
                                                                                Intrinsics.checkNotNullExpressionValue(str21119, "format(...)");
                                                                                str10 = str21119;
                                                                            }
                                                                            String strBuildMediaHubVodStreamId117 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                            intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                            if (intOrNull != null) {
                                                                                iAbs = intOrNull.intValue();
                                                                            } else {
                                                                                iAbs = Math.abs(strOptString.hashCode());
                                                                            }
                                                                            int id117 = vodSource.getId();
                                                                            j2 = j;
                                                                            String str211110 = strJoinToString$default;
                                                                            long size117 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                            if (str6 == null) {
                                                                                str11 = str5;
                                                                            } else {
                                                                                str11 = str6;
                                                                            }
                                                                            if (Intrinsics.areEqual(str19, "series")) {
                                                                                str12 = "tmdb_tv_" + strOptString;
                                                                            } else {
                                                                                str12 = "tmdb_movie_" + strOptString;
                                                                            }
                                                                            VodSource vodSource1111 = vodSource;
                                                                            str13 = str19;
                                                                            vodSource2 = vodSource1111;
                                                                            arrayList3.add(new VodItem(0, id117, strBuildMediaHubVodStreamId117, iAbs, str4, str5, str13, str211110, strOptString1114, null, "m3u8", size117, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                        } else {
                                                                            j = j3;
                                                                        }
                                                                        str10 = null;
                                                                        String strBuildMediaHubVodStreamId118 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                        intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                        if (intOrNull != null) {
                                                                            iAbs = intOrNull.intValue();
                                                                        } else {
                                                                            iAbs = Math.abs(strOptString.hashCode());
                                                                        }
                                                                        int id118 = vodSource.getId();
                                                                        j2 = j;
                                                                        String str211111 = strJoinToString$default;
                                                                        long size118 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                        if (str6 == null) {
                                                                            str11 = str5;
                                                                        } else {
                                                                            str11 = str6;
                                                                        }
                                                                        if (Intrinsics.areEqual(str19, "series")) {
                                                                            str12 = "tmdb_tv_" + strOptString;
                                                                        } else {
                                                                            str12 = "tmdb_movie_" + strOptString;
                                                                        }
                                                                        VodSource vodSource1112 = vodSource;
                                                                        str13 = str19;
                                                                        vodSource2 = vodSource1112;
                                                                        arrayList3.add(new VodItem(0, id118, strBuildMediaHubVodStreamId118, iAbs, str4, str5, str13, str211111, strOptString1114, null, "m3u8", size118, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                    } else {
                                                                        vodSource = vodSource4;
                                                                    }
                                                                    i = i6;
                                                                    if (jSONObjectOptJSONObject != null) {
                                                                        strOptString2 = null;
                                                                    } else {
                                                                        strOptString2 = null;
                                                                    }
                                                                    String strOptString1116 = jSONObjectOptJSONObject3.optString("description");
                                                                    strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                                                    str6 = strOptString2;
                                                                    if (strOptString3.length() >= 4) {
                                                                        Intrinsics.checkNotNull(strOptString3);
                                                                        String strSubstring15 = strOptString3.substring(0, 4);
                                                                        Intrinsics.checkNotNullExpressionValue(strSubstring15, "substring(...)");
                                                                        str7 = strSubstring15;
                                                                    } else {
                                                                        str7 = null;
                                                                    }
                                                                    jSONArrayOptJSONArray2 = jSONObjectOptJSONObject3.optJSONArray("genres");
                                                                    arrayList = new ArrayList();
                                                                    if (jSONArrayOptJSONArray2 != null) {
                                                                        length = jSONArrayOptJSONArray2.length();
                                                                        i3 = 0;
                                                                        while (i3 < length) {
                                                                            int i113 = length;
                                                                            String strOptString1117 = jSONArrayOptJSONArray2.optString(i3);
                                                                            Intrinsics.checkNotNullExpressionValue(strOptString1117, "optString(...)");
                                                                            string3 = StringsKt.trim((CharSequence) strOptString1117).toString();
                                                                            if (string3.length() > 0) {
                                                                                arrayList.add(string3);
                                                                            }
                                                                            i3++;
                                                                            length = i113;
                                                                        }
                                                                    }
                                                                    str8 = "Genel";
                                                                    if (arrayList.isEmpty()) {
                                                                        strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                                                    } else {
                                                                        strJoinToString$default = "Genel";
                                                                    }
                                                                    str9 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                                                    if (str9 == null) {
                                                                        str8 = str9;
                                                                    }
                                                                    jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                                                    if (jSONObjectOptJSONObject2 != null) {
                                                                        j = j3;
                                                                        dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                                        if (dBoxDouble.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                                            dBoxDouble = null;
                                                                        }
                                                                        if (dBoxDouble != null) {
                                                                            double dDoubleValue15 = dBoxDouble.doubleValue();
                                                                            StringCompanionObject stringCompanionObject15 = StringCompanionObject.INSTANCE;
                                                                            String str211112 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue15)}, 1));
                                                                            Intrinsics.checkNotNullExpressionValue(str211112, "format(...)");
                                                                            str10 = str211112;
                                                                        }
                                                                        String strBuildMediaHubVodStreamId119 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                        intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                        if (intOrNull != null) {
                                                                            iAbs = intOrNull.intValue();
                                                                        } else {
                                                                            iAbs = Math.abs(strOptString.hashCode());
                                                                        }
                                                                        int id119 = vodSource.getId();
                                                                        j2 = j;
                                                                        String str211113 = strJoinToString$default;
                                                                        long size119 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                        if (str6 == null) {
                                                                            str11 = str5;
                                                                        } else {
                                                                            str11 = str6;
                                                                        }
                                                                        if (Intrinsics.areEqual(str19, "series")) {
                                                                            str12 = "tmdb_tv_" + strOptString;
                                                                        } else {
                                                                            str12 = "tmdb_movie_" + strOptString;
                                                                        }
                                                                        VodSource vodSource1113 = vodSource;
                                                                        str13 = str19;
                                                                        vodSource2 = vodSource1113;
                                                                        arrayList3.add(new VodItem(0, id119, strBuildMediaHubVodStreamId119, iAbs, str4, str5, str13, str211113, strOptString1116, null, "m3u8", size119, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                    } else {
                                                                        j = j3;
                                                                    }
                                                                    str10 = null;
                                                                    String strBuildMediaHubVodStreamId1110 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                    intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                    if (intOrNull != null) {
                                                                        iAbs = intOrNull.intValue();
                                                                    } else {
                                                                        iAbs = Math.abs(strOptString.hashCode());
                                                                    }
                                                                    int id1110 = vodSource.getId();
                                                                    j2 = j;
                                                                    String str211114 = strJoinToString$default;
                                                                    long size1110 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                    if (str6 == null) {
                                                                        str11 = str5;
                                                                    } else {
                                                                        str11 = str6;
                                                                    }
                                                                    if (Intrinsics.areEqual(str19, "series")) {
                                                                        str12 = "tmdb_tv_" + strOptString;
                                                                    } else {
                                                                        str12 = "tmdb_movie_" + strOptString;
                                                                    }
                                                                    VodSource vodSource1114 = vodSource;
                                                                    str13 = str19;
                                                                    vodSource2 = vodSource1114;
                                                                    arrayList3.add(new VodItem(0, id1110, strBuildMediaHubVodStreamId1110, iAbs, str4, str5, str13, str211114, strOptString1116, null, "m3u8", size1110, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                } else {
                                                                    str3 = string2;
                                                                }
                                                                str4 = str3;
                                                                str5 = null;
                                                                if (jSONObjectOptJSONObject != null) {
                                                                    vodSource = vodSource4;
                                                                    jSONArrayOptJSONArray3 = jSONObjectOptJSONObject.optJSONArray("backdrops");
                                                                    if (jSONArrayOptJSONArray3 != null) {
                                                                        i = i6;
                                                                        strOptString2 = jSONArrayOptJSONArray3.optString(0);
                                                                        if (strOptString2 == null) {
                                                                            if (!StringsKt.isBlank(strOptString2)) {
                                                                                strOptString2 = null;
                                                                            }
                                                                            if (strOptString2 == null) {
                                                                            }
                                                                        }
                                                                        String strOptString1118 = jSONObjectOptJSONObject3.optString("description");
                                                                        strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                                                        str6 = strOptString2;
                                                                        if (strOptString3.length() >= 4) {
                                                                            Intrinsics.checkNotNull(strOptString3);
                                                                            String strSubstring16 = strOptString3.substring(0, 4);
                                                                            Intrinsics.checkNotNullExpressionValue(strSubstring16, "substring(...)");
                                                                            str7 = strSubstring16;
                                                                        } else {
                                                                            str7 = null;
                                                                        }
                                                                        jSONArrayOptJSONArray2 = jSONObjectOptJSONObject3.optJSONArray("genres");
                                                                        arrayList = new ArrayList();
                                                                        if (jSONArrayOptJSONArray2 != null) {
                                                                            length = jSONArrayOptJSONArray2.length();
                                                                            i3 = 0;
                                                                            while (i3 < length) {
                                                                                int i114 = length;
                                                                                String strOptString1119 = jSONArrayOptJSONArray2.optString(i3);
                                                                                Intrinsics.checkNotNullExpressionValue(strOptString1119, "optString(...)");
                                                                                string3 = StringsKt.trim((CharSequence) strOptString1119).toString();
                                                                                if (string3.length() > 0) {
                                                                                    arrayList.add(string3);
                                                                                }
                                                                                i3++;
                                                                                length = i114;
                                                                            }
                                                                        }
                                                                        str8 = "Genel";
                                                                        if (arrayList.isEmpty()) {
                                                                            strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                                                        } else {
                                                                            strJoinToString$default = "Genel";
                                                                        }
                                                                        str9 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                                                        if (str9 == null) {
                                                                            str8 = str9;
                                                                        }
                                                                        jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                                                        if (jSONObjectOptJSONObject2 != null) {
                                                                            j = j3;
                                                                            dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                                            if (dBoxDouble.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                                                dBoxDouble = null;
                                                                            }
                                                                            if (dBoxDouble != null) {
                                                                                double dDoubleValue16 = dBoxDouble.doubleValue();
                                                                                StringCompanionObject stringCompanionObject16 = StringCompanionObject.INSTANCE;
                                                                                String str211115 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue16)}, 1));
                                                                                Intrinsics.checkNotNullExpressionValue(str211115, "format(...)");
                                                                                str10 = str211115;
                                                                            }
                                                                            String strBuildMediaHubVodStreamId1111 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                            intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                            if (intOrNull != null) {
                                                                                iAbs = intOrNull.intValue();
                                                                            } else {
                                                                                iAbs = Math.abs(strOptString.hashCode());
                                                                            }
                                                                            int id1111 = vodSource.getId();
                                                                            j2 = j;
                                                                            String str211116 = strJoinToString$default;
                                                                            long size1111 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                            if (str6 == null) {
                                                                                str11 = str5;
                                                                            } else {
                                                                                str11 = str6;
                                                                            }
                                                                            if (Intrinsics.areEqual(str19, "series")) {
                                                                                str12 = "tmdb_tv_" + strOptString;
                                                                            } else {
                                                                                str12 = "tmdb_movie_" + strOptString;
                                                                            }
                                                                            VodSource vodSource1115 = vodSource;
                                                                            str13 = str19;
                                                                            vodSource2 = vodSource1115;
                                                                            arrayList3.add(new VodItem(0, id1111, strBuildMediaHubVodStreamId1111, iAbs, str4, str5, str13, str211116, strOptString1118, null, "m3u8", size1111, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                        } else {
                                                                            j = j3;
                                                                        }
                                                                        str10 = null;
                                                                        String strBuildMediaHubVodStreamId1112 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                        intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                        if (intOrNull != null) {
                                                                            iAbs = intOrNull.intValue();
                                                                        } else {
                                                                            iAbs = Math.abs(strOptString.hashCode());
                                                                        }
                                                                        int id1112 = vodSource.getId();
                                                                        j2 = j;
                                                                        String str211117 = strJoinToString$default;
                                                                        long size1112 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                        if (str6 == null) {
                                                                            str11 = str5;
                                                                        } else {
                                                                            str11 = str6;
                                                                        }
                                                                        if (Intrinsics.areEqual(str19, "series")) {
                                                                            str12 = "tmdb_tv_" + strOptString;
                                                                        } else {
                                                                            str12 = "tmdb_movie_" + strOptString;
                                                                        }
                                                                        VodSource vodSource1116 = vodSource;
                                                                        str13 = str19;
                                                                        vodSource2 = vodSource1116;
                                                                        arrayList3.add(new VodItem(0, id1112, strBuildMediaHubVodStreamId1112, iAbs, str4, str5, str13, str211117, strOptString1118, null, "m3u8", size1112, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                    }
                                                                    if (jSONObjectOptJSONObject != null) {
                                                                        strOptString2 = null;
                                                                    } else {
                                                                        strOptString2 = null;
                                                                    }
                                                                    String strOptString11110 = jSONObjectOptJSONObject3.optString("description");
                                                                    strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                                                    str6 = strOptString2;
                                                                    if (strOptString3.length() >= 4) {
                                                                        Intrinsics.checkNotNull(strOptString3);
                                                                        String strSubstring17 = strOptString3.substring(0, 4);
                                                                        Intrinsics.checkNotNullExpressionValue(strSubstring17, "substring(...)");
                                                                        str7 = strSubstring17;
                                                                    } else {
                                                                        str7 = null;
                                                                    }
                                                                    jSONArrayOptJSONArray2 = jSONObjectOptJSONObject3.optJSONArray("genres");
                                                                    arrayList = new ArrayList();
                                                                    if (jSONArrayOptJSONArray2 != null) {
                                                                        length = jSONArrayOptJSONArray2.length();
                                                                        i3 = 0;
                                                                        while (i3 < length) {
                                                                            int i115 = length;
                                                                            String strOptString11111 = jSONArrayOptJSONArray2.optString(i3);
                                                                            Intrinsics.checkNotNullExpressionValue(strOptString11111, "optString(...)");
                                                                            string3 = StringsKt.trim((CharSequence) strOptString11111).toString();
                                                                            if (string3.length() > 0) {
                                                                                arrayList.add(string3);
                                                                            }
                                                                            i3++;
                                                                            length = i115;
                                                                        }
                                                                    }
                                                                    str8 = "Genel";
                                                                    if (arrayList.isEmpty()) {
                                                                        strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                                                    } else {
                                                                        strJoinToString$default = "Genel";
                                                                    }
                                                                    str9 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                                                    if (str9 == null) {
                                                                        str8 = str9;
                                                                    }
                                                                    jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                                                    if (jSONObjectOptJSONObject2 != null) {
                                                                        j = j3;
                                                                        dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                                        if (dBoxDouble.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                                            dBoxDouble = null;
                                                                        }
                                                                        if (dBoxDouble != null) {
                                                                            double dDoubleValue17 = dBoxDouble.doubleValue();
                                                                            StringCompanionObject stringCompanionObject17 = StringCompanionObject.INSTANCE;
                                                                            String str211118 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue17)}, 1));
                                                                            Intrinsics.checkNotNullExpressionValue(str211118, "format(...)");
                                                                            str10 = str211118;
                                                                        }
                                                                        String strBuildMediaHubVodStreamId1113 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                        intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                        if (intOrNull != null) {
                                                                            iAbs = intOrNull.intValue();
                                                                        } else {
                                                                            iAbs = Math.abs(strOptString.hashCode());
                                                                        }
                                                                        int id1113 = vodSource.getId();
                                                                        j2 = j;
                                                                        String str211119 = strJoinToString$default;
                                                                        long size1113 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                        if (str6 == null) {
                                                                            str11 = str5;
                                                                        } else {
                                                                            str11 = str6;
                                                                        }
                                                                        if (Intrinsics.areEqual(str19, "series")) {
                                                                            str12 = "tmdb_tv_" + strOptString;
                                                                        } else {
                                                                            str12 = "tmdb_movie_" + strOptString;
                                                                        }
                                                                        VodSource vodSource1117 = vodSource;
                                                                        str13 = str19;
                                                                        vodSource2 = vodSource1117;
                                                                        arrayList3.add(new VodItem(0, id1113, strBuildMediaHubVodStreamId1113, iAbs, str4, str5, str13, str211119, strOptString11110, null, "m3u8", size1113, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                    } else {
                                                                        j = j3;
                                                                    }
                                                                    str10 = null;
                                                                    String strBuildMediaHubVodStreamId1114 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                    intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                    if (intOrNull != null) {
                                                                        iAbs = intOrNull.intValue();
                                                                    } else {
                                                                        iAbs = Math.abs(strOptString.hashCode());
                                                                    }
                                                                    int id1114 = vodSource.getId();
                                                                    j2 = j;
                                                                    String str2111110 = strJoinToString$default;
                                                                    long size1114 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                    if (str6 == null) {
                                                                        str11 = str5;
                                                                    } else {
                                                                        str11 = str6;
                                                                    }
                                                                    if (Intrinsics.areEqual(str19, "series")) {
                                                                        str12 = "tmdb_tv_" + strOptString;
                                                                    } else {
                                                                        str12 = "tmdb_movie_" + strOptString;
                                                                    }
                                                                    VodSource vodSource1118 = vodSource;
                                                                    str13 = str19;
                                                                    vodSource2 = vodSource1118;
                                                                    arrayList3.add(new VodItem(0, id1114, strBuildMediaHubVodStreamId1114, iAbs, str4, str5, str13, str2111110, strOptString11110, null, "m3u8", size1114, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                } else {
                                                                    vodSource = vodSource4;
                                                                }
                                                                i = i6;
                                                                if (jSONObjectOptJSONObject != null) {
                                                                    strOptString2 = null;
                                                                } else {
                                                                    strOptString2 = null;
                                                                }
                                                                String strOptString11112 = jSONObjectOptJSONObject3.optString("description");
                                                                strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                                                str6 = strOptString2;
                                                                if (strOptString3.length() >= 4) {
                                                                    Intrinsics.checkNotNull(strOptString3);
                                                                    String strSubstring18 = strOptString3.substring(0, 4);
                                                                    Intrinsics.checkNotNullExpressionValue(strSubstring18, "substring(...)");
                                                                    str7 = strSubstring18;
                                                                } else {
                                                                    str7 = null;
                                                                }
                                                                jSONArrayOptJSONArray2 = jSONObjectOptJSONObject3.optJSONArray("genres");
                                                                arrayList = new ArrayList();
                                                                if (jSONArrayOptJSONArray2 != null) {
                                                                    length = jSONArrayOptJSONArray2.length();
                                                                    i3 = 0;
                                                                    while (i3 < length) {
                                                                        int i116 = length;
                                                                        String strOptString11113 = jSONArrayOptJSONArray2.optString(i3);
                                                                        Intrinsics.checkNotNullExpressionValue(strOptString11113, "optString(...)");
                                                                        string3 = StringsKt.trim((CharSequence) strOptString11113).toString();
                                                                        if (string3.length() > 0) {
                                                                            arrayList.add(string3);
                                                                        }
                                                                        i3++;
                                                                        length = i116;
                                                                    }
                                                                }
                                                                str8 = "Genel";
                                                                if (arrayList.isEmpty()) {
                                                                    strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                                                } else {
                                                                    strJoinToString$default = "Genel";
                                                                }
                                                                str9 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                                                if (str9 == null) {
                                                                    str8 = str9;
                                                                }
                                                                jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                                                if (jSONObjectOptJSONObject2 != null) {
                                                                    j = j3;
                                                                    dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                                    if (dBoxDouble.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                                        dBoxDouble = null;
                                                                    }
                                                                    if (dBoxDouble != null) {
                                                                        double dDoubleValue18 = dBoxDouble.doubleValue();
                                                                        StringCompanionObject stringCompanionObject18 = StringCompanionObject.INSTANCE;
                                                                        String str2111111 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue18)}, 1));
                                                                        Intrinsics.checkNotNullExpressionValue(str2111111, "format(...)");
                                                                        str10 = str2111111;
                                                                    }
                                                                    String strBuildMediaHubVodStreamId1115 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                    intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                    if (intOrNull != null) {
                                                                        iAbs = intOrNull.intValue();
                                                                    } else {
                                                                        iAbs = Math.abs(strOptString.hashCode());
                                                                    }
                                                                    int id1115 = vodSource.getId();
                                                                    j2 = j;
                                                                    String str2111112 = strJoinToString$default;
                                                                    long size1115 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                    if (str6 == null) {
                                                                        str11 = str5;
                                                                    } else {
                                                                        str11 = str6;
                                                                    }
                                                                    if (Intrinsics.areEqual(str19, "series")) {
                                                                        str12 = "tmdb_tv_" + strOptString;
                                                                    } else {
                                                                        str12 = "tmdb_movie_" + strOptString;
                                                                    }
                                                                    VodSource vodSource1119 = vodSource;
                                                                    str13 = str19;
                                                                    vodSource2 = vodSource1119;
                                                                    arrayList3.add(new VodItem(0, id1115, strBuildMediaHubVodStreamId1115, iAbs, str4, str5, str13, str2111112, strOptString11112, null, "m3u8", size1115, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                                } else {
                                                                    j = j3;
                                                                }
                                                                str10 = null;
                                                                String strBuildMediaHubVodStreamId1116 = VodStreamIdsKt.buildMediaHubVodStreamId(str19, strOptString, str8);
                                                                intOrNull = StringsKt.toIntOrNull(strOptString);
                                                                if (intOrNull != null) {
                                                                    iAbs = intOrNull.intValue();
                                                                } else {
                                                                    iAbs = Math.abs(strOptString.hashCode());
                                                                }
                                                                int id1116 = vodSource.getId();
                                                                j2 = j;
                                                                String str2111113 = strJoinToString$default;
                                                                long size1116 = j2 - ((long) ((arrayList2.size() + i7) + arrayList3.size()));
                                                                if (str6 == null) {
                                                                    str11 = str5;
                                                                } else {
                                                                    str11 = str6;
                                                                }
                                                                if (Intrinsics.areEqual(str19, "series")) {
                                                                    str12 = "tmdb_tv_" + strOptString;
                                                                } else {
                                                                    str12 = "tmdb_movie_" + strOptString;
                                                                }
                                                                VodSource vodSource11110 = vodSource;
                                                                str13 = str19;
                                                                vodSource2 = vodSource11110;
                                                                arrayList3.add(new VodItem(0, id1116, strBuildMediaHubVodStreamId1116, iAbs, str4, str5, str13, str2111113, strOptString11112, null, "m3u8", size1116, str7, str10, "MediaHub", null, str11, str12, null, 262145, null));
                                                            }
                                                            i7 = i7;
                                                            length2 = length2;
                                                            vodSource4 = vodSource2;
                                                            i8 = i2 + 1;
                                                            j3 = j2;
                                                            str19 = str13;
                                                            str18 = str;
                                                            str17 = str2;
                                                            jSONArrayOptJSONArray = jSONArray;
                                                            linkedHashSet = linkedHashSet;
                                                            i6 = i;
                                                        }
                                                    }
                                                }
                                                i = i6;
                                                str13 = str19;
                                                j2 = j3;
                                                vodSource2 = vodSource4;
                                                i7 = i7;
                                                length2 = length2;
                                                vodSource4 = vodSource2;
                                                i8 = i2 + 1;
                                                j3 = j2;
                                                str19 = str13;
                                                str18 = str;
                                                str17 = str2;
                                                jSONArrayOptJSONArray = jSONArray;
                                                linkedHashSet = linkedHashSet;
                                                i6 = i;
                                            } catch (Throwable th9) {
                                                th = th9;
                                                linkedHashSet = linkedHashSet;
                                                str = str18;
                                                str2 = str17;
                                            }
                                        }
                                        linkedHashSet = linkedHashSet;
                                        str = str18;
                                        str2 = str17;
                                        i = i6;
                                        try {
                                            Object objOpt = jSONObject.opt("nextCursor");
                                            if (objOpt == null || Intrinsics.areEqual(objOpt, JSONObject.NULL)) {
                                                z2 = false;
                                            } else {
                                                z = false;
                                                z3 = false;
                                                z2 = false;
                                                z2 = false;
                                                z2 = false;
                                                try {
                                                    if (Intrinsics.areEqual(objOpt, Boxing.boxInt(0)) || StringsKt.isBlank(objOpt.toString()) || Intrinsics.areEqual(objOpt.toString(), obj2.toString())) {
                                                    }
                                                    Pair pair2 = new Pair(arrayList3, objOpt);
                                                    CloseableKt.closeFinally(responseExecute, null);
                                                    pair = pair2;
                                                    r34 = z3;
                                                } catch (Throwable th10) {
                                                    th = th10;
                                                    th2 = th;
                                                    r34 = z;
                                                    throw th2;
                                                }
                                            }
                                            objOpt = null;
                                            z3 = z2;
                                            Pair pair3 = new Pair(arrayList3, objOpt);
                                            CloseableKt.closeFinally(responseExecute, null);
                                            pair = pair3;
                                            r34 = z3;
                                        } catch (Throwable th11) {
                                            th = th11;
                                            z = false;
                                            th2 = th;
                                            r34 = z;
                                            throw th2;
                                        }
                                    }
                                }
                                CloseableKt.closeFinally(responseExecute, th3);
                                linkedHashSet = linkedHashSet;
                                str = str18;
                                str2 = str17;
                                i = i6;
                                r34 = 0;
                            } else {
                                try {
                                    pair = new Pair(CollectionsKt.emptyList(), th3);
                                    CloseableKt.closeFinally(responseExecute, th3);
                                    linkedHashSet = linkedHashSet;
                                    str = str18;
                                    str2 = str17;
                                    i = i6;
                                    r34 = 0;
                                } catch (Throwable th12) {
                                    th2 = th12;
                                    linkedHashSet = linkedHashSet;
                                    str = str18;
                                    str2 = str17;
                                    i = i6;
                                    r34 = 0;
                                    try {
                                        throw th2;
                                    } catch (Throwable th13) {
                                        CloseableKt.closeFinally(responseExecute, th2);
                                        throw th13;
                                    }
                                }
                            }
                            try {
                                objM11376constructorimpl = Result.m11376constructorimpl(pair);
                                r35 = r34;
                            } catch (Throwable th14) {
                                th = th14;
                                Result.Companion companion2 = Result.INSTANCE;
                                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                r35 = r34;
                                if (Result.m11379exceptionOrNullimpl(objM11376constructorimpl) == null) {
                                    th = null;
                                } else {
                                    th = null;
                                    objM11376constructorimpl = new Pair(CollectionsKt.emptyList(), null);
                                }
                                Pair pair4 = (Pair) objM11376constructorimpl;
                                arrayList2.addAll((Collection) pair4.getFirst());
                                second = pair4.getSecond();
                                if (second == null) {
                                    break;
                                }
                                break;
                                return arrayList2;
                            }
                        } catch (Throwable th15) {
                            th = th15;
                            linkedHashSet = linkedHashSet;
                            str = str18;
                            str2 = str17;
                            i = i6;
                        }
                    } catch (Throwable th16) {
                        th = th16;
                        linkedHashSet = linkedHashSet;
                        str = str18;
                        str2 = str17;
                        i = i6;
                        r34 = 0;
                    }
                } catch (Throwable th17) {
                    th = th17;
                    linkedHashSet = linkedHashSet;
                    str = str18;
                    str2 = str17;
                    r34 = r7;
                    i = i6;
                }
                if (Result.m11379exceptionOrNullimpl(objM11376constructorimpl) == null) {
                    th = null;
                } else {
                    th = null;
                    objM11376constructorimpl = new Pair(CollectionsKt.emptyList(), null);
                }
                Pair pair5 = (Pair) objM11376constructorimpl;
                arrayList2.addAll((Collection) pair5.getFirst());
                second = pair5.getSecond();
                if (second == null || ((List) pair5.getFirst()).isEmpty()) {
                    break;
                    break;
                }
                objBoxInt = second;
                th3 = th;
                r7 = r35;
                str18 = str;
                str17 = str2;
                linkedHashSet = linkedHashSet;
                i5 = i;
                i4 = 2;
                c06202 = this;
            }
            return arrayList2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Object fetchMHubV2CatalogForType(String str, String str2, String str3, String str4, VodSource vodSource, long j, int i, int i2, String str5, Continuation<? super List<VodItem>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C06202(str, str2, str3, str5, i2, str4, vodSource, j, i, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMediaHubVodKt$searchMHubVodOnline$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityMediaHubVod.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/VodItem;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMediaHubVodKt$searchMHubVodOnline$2", f = "MainActivityMediaHubVod.kt", i = {0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2}, l = {378, 415, TypedValues.CycleType.TYPE_PATH_ROTATE}, m = "invokeSuspend", n = {"$this$coroutineScope", "trimmed", "serverUrl", "$this$coroutineScope", "trimmed", "serverUrl", "v2VodPair", "catalogBaseUrl", "moviesJob", "seriesJob", "baseTimestamp", "$this$coroutineScope", "trimmed", "serverUrl", "v2VodPair", "catalogBaseUrl", "moviesJob", "seriesJob", "movies", "baseTimestamp"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "J$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "J$0"}, v = 1)
    static final class C06272 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends VodItem>>, Object> {
        final /* synthetic */ String $query;
        final /* synthetic */ VodSource $source;
        long J$0;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06272(String str, VodSource vodSource, Continuation<? super C06272> continuation) {
            super(2, continuation);
            this.$query = str;
            this.$source = vodSource;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06272 c06272 = new C06272(this.$query, this.$source, continuation);
            c06272.L$0 = obj;
            return c06272;
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends VodItem>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super List<VodItem>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<VodItem>> continuation) {
            return ((C06272) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:35:0x0109  */
        /* JADX WARN: Code duplicated, block: B:43:0x01af  */
        /* JADX WARN: Code duplicated, block: B:47:0x01ca  */
        /* JADX WARN: Code duplicated, block: B:53:0x01e8  */
        /* JADX WARN: Code duplicated, block: B:57:0x01da A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:60:0x01c4 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:63:0x01f8 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:65:0x01e2 A[SYNTHETIC] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object objResolveVodAddonManifest;
            String str;
            String str2;
            String str3;
            long jCurrentTimeMillis;
            Deferred deferredAsync$default;
            Object objAwait;
            Deferred deferred;
            String str4;
            String str5;
            String str6;
            Pair pair;
            List list;
            Object objAwait2;
            List<VodItem> list2;
            ArrayList arrayList;
            LinkedHashSet linkedHashSet;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                String string = StringsKt.trim((CharSequence) this.$query).toString();
                if (string.length() < 2) {
                    return CollectionsKt.emptyList();
                }
                String strNormalizeEndpointUrl = MediaHubClient.INSTANCE.normalizeEndpointUrl(this.$source.getServerUrl());
                this.L$0 = coroutineScope;
                this.L$1 = string;
                this.L$2 = SpillingKt.nullOutSpilledVariable(strNormalizeEndpointUrl);
                this.label = 1;
                objResolveVodAddonManifest = MHubEngine.INSTANCE.resolveVodAddonManifest(strNormalizeEndpointUrl, this);
                if (objResolveVodAddonManifest != coroutine_suspended) {
                    str = string;
                    str2 = strNormalizeEndpointUrl;
                }
                return coroutine_suspended;
            }
            if (i == 1) {
                String str7 = (String) this.L$2;
                String str8 = (String) this.L$1;
                ResultKt.throwOnFailure(obj);
                str2 = str7;
                str = str8;
                objResolveVodAddonManifest = obj;
            } else {
                if (i == 2) {
                    long j = this.J$0;
                    deferredAsync$default = (Deferred) this.L$6;
                    deferred = (Deferred) this.L$5;
                    str4 = (String) this.L$4;
                    pair = (Pair) this.L$3;
                    str6 = (String) this.L$2;
                    str5 = (String) this.L$1;
                    ResultKt.throwOnFailure(obj);
                    jCurrentTimeMillis = j;
                    objAwait = obj;
                    list = (List) objAwait;
                    this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                    this.L$1 = SpillingKt.nullOutSpilledVariable(str5);
                    this.L$2 = SpillingKt.nullOutSpilledVariable(str6);
                    this.L$3 = SpillingKt.nullOutSpilledVariable(pair);
                    this.L$4 = SpillingKt.nullOutSpilledVariable(str4);
                    this.L$5 = SpillingKt.nullOutSpilledVariable(deferred);
                    this.L$6 = SpillingKt.nullOutSpilledVariable(deferredAsync$default);
                    this.L$7 = list;
                    this.J$0 = jCurrentTimeMillis;
                    this.label = 3;
                    objAwait2 = deferredAsync$default.await(this);
                    if (objAwait2 != coroutine_suspended) {
                        list2 = list;
                    }
                    return coroutine_suspended;
                }
                if (i != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                list2 = (List) this.L$7;
                ResultKt.throwOnFailure(obj);
                objAwait2 = obj;
            }
            List<VodItem> list3 = (List) objAwait2;
            arrayList = new ArrayList();
            linkedHashSet = new LinkedHashSet();
            for (VodItem vodItem : list2) {
                if (linkedHashSet.add(vodItem.getStreamId())) {
                    arrayList.add(vodItem);
                }
            }
            for (VodItem vodItem2 : list3) {
                if (linkedHashSet.add(vodItem2.getStreamId())) {
                    arrayList.add(vodItem2);
                }
            }
            return arrayList;
            Pair pair2 = (Pair) objResolveVodAddonManifest;
            if (pair2 != null) {
                List<MHubEngine.MHubCatalog> catalogs = ((MHubEngine.MHubAddonManifest) pair2.getFirst()).getCatalogs();
                if ((catalogs instanceof Collection) && catalogs.isEmpty()) {
                    str3 = "https://www.mhub.mx/tmdb";
                } else {
                    Iterator<T> it = catalogs.iterator();
                    while (true) {
                        if (it.hasNext()) {
                            MHubEngine.MHubCatalog mHubCatalog = (MHubEngine.MHubCatalog) it.next();
                            if (Intrinsics.areEqual(mHubCatalog.getType(), "video") || Intrinsics.areEqual(mHubCatalog.getType(), "series")) {
                                str3 = (String) pair2.getSecond();
                            }
                        } else {
                            str3 = "https://www.mhub.mx/tmdb";
                        }
                    }
                }
            } else {
                str3 = "https://www.mhub.mx/tmdb";
            }
            String str9 = str3;
            jCurrentTimeMillis = System.currentTimeMillis();
            Deferred deferredAsync$default2 = BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new MainActivityMediaHubVodKt$searchMHubVodOnline$2$moviesJob$1(str9, this.$source, jCurrentTimeMillis, str, null), 3, null);
            deferredAsync$default = BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new MainActivityMediaHubVodKt$searchMHubVodOnline$2$seriesJob$1(str9, this.$source, jCurrentTimeMillis, str, null), 3, null);
            this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
            this.L$1 = SpillingKt.nullOutSpilledVariable(str);
            this.L$2 = SpillingKt.nullOutSpilledVariable(str2);
            this.L$3 = SpillingKt.nullOutSpilledVariable(pair2);
            this.L$4 = SpillingKt.nullOutSpilledVariable(str9);
            this.L$5 = SpillingKt.nullOutSpilledVariable(deferredAsync$default2);
            this.L$6 = deferredAsync$default;
            this.J$0 = jCurrentTimeMillis;
            this.label = 2;
            objAwait = deferredAsync$default2.await(this);
            if (objAwait != coroutine_suspended) {
                deferred = deferredAsync$default2;
                str4 = str9;
                str5 = str;
                str6 = str2;
                pair = pair2;
                list = (List) objAwait;
                this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.L$1 = SpillingKt.nullOutSpilledVariable(str5);
                this.L$2 = SpillingKt.nullOutSpilledVariable(str6);
                this.L$3 = SpillingKt.nullOutSpilledVariable(pair);
                this.L$4 = SpillingKt.nullOutSpilledVariable(str4);
                this.L$5 = SpillingKt.nullOutSpilledVariable(deferred);
                this.L$6 = SpillingKt.nullOutSpilledVariable(deferredAsync$default);
                this.L$7 = list;
                this.J$0 = jCurrentTimeMillis;
                this.label = 3;
                objAwait2 = deferredAsync$default.await(this);
                if (objAwait2 != coroutine_suspended) {
                    list2 = list;
                    List<VodItem> list4 = (List) objAwait2;
                    arrayList = new ArrayList();
                    linkedHashSet = new LinkedHashSet();
                    while (r1.hasNext()) {
                        if (linkedHashSet.add(vodItem.getStreamId())) {
                            arrayList.add(vodItem);
                        }
                    }
                    while (r1.hasNext()) {
                        if (linkedHashSet.add(vodItem2.getStreamId())) {
                            arrayList.add(vodItem2);
                        }
                    }
                    return arrayList;
                }
            }
            return coroutine_suspended;
        }
    }

    public static final Object searchMHubVodOnline(VodSource vodSource, String str, Continuation<? super List<VodItem>> continuation) {
        return CoroutineScopeKt.coroutineScope(new C06272(str, vodSource, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMediaHubVodKt$fetchCatalogItems$2, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityMediaHubVod.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/VodItem;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMediaHubVodKt$fetchCatalogItems$2", f = "MainActivityMediaHubVod.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<VodItem>>, Object> {
        final /* synthetic */ long $baseTimestamp;
        final /* synthetic */ String $catalog;
        final /* synthetic */ String $catalogPath;
        final /* synthetic */ String $endpoint;
        final /* synthetic */ String $itemType;
        final /* synthetic */ int $maxPages;
        final /* synthetic */ int $offset;
        final /* synthetic */ String $sig;
        final /* synthetic */ VodSource $source;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, int i, String str2, VodSource vodSource, String str3, String str4, String str5, long j, int i2, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$catalogPath = str;
            this.$maxPages = i;
            this.$endpoint = str2;
            this.$source = vodSource;
            this.$sig = str3;
            this.$catalog = str4;
            this.$itemType = str5;
            this.$baseTimestamp = j;
            this.$offset = i2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$catalogPath, this.$maxPages, this.$endpoint, this.$source, this.$sig, this.$catalog, this.$itemType, this.$baseTimestamp, this.$offset, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super List<VodItem>> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:103:0x0253  */
        /* JADX WARN: Code duplicated, block: B:105:0x0257 A[Catch: Exception -> 0x0457, TryCatch #1 {Exception -> 0x0457, blocks: (B:16:0x0056, B:18:0x00c3, B:24:0x00d2, B:26:0x00e4, B:29:0x00eb, B:30:0x00f2, B:32:0x00fa, B:37:0x0107, B:38:0x010c, B:40:0x0114, B:45:0x0121, B:46:0x0126, B:48:0x013c, B:50:0x0175, B:52:0x017b, B:56:0x0184, B:58:0x018d, B:61:0x019b, B:63:0x01a8, B:64:0x01ad, B:66:0x01b3, B:68:0x01ba, B:156:0x03d8, B:72:0x01cf, B:75:0x01de, B:77:0x01e4, B:94:0x0218, B:96:0x021e, B:98:0x023e, B:100:0x0246, B:105:0x0257, B:107:0x025f, B:111:0x026a, B:113:0x0282, B:115:0x0296, B:117:0x02a5, B:119:0x02ae, B:121:0x02cb, B:122:0x02ce, B:124:0x02d5, B:127:0x02e0, B:129:0x0301, B:133:0x030b, B:135:0x0314, B:140:0x032e, B:143:0x0354, B:145:0x0360, B:147:0x036d, B:151:0x0393, B:153:0x039e, B:155:0x03bb, B:154:0x03ad, B:146:0x0365, B:85:0x01fb, B:87:0x0206, B:157:0x03e8, B:159:0x03f8, B:161:0x0400, B:163:0x040c, B:167:0x0428), top: B:183:0x0056 }] */
        /* JADX WARN: Code duplicated, block: B:110:0x0269  */
        /* JADX WARN: Code duplicated, block: B:113:0x0282 A[Catch: Exception -> 0x0457, TryCatch #1 {Exception -> 0x0457, blocks: (B:16:0x0056, B:18:0x00c3, B:24:0x00d2, B:26:0x00e4, B:29:0x00eb, B:30:0x00f2, B:32:0x00fa, B:37:0x0107, B:38:0x010c, B:40:0x0114, B:45:0x0121, B:46:0x0126, B:48:0x013c, B:50:0x0175, B:52:0x017b, B:56:0x0184, B:58:0x018d, B:61:0x019b, B:63:0x01a8, B:64:0x01ad, B:66:0x01b3, B:68:0x01ba, B:156:0x03d8, B:72:0x01cf, B:75:0x01de, B:77:0x01e4, B:94:0x0218, B:96:0x021e, B:98:0x023e, B:100:0x0246, B:105:0x0257, B:107:0x025f, B:111:0x026a, B:113:0x0282, B:115:0x0296, B:117:0x02a5, B:119:0x02ae, B:121:0x02cb, B:122:0x02ce, B:124:0x02d5, B:127:0x02e0, B:129:0x0301, B:133:0x030b, B:135:0x0314, B:140:0x032e, B:143:0x0354, B:145:0x0360, B:147:0x036d, B:151:0x0393, B:153:0x039e, B:155:0x03bb, B:154:0x03ad, B:146:0x0365, B:85:0x01fb, B:87:0x0206, B:157:0x03e8, B:159:0x03f8, B:161:0x0400, B:163:0x040c, B:167:0x0428), top: B:183:0x0056 }] */
        /* JADX WARN: Code duplicated, block: B:114:0x0293  */
        /* JADX WARN: Code duplicated, block: B:117:0x02a5 A[Catch: Exception -> 0x0457, TryCatch #1 {Exception -> 0x0457, blocks: (B:16:0x0056, B:18:0x00c3, B:24:0x00d2, B:26:0x00e4, B:29:0x00eb, B:30:0x00f2, B:32:0x00fa, B:37:0x0107, B:38:0x010c, B:40:0x0114, B:45:0x0121, B:46:0x0126, B:48:0x013c, B:50:0x0175, B:52:0x017b, B:56:0x0184, B:58:0x018d, B:61:0x019b, B:63:0x01a8, B:64:0x01ad, B:66:0x01b3, B:68:0x01ba, B:156:0x03d8, B:72:0x01cf, B:75:0x01de, B:77:0x01e4, B:94:0x0218, B:96:0x021e, B:98:0x023e, B:100:0x0246, B:105:0x0257, B:107:0x025f, B:111:0x026a, B:113:0x0282, B:115:0x0296, B:117:0x02a5, B:119:0x02ae, B:121:0x02cb, B:122:0x02ce, B:124:0x02d5, B:127:0x02e0, B:129:0x0301, B:133:0x030b, B:135:0x0314, B:140:0x032e, B:143:0x0354, B:145:0x0360, B:147:0x036d, B:151:0x0393, B:153:0x039e, B:155:0x03bb, B:154:0x03ad, B:146:0x0365, B:85:0x01fb, B:87:0x0206, B:157:0x03e8, B:159:0x03f8, B:161:0x0400, B:163:0x040c, B:167:0x0428), top: B:183:0x0056 }] */
        /* JADX WARN: Code duplicated, block: B:119:0x02ae A[Catch: Exception -> 0x0457, TryCatch #1 {Exception -> 0x0457, blocks: (B:16:0x0056, B:18:0x00c3, B:24:0x00d2, B:26:0x00e4, B:29:0x00eb, B:30:0x00f2, B:32:0x00fa, B:37:0x0107, B:38:0x010c, B:40:0x0114, B:45:0x0121, B:46:0x0126, B:48:0x013c, B:50:0x0175, B:52:0x017b, B:56:0x0184, B:58:0x018d, B:61:0x019b, B:63:0x01a8, B:64:0x01ad, B:66:0x01b3, B:68:0x01ba, B:156:0x03d8, B:72:0x01cf, B:75:0x01de, B:77:0x01e4, B:94:0x0218, B:96:0x021e, B:98:0x023e, B:100:0x0246, B:105:0x0257, B:107:0x025f, B:111:0x026a, B:113:0x0282, B:115:0x0296, B:117:0x02a5, B:119:0x02ae, B:121:0x02cb, B:122:0x02ce, B:124:0x02d5, B:127:0x02e0, B:129:0x0301, B:133:0x030b, B:135:0x0314, B:140:0x032e, B:143:0x0354, B:145:0x0360, B:147:0x036d, B:151:0x0393, B:153:0x039e, B:155:0x03bb, B:154:0x03ad, B:146:0x0365, B:85:0x01fb, B:87:0x0206, B:157:0x03e8, B:159:0x03f8, B:161:0x0400, B:163:0x040c, B:167:0x0428), top: B:183:0x0056 }] */
        /* JADX WARN: Code duplicated, block: B:121:0x02cb A[Catch: Exception -> 0x0457, TryCatch #1 {Exception -> 0x0457, blocks: (B:16:0x0056, B:18:0x00c3, B:24:0x00d2, B:26:0x00e4, B:29:0x00eb, B:30:0x00f2, B:32:0x00fa, B:37:0x0107, B:38:0x010c, B:40:0x0114, B:45:0x0121, B:46:0x0126, B:48:0x013c, B:50:0x0175, B:52:0x017b, B:56:0x0184, B:58:0x018d, B:61:0x019b, B:63:0x01a8, B:64:0x01ad, B:66:0x01b3, B:68:0x01ba, B:156:0x03d8, B:72:0x01cf, B:75:0x01de, B:77:0x01e4, B:94:0x0218, B:96:0x021e, B:98:0x023e, B:100:0x0246, B:105:0x0257, B:107:0x025f, B:111:0x026a, B:113:0x0282, B:115:0x0296, B:117:0x02a5, B:119:0x02ae, B:121:0x02cb, B:122:0x02ce, B:124:0x02d5, B:127:0x02e0, B:129:0x0301, B:133:0x030b, B:135:0x0314, B:140:0x032e, B:143:0x0354, B:145:0x0360, B:147:0x036d, B:151:0x0393, B:153:0x039e, B:155:0x03bb, B:154:0x03ad, B:146:0x0365, B:85:0x01fb, B:87:0x0206, B:157:0x03e8, B:159:0x03f8, B:161:0x0400, B:163:0x040c, B:167:0x0428), top: B:183:0x0056 }] */
        /* JADX WARN: Code duplicated, block: B:123:0x02d3  */
        /* JADX WARN: Code duplicated, block: B:127:0x02e0 A[Catch: Exception -> 0x0457, TRY_ENTER, TryCatch #1 {Exception -> 0x0457, blocks: (B:16:0x0056, B:18:0x00c3, B:24:0x00d2, B:26:0x00e4, B:29:0x00eb, B:30:0x00f2, B:32:0x00fa, B:37:0x0107, B:38:0x010c, B:40:0x0114, B:45:0x0121, B:46:0x0126, B:48:0x013c, B:50:0x0175, B:52:0x017b, B:56:0x0184, B:58:0x018d, B:61:0x019b, B:63:0x01a8, B:64:0x01ad, B:66:0x01b3, B:68:0x01ba, B:156:0x03d8, B:72:0x01cf, B:75:0x01de, B:77:0x01e4, B:94:0x0218, B:96:0x021e, B:98:0x023e, B:100:0x0246, B:105:0x0257, B:107:0x025f, B:111:0x026a, B:113:0x0282, B:115:0x0296, B:117:0x02a5, B:119:0x02ae, B:121:0x02cb, B:122:0x02ce, B:124:0x02d5, B:127:0x02e0, B:129:0x0301, B:133:0x030b, B:135:0x0314, B:140:0x032e, B:143:0x0354, B:145:0x0360, B:147:0x036d, B:151:0x0393, B:153:0x039e, B:155:0x03bb, B:154:0x03ad, B:146:0x0365, B:85:0x01fb, B:87:0x0206, B:157:0x03e8, B:159:0x03f8, B:161:0x0400, B:163:0x040c, B:167:0x0428), top: B:183:0x0056 }] */
        /* JADX WARN: Code duplicated, block: B:128:0x02ff  */
        /* JADX WARN: Code duplicated, block: B:131:0x0309  */
        /* JADX WARN: Code duplicated, block: B:132:0x030a  */
        /* JADX WARN: Code duplicated, block: B:135:0x0314 A[Catch: Exception -> 0x0457, TryCatch #1 {Exception -> 0x0457, blocks: (B:16:0x0056, B:18:0x00c3, B:24:0x00d2, B:26:0x00e4, B:29:0x00eb, B:30:0x00f2, B:32:0x00fa, B:37:0x0107, B:38:0x010c, B:40:0x0114, B:45:0x0121, B:46:0x0126, B:48:0x013c, B:50:0x0175, B:52:0x017b, B:56:0x0184, B:58:0x018d, B:61:0x019b, B:63:0x01a8, B:64:0x01ad, B:66:0x01b3, B:68:0x01ba, B:156:0x03d8, B:72:0x01cf, B:75:0x01de, B:77:0x01e4, B:94:0x0218, B:96:0x021e, B:98:0x023e, B:100:0x0246, B:105:0x0257, B:107:0x025f, B:111:0x026a, B:113:0x0282, B:115:0x0296, B:117:0x02a5, B:119:0x02ae, B:121:0x02cb, B:122:0x02ce, B:124:0x02d5, B:127:0x02e0, B:129:0x0301, B:133:0x030b, B:135:0x0314, B:140:0x032e, B:143:0x0354, B:145:0x0360, B:147:0x036d, B:151:0x0393, B:153:0x039e, B:155:0x03bb, B:154:0x03ad, B:146:0x0365, B:85:0x01fb, B:87:0x0206, B:157:0x03e8, B:159:0x03f8, B:161:0x0400, B:163:0x040c, B:167:0x0428), top: B:183:0x0056 }] */
        /* JADX WARN: Code duplicated, block: B:137:0x032a  */
        /* JADX WARN: Code duplicated, block: B:138:0x032b  */
        /* JADX WARN: Code duplicated, block: B:140:0x032e A[Catch: Exception -> 0x0457, TryCatch #1 {Exception -> 0x0457, blocks: (B:16:0x0056, B:18:0x00c3, B:24:0x00d2, B:26:0x00e4, B:29:0x00eb, B:30:0x00f2, B:32:0x00fa, B:37:0x0107, B:38:0x010c, B:40:0x0114, B:45:0x0121, B:46:0x0126, B:48:0x013c, B:50:0x0175, B:52:0x017b, B:56:0x0184, B:58:0x018d, B:61:0x019b, B:63:0x01a8, B:64:0x01ad, B:66:0x01b3, B:68:0x01ba, B:156:0x03d8, B:72:0x01cf, B:75:0x01de, B:77:0x01e4, B:94:0x0218, B:96:0x021e, B:98:0x023e, B:100:0x0246, B:105:0x0257, B:107:0x025f, B:111:0x026a, B:113:0x0282, B:115:0x0296, B:117:0x02a5, B:119:0x02ae, B:121:0x02cb, B:122:0x02ce, B:124:0x02d5, B:127:0x02e0, B:129:0x0301, B:133:0x030b, B:135:0x0314, B:140:0x032e, B:143:0x0354, B:145:0x0360, B:147:0x036d, B:151:0x0393, B:153:0x039e, B:155:0x03bb, B:154:0x03ad, B:146:0x0365, B:85:0x01fb, B:87:0x0206, B:157:0x03e8, B:159:0x03f8, B:161:0x0400, B:163:0x040c, B:167:0x0428), top: B:183:0x0056 }] */
        /* JADX WARN: Code duplicated, block: B:141:0x0351  */
        /* JADX WARN: Code duplicated, block: B:145:0x0360 A[Catch: Exception -> 0x0457, TryCatch #1 {Exception -> 0x0457, blocks: (B:16:0x0056, B:18:0x00c3, B:24:0x00d2, B:26:0x00e4, B:29:0x00eb, B:30:0x00f2, B:32:0x00fa, B:37:0x0107, B:38:0x010c, B:40:0x0114, B:45:0x0121, B:46:0x0126, B:48:0x013c, B:50:0x0175, B:52:0x017b, B:56:0x0184, B:58:0x018d, B:61:0x019b, B:63:0x01a8, B:64:0x01ad, B:66:0x01b3, B:68:0x01ba, B:156:0x03d8, B:72:0x01cf, B:75:0x01de, B:77:0x01e4, B:94:0x0218, B:96:0x021e, B:98:0x023e, B:100:0x0246, B:105:0x0257, B:107:0x025f, B:111:0x026a, B:113:0x0282, B:115:0x0296, B:117:0x02a5, B:119:0x02ae, B:121:0x02cb, B:122:0x02ce, B:124:0x02d5, B:127:0x02e0, B:129:0x0301, B:133:0x030b, B:135:0x0314, B:140:0x032e, B:143:0x0354, B:145:0x0360, B:147:0x036d, B:151:0x0393, B:153:0x039e, B:155:0x03bb, B:154:0x03ad, B:146:0x0365, B:85:0x01fb, B:87:0x0206, B:157:0x03e8, B:159:0x03f8, B:161:0x0400, B:163:0x040c, B:167:0x0428), top: B:183:0x0056 }] */
        /* JADX WARN: Code duplicated, block: B:146:0x0365 A[Catch: Exception -> 0x0457, TryCatch #1 {Exception -> 0x0457, blocks: (B:16:0x0056, B:18:0x00c3, B:24:0x00d2, B:26:0x00e4, B:29:0x00eb, B:30:0x00f2, B:32:0x00fa, B:37:0x0107, B:38:0x010c, B:40:0x0114, B:45:0x0121, B:46:0x0126, B:48:0x013c, B:50:0x0175, B:52:0x017b, B:56:0x0184, B:58:0x018d, B:61:0x019b, B:63:0x01a8, B:64:0x01ad, B:66:0x01b3, B:68:0x01ba, B:156:0x03d8, B:72:0x01cf, B:75:0x01de, B:77:0x01e4, B:94:0x0218, B:96:0x021e, B:98:0x023e, B:100:0x0246, B:105:0x0257, B:107:0x025f, B:111:0x026a, B:113:0x0282, B:115:0x0296, B:117:0x02a5, B:119:0x02ae, B:121:0x02cb, B:122:0x02ce, B:124:0x02d5, B:127:0x02e0, B:129:0x0301, B:133:0x030b, B:135:0x0314, B:140:0x032e, B:143:0x0354, B:145:0x0360, B:147:0x036d, B:151:0x0393, B:153:0x039e, B:155:0x03bb, B:154:0x03ad, B:146:0x0365, B:85:0x01fb, B:87:0x0206, B:157:0x03e8, B:159:0x03f8, B:161:0x0400, B:163:0x040c, B:167:0x0428), top: B:183:0x0056 }] */
        /* JADX WARN: Code duplicated, block: B:149:0x038e  */
        /* JADX WARN: Code duplicated, block: B:150:0x0391  */
        /* JADX WARN: Code duplicated, block: B:153:0x039e A[Catch: Exception -> 0x0457, TryCatch #1 {Exception -> 0x0457, blocks: (B:16:0x0056, B:18:0x00c3, B:24:0x00d2, B:26:0x00e4, B:29:0x00eb, B:30:0x00f2, B:32:0x00fa, B:37:0x0107, B:38:0x010c, B:40:0x0114, B:45:0x0121, B:46:0x0126, B:48:0x013c, B:50:0x0175, B:52:0x017b, B:56:0x0184, B:58:0x018d, B:61:0x019b, B:63:0x01a8, B:64:0x01ad, B:66:0x01b3, B:68:0x01ba, B:156:0x03d8, B:72:0x01cf, B:75:0x01de, B:77:0x01e4, B:94:0x0218, B:96:0x021e, B:98:0x023e, B:100:0x0246, B:105:0x0257, B:107:0x025f, B:111:0x026a, B:113:0x0282, B:115:0x0296, B:117:0x02a5, B:119:0x02ae, B:121:0x02cb, B:122:0x02ce, B:124:0x02d5, B:127:0x02e0, B:129:0x0301, B:133:0x030b, B:135:0x0314, B:140:0x032e, B:143:0x0354, B:145:0x0360, B:147:0x036d, B:151:0x0393, B:153:0x039e, B:155:0x03bb, B:154:0x03ad, B:146:0x0365, B:85:0x01fb, B:87:0x0206, B:157:0x03e8, B:159:0x03f8, B:161:0x0400, B:163:0x040c, B:167:0x0428), top: B:183:0x0056 }] */
        /* JADX WARN: Code duplicated, block: B:154:0x03ad A[Catch: Exception -> 0x0457, TryCatch #1 {Exception -> 0x0457, blocks: (B:16:0x0056, B:18:0x00c3, B:24:0x00d2, B:26:0x00e4, B:29:0x00eb, B:30:0x00f2, B:32:0x00fa, B:37:0x0107, B:38:0x010c, B:40:0x0114, B:45:0x0121, B:46:0x0126, B:48:0x013c, B:50:0x0175, B:52:0x017b, B:56:0x0184, B:58:0x018d, B:61:0x019b, B:63:0x01a8, B:64:0x01ad, B:66:0x01b3, B:68:0x01ba, B:156:0x03d8, B:72:0x01cf, B:75:0x01de, B:77:0x01e4, B:94:0x0218, B:96:0x021e, B:98:0x023e, B:100:0x0246, B:105:0x0257, B:107:0x025f, B:111:0x026a, B:113:0x0282, B:115:0x0296, B:117:0x02a5, B:119:0x02ae, B:121:0x02cb, B:122:0x02ce, B:124:0x02d5, B:127:0x02e0, B:129:0x0301, B:133:0x030b, B:135:0x0314, B:140:0x032e, B:143:0x0354, B:145:0x0360, B:147:0x036d, B:151:0x0393, B:153:0x039e, B:155:0x03bb, B:154:0x03ad, B:146:0x0365, B:85:0x01fb, B:87:0x0206, B:157:0x03e8, B:159:0x03f8, B:161:0x0400, B:163:0x040c, B:167:0x0428), top: B:183:0x0056 }] */
        /* JADX WARN: Code duplicated, block: B:200:0x02ce A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:23:0x00d0  */
        /* JADX WARN: Code duplicated, block: B:85:0x01fb A[Catch: Exception -> 0x0457, TryCatch #1 {Exception -> 0x0457, blocks: (B:16:0x0056, B:18:0x00c3, B:24:0x00d2, B:26:0x00e4, B:29:0x00eb, B:30:0x00f2, B:32:0x00fa, B:37:0x0107, B:38:0x010c, B:40:0x0114, B:45:0x0121, B:46:0x0126, B:48:0x013c, B:50:0x0175, B:52:0x017b, B:56:0x0184, B:58:0x018d, B:61:0x019b, B:63:0x01a8, B:64:0x01ad, B:66:0x01b3, B:68:0x01ba, B:156:0x03d8, B:72:0x01cf, B:75:0x01de, B:77:0x01e4, B:94:0x0218, B:96:0x021e, B:98:0x023e, B:100:0x0246, B:105:0x0257, B:107:0x025f, B:111:0x026a, B:113:0x0282, B:115:0x0296, B:117:0x02a5, B:119:0x02ae, B:121:0x02cb, B:122:0x02ce, B:124:0x02d5, B:127:0x02e0, B:129:0x0301, B:133:0x030b, B:135:0x0314, B:140:0x032e, B:143:0x0354, B:145:0x0360, B:147:0x036d, B:151:0x0393, B:153:0x039e, B:155:0x03bb, B:154:0x03ad, B:146:0x0365, B:85:0x01fb, B:87:0x0206, B:157:0x03e8, B:159:0x03f8, B:161:0x0400, B:163:0x040c, B:167:0x0428), top: B:183:0x0056 }] */
        /* JADX WARN: Code duplicated, block: B:90:0x0210  */
        /* JADX WARN: Code duplicated, block: B:94:0x0218 A[Catch: Exception -> 0x0457, PHI: r2 r19
          0x0218: PHI (r2v25 java.lang.String) = (r2v23 java.lang.String), (r2v28 java.lang.String) binds: [B:92:0x0213, B:83:0x01f4] A[DONT_GENERATE, DONT_INLINE]
          0x0218: PHI (r19v6 java.lang.Object) = (r19v3 java.lang.Object), (r19v10 java.lang.Object) binds: [B:92:0x0213, B:83:0x01f4] A[DONT_GENERATE, DONT_INLINE], TryCatch #1 {Exception -> 0x0457, blocks: (B:16:0x0056, B:18:0x00c3, B:24:0x00d2, B:26:0x00e4, B:29:0x00eb, B:30:0x00f2, B:32:0x00fa, B:37:0x0107, B:38:0x010c, B:40:0x0114, B:45:0x0121, B:46:0x0126, B:48:0x013c, B:50:0x0175, B:52:0x017b, B:56:0x0184, B:58:0x018d, B:61:0x019b, B:63:0x01a8, B:64:0x01ad, B:66:0x01b3, B:68:0x01ba, B:156:0x03d8, B:72:0x01cf, B:75:0x01de, B:77:0x01e4, B:94:0x0218, B:96:0x021e, B:98:0x023e, B:100:0x0246, B:105:0x0257, B:107:0x025f, B:111:0x026a, B:113:0x0282, B:115:0x0296, B:117:0x02a5, B:119:0x02ae, B:121:0x02cb, B:122:0x02ce, B:124:0x02d5, B:127:0x02e0, B:129:0x0301, B:133:0x030b, B:135:0x0314, B:140:0x032e, B:143:0x0354, B:145:0x0360, B:147:0x036d, B:151:0x0393, B:153:0x039e, B:155:0x03bb, B:154:0x03ad, B:146:0x0365, B:85:0x01fb, B:87:0x0206, B:157:0x03e8, B:159:0x03f8, B:161:0x0400, B:163:0x040c, B:167:0x0428), top: B:183:0x0056 }] */
        /* JADX WARN: Code duplicated, block: B:96:0x021e A[Catch: Exception -> 0x0457, TryCatch #1 {Exception -> 0x0457, blocks: (B:16:0x0056, B:18:0x00c3, B:24:0x00d2, B:26:0x00e4, B:29:0x00eb, B:30:0x00f2, B:32:0x00fa, B:37:0x0107, B:38:0x010c, B:40:0x0114, B:45:0x0121, B:46:0x0126, B:48:0x013c, B:50:0x0175, B:52:0x017b, B:56:0x0184, B:58:0x018d, B:61:0x019b, B:63:0x01a8, B:64:0x01ad, B:66:0x01b3, B:68:0x01ba, B:156:0x03d8, B:72:0x01cf, B:75:0x01de, B:77:0x01e4, B:94:0x0218, B:96:0x021e, B:98:0x023e, B:100:0x0246, B:105:0x0257, B:107:0x025f, B:111:0x026a, B:113:0x0282, B:115:0x0296, B:117:0x02a5, B:119:0x02ae, B:121:0x02cb, B:122:0x02ce, B:124:0x02d5, B:127:0x02e0, B:129:0x0301, B:133:0x030b, B:135:0x0314, B:140:0x032e, B:143:0x0354, B:145:0x0360, B:147:0x036d, B:151:0x0393, B:153:0x039e, B:155:0x03bb, B:154:0x03ad, B:146:0x0365, B:85:0x01fb, B:87:0x0206, B:157:0x03e8, B:159:0x03f8, B:161:0x0400, B:163:0x040c, B:167:0x0428), top: B:183:0x0056 }] */
        /* JADX WARN: Code duplicated, block: B:98:0x023e A[Catch: Exception -> 0x0457, TryCatch #1 {Exception -> 0x0457, blocks: (B:16:0x0056, B:18:0x00c3, B:24:0x00d2, B:26:0x00e4, B:29:0x00eb, B:30:0x00f2, B:32:0x00fa, B:37:0x0107, B:38:0x010c, B:40:0x0114, B:45:0x0121, B:46:0x0126, B:48:0x013c, B:50:0x0175, B:52:0x017b, B:56:0x0184, B:58:0x018d, B:61:0x019b, B:63:0x01a8, B:64:0x01ad, B:66:0x01b3, B:68:0x01ba, B:156:0x03d8, B:72:0x01cf, B:75:0x01de, B:77:0x01e4, B:94:0x0218, B:96:0x021e, B:98:0x023e, B:100:0x0246, B:105:0x0257, B:107:0x025f, B:111:0x026a, B:113:0x0282, B:115:0x0296, B:117:0x02a5, B:119:0x02ae, B:121:0x02cb, B:122:0x02ce, B:124:0x02d5, B:127:0x02e0, B:129:0x0301, B:133:0x030b, B:135:0x0314, B:140:0x032e, B:143:0x0354, B:145:0x0360, B:147:0x036d, B:151:0x0393, B:153:0x039e, B:155:0x03bb, B:154:0x03ad, B:146:0x0365, B:85:0x01fb, B:87:0x0206, B:157:0x03e8, B:159:0x03f8, B:161:0x0400, B:163:0x040c, B:167:0x0428), top: B:183:0x0056 }] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            String str;
            String str2;
            JSONArray jSONArray;
            Object obj2;
            String strOptString;
            JSONObject jSONObjectOptJSONObject;
            String str3;
            String strOptString2;
            String strOptString3;
            String str4;
            String str5;
            JSONArray jSONArrayOptJSONArray;
            ArrayList arrayList;
            String str6;
            String strJoinToString$default;
            String str7;
            JSONObject jSONObjectOptJSONObject2;
            int i;
            String str8;
            Integer intOrNull;
            int iAbs;
            int i2;
            String str9;
            StringBuilder sb;
            Double dBoxDouble;
            int length;
            int i3;
            String string;
            String strOptString4;
            String strOptString5;
            String str10 = "";
            String str11 = "): ";
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            ArrayList arrayList2 = new ArrayList();
            LinkedHashSet linkedHashSet = new LinkedHashSet();
            Object objBoxInt = Boxing.boxInt(0);
            String strSubstringAfterLast$default = StringsKt.substringAfterLast$default(this.$catalogPath, "/", (String) null, 2, (Object) null);
            if (StringsKt.isBlank(strSubstringAfterLast$default)) {
                strSubstringAfterLast$default = null;
            }
            if (strSubstringAfterLast$default == null) {
                strSubstringAfterLast$default = "popularity";
            }
            int i4 = 0;
            while (i4 < this.$maxPages) {
                i4++;
                try {
                    JSONObject jSONObject = new JSONObject();
                    String str12 = this.$catalog;
                    String str13 = this.$catalogPath;
                    String str14 = str11;
                    try {
                        jSONObject.put(TranslationsController.RuntimeTranslation.LANGUAGE, "tr");
                        jSONObject.put("region", "TR");
                        jSONObject.put("catalogId", str12);
                        jSONObject.put("id", str13);
                        jSONObject.put("adult", false);
                        jSONObject.put(FirebaseAnalytics.Event.SEARCH, str10);
                        jSONObject.put("sort", strSubstringAfterLast$default);
                        jSONObject.put("filter", new JSONObject());
                        jSONObject.put("cursor", objBoxInt);
                        jSONObject.put("clientVersion", "3.1.0");
                        Request.Builder builderUrl = new Request.Builder().url(this.$endpoint);
                        RequestBody.Companion companion = RequestBody.INSTANCE;
                        String string2 = jSONObject.toString();
                        Intrinsics.checkNotNullExpressionValue(string2, "toString(...)");
                        Request.Builder builderPost = builderUrl.post(companion.create(string2, MainActivityMediaHubVodKt.JSON_MEDIA_TYPE));
                        String userAgent = this.$source.getUserAgent();
                        if (userAgent == null) {
                            userAgent = "okhttp/4.11.0";
                        } else {
                            if (StringsKt.isBlank(userAgent)) {
                                userAgent = null;
                            }
                            if (userAgent == null) {
                                userAgent = "okhttp/4.11.0";
                            }
                        }
                        Request.Builder builderHeader = builderPost.header("User-Agent", userAgent).header("Accept", "application/json");
                        String str15 = this.$sig;
                        if (str15 != null && !StringsKt.isBlank(str15)) {
                            builderHeader.header("mediahubmx-signature", this.$sig);
                        }
                        String referer = this.$source.getReferer();
                        if (referer != null) {
                            if (StringsKt.isBlank(referer)) {
                                referer = null;
                            }
                            if (referer != null) {
                                builderHeader.header(HttpHeaders.REFERER, referer);
                            }
                        }
                        String origin = this.$source.getOrigin();
                        if (origin != null) {
                            if (StringsKt.isBlank(origin)) {
                                origin = null;
                            }
                            if (origin != null) {
                                builderHeader.header(HttpHeaders.ORIGIN, origin);
                            }
                        }
                        Response responseExecute = MainActivityMediaHubVodKt.getMediaHubHttpClient().newCall(builderHeader.build()).execute();
                        if (!responseExecute.getIsSuccessful()) {
                            Log.w(MainActivityMediaHubVodKt.TAG_MEDIAHUB_VOD, "Katalog isteği başarısız: HTTP " + responseExecute.code() + " (" + this.$catalog + "/" + this.$catalogPath + " p" + i4 + ")");
                            responseExecute.close();
                            return arrayList2;
                        }
                        ResponseBody responseBodyBody = responseExecute.body();
                        String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                        if (strString == null) {
                            strString = str10;
                        }
                        if (!StringsKt.isBlank(strString) && !StringsKt.startsWith$default(strString, "{\"error\"", false, 2, (Object) null)) {
                            JSONObject jSONObject2 = new JSONObject(strString);
                            JSONArray jSONArrayOptJSONArray2 = jSONObject2.optJSONArray(FirebaseAnalytics.Param.ITEMS);
                            if (jSONArrayOptJSONArray2 == null) {
                                jSONArrayOptJSONArray2 = new JSONArray();
                            }
                            if (jSONArrayOptJSONArray2.length() == 0) {
                                break;
                            }
                            int length2 = jSONArrayOptJSONArray2.length();
                            int i5 = 0;
                            while (i5 < length2) {
                                JSONObject jSONObjectOptJSONObject3 = jSONArrayOptJSONArray2.optJSONObject(i5);
                                if (jSONObjectOptJSONObject3 == null) {
                                    str2 = str10;
                                    jSONArray = jSONArrayOptJSONArray2;
                                    obj2 = objBoxInt;
                                } else {
                                    str2 = str10;
                                    JSONObject jSONObjectOptJSONObject4 = jSONObjectOptJSONObject3.optJSONObject("ids");
                                    jSONArray = jSONArrayOptJSONArray2;
                                    if (jSONObjectOptJSONObject4 == null || (strOptString5 = jSONObjectOptJSONObject4.optString("tmdb")) == null) {
                                        if (jSONObjectOptJSONObject4 != null) {
                                            obj2 = objBoxInt;
                                            strOptString = jSONObjectOptJSONObject4.optString("tmdb_id");
                                            if (strOptString != null || StringsKt.isBlank(strOptString)) {
                                            }
                                            if (strOptString != null) {
                                                if (linkedHashSet.add(strOptString)) {
                                                    linkedHashSet = linkedHashSet;
                                                    String strOptString6 = jSONObjectOptJSONObject3.optString("name", "İsimsiz");
                                                    Intrinsics.checkNotNullExpressionValue(strOptString6, "optString(...)");
                                                    String string3 = StringsKt.trim((CharSequence) strOptString6).toString();
                                                    jSONObjectOptJSONObject = jSONObjectOptJSONObject3.optJSONObject("images");
                                                    if (jSONObjectOptJSONObject != null || (strOptString4 = jSONObjectOptJSONObject.optString("poster")) == null || StringsKt.isBlank(strOptString4)) {
                                                        str3 = null;
                                                    } else {
                                                        str3 = strOptString4;
                                                    }
                                                    if (jSONObjectOptJSONObject != null || (strOptString2 = jSONObjectOptJSONObject.optString("backdrop")) == null || StringsKt.isBlank(strOptString2)) {
                                                        strOptString2 = null;
                                                    }
                                                    String strOptString7 = jSONObjectOptJSONObject3.optString("description");
                                                    strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                                    str4 = strOptString2;
                                                    if (strOptString3.length() >= 4) {
                                                        Intrinsics.checkNotNull(strOptString3);
                                                        String strSubstring = strOptString3.substring(0, 4);
                                                        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                                                        str5 = strSubstring;
                                                    } else {
                                                        str5 = null;
                                                    }
                                                    jSONArrayOptJSONArray = jSONObjectOptJSONObject3.optJSONArray("genres");
                                                    arrayList = new ArrayList();
                                                    if (jSONArrayOptJSONArray != null) {
                                                        length = jSONArrayOptJSONArray.length();
                                                        i3 = 0;
                                                        while (i3 < length) {
                                                            int i6 = length;
                                                            String strOptString8 = jSONArrayOptJSONArray.optString(i3);
                                                            Intrinsics.checkNotNullExpressionValue(strOptString8, "optString(...)");
                                                            string = StringsKt.trim((CharSequence) strOptString8).toString();
                                                            if (string.length() > 0) {
                                                                arrayList.add(string);
                                                            }
                                                            i3++;
                                                            length = i6;
                                                        }
                                                    }
                                                    str6 = "Diğer";
                                                    if (arrayList.isEmpty()) {
                                                        strJoinToString$default = "Diğer";
                                                    } else {
                                                        strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                                    }
                                                    str7 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                                    if (str7 != null) {
                                                        str6 = str7;
                                                    }
                                                    jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                                    if (jSONObjectOptJSONObject2 != null) {
                                                        i = length2;
                                                        dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                        if (dBoxDouble.doubleValue() <= FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                            dBoxDouble = null;
                                                        }
                                                        if (dBoxDouble != null) {
                                                            double dDoubleValue = dBoxDouble.doubleValue();
                                                            StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                                                            String str16 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue)}, 1));
                                                            Intrinsics.checkNotNullExpressionValue(str16, "format(...)");
                                                            str8 = str16;
                                                        }
                                                        String strBuildMediaHubVodStreamId = VodStreamIdsKt.buildMediaHubVodStreamId(this.$itemType, strOptString, str6);
                                                        intOrNull = StringsKt.toIntOrNull(strOptString);
                                                        if (intOrNull != null) {
                                                            iAbs = intOrNull.intValue();
                                                        } else {
                                                            iAbs = Math.abs(strOptString.hashCode());
                                                        }
                                                        int i7 = iAbs;
                                                        int id = this.$source.getId();
                                                        String str17 = this.$itemType;
                                                        i2 = i;
                                                        long size = this.$baseTimestamp - ((long) (this.$offset + arrayList2.size()));
                                                        if (str4 == null) {
                                                            str9 = str3;
                                                        } else {
                                                            str9 = str4;
                                                        }
                                                        if (Intrinsics.areEqual(this.$itemType, "series")) {
                                                            sb = new StringBuilder();
                                                            sb.append("tmdb_tv_");
                                                            sb.append(strOptString);
                                                        } else {
                                                            sb = new StringBuilder();
                                                            sb.append("tmdb_movie_");
                                                            sb.append(strOptString);
                                                        }
                                                        arrayList2.add(new VodItem(0, id, strBuildMediaHubVodStreamId, i7, string3, str3, str17, strJoinToString$default, strOptString7, null, "m3u8", size, str5, str8, "MediaHub", null, str9, sb.toString(), null, 262145, null));
                                                    } else {
                                                        i = length2;
                                                    }
                                                    str8 = null;
                                                    String strBuildMediaHubVodStreamId2 = VodStreamIdsKt.buildMediaHubVodStreamId(this.$itemType, strOptString, str6);
                                                    intOrNull = StringsKt.toIntOrNull(strOptString);
                                                    if (intOrNull != null) {
                                                        iAbs = intOrNull.intValue();
                                                    } else {
                                                        iAbs = Math.abs(strOptString.hashCode());
                                                    }
                                                    int i8 = iAbs;
                                                    int id2 = this.$source.getId();
                                                    String str18 = this.$itemType;
                                                    i2 = i;
                                                    long size2 = this.$baseTimestamp - ((long) (this.$offset + arrayList2.size()));
                                                    if (str4 == null) {
                                                        str9 = str3;
                                                    } else {
                                                        str9 = str4;
                                                    }
                                                    if (Intrinsics.areEqual(this.$itemType, "series")) {
                                                        sb = new StringBuilder();
                                                        sb.append("tmdb_tv_");
                                                        sb.append(strOptString);
                                                    } else {
                                                        sb = new StringBuilder();
                                                        sb.append("tmdb_movie_");
                                                        sb.append(strOptString);
                                                    }
                                                    arrayList2.add(new VodItem(0, id2, strBuildMediaHubVodStreamId2, i8, string3, str3, str18, strJoinToString$default, strOptString7, null, "m3u8", size2, str5, str8, "MediaHub", null, str9, sb.toString(), null, 262145, null));
                                                }
                                                i5++;
                                                length2 = i2;
                                                str10 = str2;
                                                jSONArrayOptJSONArray2 = jSONArray;
                                                objBoxInt = obj2;
                                                linkedHashSet = linkedHashSet;
                                                strSubstringAfterLast$default = strSubstringAfterLast$default;
                                            }
                                        } else {
                                            obj2 = objBoxInt;
                                        }
                                        strOptString = null;
                                        if (strOptString != null) {
                                            if (linkedHashSet.add(strOptString)) {
                                                linkedHashSet = linkedHashSet;
                                                String strOptString9 = jSONObjectOptJSONObject3.optString("name", "İsimsiz");
                                                Intrinsics.checkNotNullExpressionValue(strOptString9, "optString(...)");
                                                String string4 = StringsKt.trim((CharSequence) strOptString9).toString();
                                                jSONObjectOptJSONObject = jSONObjectOptJSONObject3.optJSONObject("images");
                                                if (jSONObjectOptJSONObject != null) {
                                                    str3 = null;
                                                } else {
                                                    str3 = null;
                                                }
                                                if (jSONObjectOptJSONObject != null) {
                                                    strOptString2 = null;
                                                } else {
                                                    strOptString2 = null;
                                                }
                                                String strOptString10 = jSONObjectOptJSONObject3.optString("description");
                                                strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                                str4 = strOptString2;
                                                if (strOptString3.length() >= 4) {
                                                    Intrinsics.checkNotNull(strOptString3);
                                                    String strSubstring2 = strOptString3.substring(0, 4);
                                                    Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
                                                    str5 = strSubstring2;
                                                } else {
                                                    str5 = null;
                                                }
                                                jSONArrayOptJSONArray = jSONObjectOptJSONObject3.optJSONArray("genres");
                                                arrayList = new ArrayList();
                                                if (jSONArrayOptJSONArray != null) {
                                                    length = jSONArrayOptJSONArray.length();
                                                    i3 = 0;
                                                    while (i3 < length) {
                                                        int i9 = length;
                                                        String strOptString11 = jSONArrayOptJSONArray.optString(i3);
                                                        Intrinsics.checkNotNullExpressionValue(strOptString11, "optString(...)");
                                                        string = StringsKt.trim((CharSequence) strOptString11).toString();
                                                        if (string.length() > 0) {
                                                            arrayList.add(string);
                                                        }
                                                        i3++;
                                                        length = i9;
                                                    }
                                                }
                                                str6 = "Diğer";
                                                if (arrayList.isEmpty()) {
                                                    strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                                } else {
                                                    strJoinToString$default = "Diğer";
                                                }
                                                str7 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                                if (str7 != null) {
                                                    str6 = str7;
                                                }
                                                jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                                if (jSONObjectOptJSONObject2 != null) {
                                                    i = length2;
                                                    dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                    if (dBoxDouble.doubleValue() <= FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                        dBoxDouble = null;
                                                    }
                                                    if (dBoxDouble != null) {
                                                        double dDoubleValue2 = dBoxDouble.doubleValue();
                                                        StringCompanionObject stringCompanionObject2 = StringCompanionObject.INSTANCE;
                                                        String str19 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue2)}, 1));
                                                        Intrinsics.checkNotNullExpressionValue(str19, "format(...)");
                                                        str8 = str19;
                                                    }
                                                    String strBuildMediaHubVodStreamId3 = VodStreamIdsKt.buildMediaHubVodStreamId(this.$itemType, strOptString, str6);
                                                    intOrNull = StringsKt.toIntOrNull(strOptString);
                                                    if (intOrNull != null) {
                                                        iAbs = intOrNull.intValue();
                                                    } else {
                                                        iAbs = Math.abs(strOptString.hashCode());
                                                    }
                                                    int i10 = iAbs;
                                                    int id3 = this.$source.getId();
                                                    String str110 = this.$itemType;
                                                    i2 = i;
                                                    long size3 = this.$baseTimestamp - ((long) (this.$offset + arrayList2.size()));
                                                    if (str4 == null) {
                                                        str9 = str3;
                                                    } else {
                                                        str9 = str4;
                                                    }
                                                    if (Intrinsics.areEqual(this.$itemType, "series")) {
                                                        sb = new StringBuilder();
                                                        sb.append("tmdb_tv_");
                                                        sb.append(strOptString);
                                                    } else {
                                                        sb = new StringBuilder();
                                                        sb.append("tmdb_movie_");
                                                        sb.append(strOptString);
                                                    }
                                                    arrayList2.add(new VodItem(0, id3, strBuildMediaHubVodStreamId3, i10, string4, str3, str110, strJoinToString$default, strOptString10, null, "m3u8", size3, str5, str8, "MediaHub", null, str9, sb.toString(), null, 262145, null));
                                                } else {
                                                    i = length2;
                                                }
                                                str8 = null;
                                                String strBuildMediaHubVodStreamId4 = VodStreamIdsKt.buildMediaHubVodStreamId(this.$itemType, strOptString, str6);
                                                intOrNull = StringsKt.toIntOrNull(strOptString);
                                                if (intOrNull != null) {
                                                    iAbs = intOrNull.intValue();
                                                } else {
                                                    iAbs = Math.abs(strOptString.hashCode());
                                                }
                                                int i11 = iAbs;
                                                int id4 = this.$source.getId();
                                                String str111 = this.$itemType;
                                                i2 = i;
                                                long size4 = this.$baseTimestamp - ((long) (this.$offset + arrayList2.size()));
                                                if (str4 == null) {
                                                    str9 = str3;
                                                } else {
                                                    str9 = str4;
                                                }
                                                if (Intrinsics.areEqual(this.$itemType, "series")) {
                                                    sb = new StringBuilder();
                                                    sb.append("tmdb_tv_");
                                                    sb.append(strOptString);
                                                } else {
                                                    sb = new StringBuilder();
                                                    sb.append("tmdb_movie_");
                                                    sb.append(strOptString);
                                                }
                                                arrayList2.add(new VodItem(0, id4, strBuildMediaHubVodStreamId4, i11, string4, str3, str111, strJoinToString$default, strOptString10, null, "m3u8", size4, str5, str8, "MediaHub", null, str9, sb.toString(), null, 262145, null));
                                            }
                                            i5++;
                                            length2 = i2;
                                            str10 = str2;
                                            jSONArrayOptJSONArray2 = jSONArray;
                                            objBoxInt = obj2;
                                            linkedHashSet = linkedHashSet;
                                            strSubstringAfterLast$default = strSubstringAfterLast$default;
                                        }
                                    } else {
                                        if (StringsKt.isBlank(strOptString5)) {
                                            strOptString5 = null;
                                        }
                                        if (strOptString5 == null) {
                                            if (jSONObjectOptJSONObject4 != null) {
                                                obj2 = objBoxInt;
                                                strOptString = jSONObjectOptJSONObject4.optString("tmdb_id");
                                                if (strOptString != null) {
                                                }
                                                if (strOptString != null) {
                                                }
                                            } else {
                                                obj2 = objBoxInt;
                                            }
                                            strOptString = null;
                                            if (strOptString != null) {
                                            }
                                        } else {
                                            strOptString = strOptString5;
                                            obj2 = objBoxInt;
                                        }
                                        if (linkedHashSet.add(strOptString)) {
                                            linkedHashSet = linkedHashSet;
                                            String strOptString12 = jSONObjectOptJSONObject3.optString("name", "İsimsiz");
                                            Intrinsics.checkNotNullExpressionValue(strOptString12, "optString(...)");
                                            String string5 = StringsKt.trim((CharSequence) strOptString12).toString();
                                            jSONObjectOptJSONObject = jSONObjectOptJSONObject3.optJSONObject("images");
                                            if (jSONObjectOptJSONObject != null) {
                                                str3 = null;
                                            } else {
                                                str3 = null;
                                            }
                                            if (jSONObjectOptJSONObject != null) {
                                                strOptString2 = null;
                                            } else {
                                                strOptString2 = null;
                                            }
                                            String strOptString13 = jSONObjectOptJSONObject3.optString("description");
                                            strOptString3 = jSONObjectOptJSONObject3.optString("releaseDate");
                                            str4 = strOptString2;
                                            if (strOptString3.length() >= 4) {
                                                Intrinsics.checkNotNull(strOptString3);
                                                String strSubstring3 = strOptString3.substring(0, 4);
                                                Intrinsics.checkNotNullExpressionValue(strSubstring3, "substring(...)");
                                                str5 = strSubstring3;
                                            } else {
                                                str5 = null;
                                            }
                                            jSONArrayOptJSONArray = jSONObjectOptJSONObject3.optJSONArray("genres");
                                            arrayList = new ArrayList();
                                            if (jSONArrayOptJSONArray != null) {
                                                length = jSONArrayOptJSONArray.length();
                                                i3 = 0;
                                                while (i3 < length) {
                                                    int i12 = length;
                                                    String strOptString14 = jSONArrayOptJSONArray.optString(i3);
                                                    Intrinsics.checkNotNullExpressionValue(strOptString14, "optString(...)");
                                                    string = StringsKt.trim((CharSequence) strOptString14).toString();
                                                    if (string.length() > 0) {
                                                        arrayList.add(string);
                                                    }
                                                    i3++;
                                                    length = i12;
                                                }
                                            }
                                            str6 = "Diğer";
                                            if (arrayList.isEmpty()) {
                                                strJoinToString$default = CollectionsKt.joinToString$default(arrayList, ", ", null, null, 0, null, null, 62, null);
                                            } else {
                                                strJoinToString$default = "Diğer";
                                            }
                                            str7 = (String) CollectionsKt.firstOrNull((List) arrayList);
                                            if (str7 != null) {
                                                str6 = str7;
                                            }
                                            jSONObjectOptJSONObject2 = jSONObjectOptJSONObject3.optJSONObject("ratings");
                                            if (jSONObjectOptJSONObject2 != null) {
                                                i = length2;
                                                dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject2.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                if (dBoxDouble.doubleValue() <= FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                    dBoxDouble = null;
                                                }
                                                if (dBoxDouble != null) {
                                                    double dDoubleValue3 = dBoxDouble.doubleValue();
                                                    StringCompanionObject stringCompanionObject3 = StringCompanionObject.INSTANCE;
                                                    String str112 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue3)}, 1));
                                                    Intrinsics.checkNotNullExpressionValue(str112, "format(...)");
                                                    str8 = str112;
                                                }
                                                String strBuildMediaHubVodStreamId5 = VodStreamIdsKt.buildMediaHubVodStreamId(this.$itemType, strOptString, str6);
                                                intOrNull = StringsKt.toIntOrNull(strOptString);
                                                if (intOrNull != null) {
                                                    iAbs = intOrNull.intValue();
                                                } else {
                                                    iAbs = Math.abs(strOptString.hashCode());
                                                }
                                                int i13 = iAbs;
                                                int id5 = this.$source.getId();
                                                String str113 = this.$itemType;
                                                i2 = i;
                                                long size5 = this.$baseTimestamp - ((long) (this.$offset + arrayList2.size()));
                                                if (str4 == null) {
                                                    str9 = str3;
                                                } else {
                                                    str9 = str4;
                                                }
                                                if (Intrinsics.areEqual(this.$itemType, "series")) {
                                                    sb = new StringBuilder();
                                                    sb.append("tmdb_tv_");
                                                    sb.append(strOptString);
                                                } else {
                                                    sb = new StringBuilder();
                                                    sb.append("tmdb_movie_");
                                                    sb.append(strOptString);
                                                }
                                                arrayList2.add(new VodItem(0, id5, strBuildMediaHubVodStreamId5, i13, string5, str3, str113, strJoinToString$default, strOptString13, null, "m3u8", size5, str5, str8, "MediaHub", null, str9, sb.toString(), null, 262145, null));
                                            } else {
                                                i = length2;
                                            }
                                            str8 = null;
                                            String strBuildMediaHubVodStreamId6 = VodStreamIdsKt.buildMediaHubVodStreamId(this.$itemType, strOptString, str6);
                                            intOrNull = StringsKt.toIntOrNull(strOptString);
                                            if (intOrNull != null) {
                                                iAbs = intOrNull.intValue();
                                            } else {
                                                iAbs = Math.abs(strOptString.hashCode());
                                            }
                                            int i14 = iAbs;
                                            int id6 = this.$source.getId();
                                            String str114 = this.$itemType;
                                            i2 = i;
                                            long size6 = this.$baseTimestamp - ((long) (this.$offset + arrayList2.size()));
                                            if (str4 == null) {
                                                str9 = str3;
                                            } else {
                                                str9 = str4;
                                            }
                                            if (Intrinsics.areEqual(this.$itemType, "series")) {
                                                sb = new StringBuilder();
                                                sb.append("tmdb_tv_");
                                                sb.append(strOptString);
                                            } else {
                                                sb = new StringBuilder();
                                                sb.append("tmdb_movie_");
                                                sb.append(strOptString);
                                            }
                                            arrayList2.add(new VodItem(0, id6, strBuildMediaHubVodStreamId6, i14, string5, str3, str114, strJoinToString$default, strOptString13, null, "m3u8", size6, str5, str8, "MediaHub", null, str9, sb.toString(), null, 262145, null));
                                        }
                                        i5++;
                                        length2 = i2;
                                        str10 = str2;
                                        jSONArrayOptJSONArray2 = jSONArray;
                                        objBoxInt = obj2;
                                        linkedHashSet = linkedHashSet;
                                        strSubstringAfterLast$default = strSubstringAfterLast$default;
                                    }
                                }
                                i5 = i5;
                                i2 = length2;
                                i5++;
                                length2 = i2;
                                str10 = str2;
                                jSONArrayOptJSONArray2 = jSONArray;
                                objBoxInt = obj2;
                                linkedHashSet = linkedHashSet;
                                strSubstringAfterLast$default = strSubstringAfterLast$default;
                            }
                            String str20 = str10;
                            LinkedHashSet linkedHashSet2 = linkedHashSet;
                            Object obj3 = objBoxInt;
                            String str21 = strSubstringAfterLast$default;
                            objBoxInt = jSONObject2.opt("nextCursor");
                            if (objBoxInt == null || Intrinsics.areEqual(objBoxInt, JSONObject.NULL) || StringsKt.isBlank(objBoxInt.toString()) || Intrinsics.areEqual(objBoxInt.toString(), obj3.toString())) {
                                break;
                                break;
                                break;
                                break;
                            }
                            str11 = str14;
                            str10 = str20;
                            linkedHashSet = linkedHashSet2;
                            strSubstringAfterLast$default = str21;
                        }
                        String str22 = this.$catalog;
                        String str23 = this.$catalogPath;
                        StringBuilder sb2 = new StringBuilder();
                        sb2.append("Katalog yanıt hatası (");
                        sb2.append(str22);
                        sb2.append("/");
                        sb2.append(str23);
                        sb2.append(" p");
                        sb2.append(i4);
                        str = str14;
                        try {
                            sb2.append(str);
                            sb2.append(strString);
                            Log.w(MainActivityMediaHubVodKt.TAG_MEDIAHUB_VOD, sb2.toString());
                            return arrayList2;
                        } catch (Exception e) {
                            e = e;
                            Log.e(MainActivityMediaHubVodKt.TAG_MEDIAHUB_VOD, "Katalog sayfası hatası (" + this.$catalog + "/" + this.$catalogPath + " p" + i4 + str + e.getMessage(), e);
                            return arrayList2;
                        }
                    } catch (Exception e2) {
                        e = e2;
                        str = str14;
                    }
                } catch (Exception e3) {
                    e = e3;
                    str = str11;
                }
            }
            return arrayList2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Object fetchCatalogItems(String str, String str2, String str3, String str4, VodSource vodSource, String str5, long j, int i, int i2, Continuation<? super List<VodItem>> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(str3, i2, str, vodSource, str5, str2, str4, j, i, null), continuation);
    }

    public static /* synthetic */ Object fetchMediaHubMovieInfo$default(MainActivity mainActivity, VodSource vodSource, String str, String str2, Continuation continuation, int i, Object obj) {
        if ((i & 4) != 0) {
            str2 = null;
        }
        return fetchMediaHubMovieInfo(mainActivity, vodSource, str, str2, continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityMediaHubVod.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/MovieInfo;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMediaHubVodKt$fetchMediaHubMovieInfo$2", f = "MainActivityMediaHubVod.kt", i = {0, 0, 0, 0}, l = {636}, m = "invokeSuspend", n = {"$this$withContext", "tmdbId", "serverUrl", "v2Result"}, s = {"L$0", "L$1", "L$2", "L$3"}, v = 1)
    static final class C06222 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super MovieInfo>, Object> {
        final /* synthetic */ String $movieName;
        final /* synthetic */ VodSource $source;
        final /* synthetic */ String $streamId;
        final /* synthetic */ MainActivity $this_fetchMediaHubMovieInfo;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06222(String str, VodSource vodSource, String str2, MainActivity mainActivity, Continuation<? super C06222> continuation) {
            super(2, continuation);
            this.$streamId = str;
            this.$source = vodSource;
            this.$movieName = str2;
            this.$this_fetchMediaHubMovieInfo = mainActivity;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06222 c06222 = new C06222(this.$streamId, this.$source, this.$movieName, this.$this_fetchMediaHubMovieInfo, continuation);
            c06222.L$0 = obj;
            return c06222;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super MovieInfo> continuation) {
            return ((C06222) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:100:0x0223 A[Catch: all -> 0x02cd, TryCatch #6 {all -> 0x02cd, blocks: (B:98:0x021d, B:100:0x0223, B:102:0x022c, B:108:0x024f, B:105:0x0237, B:111:0x025a, B:116:0x026e, B:120:0x027d, B:125:0x028c, B:128:0x02af, B:132:0x02be), top: B:303:0x021d }] */
        /* JADX WARN: Code duplicated, block: B:102:0x022c A[Catch: all -> 0x02cd, TryCatch #6 {all -> 0x02cd, blocks: (B:98:0x021d, B:100:0x0223, B:102:0x022c, B:108:0x024f, B:105:0x0237, B:111:0x025a, B:116:0x026e, B:120:0x027d, B:125:0x028c, B:128:0x02af, B:132:0x02be), top: B:303:0x021d }] */
        /* JADX WARN: Code duplicated, block: B:104:0x0234  */
        /* JADX WARN: Code duplicated, block: B:105:0x0237 A[Catch: all -> 0x02cd, TryCatch #6 {all -> 0x02cd, blocks: (B:98:0x021d, B:100:0x0223, B:102:0x022c, B:108:0x024f, B:105:0x0237, B:111:0x025a, B:116:0x026e, B:120:0x027d, B:125:0x028c, B:128:0x02af, B:132:0x02be), top: B:303:0x021d }] */
        /* JADX WARN: Code duplicated, block: B:109:0x0256  */
        /* JADX WARN: Code duplicated, block: B:113:0x0267  */
        /* JADX WARN: Code duplicated, block: B:114:0x026a  */
        /* JADX WARN: Code duplicated, block: B:116:0x026e A[Catch: all -> 0x02cd, TryCatch #6 {all -> 0x02cd, blocks: (B:98:0x021d, B:100:0x0223, B:102:0x022c, B:108:0x024f, B:105:0x0237, B:111:0x025a, B:116:0x026e, B:120:0x027d, B:125:0x028c, B:128:0x02af, B:132:0x02be), top: B:303:0x021d }] */
        /* JADX WARN: Code duplicated, block: B:119:0x027b  */
        /* JADX WARN: Code duplicated, block: B:122:0x0287  */
        /* JADX WARN: Code duplicated, block: B:123:0x0288  */
        /* JADX WARN: Code duplicated, block: B:125:0x028c A[Catch: all -> 0x02cd, TryCatch #6 {all -> 0x02cd, blocks: (B:98:0x021d, B:100:0x0223, B:102:0x022c, B:108:0x024f, B:105:0x0237, B:111:0x025a, B:116:0x026e, B:120:0x027d, B:125:0x028c, B:128:0x02af, B:132:0x02be), top: B:303:0x021d }] */
        /* JADX WARN: Code duplicated, block: B:126:0x02ab  */
        /* JADX WARN: Code duplicated, block: B:128:0x02af A[Catch: all -> 0x02cd, TryCatch #6 {all -> 0x02cd, blocks: (B:98:0x021d, B:100:0x0223, B:102:0x022c, B:108:0x024f, B:105:0x0237, B:111:0x025a, B:116:0x026e, B:120:0x027d, B:125:0x028c, B:128:0x02af, B:132:0x02be), top: B:303:0x021d }] */
        /* JADX WARN: Code duplicated, block: B:131:0x02bc  */
        /* JADX WARN: Code duplicated, block: B:165:0x032b  */
        /* JADX WARN: Code duplicated, block: B:168:0x0330 A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:169:0x0331  */
        /* JADX WARN: Code duplicated, block: B:171:0x0335  */
        /* JADX WARN: Code duplicated, block: B:174:0x033f  */
        /* JADX WARN: Code duplicated, block: B:177:0x0343  */
        /* JADX WARN: Code duplicated, block: B:180:0x037c A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:181:0x037d  */
        /* JADX WARN: Code duplicated, block: B:184:0x0385  */
        /* JADX WARN: Code duplicated, block: B:185:0x038f  */
        /* JADX WARN: Code duplicated, block: B:190:0x03ba A[Catch: Exception -> 0x05ec, TRY_ENTER, TryCatch #1 {Exception -> 0x05ec, blocks: (B:187:0x03aa, B:190:0x03ba, B:192:0x03cf, B:194:0x03ec, B:195:0x03ef, B:197:0x0434, B:200:0x043b, B:201:0x0440, B:203:0x0456, B:191:0x03c9), top: B:296:0x03aa }] */
        /* JADX WARN: Code duplicated, block: B:191:0x03c9 A[Catch: Exception -> 0x05ec, TryCatch #1 {Exception -> 0x05ec, blocks: (B:187:0x03aa, B:190:0x03ba, B:192:0x03cf, B:194:0x03ec, B:195:0x03ef, B:197:0x0434, B:200:0x043b, B:201:0x0440, B:203:0x0456, B:191:0x03c9), top: B:296:0x03aa }] */
        /* JADX WARN: Code duplicated, block: B:194:0x03ec A[Catch: Exception -> 0x05ec, TryCatch #1 {Exception -> 0x05ec, blocks: (B:187:0x03aa, B:190:0x03ba, B:192:0x03cf, B:194:0x03ec, B:195:0x03ef, B:197:0x0434, B:200:0x043b, B:201:0x0440, B:203:0x0456, B:191:0x03c9), top: B:296:0x03aa }] */
        /* JADX WARN: Code duplicated, block: B:197:0x0434 A[Catch: Exception -> 0x05ec, TryCatch #1 {Exception -> 0x05ec, blocks: (B:187:0x03aa, B:190:0x03ba, B:192:0x03cf, B:194:0x03ec, B:195:0x03ef, B:197:0x0434, B:200:0x043b, B:201:0x0440, B:203:0x0456, B:191:0x03c9), top: B:296:0x03aa }] */
        /* JADX WARN: Code duplicated, block: B:203:0x0456 A[Catch: Exception -> 0x05ec, TRY_LEAVE, TryCatch #1 {Exception -> 0x05ec, blocks: (B:187:0x03aa, B:190:0x03ba, B:192:0x03cf, B:194:0x03ec, B:195:0x03ef, B:197:0x0434, B:200:0x043b, B:201:0x0440, B:203:0x0456, B:191:0x03c9), top: B:296:0x03aa }] */
        /* JADX WARN: Code duplicated, block: B:207:0x0476 A[Catch: Exception -> 0x05ea, TryCatch #3 {Exception -> 0x05ea, blocks: (B:205:0x046d, B:207:0x0476, B:209:0x047e, B:213:0x0488, B:215:0x0491, B:218:0x049c, B:220:0x04a7, B:223:0x04af, B:225:0x04b5, B:227:0x04c3, B:232:0x04dc, B:234:0x04fa, B:236:0x0507, B:238:0x050e, B:240:0x0514, B:243:0x051e, B:245:0x052a, B:246:0x052d, B:242:0x051a, B:247:0x0530, B:251:0x0544, B:253:0x054c, B:255:0x0552, B:261:0x056e, B:258:0x0559, B:263:0x0572, B:268:0x0585, B:272:0x0591, B:277:0x059e, B:280:0x05bb, B:284:0x05c7, B:285:0x05d3), top: B:299:0x0454 }] */
        /* JADX WARN: Code duplicated, block: B:209:0x047e A[Catch: Exception -> 0x05ea, TryCatch #3 {Exception -> 0x05ea, blocks: (B:205:0x046d, B:207:0x0476, B:209:0x047e, B:213:0x0488, B:215:0x0491, B:218:0x049c, B:220:0x04a7, B:223:0x04af, B:225:0x04b5, B:227:0x04c3, B:232:0x04dc, B:234:0x04fa, B:236:0x0507, B:238:0x050e, B:240:0x0514, B:243:0x051e, B:245:0x052a, B:246:0x052d, B:242:0x051a, B:247:0x0530, B:251:0x0544, B:253:0x054c, B:255:0x0552, B:261:0x056e, B:258:0x0559, B:263:0x0572, B:268:0x0585, B:272:0x0591, B:277:0x059e, B:280:0x05bb, B:284:0x05c7, B:285:0x05d3), top: B:299:0x0454 }] */
        /* JADX WARN: Code duplicated, block: B:210:0x0483  */
        /* JADX WARN: Code duplicated, block: B:212:0x0486  */
        /* JADX WARN: Code duplicated, block: B:215:0x0491 A[Catch: Exception -> 0x05ea, TryCatch #3 {Exception -> 0x05ea, blocks: (B:205:0x046d, B:207:0x0476, B:209:0x047e, B:213:0x0488, B:215:0x0491, B:218:0x049c, B:220:0x04a7, B:223:0x04af, B:225:0x04b5, B:227:0x04c3, B:232:0x04dc, B:234:0x04fa, B:236:0x0507, B:238:0x050e, B:240:0x0514, B:243:0x051e, B:245:0x052a, B:246:0x052d, B:242:0x051a, B:247:0x0530, B:251:0x0544, B:253:0x054c, B:255:0x0552, B:261:0x056e, B:258:0x0559, B:263:0x0572, B:268:0x0585, B:272:0x0591, B:277:0x059e, B:280:0x05bb, B:284:0x05c7, B:285:0x05d3), top: B:299:0x0454 }] */
        /* JADX WARN: Code duplicated, block: B:217:0x049a  */
        /* JADX WARN: Code duplicated, block: B:218:0x049c A[Catch: Exception -> 0x05ea, TryCatch #3 {Exception -> 0x05ea, blocks: (B:205:0x046d, B:207:0x0476, B:209:0x047e, B:213:0x0488, B:215:0x0491, B:218:0x049c, B:220:0x04a7, B:223:0x04af, B:225:0x04b5, B:227:0x04c3, B:232:0x04dc, B:234:0x04fa, B:236:0x0507, B:238:0x050e, B:240:0x0514, B:243:0x051e, B:245:0x052a, B:246:0x052d, B:242:0x051a, B:247:0x0530, B:251:0x0544, B:253:0x054c, B:255:0x0552, B:261:0x056e, B:258:0x0559, B:263:0x0572, B:268:0x0585, B:272:0x0591, B:277:0x059e, B:280:0x05bb, B:284:0x05c7, B:285:0x05d3), top: B:299:0x0454 }] */
        /* JADX WARN: Code duplicated, block: B:220:0x04a7 A[Catch: Exception -> 0x05ea, TryCatch #3 {Exception -> 0x05ea, blocks: (B:205:0x046d, B:207:0x0476, B:209:0x047e, B:213:0x0488, B:215:0x0491, B:218:0x049c, B:220:0x04a7, B:223:0x04af, B:225:0x04b5, B:227:0x04c3, B:232:0x04dc, B:234:0x04fa, B:236:0x0507, B:238:0x050e, B:240:0x0514, B:243:0x051e, B:245:0x052a, B:246:0x052d, B:242:0x051a, B:247:0x0530, B:251:0x0544, B:253:0x054c, B:255:0x0552, B:261:0x056e, B:258:0x0559, B:263:0x0572, B:268:0x0585, B:272:0x0591, B:277:0x059e, B:280:0x05bb, B:284:0x05c7, B:285:0x05d3), top: B:299:0x0454 }] */
        /* JADX WARN: Code duplicated, block: B:221:0x04ac  */
        /* JADX WARN: Code duplicated, block: B:223:0x04af A[Catch: Exception -> 0x05ea, TryCatch #3 {Exception -> 0x05ea, blocks: (B:205:0x046d, B:207:0x0476, B:209:0x047e, B:213:0x0488, B:215:0x0491, B:218:0x049c, B:220:0x04a7, B:223:0x04af, B:225:0x04b5, B:227:0x04c3, B:232:0x04dc, B:234:0x04fa, B:236:0x0507, B:238:0x050e, B:240:0x0514, B:243:0x051e, B:245:0x052a, B:246:0x052d, B:242:0x051a, B:247:0x0530, B:251:0x0544, B:253:0x054c, B:255:0x0552, B:261:0x056e, B:258:0x0559, B:263:0x0572, B:268:0x0585, B:272:0x0591, B:277:0x059e, B:280:0x05bb, B:284:0x05c7, B:285:0x05d3), top: B:299:0x0454 }] */
        /* JADX WARN: Code duplicated, block: B:224:0x04b4  */
        /* JADX WARN: Code duplicated, block: B:227:0x04c3 A[Catch: Exception -> 0x05ea, TryCatch #3 {Exception -> 0x05ea, blocks: (B:205:0x046d, B:207:0x0476, B:209:0x047e, B:213:0x0488, B:215:0x0491, B:218:0x049c, B:220:0x04a7, B:223:0x04af, B:225:0x04b5, B:227:0x04c3, B:232:0x04dc, B:234:0x04fa, B:236:0x0507, B:238:0x050e, B:240:0x0514, B:243:0x051e, B:245:0x052a, B:246:0x052d, B:242:0x051a, B:247:0x0530, B:251:0x0544, B:253:0x054c, B:255:0x0552, B:261:0x056e, B:258:0x0559, B:263:0x0572, B:268:0x0585, B:272:0x0591, B:277:0x059e, B:280:0x05bb, B:284:0x05c7, B:285:0x05d3), top: B:299:0x0454 }] */
        /* JADX WARN: Code duplicated, block: B:229:0x04d8  */
        /* JADX WARN: Code duplicated, block: B:230:0x04d9  */
        /* JADX WARN: Code duplicated, block: B:232:0x04dc A[Catch: Exception -> 0x05ea, TryCatch #3 {Exception -> 0x05ea, blocks: (B:205:0x046d, B:207:0x0476, B:209:0x047e, B:213:0x0488, B:215:0x0491, B:218:0x049c, B:220:0x04a7, B:223:0x04af, B:225:0x04b5, B:227:0x04c3, B:232:0x04dc, B:234:0x04fa, B:236:0x0507, B:238:0x050e, B:240:0x0514, B:243:0x051e, B:245:0x052a, B:246:0x052d, B:242:0x051a, B:247:0x0530, B:251:0x0544, B:253:0x054c, B:255:0x0552, B:261:0x056e, B:258:0x0559, B:263:0x0572, B:268:0x0585, B:272:0x0591, B:277:0x059e, B:280:0x05bb, B:284:0x05c7, B:285:0x05d3), top: B:299:0x0454 }] */
        /* JADX WARN: Code duplicated, block: B:233:0x04f9  */
        /* JADX WARN: Code duplicated, block: B:236:0x0507 A[Catch: Exception -> 0x05ea, TryCatch #3 {Exception -> 0x05ea, blocks: (B:205:0x046d, B:207:0x0476, B:209:0x047e, B:213:0x0488, B:215:0x0491, B:218:0x049c, B:220:0x04a7, B:223:0x04af, B:225:0x04b5, B:227:0x04c3, B:232:0x04dc, B:234:0x04fa, B:236:0x0507, B:238:0x050e, B:240:0x0514, B:243:0x051e, B:245:0x052a, B:246:0x052d, B:242:0x051a, B:247:0x0530, B:251:0x0544, B:253:0x054c, B:255:0x0552, B:261:0x056e, B:258:0x0559, B:263:0x0572, B:268:0x0585, B:272:0x0591, B:277:0x059e, B:280:0x05bb, B:284:0x05c7, B:285:0x05d3), top: B:299:0x0454 }] */
        /* JADX WARN: Code duplicated, block: B:238:0x050e A[Catch: Exception -> 0x05ea, TryCatch #3 {Exception -> 0x05ea, blocks: (B:205:0x046d, B:207:0x0476, B:209:0x047e, B:213:0x0488, B:215:0x0491, B:218:0x049c, B:220:0x04a7, B:223:0x04af, B:225:0x04b5, B:227:0x04c3, B:232:0x04dc, B:234:0x04fa, B:236:0x0507, B:238:0x050e, B:240:0x0514, B:243:0x051e, B:245:0x052a, B:246:0x052d, B:242:0x051a, B:247:0x0530, B:251:0x0544, B:253:0x054c, B:255:0x0552, B:261:0x056e, B:258:0x0559, B:263:0x0572, B:268:0x0585, B:272:0x0591, B:277:0x059e, B:280:0x05bb, B:284:0x05c7, B:285:0x05d3), top: B:299:0x0454 }] */
        /* JADX WARN: Code duplicated, block: B:240:0x0514 A[Catch: Exception -> 0x05ea, TryCatch #3 {Exception -> 0x05ea, blocks: (B:205:0x046d, B:207:0x0476, B:209:0x047e, B:213:0x0488, B:215:0x0491, B:218:0x049c, B:220:0x04a7, B:223:0x04af, B:225:0x04b5, B:227:0x04c3, B:232:0x04dc, B:234:0x04fa, B:236:0x0507, B:238:0x050e, B:240:0x0514, B:243:0x051e, B:245:0x052a, B:246:0x052d, B:242:0x051a, B:247:0x0530, B:251:0x0544, B:253:0x054c, B:255:0x0552, B:261:0x056e, B:258:0x0559, B:263:0x0572, B:268:0x0585, B:272:0x0591, B:277:0x059e, B:280:0x05bb, B:284:0x05c7, B:285:0x05d3), top: B:299:0x0454 }] */
        /* JADX WARN: Code duplicated, block: B:242:0x051a A[Catch: Exception -> 0x05ea, TryCatch #3 {Exception -> 0x05ea, blocks: (B:205:0x046d, B:207:0x0476, B:209:0x047e, B:213:0x0488, B:215:0x0491, B:218:0x049c, B:220:0x04a7, B:223:0x04af, B:225:0x04b5, B:227:0x04c3, B:232:0x04dc, B:234:0x04fa, B:236:0x0507, B:238:0x050e, B:240:0x0514, B:243:0x051e, B:245:0x052a, B:246:0x052d, B:242:0x051a, B:247:0x0530, B:251:0x0544, B:253:0x054c, B:255:0x0552, B:261:0x056e, B:258:0x0559, B:263:0x0572, B:268:0x0585, B:272:0x0591, B:277:0x059e, B:280:0x05bb, B:284:0x05c7, B:285:0x05d3), top: B:299:0x0454 }] */
        /* JADX WARN: Code duplicated, block: B:245:0x052a A[Catch: Exception -> 0x05ea, TryCatch #3 {Exception -> 0x05ea, blocks: (B:205:0x046d, B:207:0x0476, B:209:0x047e, B:213:0x0488, B:215:0x0491, B:218:0x049c, B:220:0x04a7, B:223:0x04af, B:225:0x04b5, B:227:0x04c3, B:232:0x04dc, B:234:0x04fa, B:236:0x0507, B:238:0x050e, B:240:0x0514, B:243:0x051e, B:245:0x052a, B:246:0x052d, B:242:0x051a, B:247:0x0530, B:251:0x0544, B:253:0x054c, B:255:0x0552, B:261:0x056e, B:258:0x0559, B:263:0x0572, B:268:0x0585, B:272:0x0591, B:277:0x059e, B:280:0x05bb, B:284:0x05c7, B:285:0x05d3), top: B:299:0x0454 }] */
        /* JADX WARN: Code duplicated, block: B:249:0x0542  */
        /* JADX WARN: Code duplicated, block: B:250:0x0543  */
        /* JADX WARN: Code duplicated, block: B:253:0x054c A[Catch: Exception -> 0x05ea, TryCatch #3 {Exception -> 0x05ea, blocks: (B:205:0x046d, B:207:0x0476, B:209:0x047e, B:213:0x0488, B:215:0x0491, B:218:0x049c, B:220:0x04a7, B:223:0x04af, B:225:0x04b5, B:227:0x04c3, B:232:0x04dc, B:234:0x04fa, B:236:0x0507, B:238:0x050e, B:240:0x0514, B:243:0x051e, B:245:0x052a, B:246:0x052d, B:242:0x051a, B:247:0x0530, B:251:0x0544, B:253:0x054c, B:255:0x0552, B:261:0x056e, B:258:0x0559, B:263:0x0572, B:268:0x0585, B:272:0x0591, B:277:0x059e, B:280:0x05bb, B:284:0x05c7, B:285:0x05d3), top: B:299:0x0454 }] */
        /* JADX WARN: Code duplicated, block: B:255:0x0552 A[Catch: Exception -> 0x05ea, TryCatch #3 {Exception -> 0x05ea, blocks: (B:205:0x046d, B:207:0x0476, B:209:0x047e, B:213:0x0488, B:215:0x0491, B:218:0x049c, B:220:0x04a7, B:223:0x04af, B:225:0x04b5, B:227:0x04c3, B:232:0x04dc, B:234:0x04fa, B:236:0x0507, B:238:0x050e, B:240:0x0514, B:243:0x051e, B:245:0x052a, B:246:0x052d, B:242:0x051a, B:247:0x0530, B:251:0x0544, B:253:0x054c, B:255:0x0552, B:261:0x056e, B:258:0x0559, B:263:0x0572, B:268:0x0585, B:272:0x0591, B:277:0x059e, B:280:0x05bb, B:284:0x05c7, B:285:0x05d3), top: B:299:0x0454 }] */
        /* JADX WARN: Code duplicated, block: B:257:0x0558  */
        /* JADX WARN: Code duplicated, block: B:258:0x0559 A[Catch: Exception -> 0x05ea, TryCatch #3 {Exception -> 0x05ea, blocks: (B:205:0x046d, B:207:0x0476, B:209:0x047e, B:213:0x0488, B:215:0x0491, B:218:0x049c, B:220:0x04a7, B:223:0x04af, B:225:0x04b5, B:227:0x04c3, B:232:0x04dc, B:234:0x04fa, B:236:0x0507, B:238:0x050e, B:240:0x0514, B:243:0x051e, B:245:0x052a, B:246:0x052d, B:242:0x051a, B:247:0x0530, B:251:0x0544, B:253:0x054c, B:255:0x0552, B:261:0x056e, B:258:0x0559, B:263:0x0572, B:268:0x0585, B:272:0x0591, B:277:0x059e, B:280:0x05bb, B:284:0x05c7, B:285:0x05d3), top: B:299:0x0454 }] */
        /* JADX WARN: Code duplicated, block: B:262:0x0571 A[EDGE_INSN: B:262:0x0571->B:263:0x0572 BREAK  A[LOOP:1: B:254:0x0550->B:261:0x056e]] */
        /* JADX WARN: Code duplicated, block: B:265:0x057e  */
        /* JADX WARN: Code duplicated, block: B:266:0x0581  */
        /* JADX WARN: Code duplicated, block: B:268:0x0585 A[Catch: Exception -> 0x05ea, TryCatch #3 {Exception -> 0x05ea, blocks: (B:205:0x046d, B:207:0x0476, B:209:0x047e, B:213:0x0488, B:215:0x0491, B:218:0x049c, B:220:0x04a7, B:223:0x04af, B:225:0x04b5, B:227:0x04c3, B:232:0x04dc, B:234:0x04fa, B:236:0x0507, B:238:0x050e, B:240:0x0514, B:243:0x051e, B:245:0x052a, B:246:0x052d, B:242:0x051a, B:247:0x0530, B:251:0x0544, B:253:0x054c, B:255:0x0552, B:261:0x056e, B:258:0x0559, B:263:0x0572, B:268:0x0585, B:272:0x0591, B:277:0x059e, B:280:0x05bb, B:284:0x05c7, B:285:0x05d3), top: B:299:0x0454 }] */
        /* JADX WARN: Code duplicated, block: B:271:0x0590  */
        /* JADX WARN: Code duplicated, block: B:274:0x059a  */
        /* JADX WARN: Code duplicated, block: B:275:0x059b  */
        /* JADX WARN: Code duplicated, block: B:277:0x059e A[Catch: Exception -> 0x05ea, TryCatch #3 {Exception -> 0x05ea, blocks: (B:205:0x046d, B:207:0x0476, B:209:0x047e, B:213:0x0488, B:215:0x0491, B:218:0x049c, B:220:0x04a7, B:223:0x04af, B:225:0x04b5, B:227:0x04c3, B:232:0x04dc, B:234:0x04fa, B:236:0x0507, B:238:0x050e, B:240:0x0514, B:243:0x051e, B:245:0x052a, B:246:0x052d, B:242:0x051a, B:247:0x0530, B:251:0x0544, B:253:0x054c, B:255:0x0552, B:261:0x056e, B:258:0x0559, B:263:0x0572, B:268:0x0585, B:272:0x0591, B:277:0x059e, B:280:0x05bb, B:284:0x05c7, B:285:0x05d3), top: B:299:0x0454 }] */
        /* JADX WARN: Code duplicated, block: B:278:0x05b7  */
        /* JADX WARN: Code duplicated, block: B:280:0x05bb A[Catch: Exception -> 0x05ea, TryCatch #3 {Exception -> 0x05ea, blocks: (B:205:0x046d, B:207:0x0476, B:209:0x047e, B:213:0x0488, B:215:0x0491, B:218:0x049c, B:220:0x04a7, B:223:0x04af, B:225:0x04b5, B:227:0x04c3, B:232:0x04dc, B:234:0x04fa, B:236:0x0507, B:238:0x050e, B:240:0x0514, B:243:0x051e, B:245:0x052a, B:246:0x052d, B:242:0x051a, B:247:0x0530, B:251:0x0544, B:253:0x054c, B:255:0x0552, B:261:0x056e, B:258:0x0559, B:263:0x0572, B:268:0x0585, B:272:0x0591, B:277:0x059e, B:280:0x05bb, B:284:0x05c7, B:285:0x05d3), top: B:299:0x0454 }] */
        /* JADX WARN: Code duplicated, block: B:283:0x05c6  */
        /* JADX WARN: Code duplicated, block: B:321:0x052d A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:322:0x056c A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:323:0x0571 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:325:0x056e A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:328:0x01d8 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:329:0x0258 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:330:0x024c A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:332:0x024f A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:53:0x0156  */
        /* JADX WARN: Code duplicated, block: B:56:0x0170  */
        /* JADX WARN: Code duplicated, block: B:57:0x0171  */
        /* JADX WARN: Code duplicated, block: B:59:0x0174 A[Catch: all -> 0x0193, TRY_LEAVE, TryCatch #10 {all -> 0x0193, blocks: (B:54:0x015c, B:59:0x0174), top: B:311:0x015c }] */
        /* JADX WARN: Code duplicated, block: B:63:0x0196  */
        /* JADX WARN: Code duplicated, block: B:68:0x01ab  */
        /* JADX WARN: Code duplicated, block: B:71:0x01b6 A[Catch: all -> 0x01dd, TryCatch #12 {all -> 0x01dd, blocks: (B:69:0x01ad, B:71:0x01b6, B:73:0x01be, B:76:0x01c8, B:78:0x01d5, B:75:0x01c4, B:86:0x01f0, B:88:0x01f6), top: B:315:0x01ad }] */
        /* JADX WARN: Code duplicated, block: B:73:0x01be A[Catch: all -> 0x01dd, TryCatch #12 {all -> 0x01dd, blocks: (B:69:0x01ad, B:71:0x01b6, B:73:0x01be, B:76:0x01c8, B:78:0x01d5, B:75:0x01c4, B:86:0x01f0, B:88:0x01f6), top: B:315:0x01ad }] */
        /* JADX WARN: Code duplicated, block: B:75:0x01c4 A[Catch: all -> 0x01dd, TryCatch #12 {all -> 0x01dd, blocks: (B:69:0x01ad, B:71:0x01b6, B:73:0x01be, B:76:0x01c8, B:78:0x01d5, B:75:0x01c4, B:86:0x01f0, B:88:0x01f6), top: B:315:0x01ad }] */
        /* JADX WARN: Code duplicated, block: B:78:0x01d5 A[Catch: all -> 0x01dd, TRY_LEAVE, TryCatch #12 {all -> 0x01dd, blocks: (B:69:0x01ad, B:71:0x01b6, B:73:0x01be, B:76:0x01c8, B:78:0x01d5, B:75:0x01c4, B:86:0x01f0, B:88:0x01f6), top: B:315:0x01ad }] */
        /* JADX WARN: Code duplicated, block: B:82:0x01e3  */
        /* JADX WARN: Code duplicated, block: B:85:0x01ef  */
        /* JADX WARN: Code duplicated, block: B:93:0x0204  */
        /* JADX WARN: Code duplicated, block: B:96:0x0216  */
        /* JADX WARN: Code duplicated, block: B:97:0x0219  */
        /* JADX WARN: Instruction removed from duplicated block: B:203:0x0456, please report this as an issue */
        /* JADX WARN: Multi-variable type inference failed */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            String str;
            String str2;
            String str3;
            String str4;
            String str5;
            Object objM11376constructorimpl;
            MovieInfo movieInfo;
            String name;
            String str6;
            Object vodItemByStreamId;
            Object obj2;
            String str7;
            String str8;
            Throwable th;
            Throwable th2;
            MovieInfo movieInfo2;
            String strOptString;
            String str9;
            String strOptString2;
            String strOptString3;
            JSONObject jSONObjectOptJSONObject;
            String str10;
            JSONArray jSONArrayOptJSONArray;
            ArrayList arrayList;
            JSONArray jSONArrayOptJSONArray2;
            String strOptString4;
            String str11;
            JSONArray jSONArrayOptJSONArray3;
            ArrayList arrayList2;
            String str12;
            String str13;
            String str14;
            String strJoinToString$default;
            String str15;
            int length;
            int i;
            JSONObject jSONObjectOptJSONObject2;
            String strOptString5;
            JSONObject jSONObjectOptJSONObject3;
            String strOptString6;
            int length2;
            int i2;
            JSONObject jSONObjectOptJSONObject4;
            String strOptString7;
            Double dBoxDouble;
            JSONArray jSONArrayOptJSONArray4;
            String mediaHubAuthSignature$default;
            String str16;
            JSONObject jSONObject;
            Integer intOrNull;
            JSONObject jSONObject2;
            String str17;
            Request.Builder builderHeader;
            String str18;
            Response responseExecute;
            ResponseBody responseBodyBody;
            String strString;
            int i3;
            JSONObject jSONObjectOptJSONObject5;
            String strOptString8;
            String strOptString9;
            String strOptString10;
            JSONObject jSONObjectOptJSONObject6;
            String str19;
            JSONArray jSONArrayOptJSONArray5;
            ArrayList arrayList3;
            String strOptString11;
            JSONArray jSONArrayOptJSONArray6;
            String str20;
            String str21;
            String str22;
            String strJoinToString$default2;
            String str23;
            int length3;
            JSONObject jSONObjectOptJSONObject7;
            String strOptString12;
            int length4;
            int i4;
            JSONObject jSONObjectOptJSONObject8;
            String strOptString13;
            Double dBoxDouble2;
            VodItem vodItem;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i5 = this.label;
            String str24 = "ratings";
            String strNormalizeEndpointUrl = "director";
            try {
                try {
                    if (i5 == 0) {
                        ResultKt.throwOnFailure(obj);
                        String mediaHubTmdbId = VodStreamIdsKt.parseMediaHubTmdbId(this.$streamId);
                        if (mediaHubTmdbId == null) {
                            return null;
                        }
                        str24 = "videos";
                        strNormalizeEndpointUrl = MediaHubClient.INSTANCE.normalizeEndpointUrl(this.$source.getServerUrl());
                        try {
                            Result.Companion companion = Result.INSTANCE;
                            str5 = "Accept";
                            str = "User-Agent";
                            try {
                                try {
                                    Response responseExecute2 = MainActivityMediaHubVodKt.getMediaHubHttpClient().newCall(new Request.Builder().url("https://www.mhub.mx/tmdb/item/video/tmdb:" + mediaHubTmdbId + ".json").addHeader("User-Agent", "Mozilla/5.0").addHeader("Accept", "application/json").build()).execute();
                                    try {
                                        Response response = responseExecute2;
                                        if (response.getIsSuccessful()) {
                                            ResponseBody responseBodyBody2 = response.body();
                                            String strString2 = responseBodyBody2 != null ? responseBodyBody2.string() : null;
                                            if (strString2 == null) {
                                                strString2 = "";
                                            }
                                            if (StringsKt.isBlank(strString2)) {
                                                str2 = mediaHubTmdbId;
                                                obj = strNormalizeEndpointUrl;
                                            } else {
                                                str2 = mediaHubTmdbId;
                                                obj = strNormalizeEndpointUrl;
                                                try {
                                                    if (!StringsKt.startsWith$default(strString2, "{\"error\"", false, 2, (Object) null)) {
                                                        JSONObject jSONObject3 = new JSONObject(strString2);
                                                        JSONObject jSONObjectOptJSONObject9 = jSONObject3.optJSONObject("images");
                                                        if (jSONObjectOptJSONObject9 != null) {
                                                            try {
                                                                strOptString = jSONObjectOptJSONObject9.optString("poster");
                                                            } catch (Throwable th3) {
                                                                th = th3;
                                                                str3 = "ratings";
                                                                str4 = "description";
                                                                str5 = "cast";
                                                                str24 = str24;
                                                                try {
                                                                    throw th;
                                                                } catch (Throwable th4) {
                                                                    CloseableKt.closeFinally(responseExecute2, th);
                                                                    throw th4;
                                                                }
                                                            }
                                                        } else {
                                                            strOptString = null;
                                                        }
                                                        try {
                                                            try {
                                                                if (jSONObjectOptJSONObject9 == null || (jSONArrayOptJSONArray4 = jSONObjectOptJSONObject9.optJSONArray("backdrops")) == null) {
                                                                    str9 = strOptString;
                                                                } else {
                                                                    str9 = strOptString;
                                                                    String strOptString14 = jSONArrayOptJSONArray4.optString(0);
                                                                    if (strOptString14 != null) {
                                                                        strOptString2 = strOptString14;
                                                                    }
                                                                    strOptString3 = jSONObject3.optString("description");
                                                                    jSONObjectOptJSONObject = jSONObject3.optJSONObject("ratings");
                                                                    if (jSONObjectOptJSONObject != null) {
                                                                        str3 = "ratings";
                                                                        str4 = "description";
                                                                        try {
                                                                            dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                                            if (dBoxDouble.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                                                dBoxDouble = null;
                                                                            }
                                                                            if (dBoxDouble != null) {
                                                                                double dDoubleValue = dBoxDouble.doubleValue();
                                                                                StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                                                                                String str25 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue)}, 1));
                                                                                Intrinsics.checkNotNullExpressionValue(str25, "format(...)");
                                                                                str10 = str25;
                                                                            }
                                                                            str5 = "cast";
                                                                            jSONArrayOptJSONArray = jSONObject3.optJSONArray(str5);
                                                                            arrayList = new ArrayList();
                                                                            if (jSONArrayOptJSONArray != null) {
                                                                                try {
                                                                                    length2 = jSONArrayOptJSONArray.length();
                                                                                    i2 = 0;
                                                                                    while (i2 < length2) {
                                                                                        int i6 = length2;
                                                                                        jSONObjectOptJSONObject4 = jSONArrayOptJSONArray.optJSONObject(i2);
                                                                                        if (jSONObjectOptJSONObject4 != null || (strOptString7 = jSONObjectOptJSONObject4.optString("name")) == null) {
                                                                                            strOptString7 = jSONArrayOptJSONArray.optString(i2);
                                                                                        }
                                                                                        Intrinsics.checkNotNull(strOptString7);
                                                                                        if (!StringsKt.isBlank(strOptString7)) {
                                                                                            arrayList.add(strOptString7);
                                                                                        }
                                                                                        i2++;
                                                                                        length2 = i6;
                                                                                    }
                                                                                } catch (Throwable th5) {
                                                                                    th = th5;
                                                                                    str24 = str24;
                                                                                    throw th;
                                                                                }
                                                                            }
                                                                            jSONArrayOptJSONArray2 = jSONObject3.optJSONArray(TvContractCompat.PreviewProgramColumns.COLUMN_AUTHOR);
                                                                            if (jSONArrayOptJSONArray2 != null || (jSONObjectOptJSONObject3 = jSONArrayOptJSONArray2.optJSONObject(0)) == null || (strOptString6 = jSONObjectOptJSONObject3.optString("name")) == null) {
                                                                                strNormalizeEndpointUrl = strNormalizeEndpointUrl;
                                                                                try {
                                                                                    strOptString4 = jSONObject3.optString(strNormalizeEndpointUrl);
                                                                                    Intrinsics.checkNotNull(strOptString4);
                                                                                    if (StringsKt.isBlank(strOptString4)) {
                                                                                        str11 = null;
                                                                                    } else {
                                                                                        str11 = strOptString4;
                                                                                    }
                                                                                    jSONArrayOptJSONArray3 = jSONObject3.optJSONArray(str24);
                                                                                    if (jSONArrayOptJSONArray3 != null) {
                                                                                        length = jSONArrayOptJSONArray3.length();
                                                                                        arrayList2 = arrayList;
                                                                                        i = 0;
                                                                                        while (true) {
                                                                                            if (i < length) {
                                                                                                int i7 = length;
                                                                                                jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i);
                                                                                                if (jSONObjectOptJSONObject2 != null) {
                                                                                                    strOptString5 = jSONObjectOptJSONObject2.optString(ImagesContract.URL);
                                                                                                    Intrinsics.checkNotNull(strOptString5);
                                                                                                    if (!StringsKt.isBlank(strOptString5)) {
                                                                                                        str12 = strOptString5;
                                                                                                        break;
                                                                                                    }
                                                                                                }
                                                                                                i++;
                                                                                                length = i7;
                                                                                                jSONArrayOptJSONArray3 = jSONArrayOptJSONArray3;
                                                                                            }
                                                                                        }
                                                                                        Intrinsics.checkNotNull(strOptString3);
                                                                                        if (StringsKt.isBlank(strOptString3)) {
                                                                                            str13 = null;
                                                                                        } else {
                                                                                            str13 = strOptString3;
                                                                                        }
                                                                                        if (str9 != null || StringsKt.isBlank(str9)) {
                                                                                            str14 = null;
                                                                                        } else {
                                                                                            str14 = str9;
                                                                                        }
                                                                                        if (!arrayList2.isEmpty()) {
                                                                                            arrayList2 = null;
                                                                                        }
                                                                                        if (arrayList2 != null) {
                                                                                            strJoinToString$default = CollectionsKt.joinToString$default(arrayList2, ", ", null, null, 0, null, null, 62, null);
                                                                                        } else {
                                                                                            strJoinToString$default = null;
                                                                                        }
                                                                                        if (strOptString2 != 0 || StringsKt.isBlank(strOptString2)) {
                                                                                            str15 = null;
                                                                                        } else {
                                                                                            str15 = strOptString2;
                                                                                        }
                                                                                        movieInfo2 = new MovieInfo(str13, str14, strJoinToString$default, str11, str10, str12, str15, null, null, RendererCapabilities.DECODER_SUPPORT_MASK, null);
                                                                                        th2 = null;
                                                                                    } else {
                                                                                        arrayList2 = arrayList;
                                                                                    }
                                                                                    str12 = null;
                                                                                    Intrinsics.checkNotNull(strOptString3);
                                                                                    if (StringsKt.isBlank(strOptString3)) {
                                                                                        str13 = strOptString3;
                                                                                    } else {
                                                                                        str13 = null;
                                                                                    }
                                                                                    if (str9 != null) {
                                                                                        str14 = null;
                                                                                    } else {
                                                                                        str14 = null;
                                                                                    }
                                                                                    if (!arrayList2.isEmpty()) {
                                                                                        arrayList2 = null;
                                                                                    }
                                                                                    if (arrayList2 != null) {
                                                                                        strJoinToString$default = CollectionsKt.joinToString$default(arrayList2, ", ", null, null, 0, null, null, 62, null);
                                                                                    } else {
                                                                                        strJoinToString$default = null;
                                                                                    }
                                                                                    if (strOptString2 != 0) {
                                                                                        str15 = null;
                                                                                    } else {
                                                                                        str15 = null;
                                                                                    }
                                                                                    movieInfo2 = new MovieInfo(str13, str14, strJoinToString$default, str11, str10, str12, str15, null, null, RendererCapabilities.DECODER_SUPPORT_MASK, null);
                                                                                    th2 = null;
                                                                                } catch (Throwable th6) {
                                                                                    th = th6;
                                                                                    str24 = str24;
                                                                                    th = th;
                                                                                    throw th;
                                                                                }
                                                                            } else {
                                                                                str11 = strOptString6;
                                                                                strNormalizeEndpointUrl = strNormalizeEndpointUrl;
                                                                            }
                                                                            jSONArrayOptJSONArray3 = jSONObject3.optJSONArray(str24);
                                                                            if (jSONArrayOptJSONArray3 != null) {
                                                                                length = jSONArrayOptJSONArray3.length();
                                                                                arrayList2 = arrayList;
                                                                                i = 0;
                                                                                while (true) {
                                                                                    if (i < length) {
                                                                                        int i8 = length;
                                                                                        jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i);
                                                                                        if (jSONObjectOptJSONObject2 != null) {
                                                                                            strOptString5 = jSONObjectOptJSONObject2.optString(ImagesContract.URL);
                                                                                            Intrinsics.checkNotNull(strOptString5);
                                                                                            if (!StringsKt.isBlank(strOptString5)) {
                                                                                                str12 = strOptString5;
                                                                                                break;
                                                                                            }
                                                                                        }
                                                                                        i++;
                                                                                        length = i8;
                                                                                        jSONArrayOptJSONArray3 = jSONArrayOptJSONArray3;
                                                                                    }
                                                                                }
                                                                                Intrinsics.checkNotNull(strOptString3);
                                                                                if (StringsKt.isBlank(strOptString3)) {
                                                                                    str13 = strOptString3;
                                                                                } else {
                                                                                    str13 = null;
                                                                                }
                                                                                if (str9 != null) {
                                                                                    str14 = null;
                                                                                } else {
                                                                                    str14 = null;
                                                                                }
                                                                                if (!arrayList2.isEmpty()) {
                                                                                    arrayList2 = null;
                                                                                }
                                                                                if (arrayList2 != null) {
                                                                                    strJoinToString$default = CollectionsKt.joinToString$default(arrayList2, ", ", null, null, 0, null, null, 62, null);
                                                                                } else {
                                                                                    strJoinToString$default = null;
                                                                                }
                                                                                if (strOptString2 != 0) {
                                                                                    str15 = null;
                                                                                } else {
                                                                                    str15 = null;
                                                                                }
                                                                                movieInfo2 = new MovieInfo(str13, str14, strJoinToString$default, str11, str10, str12, str15, null, null, RendererCapabilities.DECODER_SUPPORT_MASK, null);
                                                                                th2 = null;
                                                                            } else {
                                                                                arrayList2 = arrayList;
                                                                            }
                                                                            str12 = null;
                                                                            Intrinsics.checkNotNull(strOptString3);
                                                                            if (StringsKt.isBlank(strOptString3)) {
                                                                                str13 = strOptString3;
                                                                            } else {
                                                                                str13 = null;
                                                                            }
                                                                            if (str9 != null) {
                                                                                str14 = null;
                                                                            } else {
                                                                                str14 = null;
                                                                            }
                                                                            if (!arrayList2.isEmpty()) {
                                                                                arrayList2 = null;
                                                                            }
                                                                            if (arrayList2 != null) {
                                                                                strJoinToString$default = CollectionsKt.joinToString$default(arrayList2, ", ", null, null, 0, null, null, 62, null);
                                                                            } else {
                                                                                strJoinToString$default = null;
                                                                            }
                                                                            if (strOptString2 != 0) {
                                                                                str15 = null;
                                                                            } else {
                                                                                str15 = null;
                                                                            }
                                                                            movieInfo2 = new MovieInfo(str13, str14, strJoinToString$default, str11, str10, str12, str15, null, null, RendererCapabilities.DECODER_SUPPORT_MASK, null);
                                                                            th2 = null;
                                                                        } catch (Throwable th7) {
                                                                            th = th7;
                                                                            str5 = "cast";
                                                                            str24 = str24;
                                                                            throw th;
                                                                        }
                                                                    } else {
                                                                        str3 = "ratings";
                                                                        str4 = "description";
                                                                    }
                                                                    str10 = null;
                                                                    str5 = "cast";
                                                                    jSONArrayOptJSONArray = jSONObject3.optJSONArray(str5);
                                                                    arrayList = new ArrayList();
                                                                    if (jSONArrayOptJSONArray != null) {
                                                                        length2 = jSONArrayOptJSONArray.length();
                                                                        i2 = 0;
                                                                        while (i2 < length2) {
                                                                            int i9 = length2;
                                                                            jSONObjectOptJSONObject4 = jSONArrayOptJSONArray.optJSONObject(i2);
                                                                            if (jSONObjectOptJSONObject4 != null) {
                                                                                strOptString7 = jSONArrayOptJSONArray.optString(i2);
                                                                            } else {
                                                                                strOptString7 = jSONArrayOptJSONArray.optString(i2);
                                                                            }
                                                                            Intrinsics.checkNotNull(strOptString7);
                                                                            if (!StringsKt.isBlank(strOptString7)) {
                                                                                arrayList.add(strOptString7);
                                                                            }
                                                                            i2++;
                                                                            length2 = i9;
                                                                        }
                                                                    }
                                                                    jSONArrayOptJSONArray2 = jSONObject3.optJSONArray(TvContractCompat.PreviewProgramColumns.COLUMN_AUTHOR);
                                                                    if (jSONArrayOptJSONArray2 != null) {
                                                                        strNormalizeEndpointUrl = strNormalizeEndpointUrl;
                                                                        strOptString4 = jSONObject3.optString(strNormalizeEndpointUrl);
                                                                        Intrinsics.checkNotNull(strOptString4);
                                                                        if (StringsKt.isBlank(strOptString4)) {
                                                                            str11 = strOptString4;
                                                                        } else {
                                                                            str11 = null;
                                                                        }
                                                                    } else {
                                                                        strNormalizeEndpointUrl = strNormalizeEndpointUrl;
                                                                        strOptString4 = jSONObject3.optString(strNormalizeEndpointUrl);
                                                                        Intrinsics.checkNotNull(strOptString4);
                                                                        if (StringsKt.isBlank(strOptString4)) {
                                                                            str11 = strOptString4;
                                                                        } else {
                                                                            str11 = null;
                                                                        }
                                                                    }
                                                                    jSONArrayOptJSONArray3 = jSONObject3.optJSONArray(str24);
                                                                    if (jSONArrayOptJSONArray3 != null) {
                                                                        length = jSONArrayOptJSONArray3.length();
                                                                        arrayList2 = arrayList;
                                                                        i = 0;
                                                                        while (true) {
                                                                            if (i < length) {
                                                                                int i10 = length;
                                                                                jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i);
                                                                                if (jSONObjectOptJSONObject2 != null) {
                                                                                    strOptString5 = jSONObjectOptJSONObject2.optString(ImagesContract.URL);
                                                                                    Intrinsics.checkNotNull(strOptString5);
                                                                                    if (!StringsKt.isBlank(strOptString5)) {
                                                                                        str12 = strOptString5;
                                                                                        break;
                                                                                    }
                                                                                }
                                                                                i++;
                                                                                length = i10;
                                                                                jSONArrayOptJSONArray3 = jSONArrayOptJSONArray3;
                                                                            }
                                                                        }
                                                                        Intrinsics.checkNotNull(strOptString3);
                                                                        if (StringsKt.isBlank(strOptString3)) {
                                                                            str13 = strOptString3;
                                                                        } else {
                                                                            str13 = null;
                                                                        }
                                                                        if (str9 != null) {
                                                                            str14 = null;
                                                                        } else {
                                                                            str14 = null;
                                                                        }
                                                                        if (!arrayList2.isEmpty()) {
                                                                            arrayList2 = null;
                                                                        }
                                                                        if (arrayList2 != null) {
                                                                            strJoinToString$default = CollectionsKt.joinToString$default(arrayList2, ", ", null, null, 0, null, null, 62, null);
                                                                        } else {
                                                                            strJoinToString$default = null;
                                                                        }
                                                                        if (strOptString2 != 0) {
                                                                            str15 = null;
                                                                        } else {
                                                                            str15 = null;
                                                                        }
                                                                        movieInfo2 = new MovieInfo(str13, str14, strJoinToString$default, str11, str10, str12, str15, null, null, RendererCapabilities.DECODER_SUPPORT_MASK, null);
                                                                        th2 = null;
                                                                    } else {
                                                                        arrayList2 = arrayList;
                                                                    }
                                                                    str12 = null;
                                                                    Intrinsics.checkNotNull(strOptString3);
                                                                    if (StringsKt.isBlank(strOptString3)) {
                                                                        str13 = strOptString3;
                                                                    } else {
                                                                        str13 = null;
                                                                    }
                                                                    if (str9 != null) {
                                                                        str14 = null;
                                                                    } else {
                                                                        str14 = null;
                                                                    }
                                                                    if (!arrayList2.isEmpty()) {
                                                                        arrayList2 = null;
                                                                    }
                                                                    if (arrayList2 != null) {
                                                                        strJoinToString$default = CollectionsKt.joinToString$default(arrayList2, ", ", null, null, 0, null, null, 62, null);
                                                                    } else {
                                                                        strJoinToString$default = null;
                                                                    }
                                                                    if (strOptString2 != 0) {
                                                                        str15 = null;
                                                                    } else {
                                                                        str15 = null;
                                                                    }
                                                                    movieInfo2 = new MovieInfo(str13, str14, strJoinToString$default, str11, str10, str12, str15, null, null, RendererCapabilities.DECODER_SUPPORT_MASK, null);
                                                                    th2 = null;
                                                                }
                                                                if (jSONObjectOptJSONObject != null) {
                                                                    str3 = "ratings";
                                                                    str4 = "description";
                                                                    dBoxDouble = Boxing.boxDouble(jSONObjectOptJSONObject.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                                    if (dBoxDouble.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                                        dBoxDouble = null;
                                                                    }
                                                                    if (dBoxDouble != null) {
                                                                        double dDoubleValue2 = dBoxDouble.doubleValue();
                                                                        StringCompanionObject stringCompanionObject2 = StringCompanionObject.INSTANCE;
                                                                        String str26 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue2)}, 1));
                                                                        Intrinsics.checkNotNullExpressionValue(str26, "format(...)");
                                                                        str10 = str26;
                                                                    }
                                                                    str5 = "cast";
                                                                    jSONArrayOptJSONArray = jSONObject3.optJSONArray(str5);
                                                                    arrayList = new ArrayList();
                                                                    if (jSONArrayOptJSONArray != null) {
                                                                        length2 = jSONArrayOptJSONArray.length();
                                                                        i2 = 0;
                                                                        while (i2 < length2) {
                                                                            int i11 = length2;
                                                                            jSONObjectOptJSONObject4 = jSONArrayOptJSONArray.optJSONObject(i2);
                                                                            if (jSONObjectOptJSONObject4 != null) {
                                                                                strOptString7 = jSONArrayOptJSONArray.optString(i2);
                                                                            } else {
                                                                                strOptString7 = jSONArrayOptJSONArray.optString(i2);
                                                                            }
                                                                            Intrinsics.checkNotNull(strOptString7);
                                                                            if (!StringsKt.isBlank(strOptString7)) {
                                                                                arrayList.add(strOptString7);
                                                                            }
                                                                            i2++;
                                                                            length2 = i11;
                                                                        }
                                                                    }
                                                                    jSONArrayOptJSONArray2 = jSONObject3.optJSONArray(TvContractCompat.PreviewProgramColumns.COLUMN_AUTHOR);
                                                                    if (jSONArrayOptJSONArray2 != null) {
                                                                        strNormalizeEndpointUrl = strNormalizeEndpointUrl;
                                                                        strOptString4 = jSONObject3.optString(strNormalizeEndpointUrl);
                                                                        Intrinsics.checkNotNull(strOptString4);
                                                                        if (StringsKt.isBlank(strOptString4)) {
                                                                            str11 = strOptString4;
                                                                        } else {
                                                                            str11 = null;
                                                                        }
                                                                    } else {
                                                                        strNormalizeEndpointUrl = strNormalizeEndpointUrl;
                                                                        strOptString4 = jSONObject3.optString(strNormalizeEndpointUrl);
                                                                        Intrinsics.checkNotNull(strOptString4);
                                                                        if (StringsKt.isBlank(strOptString4)) {
                                                                            str11 = strOptString4;
                                                                        } else {
                                                                            str11 = null;
                                                                        }
                                                                    }
                                                                    jSONArrayOptJSONArray3 = jSONObject3.optJSONArray(str24);
                                                                    if (jSONArrayOptJSONArray3 != null) {
                                                                        length = jSONArrayOptJSONArray3.length();
                                                                        arrayList2 = arrayList;
                                                                        i = 0;
                                                                        while (true) {
                                                                            if (i < length) {
                                                                                int i12 = length;
                                                                                jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i);
                                                                                if (jSONObjectOptJSONObject2 != null) {
                                                                                    strOptString5 = jSONObjectOptJSONObject2.optString(ImagesContract.URL);
                                                                                    Intrinsics.checkNotNull(strOptString5);
                                                                                    if (!StringsKt.isBlank(strOptString5)) {
                                                                                        str12 = strOptString5;
                                                                                        break;
                                                                                    }
                                                                                }
                                                                                i++;
                                                                                length = i12;
                                                                                jSONArrayOptJSONArray3 = jSONArrayOptJSONArray3;
                                                                            }
                                                                        }
                                                                        Intrinsics.checkNotNull(strOptString3);
                                                                        if (StringsKt.isBlank(strOptString3)) {
                                                                            str13 = strOptString3;
                                                                        } else {
                                                                            str13 = null;
                                                                        }
                                                                        if (str9 != null) {
                                                                            str14 = null;
                                                                        } else {
                                                                            str14 = null;
                                                                        }
                                                                        if (!arrayList2.isEmpty()) {
                                                                            arrayList2 = null;
                                                                        }
                                                                        if (arrayList2 != null) {
                                                                            strJoinToString$default = CollectionsKt.joinToString$default(arrayList2, ", ", null, null, 0, null, null, 62, null);
                                                                        } else {
                                                                            strJoinToString$default = null;
                                                                        }
                                                                        if (strOptString2 != 0) {
                                                                            str15 = null;
                                                                        } else {
                                                                            str15 = null;
                                                                        }
                                                                        movieInfo2 = new MovieInfo(str13, str14, strJoinToString$default, str11, str10, str12, str15, null, null, RendererCapabilities.DECODER_SUPPORT_MASK, null);
                                                                        th2 = null;
                                                                    } else {
                                                                        arrayList2 = arrayList;
                                                                    }
                                                                    str12 = null;
                                                                    Intrinsics.checkNotNull(strOptString3);
                                                                    if (StringsKt.isBlank(strOptString3)) {
                                                                        str13 = strOptString3;
                                                                    } else {
                                                                        str13 = null;
                                                                    }
                                                                    if (str9 != null) {
                                                                        str14 = null;
                                                                    } else {
                                                                        str14 = null;
                                                                    }
                                                                    if (!arrayList2.isEmpty()) {
                                                                        arrayList2 = null;
                                                                    }
                                                                    if (arrayList2 != null) {
                                                                        strJoinToString$default = CollectionsKt.joinToString$default(arrayList2, ", ", null, null, 0, null, null, 62, null);
                                                                    } else {
                                                                        strJoinToString$default = null;
                                                                    }
                                                                    if (strOptString2 != 0) {
                                                                        str15 = null;
                                                                    } else {
                                                                        str15 = null;
                                                                    }
                                                                    movieInfo2 = new MovieInfo(str13, str14, strJoinToString$default, str11, str10, str12, str15, null, null, RendererCapabilities.DECODER_SUPPORT_MASK, null);
                                                                    th2 = null;
                                                                } else {
                                                                    str3 = "ratings";
                                                                    str4 = "description";
                                                                }
                                                                jSONArrayOptJSONArray3 = jSONObject3.optJSONArray(str24);
                                                                if (jSONArrayOptJSONArray3 != null) {
                                                                    length = jSONArrayOptJSONArray3.length();
                                                                    arrayList2 = arrayList;
                                                                    i = 0;
                                                                    while (true) {
                                                                        if (i < length) {
                                                                            int i13 = length;
                                                                            jSONObjectOptJSONObject2 = jSONArrayOptJSONArray3.optJSONObject(i);
                                                                            if (jSONObjectOptJSONObject2 != null) {
                                                                                strOptString5 = jSONObjectOptJSONObject2.optString(ImagesContract.URL);
                                                                                Intrinsics.checkNotNull(strOptString5);
                                                                                if (!StringsKt.isBlank(strOptString5)) {
                                                                                    str12 = strOptString5;
                                                                                    break;
                                                                                }
                                                                            }
                                                                            i++;
                                                                            length = i13;
                                                                            jSONArrayOptJSONArray3 = jSONArrayOptJSONArray3;
                                                                        }
                                                                    }
                                                                    Intrinsics.checkNotNull(strOptString3);
                                                                    if (StringsKt.isBlank(strOptString3)) {
                                                                        str13 = strOptString3;
                                                                    } else {
                                                                        str13 = null;
                                                                    }
                                                                    if (str9 != null) {
                                                                        str14 = null;
                                                                    } else {
                                                                        str14 = null;
                                                                    }
                                                                    if (!arrayList2.isEmpty()) {
                                                                        arrayList2 = null;
                                                                    }
                                                                    if (arrayList2 != null) {
                                                                        strJoinToString$default = CollectionsKt.joinToString$default(arrayList2, ", ", null, null, 0, null, null, 62, null);
                                                                    } else {
                                                                        strJoinToString$default = null;
                                                                    }
                                                                    if (strOptString2 != 0) {
                                                                        str15 = null;
                                                                    } else {
                                                                        str15 = null;
                                                                    }
                                                                    movieInfo2 = new MovieInfo(str13, str14, strJoinToString$default, str11, str10, str12, str15, null, null, RendererCapabilities.DECODER_SUPPORT_MASK, null);
                                                                    th2 = null;
                                                                } else {
                                                                    arrayList2 = arrayList;
                                                                }
                                                                str12 = null;
                                                                Intrinsics.checkNotNull(strOptString3);
                                                                if (StringsKt.isBlank(strOptString3)) {
                                                                    str13 = strOptString3;
                                                                } else {
                                                                    str13 = null;
                                                                }
                                                                if (str9 != null) {
                                                                    str14 = null;
                                                                } else {
                                                                    str14 = null;
                                                                }
                                                                if (!arrayList2.isEmpty()) {
                                                                    arrayList2 = null;
                                                                }
                                                                if (arrayList2 != null) {
                                                                    strJoinToString$default = CollectionsKt.joinToString$default(arrayList2, ", ", null, null, 0, null, null, 62, null);
                                                                } else {
                                                                    strJoinToString$default = null;
                                                                }
                                                                if (strOptString2 != 0) {
                                                                    str15 = null;
                                                                } else {
                                                                    str15 = null;
                                                                }
                                                                movieInfo2 = new MovieInfo(str13, str14, strJoinToString$default, str11, str10, str12, str15, null, null, RendererCapabilities.DECODER_SUPPORT_MASK, null);
                                                                th2 = null;
                                                            } catch (Throwable th8) {
                                                                th = th8;
                                                                th = th;
                                                                throw th;
                                                            }
                                                            jSONArrayOptJSONArray = jSONObject3.optJSONArray(str5);
                                                            arrayList = new ArrayList();
                                                            if (jSONArrayOptJSONArray != null) {
                                                                length2 = jSONArrayOptJSONArray.length();
                                                                i2 = 0;
                                                                while (i2 < length2) {
                                                                    int i14 = length2;
                                                                    jSONObjectOptJSONObject4 = jSONArrayOptJSONArray.optJSONObject(i2);
                                                                    if (jSONObjectOptJSONObject4 != null) {
                                                                        strOptString7 = jSONArrayOptJSONArray.optString(i2);
                                                                    } else {
                                                                        strOptString7 = jSONArrayOptJSONArray.optString(i2);
                                                                    }
                                                                    Intrinsics.checkNotNull(strOptString7);
                                                                    if (!StringsKt.isBlank(strOptString7)) {
                                                                        arrayList.add(strOptString7);
                                                                    }
                                                                    i2++;
                                                                    length2 = i14;
                                                                }
                                                            }
                                                            jSONArrayOptJSONArray2 = jSONObject3.optJSONArray(TvContractCompat.PreviewProgramColumns.COLUMN_AUTHOR);
                                                            if (jSONArrayOptJSONArray2 != null) {
                                                                strNormalizeEndpointUrl = strNormalizeEndpointUrl;
                                                                strOptString4 = jSONObject3.optString(strNormalizeEndpointUrl);
                                                                Intrinsics.checkNotNull(strOptString4);
                                                                if (StringsKt.isBlank(strOptString4)) {
                                                                    str11 = strOptString4;
                                                                } else {
                                                                    str11 = null;
                                                                }
                                                            } else {
                                                                strNormalizeEndpointUrl = strNormalizeEndpointUrl;
                                                                strOptString4 = jSONObject3.optString(strNormalizeEndpointUrl);
                                                                Intrinsics.checkNotNull(strOptString4);
                                                                if (StringsKt.isBlank(strOptString4)) {
                                                                    str11 = strOptString4;
                                                                } else {
                                                                    str11 = null;
                                                                }
                                                            }
                                                        } catch (Throwable th9) {
                                                            th = th9;
                                                            strNormalizeEndpointUrl = strNormalizeEndpointUrl;
                                                        }
                                                        strOptString2 = jSONObjectOptJSONObject9 != null ? jSONObjectOptJSONObject9.optString("backdrop") : null;
                                                        strOptString3 = jSONObject3.optString("description");
                                                        jSONObjectOptJSONObject = jSONObject3.optJSONObject("ratings");
                                                        str10 = null;
                                                        str5 = "cast";
                                                    }
                                                } catch (Throwable th10) {
                                                    th = th10;
                                                    str3 = "ratings";
                                                    str4 = "description";
                                                    strNormalizeEndpointUrl = strNormalizeEndpointUrl;
                                                    str5 = "cast";
                                                    str24 = str24;
                                                    th = th;
                                                    throw th;
                                                }
                                            }
                                            str3 = "ratings";
                                            str4 = "description";
                                            strNormalizeEndpointUrl = strNormalizeEndpointUrl;
                                            str5 = "cast";
                                            str24 = str24;
                                            th2 = null;
                                            movieInfo2 = null;
                                        } else {
                                            str2 = mediaHubTmdbId;
                                            obj = strNormalizeEndpointUrl;
                                            str3 = "ratings";
                                            str4 = "description";
                                            strNormalizeEndpointUrl = strNormalizeEndpointUrl;
                                            str5 = "cast";
                                            th2 = null;
                                            movieInfo2 = null;
                                            str24 = str24;
                                        }
                                        CloseableKt.closeFinally(responseExecute2, th2);
                                        objM11376constructorimpl = Result.m11376constructorimpl(movieInfo2);
                                        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                            objM11376constructorimpl = null;
                                        }
                                        movieInfo = (MovieInfo) objM11376constructorimpl;
                                        if (movieInfo != null) {
                                            return movieInfo;
                                        }
                                        name = this.$movieName;
                                        if (name != null) {
                                            if (StringsKt.isBlank(name)) {
                                                name = null;
                                            }
                                            if (name == null) {
                                                str8 = obj;
                                                str6 = str24;
                                                str7 = str2;
                                            }
                                            String str27 = str8 + "/mediahubmx-item.json";
                                            mediaHubAuthSignature$default = KoolResolverKt.getMediaHubAuthSignature$default(false, null, 0, 7, null);
                                            jSONObject = new JSONObject();
                                            intOrNull = StringsKt.toIntOrNull(str7);
                                            if (intOrNull != null) {
                                                jSONObject.put("tmdb", intOrNull.intValue());
                                                jSONObject.put("tmdb_id", intOrNull.intValue());
                                            } else {
                                                jSONObject.put("tmdb", str7);
                                                jSONObject.put("tmdb_id", str7);
                                            }
                                            jSONObject2 = new JSONObject();
                                            str17 = strNormalizeEndpointUrl;
                                            jSONObject2.put("type", "movie");
                                            jSONObject2.put("ids", jSONObject);
                                            if (!StringsKt.isBlank(name)) {
                                                jSONObject2.put("name", name);
                                            }
                                            jSONObject2.put(TranslationsController.RuntimeTranslation.LANGUAGE, "tr");
                                            jSONObject2.put("region", "TR");
                                            jSONObject2.put("clientVersion", "3.1.0");
                                            Request.Builder builderUrl = new Request.Builder().url(str27);
                                            RequestBody.Companion companion2 = RequestBody.INSTANCE;
                                            String string = jSONObject2.toString();
                                            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                                            Request.Builder builderPost = builderUrl.post(companion2.create(string, MainActivityMediaHubVodKt.JSON_MEDIA_TYPE));
                                            str16 = str;
                                            builderHeader = builderPost.header(str16, "okhttp/4.11.0");
                                            str18 = mediaHubAuthSignature$default;
                                            if (str18 != null && !StringsKt.isBlank(str18)) {
                                                builderHeader.header("mediahubmx-signature", mediaHubAuthSignature$default);
                                            }
                                            responseExecute = MainActivityMediaHubVodKt.getMediaHubHttpClient().newCall(builderHeader.build()).execute();
                                            if (!responseExecute.getIsSuccessful()) {
                                                Log.w(MainActivityMediaHubVodKt.TAG_MEDIAHUB_VOD, "fetchMediaHubMovieInfo başarısız: HTTP " + responseExecute.code());
                                                responseExecute.close();
                                                return null;
                                            }
                                            responseBodyBody = responseExecute.body();
                                            if (responseBodyBody != null) {
                                                strString = responseBodyBody.string();
                                            } else {
                                                strString = null;
                                            }
                                            if (strString == null) {
                                                strString = "";
                                            }
                                            if (!StringsKt.isBlank(strString)) {
                                                i3 = 0;
                                                if (StringsKt.startsWith$default(strString, "{\"error\"", false, 2, (Object) null)) {
                                                    JSONObject jSONObject4 = new JSONObject(strString);
                                                    jSONObjectOptJSONObject5 = jSONObject4.optJSONObject("images");
                                                    if (jSONObjectOptJSONObject5 != null) {
                                                        strOptString8 = jSONObjectOptJSONObject5.optString("poster");
                                                    } else {
                                                        strOptString8 = null;
                                                    }
                                                    if (jSONObjectOptJSONObject5 != null) {
                                                        strOptString9 = jSONObjectOptJSONObject5.optString("backdrop");
                                                    } else {
                                                        strOptString9 = null;
                                                    }
                                                    strOptString10 = jSONObject4.optString(str4);
                                                    jSONObjectOptJSONObject6 = jSONObject4.optJSONObject(str3);
                                                    if (jSONObjectOptJSONObject6 != null) {
                                                        dBoxDouble2 = Boxing.boxDouble(jSONObjectOptJSONObject6.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                        if (dBoxDouble2.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                            dBoxDouble2 = null;
                                                        }
                                                        if (dBoxDouble2 != null) {
                                                            double dDoubleValue3 = dBoxDouble2.doubleValue();
                                                            StringCompanionObject stringCompanionObject3 = StringCompanionObject.INSTANCE;
                                                            str19 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue3)}, 1));
                                                            Intrinsics.checkNotNullExpressionValue(str19, "format(...)");
                                                        } else {
                                                            str19 = null;
                                                        }
                                                    } else {
                                                        str19 = null;
                                                    }
                                                    jSONArrayOptJSONArray5 = jSONObject4.optJSONArray(str5);
                                                    arrayList3 = new ArrayList();
                                                    if (jSONArrayOptJSONArray5 != null) {
                                                        length4 = jSONArrayOptJSONArray5.length();
                                                        for (i4 = 0; i4 < length4; i4++) {
                                                            jSONObjectOptJSONObject8 = jSONArrayOptJSONArray5.optJSONObject(i4);
                                                            if (jSONObjectOptJSONObject8 != null || (strOptString13 = jSONObjectOptJSONObject8.optString("name")) == null) {
                                                                strOptString13 = jSONArrayOptJSONArray5.optString(i4);
                                                            }
                                                            Intrinsics.checkNotNull(strOptString13);
                                                            if (!StringsKt.isBlank(strOptString13)) {
                                                                arrayList3.add(strOptString13);
                                                            }
                                                        }
                                                    }
                                                    strOptString11 = jSONObject4.optString(str17);
                                                    Intrinsics.checkNotNull(strOptString11);
                                                    if (!StringsKt.isBlank(strOptString11)) {
                                                        strOptString11 = null;
                                                    }
                                                    jSONArrayOptJSONArray6 = jSONObject4.optJSONArray(str6);
                                                    if (jSONArrayOptJSONArray6 != null) {
                                                        str20 = null;
                                                        break;
                                                    }
                                                    length3 = jSONArrayOptJSONArray6.length();
                                                    while (true) {
                                                        if (i3 >= length3) {
                                                            str20 = null;
                                                            break;
                                                        }
                                                        jSONObjectOptJSONObject7 = jSONArrayOptJSONArray6.optJSONObject(i3);
                                                        if (jSONObjectOptJSONObject7 == null) {
                                                            strOptString12 = jSONObjectOptJSONObject7.optString(ImagesContract.URL);
                                                            Intrinsics.checkNotNull(strOptString12);
                                                            if (!StringsKt.isBlank(strOptString12)) {
                                                                str20 = strOptString12;
                                                                break;
                                                            }
                                                        }
                                                        i3++;
                                                    }
                                                    Intrinsics.checkNotNull(strOptString10);
                                                    if (StringsKt.isBlank(strOptString10)) {
                                                        str21 = null;
                                                    } else {
                                                        str21 = strOptString10;
                                                    }
                                                    if (strOptString8 != 0 || StringsKt.isBlank(strOptString8)) {
                                                        str22 = null;
                                                    } else {
                                                        str22 = strOptString8;
                                                    }
                                                    if (!arrayList3.isEmpty()) {
                                                        arrayList3 = null;
                                                    }
                                                    if (arrayList3 != null) {
                                                        strJoinToString$default2 = CollectionsKt.joinToString$default(arrayList3, ", ", null, null, 0, null, null, 62, null);
                                                    } else {
                                                        strJoinToString$default2 = null;
                                                    }
                                                    if (strOptString9 != null || StringsKt.isBlank(strOptString9)) {
                                                        str23 = null;
                                                    } else {
                                                        str23 = strOptString9;
                                                    }
                                                    return new MovieInfo(str21, str22, strJoinToString$default2, strOptString11, str19, str20, str23, null, null, RendererCapabilities.DECODER_SUPPORT_MASK, null);
                                                }
                                            }
                                            Log.w(MainActivityMediaHubVodKt.TAG_MEDIAHUB_VOD, "fetchMediaHubMovieInfo hata yanıtı: " + strString);
                                            return null;
                                        }
                                        this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                                        str6 = str24;
                                        this.L$1 = str2;
                                        this.L$2 = obj;
                                        this.L$3 = SpillingKt.nullOutSpilledVariable(movieInfo);
                                        this.label = 1;
                                        vodItemByStreamId = this.$this_fetchMediaHubMovieInfo.getVodDatabase$app_release().vodDao().getVodItemByStreamId(this.$streamId, this);
                                        if (vodItemByStreamId == coroutine_suspended) {
                                            return coroutine_suspended;
                                        }
                                        obj2 = obj;
                                        str7 = str2;
                                    } catch (Throwable th11) {
                                        th = th11;
                                        str2 = mediaHubTmdbId;
                                        obj = strNormalizeEndpointUrl;
                                    }
                                } catch (Throwable th12) {
                                    th = th12;
                                    Result.Companion companion3 = Result.INSTANCE;
                                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                                    if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                                        objM11376constructorimpl = null;
                                    }
                                    movieInfo = (MovieInfo) objM11376constructorimpl;
                                    if (movieInfo != null) {
                                        return movieInfo;
                                    }
                                    name = this.$movieName;
                                    if (name != null) {
                                        if (StringsKt.isBlank(name)) {
                                            name = null;
                                        }
                                        if (name == null) {
                                            str8 = obj;
                                            str6 = str24;
                                            str7 = str2;
                                        }
                                        String str28 = str8 + "/mediahubmx-item.json";
                                        mediaHubAuthSignature$default = KoolResolverKt.getMediaHubAuthSignature$default(false, null, 0, 7, null);
                                        jSONObject = new JSONObject();
                                        intOrNull = StringsKt.toIntOrNull(str7);
                                        if (intOrNull != null) {
                                            jSONObject.put("tmdb", intOrNull.intValue());
                                            jSONObject.put("tmdb_id", intOrNull.intValue());
                                        } else {
                                            jSONObject.put("tmdb", str7);
                                            jSONObject.put("tmdb_id", str7);
                                        }
                                        jSONObject2 = new JSONObject();
                                        str17 = strNormalizeEndpointUrl;
                                        jSONObject2.put("type", "movie");
                                        jSONObject2.put("ids", jSONObject);
                                        if (!StringsKt.isBlank(name)) {
                                            jSONObject2.put("name", name);
                                        }
                                        jSONObject2.put(TranslationsController.RuntimeTranslation.LANGUAGE, "tr");
                                        jSONObject2.put("region", "TR");
                                        jSONObject2.put("clientVersion", "3.1.0");
                                        Request.Builder builderUrl2 = new Request.Builder().url(str28);
                                        RequestBody.Companion companion4 = RequestBody.INSTANCE;
                                        String string2 = jSONObject2.toString();
                                        Intrinsics.checkNotNullExpressionValue(string2, "toString(...)");
                                        Request.Builder builderPost2 = builderUrl2.post(companion4.create(string2, MainActivityMediaHubVodKt.JSON_MEDIA_TYPE));
                                        str16 = str;
                                        builderHeader = builderPost2.header(str16, "okhttp/4.11.0");
                                        str18 = mediaHubAuthSignature$default;
                                        if (str18 != null) {
                                            builderHeader.header("mediahubmx-signature", mediaHubAuthSignature$default);
                                        }
                                        responseExecute = MainActivityMediaHubVodKt.getMediaHubHttpClient().newCall(builderHeader.build()).execute();
                                        if (!responseExecute.getIsSuccessful()) {
                                            Log.w(MainActivityMediaHubVodKt.TAG_MEDIAHUB_VOD, "fetchMediaHubMovieInfo başarısız: HTTP " + responseExecute.code());
                                            responseExecute.close();
                                            return null;
                                        }
                                        responseBodyBody = responseExecute.body();
                                        if (responseBodyBody != null) {
                                            strString = responseBodyBody.string();
                                        } else {
                                            strString = null;
                                        }
                                        if (strString == null) {
                                            strString = "";
                                        }
                                        if (!StringsKt.isBlank(strString)) {
                                            i3 = 0;
                                            if (StringsKt.startsWith$default(strString, "{\"error\"", false, 2, (Object) null)) {
                                                JSONObject jSONObject5 = new JSONObject(strString);
                                                jSONObjectOptJSONObject5 = jSONObject5.optJSONObject("images");
                                                if (jSONObjectOptJSONObject5 != null) {
                                                    strOptString8 = jSONObjectOptJSONObject5.optString("poster");
                                                } else {
                                                    strOptString8 = null;
                                                }
                                                if (jSONObjectOptJSONObject5 != null) {
                                                    strOptString9 = jSONObjectOptJSONObject5.optString("backdrop");
                                                } else {
                                                    strOptString9 = null;
                                                }
                                                strOptString10 = jSONObject5.optString(str4);
                                                jSONObjectOptJSONObject6 = jSONObject5.optJSONObject(str3);
                                                if (jSONObjectOptJSONObject6 != null) {
                                                    dBoxDouble2 = Boxing.boxDouble(jSONObjectOptJSONObject6.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                    if (dBoxDouble2.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                        dBoxDouble2 = null;
                                                    }
                                                    if (dBoxDouble2 != null) {
                                                        double dDoubleValue4 = dBoxDouble2.doubleValue();
                                                        StringCompanionObject stringCompanionObject4 = StringCompanionObject.INSTANCE;
                                                        str19 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue4)}, 1));
                                                        Intrinsics.checkNotNullExpressionValue(str19, "format(...)");
                                                    } else {
                                                        str19 = null;
                                                    }
                                                } else {
                                                    str19 = null;
                                                }
                                                jSONArrayOptJSONArray5 = jSONObject5.optJSONArray(str5);
                                                arrayList3 = new ArrayList();
                                                if (jSONArrayOptJSONArray5 != null) {
                                                    length4 = jSONArrayOptJSONArray5.length();
                                                    while (i4 < length4) {
                                                        jSONObjectOptJSONObject8 = jSONArrayOptJSONArray5.optJSONObject(i4);
                                                        if (jSONObjectOptJSONObject8 != null) {
                                                            strOptString13 = jSONArrayOptJSONArray5.optString(i4);
                                                        } else {
                                                            strOptString13 = jSONArrayOptJSONArray5.optString(i4);
                                                        }
                                                        Intrinsics.checkNotNull(strOptString13);
                                                        if (!StringsKt.isBlank(strOptString13)) {
                                                            arrayList3.add(strOptString13);
                                                        }
                                                    }
                                                }
                                                strOptString11 = jSONObject5.optString(str17);
                                                Intrinsics.checkNotNull(strOptString11);
                                                if (!StringsKt.isBlank(strOptString11)) {
                                                    strOptString11 = null;
                                                }
                                                jSONArrayOptJSONArray6 = jSONObject5.optJSONArray(str6);
                                                if (jSONArrayOptJSONArray6 != null) {
                                                    str20 = null;
                                                    break;
                                                }
                                                length3 = jSONArrayOptJSONArray6.length();
                                                while (true) {
                                                    if (i3 >= length3) {
                                                        str20 = null;
                                                        break;
                                                    }
                                                    jSONObjectOptJSONObject7 = jSONArrayOptJSONArray6.optJSONObject(i3);
                                                    if (jSONObjectOptJSONObject7 == null) {
                                                        strOptString12 = jSONObjectOptJSONObject7.optString(ImagesContract.URL);
                                                        Intrinsics.checkNotNull(strOptString12);
                                                        if (!StringsKt.isBlank(strOptString12)) {
                                                            str20 = strOptString12;
                                                            break;
                                                        }
                                                    }
                                                    i3++;
                                                }
                                                Intrinsics.checkNotNull(strOptString10);
                                                if (StringsKt.isBlank(strOptString10)) {
                                                    str21 = strOptString10;
                                                } else {
                                                    str21 = null;
                                                }
                                                if (strOptString8 != 0) {
                                                    str22 = null;
                                                } else {
                                                    str22 = null;
                                                }
                                                if (!arrayList3.isEmpty()) {
                                                    arrayList3 = null;
                                                }
                                                if (arrayList3 != null) {
                                                    strJoinToString$default2 = CollectionsKt.joinToString$default(arrayList3, ", ", null, null, 0, null, null, 62, null);
                                                } else {
                                                    strJoinToString$default2 = null;
                                                }
                                                if (strOptString9 != null) {
                                                    str23 = null;
                                                } else {
                                                    str23 = null;
                                                }
                                                return new MovieInfo(str21, str22, strJoinToString$default2, strOptString11, str19, str20, str23, null, null, RendererCapabilities.DECODER_SUPPORT_MASK, null);
                                            }
                                        }
                                        Log.w(MainActivityMediaHubVodKt.TAG_MEDIAHUB_VOD, "fetchMediaHubMovieInfo hata yanıtı: " + strString);
                                        return null;
                                    }
                                    this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                                    str6 = str24;
                                    this.L$1 = str2;
                                    this.L$2 = obj;
                                    this.L$3 = SpillingKt.nullOutSpilledVariable(movieInfo);
                                    this.label = 1;
                                    vodItemByStreamId = this.$this_fetchMediaHubMovieInfo.getVodDatabase$app_release().vodDao().getVodItemByStreamId(this.$streamId, this);
                                    if (vodItemByStreamId == coroutine_suspended) {
                                        return coroutine_suspended;
                                    }
                                    obj2 = obj;
                                    str7 = str2;
                                    vodItem = (VodItem) vodItemByStreamId;
                                    if (vodItem != null) {
                                        Object obj3 = obj2;
                                        name = vodItem.getName();
                                        str8 = obj3;
                                    } else {
                                        str8 = obj2;
                                        name = "";
                                    }
                                    String str29 = str8 + "/mediahubmx-item.json";
                                    mediaHubAuthSignature$default = KoolResolverKt.getMediaHubAuthSignature$default(false, null, 0, 7, null);
                                    jSONObject = new JSONObject();
                                    intOrNull = StringsKt.toIntOrNull(str7);
                                    if (intOrNull != null) {
                                        jSONObject.put("tmdb", intOrNull.intValue());
                                        jSONObject.put("tmdb_id", intOrNull.intValue());
                                    } else {
                                        jSONObject.put("tmdb", str7);
                                        jSONObject.put("tmdb_id", str7);
                                    }
                                    jSONObject2 = new JSONObject();
                                    str17 = strNormalizeEndpointUrl;
                                    jSONObject2.put("type", "movie");
                                    jSONObject2.put("ids", jSONObject);
                                    if (!StringsKt.isBlank(name)) {
                                        jSONObject2.put("name", name);
                                    }
                                    jSONObject2.put(TranslationsController.RuntimeTranslation.LANGUAGE, "tr");
                                    jSONObject2.put("region", "TR");
                                    jSONObject2.put("clientVersion", "3.1.0");
                                    Request.Builder builderUrl3 = new Request.Builder().url(str29);
                                    RequestBody.Companion companion5 = RequestBody.INSTANCE;
                                    String string3 = jSONObject2.toString();
                                    Intrinsics.checkNotNullExpressionValue(string3, "toString(...)");
                                    Request.Builder builderPost3 = builderUrl3.post(companion5.create(string3, MainActivityMediaHubVodKt.JSON_MEDIA_TYPE));
                                    str16 = str;
                                    builderHeader = builderPost3.header(str16, "okhttp/4.11.0");
                                    str18 = mediaHubAuthSignature$default;
                                    if (str18 != null) {
                                        builderHeader.header("mediahubmx-signature", mediaHubAuthSignature$default);
                                    }
                                    responseExecute = MainActivityMediaHubVodKt.getMediaHubHttpClient().newCall(builderHeader.build()).execute();
                                    if (!responseExecute.getIsSuccessful()) {
                                        Log.w(MainActivityMediaHubVodKt.TAG_MEDIAHUB_VOD, "fetchMediaHubMovieInfo başarısız: HTTP " + responseExecute.code());
                                        responseExecute.close();
                                        return null;
                                    }
                                    responseBodyBody = responseExecute.body();
                                    if (responseBodyBody != null) {
                                        strString = responseBodyBody.string();
                                    } else {
                                        strString = null;
                                    }
                                    if (strString == null) {
                                        strString = "";
                                    }
                                    if (!StringsKt.isBlank(strString)) {
                                        i3 = 0;
                                        if (StringsKt.startsWith$default(strString, "{\"error\"", false, 2, (Object) null)) {
                                            JSONObject jSONObject6 = new JSONObject(strString);
                                            jSONObjectOptJSONObject5 = jSONObject6.optJSONObject("images");
                                            if (jSONObjectOptJSONObject5 != null) {
                                                strOptString8 = jSONObjectOptJSONObject5.optString("poster");
                                            } else {
                                                strOptString8 = null;
                                            }
                                            if (jSONObjectOptJSONObject5 != null) {
                                                strOptString9 = jSONObjectOptJSONObject5.optString("backdrop");
                                            } else {
                                                strOptString9 = null;
                                            }
                                            strOptString10 = jSONObject6.optString(str4);
                                            jSONObjectOptJSONObject6 = jSONObject6.optJSONObject(str3);
                                            if (jSONObjectOptJSONObject6 != null) {
                                                dBoxDouble2 = Boxing.boxDouble(jSONObjectOptJSONObject6.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                                if (dBoxDouble2.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                                    dBoxDouble2 = null;
                                                }
                                                if (dBoxDouble2 != null) {
                                                    double dDoubleValue5 = dBoxDouble2.doubleValue();
                                                    StringCompanionObject stringCompanionObject5 = StringCompanionObject.INSTANCE;
                                                    str19 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue5)}, 1));
                                                    Intrinsics.checkNotNullExpressionValue(str19, "format(...)");
                                                } else {
                                                    str19 = null;
                                                }
                                            } else {
                                                str19 = null;
                                            }
                                            jSONArrayOptJSONArray5 = jSONObject6.optJSONArray(str5);
                                            arrayList3 = new ArrayList();
                                            if (jSONArrayOptJSONArray5 != null) {
                                                length4 = jSONArrayOptJSONArray5.length();
                                                while (i4 < length4) {
                                                    jSONObjectOptJSONObject8 = jSONArrayOptJSONArray5.optJSONObject(i4);
                                                    if (jSONObjectOptJSONObject8 != null) {
                                                        strOptString13 = jSONArrayOptJSONArray5.optString(i4);
                                                    } else {
                                                        strOptString13 = jSONArrayOptJSONArray5.optString(i4);
                                                    }
                                                    Intrinsics.checkNotNull(strOptString13);
                                                    if (!StringsKt.isBlank(strOptString13)) {
                                                        arrayList3.add(strOptString13);
                                                    }
                                                }
                                            }
                                            strOptString11 = jSONObject6.optString(str17);
                                            Intrinsics.checkNotNull(strOptString11);
                                            if (!StringsKt.isBlank(strOptString11)) {
                                                strOptString11 = null;
                                            }
                                            jSONArrayOptJSONArray6 = jSONObject6.optJSONArray(str6);
                                            if (jSONArrayOptJSONArray6 != null) {
                                                str20 = null;
                                                break;
                                            }
                                            length3 = jSONArrayOptJSONArray6.length();
                                            while (true) {
                                                if (i3 >= length3) {
                                                    str20 = null;
                                                    break;
                                                }
                                                jSONObjectOptJSONObject7 = jSONArrayOptJSONArray6.optJSONObject(i3);
                                                if (jSONObjectOptJSONObject7 == null) {
                                                    strOptString12 = jSONObjectOptJSONObject7.optString(ImagesContract.URL);
                                                    Intrinsics.checkNotNull(strOptString12);
                                                    if (!StringsKt.isBlank(strOptString12)) {
                                                        str20 = strOptString12;
                                                        break;
                                                    }
                                                }
                                                i3++;
                                            }
                                            Intrinsics.checkNotNull(strOptString10);
                                            if (StringsKt.isBlank(strOptString10)) {
                                                str21 = strOptString10;
                                            } else {
                                                str21 = null;
                                            }
                                            if (strOptString8 != 0) {
                                                str22 = null;
                                            } else {
                                                str22 = null;
                                            }
                                            if (!arrayList3.isEmpty()) {
                                                arrayList3 = null;
                                            }
                                            if (arrayList3 != null) {
                                                strJoinToString$default2 = CollectionsKt.joinToString$default(arrayList3, ", ", null, null, 0, null, null, 62, null);
                                            } else {
                                                strJoinToString$default2 = null;
                                            }
                                            if (strOptString9 != null) {
                                                str23 = null;
                                            } else {
                                                str23 = null;
                                            }
                                            return new MovieInfo(str21, str22, strJoinToString$default2, strOptString11, str19, str20, str23, null, null, RendererCapabilities.DECODER_SUPPORT_MASK, null);
                                        }
                                    }
                                    Log.w(MainActivityMediaHubVodKt.TAG_MEDIAHUB_VOD, "fetchMediaHubMovieInfo hata yanıtı: " + strString);
                                    return null;
                                    Log.e(str16, "fetchMediaHubMovieInfo hatası: " + e.getMessage(), e);
                                    return null;
                                }
                            } catch (Throwable th13) {
                                th = th13;
                                str2 = mediaHubTmdbId;
                                obj = strNormalizeEndpointUrl;
                                str3 = "ratings";
                                str4 = "description";
                                strNormalizeEndpointUrl = strNormalizeEndpointUrl;
                                str5 = "cast";
                                str24 = str24;
                                Result.Companion companion6 = Result.INSTANCE;
                                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                            }
                        } catch (Throwable th14) {
                            th = th14;
                            str = "User-Agent";
                        }
                    } else {
                        if (i5 != 1) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        String str30 = (String) this.L$2;
                        str7 = (String) this.L$1;
                        ResultKt.throwOnFailure(obj);
                        str = "User-Agent";
                        str6 = "videos";
                        str3 = "ratings";
                        str4 = "description";
                        strNormalizeEndpointUrl = strNormalizeEndpointUrl;
                        str5 = "cast";
                        obj2 = str30;
                        vodItemByStreamId = obj;
                    }
                    if (!responseExecute.getIsSuccessful()) {
                        Log.w(MainActivityMediaHubVodKt.TAG_MEDIAHUB_VOD, "fetchMediaHubMovieInfo başarısız: HTTP " + responseExecute.code());
                        responseExecute.close();
                        return null;
                    }
                    responseBodyBody = responseExecute.body();
                    if (responseBodyBody != null) {
                        strString = responseBodyBody.string();
                    } else {
                        strString = null;
                    }
                    if (strString == null) {
                        strString = "";
                    }
                    if (!StringsKt.isBlank(strString)) {
                        i3 = 0;
                        if (StringsKt.startsWith$default(strString, "{\"error\"", false, 2, (Object) null)) {
                            JSONObject jSONObject7 = new JSONObject(strString);
                            jSONObjectOptJSONObject5 = jSONObject7.optJSONObject("images");
                            if (jSONObjectOptJSONObject5 != null) {
                                strOptString8 = jSONObjectOptJSONObject5.optString("poster");
                            } else {
                                strOptString8 = null;
                            }
                            if (jSONObjectOptJSONObject5 != null) {
                                strOptString9 = jSONObjectOptJSONObject5.optString("backdrop");
                            } else {
                                strOptString9 = null;
                            }
                            strOptString10 = jSONObject7.optString(str4);
                            jSONObjectOptJSONObject6 = jSONObject7.optJSONObject(str3);
                            if (jSONObjectOptJSONObject6 != null) {
                                dBoxDouble2 = Boxing.boxDouble(jSONObjectOptJSONObject6.optDouble("tmdb", FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE));
                                if (dBoxDouble2.doubleValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                                    dBoxDouble2 = null;
                                }
                                if (dBoxDouble2 != null) {
                                    double dDoubleValue6 = dBoxDouble2.doubleValue();
                                    StringCompanionObject stringCompanionObject6 = StringCompanionObject.INSTANCE;
                                    str19 = String.format("%.1f", Arrays.copyOf(new Object[]{Boxing.boxDouble(dDoubleValue6)}, 1));
                                    Intrinsics.checkNotNullExpressionValue(str19, "format(...)");
                                } else {
                                    str19 = null;
                                }
                            } else {
                                str19 = null;
                            }
                            jSONArrayOptJSONArray5 = jSONObject7.optJSONArray(str5);
                            arrayList3 = new ArrayList();
                            if (jSONArrayOptJSONArray5 != null) {
                                length4 = jSONArrayOptJSONArray5.length();
                                while (i4 < length4) {
                                    jSONObjectOptJSONObject8 = jSONArrayOptJSONArray5.optJSONObject(i4);
                                    if (jSONObjectOptJSONObject8 != null) {
                                        strOptString13 = jSONArrayOptJSONArray5.optString(i4);
                                    } else {
                                        strOptString13 = jSONArrayOptJSONArray5.optString(i4);
                                    }
                                    Intrinsics.checkNotNull(strOptString13);
                                    if (!StringsKt.isBlank(strOptString13)) {
                                        arrayList3.add(strOptString13);
                                    }
                                }
                            }
                            strOptString11 = jSONObject7.optString(str17);
                            Intrinsics.checkNotNull(strOptString11);
                            if (!StringsKt.isBlank(strOptString11)) {
                                strOptString11 = null;
                            }
                            jSONArrayOptJSONArray6 = jSONObject7.optJSONArray(str6);
                            if (jSONArrayOptJSONArray6 != null) {
                                str20 = null;
                                break;
                            }
                            length3 = jSONArrayOptJSONArray6.length();
                            while (true) {
                                if (i3 >= length3) {
                                    str20 = null;
                                    break;
                                }
                                jSONObjectOptJSONObject7 = jSONArrayOptJSONArray6.optJSONObject(i3);
                                if (jSONObjectOptJSONObject7 == null) {
                                    strOptString12 = jSONObjectOptJSONObject7.optString(ImagesContract.URL);
                                    Intrinsics.checkNotNull(strOptString12);
                                    if (!StringsKt.isBlank(strOptString12)) {
                                        str20 = strOptString12;
                                        break;
                                    }
                                }
                                i3++;
                            }
                            Intrinsics.checkNotNull(strOptString10);
                            if (StringsKt.isBlank(strOptString10)) {
                                str21 = strOptString10;
                            } else {
                                str21 = null;
                            }
                            if (strOptString8 != 0) {
                                str22 = null;
                            } else {
                                str22 = null;
                            }
                            if (!arrayList3.isEmpty()) {
                                arrayList3 = null;
                            }
                            if (arrayList3 != null) {
                                strJoinToString$default2 = CollectionsKt.joinToString$default(arrayList3, ", ", null, null, 0, null, null, 62, null);
                            } else {
                                strJoinToString$default2 = null;
                            }
                            if (strOptString9 != null) {
                                str23 = null;
                            } else {
                                str23 = null;
                            }
                            return new MovieInfo(str21, str22, strJoinToString$default2, strOptString11, str19, str20, str23, null, null, RendererCapabilities.DECODER_SUPPORT_MASK, null);
                        }
                    }
                    Log.w(MainActivityMediaHubVodKt.TAG_MEDIAHUB_VOD, "fetchMediaHubMovieInfo hata yanıtı: " + strString);
                    return null;
                } catch (Exception e) {
                    e = e;
                }
                jSONObject = new JSONObject();
                intOrNull = StringsKt.toIntOrNull(str7);
                if (intOrNull != null) {
                    jSONObject.put("tmdb", intOrNull.intValue());
                    jSONObject.put("tmdb_id", intOrNull.intValue());
                } else {
                    jSONObject.put("tmdb", str7);
                    jSONObject.put("tmdb_id", str7);
                }
                jSONObject2 = new JSONObject();
                str17 = strNormalizeEndpointUrl;
                jSONObject2.put("type", "movie");
                jSONObject2.put("ids", jSONObject);
                if (!StringsKt.isBlank(name)) {
                    jSONObject2.put("name", name);
                }
                jSONObject2.put(TranslationsController.RuntimeTranslation.LANGUAGE, "tr");
                jSONObject2.put("region", "TR");
                jSONObject2.put("clientVersion", "3.1.0");
                Request.Builder builderUrl4 = new Request.Builder().url(str29);
                RequestBody.Companion companion7 = RequestBody.INSTANCE;
                String string4 = jSONObject2.toString();
                Intrinsics.checkNotNullExpressionValue(string4, "toString(...)");
                Request.Builder builderPost4 = builderUrl4.post(companion7.create(string4, MainActivityMediaHubVodKt.JSON_MEDIA_TYPE));
                str16 = str;
                builderHeader = builderPost4.header(str16, "okhttp/4.11.0");
                str18 = mediaHubAuthSignature$default;
                if (str18 != null) {
                    builderHeader.header("mediahubmx-signature", mediaHubAuthSignature$default);
                }
                responseExecute = MainActivityMediaHubVodKt.getMediaHubHttpClient().newCall(builderHeader.build()).execute();
            } catch (Exception e2) {
                e = e2;
                str16 = MainActivityMediaHubVodKt.TAG_MEDIAHUB_VOD;
            }
            vodItem = (VodItem) vodItemByStreamId;
            if (vodItem != null) {
                Object obj4 = obj2;
                name = vodItem.getName();
                str8 = obj4;
            } else {
                str8 = obj2;
                name = "";
            }
            String str210 = str8 + "/mediahubmx-item.json";
            mediaHubAuthSignature$default = KoolResolverKt.getMediaHubAuthSignature$default(false, null, 0, 7, null);
            Log.e(str16, "fetchMediaHubMovieInfo hatası: " + e.getMessage(), e);
            return null;
        }
    }

    public static final Object fetchMediaHubMovieInfo(MainActivity mainActivity, VodSource vodSource, String str, String str2, Continuation<? super MovieInfo> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C06222(str, vodSource, str2, mainActivity, null), continuation);
    }

    public static /* synthetic */ Object fetchMediaHubSeriesInfo$default(MainActivity mainActivity, VodSource vodSource, String str, String str2, Continuation continuation, int i, Object obj) {
        if ((i & 4) != 0) {
            str2 = null;
        }
        return fetchMediaHubSeriesInfo(mainActivity, vodSource, str, str2, continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityMediaHubVod.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/ParsedSeriesData;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMediaHubVodKt$fetchMediaHubSeriesInfo$2", f = "MainActivityMediaHubVod.kt", i = {0, 0, 0, 0}, l = {868}, m = "invokeSuspend", n = {"$this$withContext", "tmdbId", "serverUrl", "v2Result"}, s = {"L$0", "L$1", "L$2", "L$3"}, v = 1)
    static final class C06232 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super ParsedSeriesData>, Object> {
        final /* synthetic */ String $seriesName;
        final /* synthetic */ VodSource $source;
        final /* synthetic */ String $streamId;
        final /* synthetic */ MainActivity $this_fetchMediaHubSeriesInfo;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06232(String str, VodSource vodSource, String str2, MainActivity mainActivity, Continuation<? super C06232> continuation) {
            super(2, continuation);
            this.$streamId = str;
            this.$source = vodSource;
            this.$seriesName = str2;
            this.$this_fetchMediaHubSeriesInfo = mainActivity;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06232 c06232 = new C06232(this.$streamId, this.$source, this.$seriesName, this.$this_fetchMediaHubSeriesInfo, continuation);
            c06232.L$0 = obj;
            return c06232;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super ParsedSeriesData> continuation) {
            return ((C06232) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Failed to calculate best type for var: r2v52 ??
        jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r2v52 ??, new type: org.json.JSONObject
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.calculateFromBounds(FixTypesVisitor.java:159)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.setBestType(FixTypesVisitor.java:136)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.deduceType(FixTypesVisitor.java:241)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryDeduceTypes(FixTypesVisitor.java:224)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
        Caused by: java.lang.NullPointerException
         */
        /* JADX WARN: Failed to calculate best type for var: r2v52 ??
        jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r2v52 ??, new type: org.json.JSONObject
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$2(TypeInferenceVisitor.java:103)
        	at java.base/java.util.ArrayList.forEach(ArrayList.java:1604)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
        Caused by: java.lang.NullPointerException
         */
        /* JADX WARN: Failed to calculate best type for var: r2v53 ??
        jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r2v53 ??, new type: org.json.JSONArray
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.calculateFromBounds(FixTypesVisitor.java:159)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.setBestType(FixTypesVisitor.java:136)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.deduceType(FixTypesVisitor.java:241)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryDeduceTypes(FixTypesVisitor.java:224)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
        Caused by: java.lang.NullPointerException
         */
        /* JADX WARN: Failed to calculate best type for var: r2v53 ??
        jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r2v53 ??, new type: org.json.JSONArray
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$2(TypeInferenceVisitor.java:103)
        	at java.base/java.util.ArrayList.forEach(ArrayList.java:1604)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
        Caused by: java.lang.NullPointerException
         */
        /* JADX WARN: Failed to calculate best type for var: r2v54 ??
        jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r2v54 ??, new type: org.json.JSONArray
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.calculateFromBounds(FixTypesVisitor.java:159)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.setBestType(FixTypesVisitor.java:136)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.deduceType(FixTypesVisitor.java:241)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryDeduceTypes(FixTypesVisitor.java:224)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
        Caused by: java.lang.NullPointerException
         */
        /* JADX WARN: Failed to calculate best type for var: r2v54 ??
        jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r2v54 ??, new type: org.json.JSONArray
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$2(TypeInferenceVisitor.java:103)
        	at java.base/java.util.ArrayList.forEach(ArrayList.java:1604)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
        Caused by: java.lang.NullPointerException
         */
        /* JADX WARN: Failed to calculate best type for var: r2v61 ??
        jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r2v61 ??, new type: org.json.JSONArray
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$2(TypeInferenceVisitor.java:103)
        	at java.base/java.util.ArrayList.forEach(ArrayList.java:1604)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
        Caused by: java.lang.NullPointerException
         */
        /* JADX WARN: Failed to calculate best type for var: r6v23 ??
        jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r6v23 ??, new type: int
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.calculateFromBounds(FixTypesVisitor.java:159)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.setBestType(FixTypesVisitor.java:136)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.deduceType(FixTypesVisitor.java:241)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryDeduceTypes(FixTypesVisitor.java:224)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
        Caused by: java.lang.NullPointerException
         */
        /* JADX WARN: Failed to calculate best type for var: r6v23 ??
        jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r6v23 ??, new type: int
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$2(TypeInferenceVisitor.java:103)
        	at java.base/java.util.ArrayList.forEach(ArrayList.java:1604)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
        Caused by: java.lang.NullPointerException
         */
        /* JADX WARN: Failed to calculate best type for var: r7v11 ??
        jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r7v11 ??, new type: int
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$2(TypeInferenceVisitor.java:103)
        	at java.base/java.util.ArrayList.forEach(ArrayList.java:1604)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
        Caused by: java.lang.NullPointerException
         */
        /* JADX WARN: Failed to calculate best type for var: r7v7 ??
        jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r7v7 ??, new type: int
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$2(TypeInferenceVisitor.java:103)
        	at java.base/java.util.ArrayList.forEach(ArrayList.java:1604)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
        Caused by: java.lang.NullPointerException
         */
        /* JADX WARN: Failed to calculate best type for var: r7v8 ??
        jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r7v8 ??, new type: int
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.calculateFromBounds(TypeInferenceVisitor.java:147)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.setBestType(TypeInferenceVisitor.java:125)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.lambda$runTypePropagation$2(TypeInferenceVisitor.java:103)
        	at java.base/java.util.ArrayList.forEach(ArrayList.java:1604)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.runTypePropagation(TypeInferenceVisitor.java:103)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:75)
        Caused by: java.lang.NullPointerException
         */
        /*  JADX ERROR: Types fix failed
            jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r6v23 ??, new type: int
            	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
            	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryPossibleTypes(FixTypesVisitor.java:186)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.deduceType(FixTypesVisitor.java:245)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryDeduceTypes(FixTypesVisitor.java:224)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
            Caused by: java.lang.NullPointerException
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r55) {
            /*
                Method dump skipped, instruction units count: 2462
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityMediaHubVodKt.C06232.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    public static final Object fetchMediaHubSeriesInfo(MainActivity mainActivity, VodSource vodSource, String str, String str2, Continuation<? super ParsedSeriesData> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C06232(str, vodSource, str2, mainActivity, null), continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMediaHubVodKt$resolveSingleMHubSource$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityMediaHubVod.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMediaHubVodKt$resolveSingleMHubSource$2", f = "MainActivityMediaHubVod.kt", i = {0, 0, 0, 0, 0}, l = {1002}, m = "invokeSuspend", n = {"$this$withContext", "candidateUrl", "normalized", "$this$invokeSuspend_u24lambda_u240", "$i$a$-runCatching-MainActivityMediaHubVodKt$resolveSingleMHubSource$2$resolved$1"}, s = {"L$0", "L$1", "L$2", "L$3", "I$0"}, v = 1)
    static final class C06262 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super String>, Object> {
        final /* synthetic */ String $serverUrl;
        final /* synthetic */ MHubEngine.MHubSourceItem $sourceItem;
        int I$0;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06262(MHubEngine.MHubSourceItem mHubSourceItem, String str, Continuation<? super C06262> continuation) {
            super(2, continuation);
            this.$sourceItem = mHubSourceItem;
            this.$serverUrl = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C06262 c06262 = new C06262(this.$sourceItem, this.$serverUrl, continuation);
            c06262.L$0 = obj;
            return c06262;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super String> continuation) {
            return ((C06262) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:26:0x00be  */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            String str;
            Throwable th;
            String str2;
            Object objM11376constructorimpl;
            String strOptString;
            String strOptString2;
            String str3;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                String url = this.$sourceItem.getUrl();
                String strNormalizeEndpointUrl = MediaHubClient.INSTANCE.normalizeEndpointUrl(this.$serverUrl);
                try {
                    Result.Companion companion = Result.INSTANCE;
                    MHubEngine mHubEngine = MHubEngine.INSTANCE;
                    this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                    this.L$1 = url;
                    this.L$2 = strNormalizeEndpointUrl;
                    this.L$3 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                    this.I$0 = 0;
                    this.label = 1;
                    Object objResolveVodAddonManifest = mHubEngine.resolveVodAddonManifest(strNormalizeEndpointUrl, this);
                    if (objResolveVodAddonManifest == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    str = url;
                    obj = objResolveVodAddonManifest;
                    str2 = strNormalizeEndpointUrl;
                } catch (Throwable th2) {
                    str = url;
                    th = th2;
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                str2 = (String) this.L$2;
                str = (String) this.L$1;
                try {
                    ResultKt.throwOnFailure(obj);
                } catch (Throwable th3) {
                    th = th3;
                    Result.Companion companion3 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
            }
            Pair pair = (Pair) obj;
            if (pair != null && (str3 = (String) pair.getSecond()) != null) {
                str2 = str3;
            }
            Response responseExecute = MainActivityMediaHubVodKt.getMediaHubResolveHttpClient().newCall(new Request.Builder().url(str2 + "/resolve?url=" + Uri.encode(str)).addHeader("User-Agent", "Mozilla/5.0").addHeader("Accept", "application/json").build()).execute();
            try {
                Response response = responseExecute;
                if (response.getIsSuccessful()) {
                    ResponseBody responseBodyBody = response.body();
                    String strString = responseBodyBody != null ? responseBodyBody.string() : null;
                    if (strString == null) {
                        strString = "";
                    }
                    if (StringsKt.isBlank(strString) || StringsKt.startsWith$default(strString, "{\"error\"", false, 2, (Object) null)) {
                        strOptString = null;
                    } else {
                        JSONObject jSONObject = new JSONObject(strString);
                        strOptString = jSONObject.optString(ImagesContract.URL);
                        if (jSONObject.has("clientFetch")) {
                            JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("clientFetch");
                            if (jSONObjectOptJSONObject == null || (strOptString2 = jSONObjectOptJSONObject.optString(ImagesContract.URL)) == null) {
                                strOptString2 = jSONObject.optString("clientFetch");
                            }
                        } else {
                            strOptString2 = null;
                        }
                        Intrinsics.checkNotNull(strOptString);
                        if (StringsKt.isBlank(strOptString) || !StringsKt.startsWith$default(strOptString, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                            String str4 = strOptString2;
                            if (str4 == null || StringsKt.isBlank(str4) || !StringsKt.startsWith$default(strOptString2, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                strOptString = null;
                            } else {
                                strOptString = strOptString2;
                            }
                        }
                    }
                } else {
                    strOptString = null;
                }
                CloseableKt.closeFinally(responseExecute, null);
                objM11376constructorimpl = Result.m11376constructorimpl(strOptString);
                String str5 = (String) (Result.m11382isFailureimpl(objM11376constructorimpl) ? null : objM11376constructorimpl);
                String str6 = str5;
                if (str6 != null && !StringsKt.isBlank(str6)) {
                    Log.i(MainActivityMediaHubVodKt.TAG_MEDIAHUB_VOD, "mHub v2 kaynak resolve ile çözüldü (" + this.$sourceItem.getName() + "): " + str5);
                    return str5;
                }
                Log.i(MainActivityMediaHubVodKt.TAG_MEDIAHUB_VOD, "mHub v2 kaynak doğrudan URL olarak döndürülüyor (" + this.$sourceItem.getName() + "): " + str);
                return str;
            } catch (Throwable th4) {
                try {
                    throw th4;
                } catch (Throwable th5) {
                    CloseableKt.closeFinally(responseExecute, th4);
                    throw th5;
                }
            }
        }
    }

    public static final Object resolveSingleMHubSource(String str, MHubEngine.MHubSourceItem mHubSourceItem, Continuation<? super String> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C06262(mHubSourceItem, str, null), continuation);
    }

    public static /* synthetic */ Object resolveMediaHubVodUrl$default(VodItem vodItem, VodSource vodSource, String str, Function1 function1, Continuation continuation, int i, Object obj) {
        if ((i & 8) != 0) {
            function1 = null;
        }
        return resolveMediaHubVodUrl(vodItem, vodSource, str, function1, continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityMediaHubVod.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMediaHubVodKt$resolveMediaHubVodUrl$2", f = "MainActivityMediaHubVod.kt", i = {0, 0, 0, 1, 1, 1, 1, 1, 1, 1}, l = {1069, 1089}, m = "invokeSuspend", n = {"tmdbId", "serverUrl", "formattedItemId", "tmdbId", "serverUrl", "formattedItemId", "v2Sources", "sortedV2Sources", "sourceItem", "candidateUrl"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3", "L$4", "L$6", "L$7"}, v = 1)
    static final class C06252 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super String>, Object> {
        final /* synthetic */ String $currentPlaybackStreamId;
        final /* synthetic */ Function1<List<MHubEngine.MHubSourceItem>, Unit> $onSourcesLoaded;
        final /* synthetic */ VodItem $vodItem;
        final /* synthetic */ VodSource $vodSource;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        C06252(VodItem vodItem, VodSource vodSource, String str, Function1<? super List<MHubEngine.MHubSourceItem>, Unit> function1, Continuation<? super C06252> continuation) {
            super(2, continuation);
            this.$vodItem = vodItem;
            this.$vodSource = vodSource;
            this.$currentPlaybackStreamId = str;
            this.$onSourcesLoaded = function1;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06252(this.$vodItem, this.$vodSource, this.$currentPlaybackStreamId, this.$onSourcesLoaded, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super String> continuation) {
            return ((C06252) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:45:0x01b7  */
        /* JADX WARN: Code duplicated, block: B:47:0x01d1  */
        /* JADX WARN: Code duplicated, block: B:48:0x01d4  */
        /* JADX WARN: Code duplicated, block: B:52:0x022c  */
        /* JADX WARN: Code duplicated, block: B:55:0x023b A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:56:0x023c  */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:52:0x022c -> B:53:0x0230). Please report as a decompilation issue!!! */
        /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
            jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
            	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
            	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
            	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r33) {
            /*
                Method dump skipped, instruction units count: 1439
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityMediaHubVodKt.C06252.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    public static final Object resolveMediaHubVodUrl(VodItem vodItem, VodSource vodSource, String str, Function1<? super List<MHubEngine.MHubSourceItem>, Unit> function1, Continuation<? super String> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new C06252(vodItem, vodSource, str, function1, null), continuation);
    }
}
