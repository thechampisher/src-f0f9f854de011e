package com.gunes.tv;

import android.util.Log;
import androidx.compose.ui.spatial.RectListKt;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.webkit.ProxyConfig;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonToken;
import java.io.IOException;
import java.net.URI;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.Semaphore;
import java.util.concurrent.atomic.AtomicInteger;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Deferred;
import kotlinx.coroutines.Dispatchers;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: MainActivityMacVod.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000L\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\b\t\n\u0002\u0010#\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\u001a\"\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0081@¢\u0006\u0002\u0010\u0007\u001a\u0016\u0010\b\u001a\b\u0012\u0004\u0012\u00020\n0\t2\u0006\u0010\u000b\u001a\u00020\nH\u0000\u001aB\u0010\f\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\r*\u00020\u00022\u0006\u0010\u000e\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\n2\u0012\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\rH\u0083@¢\u0006\u0002\u0010\u0011\u001ap\u0010\u0012\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u000e\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\n2\u0006\u0010\u0013\u001a\u00020\n2\u0012\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\r2\u0006\u0010\u0003\u001a\u00020\u00042\u0012\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\r2\u0006\u0010\u0005\u001a\u00020\u00062\f\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\n0\u0017H\u0083@¢\u0006\u0002\u0010\u0018\u001a0\u0010\u0019\u001a\u0004\u0018\u00010\u001a*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u001b\u001a\u00020\u001c2\n\b\u0002\u0010\u001d\u001a\u0004\u0018\u00010\nH\u0081@¢\u0006\u0002\u0010\u001e\u001a$\u0010\u001f\u001a\u0004\u0018\u00010 *\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u0006\u0010!\u001a\u00020\nH\u0081@¢\u0006\u0002\u0010\"¨\u0006#"}, d2 = {"fetchMacVod", "", "Lcom/gunes/tv/MainActivity;", "source", "Lcom/gunes/tv/VodSource;", "dao", "Lcom/gunes/tv/VodDao;", "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "buildPortalCandidatesFromUrl", "", "", "rawUrl", "fetchMacGenres", "", "portalUrl", "type", "headers", "(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "streamParseMacVodItems", "vodType", "genreMap", "authedHeaders", "existingIds", "", "(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lcom/gunes/tv/VodDao;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchMacMovieInfo", "Lcom/gunes/tv/MovieInfo;", "vodId", "", "macOriginalId", "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchMacSeriesInfo", "Lcom/gunes/tv/ParsedSeriesData;", "seriesId", "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MainActivityMacVodKt {

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMacVodKt$fetchMacGenres$1, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityMacVod.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMacVodKt", f = "MainActivityMacVod.kt", i = {0, 0, 0, 0, 0}, l = {135}, m = "fetchMacGenres", n = {"$this$fetchMacGenres", "portalUrl", "type", "headers", ImagesContract.URL}, s = {"L$0", "L$1", "L$2", "L$3", "L$4"}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainActivityMacVodKt.fetchMacGenres(null, null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMacVodKt$fetchMacMovieInfo$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityMacVod.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMacVodKt", f = "MainActivityMacVod.kt", i = {0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2}, l = {475, 476, 478}, m = "fetchMacMovieInfo", n = {"$this$fetchMacMovieInfo", "source", "macOriginalId", "dao", "vodId", "$this$fetchMacMovieInfo", "source", "macOriginalId", "dao", "vodId", "$this$fetchMacMovieInfo", "source", "macOriginalId", "dao", "vodId"}, s = {"L$0", "L$1", "L$2", "L$3", "I$0", "L$0", "L$1", "L$2", "L$3", "I$0", "L$0", "L$1", "L$2", "L$3", "I$0"}, v = 1)
    static final class C06171 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        C06171(Continuation<? super C06171> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainActivityMacVodKt.fetchMacMovieInfo(null, null, 0, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMacVodKt$fetchMacSeriesInfo$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityMacVod.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMacVodKt", f = "MainActivityMacVod.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4}, l = {TypedValues.PositionType.TYPE_PERCENT_HEIGHT, 519, 520, 524, 544}, m = "fetchMacSeriesInfo", n = {"$this$fetchMacSeriesInfo", "source", "seriesId", "macAddress", "portalUrl", "stbUA", "baseHeaders", "candidates", "token", "c", "$this$fetchMacSeriesInfo", "source", "seriesId", "macAddress", "portalUrl", "stbUA", "baseHeaders", "candidates", "portal", "token", "authedHeaders", "dao", "realMovieId", "$this$fetchMacSeriesInfo", "source", "seriesId", "macAddress", "portalUrl", "stbUA", "baseHeaders", "candidates", "portal", "token", "authedHeaders", "dao", "realMovieId", "$this$fetchMacSeriesInfo", "source", "seriesId", "macAddress", "portalUrl", "stbUA", "baseHeaders", "candidates", "portal", "token", "authedHeaders", "dao", "realMovieId", "dbItem", "internalId", "$this$fetchMacSeriesInfo", "source", "seriesId", "macAddress", "portalUrl", "stbUA", "baseHeaders", "candidates", "portal", "token", "authedHeaders", "dao", "realMovieId", "seriesInfo", "dbItem", "cleanMovieId", "allSeasonsData", ImagesContract.URL, "page", "hasMore"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$10", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$13", "L$14", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$13", "L$14", "L$15", "L$16", "L$17", "I$0", "I$1"}, v = 1)
    static final class C06181 extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$10;
        Object L$11;
        Object L$12;
        Object L$13;
        Object L$14;
        Object L$15;
        Object L$16;
        Object L$17;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        int label;
        /* synthetic */ Object result;

        C06181(Continuation<? super C06181> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainActivityMacVodKt.fetchMacSeriesInfo(null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMacVodKt$fetchMacVod$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityMacVod.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMacVodKt", f = "MainActivityMacVod.kt", i = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4}, l = {32, 50, 58, RectListKt.BitOffsetForGesturable, 104}, m = "fetchMacVod", n = {"$this$fetchMacVod", "source", "dao", "macAddress", "portalUrl", "stbUA", "baseHeaders", "candidates", "token", "candidate", "$this$fetchMacVod", "source", "dao", "macAddress", "portalUrl", "stbUA", "baseHeaders", "candidates", "workingPortal", "token", "authedHeaders", "portal", "vodGenreMap", "seriesGenreMap", "$this$fetchMacVod", "source", "dao", "macAddress", "portalUrl", "stbUA", "baseHeaders", "candidates", "workingPortal", "token", "authedHeaders", "portal", "vodGenreMap", "seriesGenreMap", "existingIds", "$this$fetchMacVod", "source", "dao", "macAddress", "portalUrl", "stbUA", "baseHeaders", "candidates", "workingPortal", "token", "authedHeaders", "portal", "vodGenreMap", "seriesGenreMap", "existingIds", "vodOk", "seriesOk", "$this$fetchMacVod", "source", "dao", "macAddress", "portalUrl", "stbUA", "baseHeaders", "candidates", "workingPortal", "token", "authedHeaders", "portal", "vodGenreMap", "seriesGenreMap", "existingIds", "vodOk", "seriesOk", "$this$forEach$iv", "element$iv", "chunk", "anySuccess", "$i$f$forEach", "$i$a$-forEach-MainActivityMacVodKt$fetchMacVod$6"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$10", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$13", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$13", "L$14", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$13", "L$14", "L$15", "L$16", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$11", "L$12", "L$13", "L$14", "L$15", "L$16", "L$17", "L$19", "L$20", "I$0", "I$1", "I$2"}, v = 1)
    static final class C06191 extends ContinuationImpl {
        int I$0;
        int I$1;
        int I$2;
        Object L$0;
        Object L$1;
        Object L$10;
        Object L$11;
        Object L$12;
        Object L$13;
        Object L$14;
        Object L$15;
        Object L$16;
        Object L$17;
        Object L$18;
        Object L$19;
        Object L$2;
        Object L$20;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        int label;
        /* synthetic */ Object result;

        C06191(Continuation<? super C06191> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainActivityMacVodKt.fetchMacVod(null, null, null, this);
        }
    }

    /* JADX WARN: Code duplicated, block: B:41:0x02b2  */
    /* JADX WARN: Code duplicated, block: B:44:0x02e4  */
    /* JADX WARN: Code duplicated, block: B:47:0x02f9  */
    /* JADX WARN: Code duplicated, block: B:75:0x04f8  */
    /* JADX WARN: Code duplicated, block: B:78:0x0508  */
    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    /* JADX WARN: Code duplicated, block: B:82:0x0510  */
    /* JADX WARN: Code duplicated, block: B:84:0x0513  */
    /* JADX WARN: Code duplicated, block: B:86:0x0520  */
    /* JADX WARN: Code duplicated, block: B:89:0x054e  */
    /* JADX WARN: Code duplicated, block: B:92:0x05ec  */
    /* JADX WARN: Code duplicated, block: B:94:0x0603  */
    /* JADX WARN: Code duplicated, block: B:97:0x060b  */
    /* JADX WARN: Code duplicated, block: B:98:0x060d  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:44:0x02e4 -> B:45:0x02f1). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:92:0x05ec -> B:93:0x05f8). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public static final java.lang.Object fetchMacVod(com.gunes.tv.MainActivity r30, com.gunes.tv.VodSource r31, com.gunes.tv.VodDao r32, kotlin.coroutines.Continuation<? super java.lang.Boolean> r33) {
        /*
            Method dump skipped, instruction units count: 1579
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityMacVodKt.fetchMacVod(com.gunes.tv.MainActivity, com.gunes.tv.VodSource, com.gunes.tv.VodDao, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMacVodKt$fetchMacVod$4, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityMacVod.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMacVodKt$fetchMacVod$4", f = "MainActivityMacVod.kt", i = {0, 0, 0, 1, 1, 1}, l = {53, 54}, m = "invokeSuspend", n = {"$this$coroutineScope", "dVod", "dSeries", "$this$coroutineScope", "dVod", "dSeries"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2"}, v = 1)
    static final class AnonymousClass4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Map<String, String> $authedHeaders;
        final /* synthetic */ String $portal;
        final /* synthetic */ Ref.ObjectRef<Map<String, String>> $seriesGenreMap;
        final /* synthetic */ MainActivity $this_fetchMacVod;
        final /* synthetic */ Ref.ObjectRef<Map<String, String>> $vodGenreMap;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass4(Ref.ObjectRef<Map<String, String>> objectRef, Ref.ObjectRef<Map<String, String>> objectRef2, MainActivity mainActivity, String str, Map<String, String> map, Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
            this.$vodGenreMap = objectRef;
            this.$seriesGenreMap = objectRef2;
            this.$this_fetchMacVod = mainActivity;
            this.$portal = str;
            this.$authedHeaders = map;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass4 anonymousClass4 = new AnonymousClass4(this.$vodGenreMap, this.$seriesGenreMap, this.$this_fetchMacVod, this.$portal, this.$authedHeaders, continuation);
            anonymousClass4.L$0 = obj;
            return anonymousClass4;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Deferred deferredAsync$default;
            Ref.ObjectRef<Map<String, String>> objectRef;
            Deferred deferred;
            T t;
            Ref.ObjectRef<Map<String, String>> objectRef2;
            T t2;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                Deferred deferredAsync$default2 = BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new MainActivityMacVodKt$fetchMacVod$4$dVod$1(this.$this_fetchMacVod, this.$portal, this.$authedHeaders, null), 3, null);
                deferredAsync$default = BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new MainActivityMacVodKt$fetchMacVod$4$dSeries$1(this.$this_fetchMacVod, this.$portal, this.$authedHeaders, null), 3, null);
                objectRef = this.$vodGenreMap;
                this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.L$1 = SpillingKt.nullOutSpilledVariable(deferredAsync$default2);
                this.L$2 = deferredAsync$default;
                this.L$3 = objectRef;
                this.label = 1;
                Object objAwait = deferredAsync$default2.await(this);
                if (objAwait != coroutine_suspended) {
                    deferred = deferredAsync$default2;
                    t = objAwait;
                }
                return coroutine_suspended;
            }
            if (i == 1) {
                objectRef = (Ref.ObjectRef) this.L$3;
                deferredAsync$default = (Deferred) this.L$2;
                deferred = (Deferred) this.L$1;
                ResultKt.throwOnFailure(obj);
                t = obj;
            } else {
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                objectRef2 = (Ref.ObjectRef) this.L$3;
                ResultKt.throwOnFailure(obj);
                t2 = obj;
            }
            objectRef2.element = t2;
            return Unit.INSTANCE;
            objectRef.element = t;
            Ref.ObjectRef<Map<String, String>> objectRef3 = this.$seriesGenreMap;
            this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
            this.L$1 = SpillingKt.nullOutSpilledVariable(deferred);
            this.L$2 = SpillingKt.nullOutSpilledVariable(deferredAsync$default);
            this.L$3 = objectRef3;
            this.label = 2;
            Object objAwait2 = deferredAsync$default.await(this);
            if (objAwait2 != coroutine_suspended) {
                objectRef2 = objectRef3;
                t2 = objAwait2;
                objectRef2.element = t2;
                return Unit.INSTANCE;
            }
            return coroutine_suspended;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMacVodKt$fetchMacVod$5, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityMacVod.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMacVodKt$fetchMacVod$5", f = "MainActivityMacVod.kt", i = {0, 0, 0, 1, 1, 1}, l = {97, VodProgressLookupKt.WATCHED_PROGRESS_THRESHOLD}, m = "invokeSuspend", n = {"$this$coroutineScope", "vodJob", "seriesJob", "$this$coroutineScope", "vodJob", "seriesJob"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2"}, v = 1)
    static final class AnonymousClass5 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Map<String, String> $authedHeaders;
        final /* synthetic */ VodDao $dao;
        final /* synthetic */ ConcurrentHashMap.KeySetView<String, Boolean> $existingIds;
        final /* synthetic */ String $portal;
        final /* synthetic */ Ref.ObjectRef<Map<String, String>> $seriesGenreMap;
        final /* synthetic */ Ref.BooleanRef $seriesOk;
        final /* synthetic */ VodSource $source;
        final /* synthetic */ MainActivity $this_fetchMacVod;
        final /* synthetic */ Ref.ObjectRef<Map<String, String>> $vodGenreMap;
        final /* synthetic */ Ref.BooleanRef $vodOk;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass5(Ref.BooleanRef booleanRef, Ref.BooleanRef booleanRef2, MainActivity mainActivity, String str, Ref.ObjectRef<Map<String, String>> objectRef, VodSource vodSource, Map<String, String> map, VodDao vodDao, ConcurrentHashMap.KeySetView<String, Boolean> keySetView, Ref.ObjectRef<Map<String, String>> objectRef2, Continuation<? super AnonymousClass5> continuation) {
            super(2, continuation);
            this.$vodOk = booleanRef;
            this.$seriesOk = booleanRef2;
            this.$this_fetchMacVod = mainActivity;
            this.$portal = str;
            this.$vodGenreMap = objectRef;
            this.$source = vodSource;
            this.$authedHeaders = map;
            this.$dao = vodDao;
            this.$existingIds = keySetView;
            this.$seriesGenreMap = objectRef2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass5 anonymousClass5 = new AnonymousClass5(this.$vodOk, this.$seriesOk, this.$this_fetchMacVod, this.$portal, this.$vodGenreMap, this.$source, this.$authedHeaders, this.$dao, this.$existingIds, this.$seriesGenreMap, continuation);
            anonymousClass5.L$0 = obj;
            return anonymousClass5;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass5) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Deferred deferredAsync$default;
            Deferred deferredAsync$default2;
            Ref.BooleanRef booleanRef;
            Object objAwait;
            Object objAwait2;
            Ref.BooleanRef booleanRef2;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                deferredAsync$default = BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new MainActivityMacVodKt$fetchMacVod$5$vodJob$1(this.$this_fetchMacVod, this.$portal, this.$vodGenreMap, this.$source, this.$authedHeaders, this.$dao, this.$existingIds, null), 3, null);
                deferredAsync$default2 = BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new MainActivityMacVodKt$fetchMacVod$5$seriesJob$1(this.$this_fetchMacVod, this.$portal, this.$seriesGenreMap, this.$source, this.$authedHeaders, this.$dao, this.$existingIds, null), 3, null);
                booleanRef = this.$vodOk;
                this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.L$1 = SpillingKt.nullOutSpilledVariable(deferredAsync$default);
                this.L$2 = deferredAsync$default2;
                this.L$3 = booleanRef;
                this.label = 1;
                objAwait = deferredAsync$default.await(this);
                if (objAwait != coroutine_suspended) {
                }
                return coroutine_suspended;
            }
            if (i == 1) {
                booleanRef = (Ref.BooleanRef) this.L$3;
                deferredAsync$default2 = (Deferred) this.L$2;
                Deferred deferred = (Deferred) this.L$1;
                ResultKt.throwOnFailure(obj);
                deferredAsync$default = deferred;
                objAwait = obj;
            } else {
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                booleanRef2 = (Ref.BooleanRef) this.L$3;
                ResultKt.throwOnFailure(obj);
                objAwait2 = obj;
            }
            booleanRef2.element = ((Boolean) objAwait2).booleanValue();
            return Unit.INSTANCE;
            booleanRef.element = ((Boolean) objAwait).booleanValue();
            Ref.BooleanRef booleanRef3 = this.$seriesOk;
            this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
            this.L$1 = SpillingKt.nullOutSpilledVariable(deferredAsync$default);
            this.L$2 = SpillingKt.nullOutSpilledVariable(deferredAsync$default2);
            this.L$3 = booleanRef3;
            this.label = 2;
            objAwait2 = deferredAsync$default2.await(this);
            if (objAwait2 != coroutine_suspended) {
                booleanRef2 = booleanRef3;
                booleanRef2.element = ((Boolean) objAwait2).booleanValue();
                return Unit.INSTANCE;
            }
            return coroutine_suspended;
        }
    }

    public static final List<String> buildPortalCandidatesFromUrl(String rawUrl) {
        String str;
        Intrinsics.checkNotNullParameter(rawUrl, "rawUrl");
        String strReplace = new Regex("^htps://", RegexOption.IGNORE_CASE).replace(new Regex("^htto://", RegexOption.IGNORE_CASE).replace(StringsKt.trim((CharSequence) rawUrl).toString(), "http://"), "https://");
        if (StringsKt.contains$default((CharSequence) strReplace, (CharSequence) "/portal.php", false, 2, (Object) null)) {
            return CollectionsKt.listOf(StringsKt.substringBefore$default(strReplace, "?", (String) null, 2, (Object) null));
        }
        try {
            URI uri = new URI(strReplace);
            String host = uri.getHost();
            if (host == null) {
                return CollectionsKt.listOf(strReplace);
            }
            String scheme = uri.getScheme();
            if (uri.getPort() != -1) {
                str = ":" + uri.getPort();
            } else {
                str = "";
            }
            String str2 = scheme + "://" + host + str;
            return CollectionsKt.listOf((Object[]) new String[]{str2 + "/portal.php", str2 + "/c/index.html", str2 + "/stalker_portal/server/load.php", str2 + "/server/load.php"});
        } catch (Exception unused) {
            return CollectionsKt.listOf(strReplace);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    public static final Object fetchMacGenres(MainActivity mainActivity, String str, String str2, Map<String, String> map, Continuation<? super Map<String, String>> continuation) {
        AnonymousClass1 anonymousClass1;
        JSONArray jSONArrayOptJSONArray;
        String str3 = str2;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            if ((anonymousClass1.label & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label -= Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(continuation);
        }
        Object objExecuteCronetRequest = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(objExecuteCronetRequest);
                String str4 = str + "?action=get_genres&type=" + str3 + "&JsHttpRequest=1-xml";
                anonymousClass1.L$0 = SpillingKt.nullOutSpilledVariable(mainActivity);
                anonymousClass1.L$1 = SpillingKt.nullOutSpilledVariable(str);
                anonymousClass1.L$2 = str3;
                anonymousClass1.L$3 = SpillingKt.nullOutSpilledVariable(map);
                anonymousClass1.L$4 = SpillingKt.nullOutSpilledVariable(str4);
                anonymousClass1.label = 1;
                objExecuteCronetRequest = MainActivityChannelFetchKt.executeCronetRequest(mainActivity, str4, map, anonymousClass1);
                if (objExecuteCronetRequest == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                str3 = (String) anonymousClass1.L$2;
                ResultKt.throwOnFailure(objExecuteCronetRequest);
            }
            String str5 = (String) objExecuteCronetRequest;
            if (StringsKt.isBlank(str5)) {
                return MapsKt.emptyMap();
            }
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            Object objOpt = new JSONObject(str5).opt("js");
            if (objOpt instanceof JSONArray) {
                jSONArrayOptJSONArray = (JSONArray) objOpt;
            } else {
                jSONArrayOptJSONArray = objOpt instanceof JSONObject ? ((JSONObject) objOpt).optJSONArray("data") : null;
            }
            if (jSONArrayOptJSONArray != null) {
                int length = jSONArrayOptJSONArray.length();
                for (int i2 = 0; i2 < length; i2++) {
                    JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i2);
                    if (jSONObjectOptJSONObject != null) {
                        String strOptString = jSONObjectOptJSONObject.optString("id", "");
                        if (StringsKt.isBlank(strOptString)) {
                            strOptString = jSONObjectOptJSONObject.optString("genre_id", "");
                        }
                        String str6 = strOptString;
                        String strOptString2 = jSONObjectOptJSONObject.optString(TvContractCompat.ProgramColumns.COLUMN_TITLE, "");
                        if (StringsKt.isBlank(strOptString2)) {
                            strOptString2 = jSONObjectOptJSONObject.optString("name", "");
                        }
                        String str7 = strOptString2;
                        Intrinsics.checkNotNull(str6);
                        if (!StringsKt.isBlank(str6)) {
                            Intrinsics.checkNotNull(str7);
                            if (!StringsKt.isBlank(str7)) {
                                linkedHashMap.put(str6, str7);
                            }
                        }
                    }
                }
            }
            if (!linkedHashMap.isEmpty()) {
                String strJoinToString$default = CollectionsKt.joinToString$default(CollectionsKt.take(linkedHashMap.entrySet(), 3), null, null, null, 0, null, new Function1() { // from class: com.gunes.tv.MainActivityMacVodKt$$ExternalSyntheticLambda0
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return MainActivityMacVodKt.fetchMacGenres$lambda$1((Map.Entry) obj);
                    }
                }, 31, null);
                Log.d("MAC_VOD", "[" + str3 + "] " + linkedHashMap.size() + " kategori yüklendi. Örnek: " + strJoinToString$default);
                return linkedHashMap;
            }
            Log.w("MAC_VOD", "[" + str3 + "] Kategori listesi BOŞ! Ham JSON: " + StringsKt.take(str5, 300));
            return linkedHashMap;
        } catch (Exception e) {
            Log.w("MAC_VOD", "[" + str3 + "] Genre çekme hatası: " + e.getMessage());
            return MapsKt.emptyMap();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence fetchMacGenres$lambda$1(Map.Entry it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return "\"" + it.getKey() + "\"→\"" + it.getValue() + "\"";
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityMacVodKt$streamParseMacVodItems$2, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityMacVod.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityMacVodKt$streamParseMacVodItems$2", f = "MainActivityMacVod.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
        final /* synthetic */ Map<String, String> $authedHeaders;
        final /* synthetic */ VodDao $dao;
        final /* synthetic */ Set<String> $existingIds;
        final /* synthetic */ Map<String, String> $genreMap;
        final /* synthetic */ String $portalUrl;
        final /* synthetic */ VodSource $source;
        final /* synthetic */ String $type;
        final /* synthetic */ String $vodType;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX INFO: renamed from: com.gunes.tv.MainActivityMacVodKt$streamParseMacVodItems$2$WhenMappings */
        /* JADX INFO: compiled from: MainActivityMacVod.kt */
        @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
        public static final /* synthetic */ class WhenMappings {
            public static final /* synthetic */ int[] $EnumSwitchMapping$0;

            static {
                int[] iArr = new int[JsonToken.values().length];
                try {
                    iArr[JsonToken.STRING.ordinal()] = 1;
                } catch (NoSuchFieldError unused) {
                }
                try {
                    iArr[JsonToken.NUMBER.ordinal()] = 2;
                } catch (NoSuchFieldError unused2) {
                }
                try {
                    iArr[JsonToken.NULL.ordinal()] = 3;
                } catch (NoSuchFieldError unused3) {
                }
                try {
                    iArr[JsonToken.BEGIN_ARRAY.ordinal()] = 4;
                } catch (NoSuchFieldError unused4) {
                }
                try {
                    iArr[JsonToken.BEGIN_OBJECT.ordinal()] = 5;
                } catch (NoSuchFieldError unused5) {
                }
                $EnumSwitchMapping$0 = iArr;
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(Map<String, String> map, Map<String, String> map2, String str, String str2, String str3, VodSource vodSource, Set<String> set, VodDao vodDao, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$authedHeaders = map;
            this.$genreMap = map2;
            this.$type = str;
            this.$portalUrl = str2;
            this.$vodType = str3;
            this.$source = vodSource;
            this.$existingIds = set;
            this.$dao = vodDao;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$authedHeaders, this.$genreMap, this.$type, this.$portalUrl, this.$vodType, this.$source, this.$existingIds, this.$dao, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /*  JADX ERROR: Type inference failed
            jadx.core.utils.exceptions.JadxOverflowException: Type inference error: updates count limit reached with updateSeq = 14091. Try increasing type updates limit count.
            	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
            	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
            	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
            	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:79)
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r30) {
            /*
                Method dump skipped, instruction units count: 1409
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityMacVodKt.AnonymousClass2.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final CharSequence invokeSuspend$lambda$0(Map.Entry entry) {
            return "\"" + entry.getKey() + "\"→\"" + entry.getValue() + "\"";
        }

        /* JADX WARN: Code duplicated, block: B:201:0x0376 A[PHI: r13
          0x0376: PHI (r13v5 java.lang.String) = (r13v4 java.lang.String), (r13v10 java.lang.String) binds: [B:184:0x031c, B:189:0x032a] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
        private static final int invokeSuspend$parseVodItemsFromReader(String str, Map<String, String> map, CoroutineScope coroutineScope, VodSource vodSource, long j, String str2, Set<String> set, Ref.BooleanRef booleanRef, String str3, JsonReader jsonReader, List<VodItem> list) throws IOException {
            String string;
            String strValueOf;
            String string2;
            String strNextStringOrNull;
            str = str;
            booleanRef = booleanRef;
            jsonReader.beginArray();
            int i = 0;
            while (jsonReader.hasNext()) {
                jsonReader.beginObject();
                String str4 = "";
                String string3 = str4;
                String string4 = string3;
                String strNextString = string4;
                String string5 = strNextString;
                String str5 = string5;
                String str6 = str5;
                while (jsonReader.hasNext()) {
                    String strNextName = jsonReader.nextName();
                    if (strNextName != null) {
                        switch (strNextName.hashCode()) {
                            case -2089178508:
                                if (strNextName.equals("tv_genre_id")) {
                                    if (!StringsKt.isBlank(strNextString)) {
                                        jsonReader.skipValue();
                                    } else {
                                        JsonToken jsonTokenPeek = jsonReader.peek();
                                        int i2 = jsonTokenPeek != null ? WhenMappings.$EnumSwitchMapping$0[jsonTokenPeek.ordinal()] : -1;
                                        if (i2 == 1) {
                                            strNextString = jsonReader.nextString();
                                            Intrinsics.checkNotNullExpressionValue(strNextString, "nextString(...)");
                                        } else if (i2 == 2) {
                                            strValueOf = String.valueOf(jsonReader.nextInt());
                                            strNextString = strValueOf;
                                        } else {
                                            if (i2 != 3) {
                                                jsonReader.skipValue();
                                            } else {
                                                jsonReader.nextNull();
                                            }
                                            strNextString = "";
                                        }
                                    }
                                }
                                break;
                            case -1724546052:
                                if (strNextName.equals("description")) {
                                    if (!StringsKt.isBlank(string5)) {
                                        jsonReader.skipValue();
                                    } else {
                                        String strNextStringOrNull2 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                                        if (strNextStringOrNull2 == null) {
                                            strNextStringOrNull2 = "";
                                        }
                                        string5 = StringsKt.trim((CharSequence) strNextStringOrNull2).toString();
                                    }
                                }
                                break;
                            case -1397822270:
                                if (strNextName.equals("genres_str")) {
                                    if (!StringsKt.isBlank(str5)) {
                                        jsonReader.skipValue();
                                    } else {
                                        String strNextStringOrNull3 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                                        if (strNextStringOrNull3 == null) {
                                            strNextStringOrNull3 = "";
                                        }
                                        String str7 = (String) CollectionsKt.firstOrNull(StringsKt.split$default((CharSequence) StringsKt.trim((CharSequence) strNextStringOrNull3).toString(), new String[]{","}, false, 0, 6, (Object) null));
                                        str5 = (str7 != null && (string2 = StringsKt.trim((CharSequence) str7).toString()) != null) ? string2 : "";
                                    }
                                }
                                break;
                            case -525510893:
                                if (strNextName.equals("screenshot_uri")) {
                                    if (!StringsKt.isBlank(str6)) {
                                        jsonReader.skipValue();
                                    } else {
                                        strNextStringOrNull = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                                        str6 = strNextStringOrNull != null ? strNextStringOrNull : "";
                                    }
                                }
                                break;
                            case 3355:
                                if (strNextName.equals("id")) {
                                    String strNextStringOrNull4 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                                    str4 = strNextStringOrNull4 != null ? strNextStringOrNull4 : "";
                                }
                                break;
                            case 98618:
                                if (strNextName.equals("cmd")) {
                                    String strNextStringOrNull5 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                                    if (strNextStringOrNull5 == null) {
                                        strNextStringOrNull5 = "";
                                    }
                                    string4 = StringsKt.trim((CharSequence) strNextStringOrNull5).toString();
                                }
                                break;
                            case 110986:
                                if (strNextName.equals("pic")) {
                                    if (!StringsKt.isBlank(str6)) {
                                        jsonReader.skipValue();
                                    } else {
                                        strNextStringOrNull = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                                        if (strNextStringOrNull != null) {
                                        }
                                    }
                                }
                                break;
                            case 3373707:
                                if (strNextName.equals("name")) {
                                    String strNextStringOrNull6 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                                    if (strNextStringOrNull6 == null) {
                                        strNextStringOrNull6 = "";
                                    }
                                    string3 = StringsKt.trim((CharSequence) strNextStringOrNull6).toString();
                                }
                                break;
                            case 3443937:
                                if (strNextName.equals("plot")) {
                                    if (!StringsKt.isBlank(string5)) {
                                        jsonReader.skipValue();
                                    } else {
                                        String strNextStringOrNull7 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                                        if (strNextStringOrNull7 == null) {
                                            strNextStringOrNull7 = "";
                                        }
                                        string5 = StringsKt.trim((CharSequence) strNextStringOrNull7).toString();
                                    }
                                }
                                break;
                            case 105439594:
                                if (strNextName.equals("o_cmd")) {
                                    if (!StringsKt.isBlank(string4)) {
                                        jsonReader.skipValue();
                                    } else {
                                        String strNextStringOrNull8 = MainActivityMacStbKt.nextStringOrNull(jsonReader);
                                        if (strNextStringOrNull8 == null) {
                                            strNextStringOrNull8 = "";
                                        }
                                        string4 = StringsKt.trim((CharSequence) strNextStringOrNull8).toString();
                                    }
                                }
                                break;
                            case 1537780732:
                                if (strNextName.equals("category_id")) {
                                    if (!StringsKt.isBlank(strNextString)) {
                                        jsonReader.skipValue();
                                    } else {
                                        JsonToken jsonTokenPeek2 = jsonReader.peek();
                                        int i3 = jsonTokenPeek2 != null ? WhenMappings.$EnumSwitchMapping$0[jsonTokenPeek2.ordinal()] : -1;
                                        if (i3 == 1) {
                                            strNextString = jsonReader.nextString();
                                            Intrinsics.checkNotNullExpressionValue(strNextString, "nextString(...)");
                                        } else if (i3 == 2) {
                                            strValueOf = String.valueOf(jsonReader.nextInt());
                                            strNextString = strValueOf;
                                        } else {
                                            if (i3 != 3) {
                                                jsonReader.skipValue();
                                            } else {
                                                jsonReader.nextNull();
                                            }
                                            strNextString = "";
                                        }
                                    }
                                }
                                break;
                            case 1821988183:
                                if (strNextName.equals("genre_id")) {
                                    if (!StringsKt.isBlank(strNextString)) {
                                        jsonReader.skipValue();
                                    } else {
                                        JsonToken jsonTokenPeek3 = jsonReader.peek();
                                        int i4 = jsonTokenPeek3 != null ? WhenMappings.$EnumSwitchMapping$0[jsonTokenPeek3.ordinal()] : -1;
                                        if (i4 == 1) {
                                            strNextString = jsonReader.nextString();
                                            Intrinsics.checkNotNullExpressionValue(strNextString, "nextString(...)");
                                        } else if (i4 == 2) {
                                            strValueOf = String.valueOf(jsonReader.nextInt());
                                            strNextString = strValueOf;
                                        } else {
                                            if (i4 != 3) {
                                                jsonReader.skipValue();
                                            } else {
                                                jsonReader.nextNull();
                                            }
                                            strNextString = "";
                                        }
                                    }
                                }
                                break;
                            default:
                                break;
                        }
                    }
                    jsonReader.skipValue();
                }
                jsonReader.endObject();
                if (!StringsKt.isBlank(str4) && !StringsKt.isBlank(string3)) {
                    String str8 = string4;
                    if (!StringsKt.isBlank(str8) || Intrinsics.areEqual(str, "series")) {
                        if (StringsKt.isBlank(str8)) {
                            string = "mac_series:" + str4;
                        } else if (StringsKt.startsWith$default(string4, "ffmpeg ", false, 2, (Object) null)) {
                            string = StringsKt.trim((CharSequence) StringsKt.substringAfter$default(string4, "ffmpeg ", (String) null, 2, (Object) null)).toString();
                        } else if (StringsKt.startsWith$default(string4, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                            string = StringsKt.trim((CharSequence) str8).toString();
                        } else {
                            string = "mac_cmd:" + string4;
                        }
                        if (!StringsKt.isBlank(string)) {
                            String str9 = StringsKt.startsWith$default(str6, ProxyConfig.MATCH_HTTP, false, 2, (Object) null) ? str6 : null;
                            String str10 = map.get(strNextString);
                            if (str10 == null) {
                                String str11 = str5;
                                if (StringsKt.isBlank(str11)) {
                                    str11 = null;
                                }
                                str10 = str11;
                                if (str10 == null) {
                                    if (!booleanRef.element && !StringsKt.isBlank(strNextString)) {
                                        Log.w("MAC_VOD", "[" + str3 + "] genreId='" + ((Object) strNextString) + "' genreMap'te bulunamadı! genres_str='" + ((Object) str5) + "'");
                                        booleanRef.element = true;
                                    }
                                    str10 = Intrinsics.areEqual(str, "series") ? "Diziler" : "Filmler";
                                }
                            }
                            String strNormalizeVodCategory = VodStreamIdsKt.normalizeVodCategory(str10);
                            String strBuildMacVodStreamId = VodStreamIdsKt.buildMacVodStreamId(str, str4, strNormalizeVodCategory);
                            Integer intOrNull = StringsKt.toIntOrNull(str4);
                            String str12 = string5;
                            list.add(new VodItem(0, vodSource.getId(), strBuildMacVodStreamId, intOrNull != null ? intOrNull.intValue() : str4.hashCode(), string3, str9, str, strNormalizeVodCategory, StringsKt.isBlank(str12) ? null : str12, string, null, j + ((long) i), null, null, str2, null, null, null, null, 503809, null));
                            set.remove(strBuildMacVodStreamId);
                            i++;
                        }
                    }
                }
                i = i;
            }
            int i5 = i;
            jsonReader.endArray();
            return i5;
        }

        private static final Pair<Integer, Integer> invokeSuspend$fetchAndParsePage(String str, String str2, Map<String, String> map, OkHttpClient okHttpClient, CoroutineScope coroutineScope, VodDao vodDao, String str3, Map<String, String> map2, VodSource vodSource, long j, String str4, Set<String> set, Ref.BooleanRef booleanRef, int i) {
            Request.Builder builderUrl = new Request.Builder().url(str + "?action=get_ordered_list&type=" + str2 + "&p=" + i + "&JsHttpRequest=1-xml");
            for (Map.Entry<String, String> entry : map.entrySet()) {
                builderUrl.addHeader(entry.getKey(), entry.getValue());
            }
            try {
                Response responseExecute = okHttpClient.newCall(builderUrl.build()).execute();
                if (!responseExecute.getIsSuccessful()) {
                    responseExecute.close();
                    return new Pair<>(-1, 0);
                }
                ResponseBody responseBodyBody = responseExecute.body();
                if (responseBodyBody == null) {
                    responseExecute.close();
                    return new Pair<>(-1, 0);
                }
                try {
                    ArrayList arrayList = new ArrayList(100);
                    JsonReader jsonReader = new JsonReader(responseBodyBody.charStream());
                    jsonReader.beginObject();
                    int i2 = 0;
                    int iInvokeSuspend$parseVodItemsFromReader = 0;
                    while (jsonReader.hasNext()) {
                        if (Intrinsics.areEqual(jsonReader.nextName(), "js")) {
                            jsonReader.beginObject();
                            int iNextInt = i2;
                            while (jsonReader.hasNext()) {
                                String strNextName = jsonReader.nextName();
                                if (Intrinsics.areEqual(strNextName, "total_items")) {
                                    iNextInt = jsonReader.nextInt();
                                } else {
                                    if (Intrinsics.areEqual(strNextName, "data")) {
                                        iInvokeSuspend$parseVodItemsFromReader = invokeSuspend$parseVodItemsFromReader(str3, map2, coroutineScope, vodSource, j, str4, set, booleanRef, str2, jsonReader, arrayList);
                                    } else {
                                        jsonReader.skipValue();
                                    }
                                    arrayList = arrayList;
                                }
                            }
                            jsonReader.endObject();
                            i2 = iNextInt;
                            arrayList = arrayList;
                        } else {
                            jsonReader.skipValue();
                        }
                    }
                    ArrayList arrayList2 = arrayList;
                    jsonReader.endObject();
                    jsonReader.close();
                    if (!arrayList2.isEmpty()) {
                        vodDao.insertAllItemsSync(arrayList2);
                    }
                    return new Pair<>(Integer.valueOf(iInvokeSuspend$parseVodItemsFromReader), Integer.valueOf(i2));
                } catch (Exception e) {
                    Log.e("MAC_VOD", "[" + str2 + "] Sayfa " + i + " parse hatası: " + e.getMessage());
                    return new Pair<>(-1, 0);
                } finally {
                    responseBodyBody.close();
                    responseExecute.close();
                }
            } catch (Exception e2) {
                Log.e("MAC_VOD", "[" + str2 + "] Sayfa " + i + " istek hatası: " + e2.getMessage());
                return new Pair<>(-1, 0);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invokeSuspend$lambda$8(int i, AtomicInteger atomicInteger, int i2, String str, int i3, Semaphore semaphore, String str2, Map map, OkHttpClient okHttpClient, CoroutineScope coroutineScope, VodDao vodDao, String str3, Map map2, VodSource vodSource, long j, String str4, Set set, Ref.BooleanRef booleanRef) {
            try {
                int iIntValue = invokeSuspend$fetchAndParsePage(str2, str, map, okHttpClient, coroutineScope, vodDao, str3, map2, vodSource, j, str4, set, booleanRef, i).component1().intValue();
                if (iIntValue > 0) {
                    int iAddAndGet = atomicInteger.addAndGet(iIntValue);
                    if (i % 50 == 0 || i == i2) {
                        Log.d("MAC_VOD", "[" + str + "] Sayfa " + i + "/" + i2 + " OK. Toplam: " + iAddAndGet + "/" + i3);
                    }
                }
            } finally {
                semaphore.release();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Object streamParseMacVodItems(MainActivity mainActivity, String str, String str2, String str3, Map<String, String> map, VodSource vodSource, Map<String, String> map2, VodDao vodDao, Set<String> set, Continuation<? super Boolean> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(map2, map, str2, str, str3, vodSource, set, vodDao, null), continuation);
    }

    /* JADX WARN: Code duplicated, block: B:29:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x00f1, code lost:
    
        if (r2 == r4) goto L35;
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x011e, code lost:
    
        if (r2 == r4) goto L35;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final java.lang.Object fetchMacMovieInfo(com.gunes.tv.MainActivity r23, com.gunes.tv.VodSource r24, int r25, java.lang.String r26, kotlin.coroutines.Continuation<? super com.gunes.tv.MovieInfo> r27) {
        /*
            Method dump skipped, instruction units count: 338
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityMacVodKt.fetchMacMovieInfo(com.gunes.tv.MainActivity, com.gunes.tv.VodSource, int, java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }

    public static /* synthetic */ Object fetchMacMovieInfo$default(MainActivity mainActivity, VodSource vodSource, int i, String str, Continuation continuation, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            str = null;
        }
        return fetchMacMovieInfo(mainActivity, vodSource, i, str, continuation);
    }

    /* JADX WARN: Code duplicated, block: B:101:0x0524  */
    /* JADX WARN: Code duplicated, block: B:104:0x056f A[Catch: Exception -> 0x01fc, TryCatch #0 {Exception -> 0x01fc, blocks: (B:17:0x00ab, B:108:0x0628, B:110:0x0636, B:114:0x0647, B:116:0x064f, B:118:0x0655, B:121:0x065d, B:123:0x0669, B:124:0x067e, B:104:0x056f, B:134:0x06d4, B:136:0x06da, B:138:0x06e4, B:139:0x0713, B:141:0x0719, B:143:0x074b, B:145:0x0751, B:147:0x0757, B:149:0x0764, B:151:0x076e, B:154:0x077d, B:156:0x0783, B:158:0x0791, B:160:0x0799, B:164:0x07da, B:167:0x07e9, B:169:0x082a, B:172:0x0837, B:174:0x0871, B:171:0x0830, B:175:0x0884, B:177:0x0898, B:179:0x089f, B:180:0x08a9, B:182:0x08b3, B:183:0x08c4, B:148:0x075c, B:186:0x0919, B:188:0x0921, B:189:0x092b, B:190:0x0937, B:192:0x093d, B:193:0x094d, B:127:0x06a2, B:22:0x011b, B:85:0x04c2, B:86:0x04c8, B:88:0x04ce, B:92:0x04e1, B:96:0x04f6, B:100:0x0504, B:102:0x0528, B:25:0x017a, B:76:0x0445, B:79:0x0456, B:81:0x045c, B:28:0x01dd, B:71:0x03fe, B:73:0x0402, B:67:0x03a5), top: B:197:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:107:0x0613  */
    /* JADX WARN: Code duplicated, block: B:133:0x06d2  */
    /* JADX WARN: Code duplicated, block: B:136:0x06da A[Catch: Exception -> 0x01fc, TryCatch #0 {Exception -> 0x01fc, blocks: (B:17:0x00ab, B:108:0x0628, B:110:0x0636, B:114:0x0647, B:116:0x064f, B:118:0x0655, B:121:0x065d, B:123:0x0669, B:124:0x067e, B:104:0x056f, B:134:0x06d4, B:136:0x06da, B:138:0x06e4, B:139:0x0713, B:141:0x0719, B:143:0x074b, B:145:0x0751, B:147:0x0757, B:149:0x0764, B:151:0x076e, B:154:0x077d, B:156:0x0783, B:158:0x0791, B:160:0x0799, B:164:0x07da, B:167:0x07e9, B:169:0x082a, B:172:0x0837, B:174:0x0871, B:171:0x0830, B:175:0x0884, B:177:0x0898, B:179:0x089f, B:180:0x08a9, B:182:0x08b3, B:183:0x08c4, B:148:0x075c, B:186:0x0919, B:188:0x0921, B:189:0x092b, B:190:0x0937, B:192:0x093d, B:193:0x094d, B:127:0x06a2, B:22:0x011b, B:85:0x04c2, B:86:0x04c8, B:88:0x04ce, B:92:0x04e1, B:96:0x04f6, B:100:0x0504, B:102:0x0528, B:25:0x017a, B:76:0x0445, B:79:0x0456, B:81:0x045c, B:28:0x01dd, B:71:0x03fe, B:73:0x0402, B:67:0x03a5), top: B:197:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:138:0x06e4 A[Catch: Exception -> 0x01fc, TryCatch #0 {Exception -> 0x01fc, blocks: (B:17:0x00ab, B:108:0x0628, B:110:0x0636, B:114:0x0647, B:116:0x064f, B:118:0x0655, B:121:0x065d, B:123:0x0669, B:124:0x067e, B:104:0x056f, B:134:0x06d4, B:136:0x06da, B:138:0x06e4, B:139:0x0713, B:141:0x0719, B:143:0x074b, B:145:0x0751, B:147:0x0757, B:149:0x0764, B:151:0x076e, B:154:0x077d, B:156:0x0783, B:158:0x0791, B:160:0x0799, B:164:0x07da, B:167:0x07e9, B:169:0x082a, B:172:0x0837, B:174:0x0871, B:171:0x0830, B:175:0x0884, B:177:0x0898, B:179:0x089f, B:180:0x08a9, B:182:0x08b3, B:183:0x08c4, B:148:0x075c, B:186:0x0919, B:188:0x0921, B:189:0x092b, B:190:0x0937, B:192:0x093d, B:193:0x094d, B:127:0x06a2, B:22:0x011b, B:85:0x04c2, B:86:0x04c8, B:88:0x04ce, B:92:0x04e1, B:96:0x04f6, B:100:0x0504, B:102:0x0528, B:25:0x017a, B:76:0x0445, B:79:0x0456, B:81:0x045c, B:28:0x01dd, B:71:0x03fe, B:73:0x0402, B:67:0x03a5), top: B:197:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:141:0x0719 A[Catch: Exception -> 0x01fc, TryCatch #0 {Exception -> 0x01fc, blocks: (B:17:0x00ab, B:108:0x0628, B:110:0x0636, B:114:0x0647, B:116:0x064f, B:118:0x0655, B:121:0x065d, B:123:0x0669, B:124:0x067e, B:104:0x056f, B:134:0x06d4, B:136:0x06da, B:138:0x06e4, B:139:0x0713, B:141:0x0719, B:143:0x074b, B:145:0x0751, B:147:0x0757, B:149:0x0764, B:151:0x076e, B:154:0x077d, B:156:0x0783, B:158:0x0791, B:160:0x0799, B:164:0x07da, B:167:0x07e9, B:169:0x082a, B:172:0x0837, B:174:0x0871, B:171:0x0830, B:175:0x0884, B:177:0x0898, B:179:0x089f, B:180:0x08a9, B:182:0x08b3, B:183:0x08c4, B:148:0x075c, B:186:0x0919, B:188:0x0921, B:189:0x092b, B:190:0x0937, B:192:0x093d, B:193:0x094d, B:127:0x06a2, B:22:0x011b, B:85:0x04c2, B:86:0x04c8, B:88:0x04ce, B:92:0x04e1, B:96:0x04f6, B:100:0x0504, B:102:0x0528, B:25:0x017a, B:76:0x0445, B:79:0x0456, B:81:0x045c, B:28:0x01dd, B:71:0x03fe, B:73:0x0402, B:67:0x03a5), top: B:197:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:143:0x074b A[Catch: Exception -> 0x01fc, TryCatch #0 {Exception -> 0x01fc, blocks: (B:17:0x00ab, B:108:0x0628, B:110:0x0636, B:114:0x0647, B:116:0x064f, B:118:0x0655, B:121:0x065d, B:123:0x0669, B:124:0x067e, B:104:0x056f, B:134:0x06d4, B:136:0x06da, B:138:0x06e4, B:139:0x0713, B:141:0x0719, B:143:0x074b, B:145:0x0751, B:147:0x0757, B:149:0x0764, B:151:0x076e, B:154:0x077d, B:156:0x0783, B:158:0x0791, B:160:0x0799, B:164:0x07da, B:167:0x07e9, B:169:0x082a, B:172:0x0837, B:174:0x0871, B:171:0x0830, B:175:0x0884, B:177:0x0898, B:179:0x089f, B:180:0x08a9, B:182:0x08b3, B:183:0x08c4, B:148:0x075c, B:186:0x0919, B:188:0x0921, B:189:0x092b, B:190:0x0937, B:192:0x093d, B:193:0x094d, B:127:0x06a2, B:22:0x011b, B:85:0x04c2, B:86:0x04c8, B:88:0x04ce, B:92:0x04e1, B:96:0x04f6, B:100:0x0504, B:102:0x0528, B:25:0x017a, B:76:0x0445, B:79:0x0456, B:81:0x045c, B:28:0x01dd, B:71:0x03fe, B:73:0x0402, B:67:0x03a5), top: B:197:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:148:0x075c A[Catch: Exception -> 0x01fc, TryCatch #0 {Exception -> 0x01fc, blocks: (B:17:0x00ab, B:108:0x0628, B:110:0x0636, B:114:0x0647, B:116:0x064f, B:118:0x0655, B:121:0x065d, B:123:0x0669, B:124:0x067e, B:104:0x056f, B:134:0x06d4, B:136:0x06da, B:138:0x06e4, B:139:0x0713, B:141:0x0719, B:143:0x074b, B:145:0x0751, B:147:0x0757, B:149:0x0764, B:151:0x076e, B:154:0x077d, B:156:0x0783, B:158:0x0791, B:160:0x0799, B:164:0x07da, B:167:0x07e9, B:169:0x082a, B:172:0x0837, B:174:0x0871, B:171:0x0830, B:175:0x0884, B:177:0x0898, B:179:0x089f, B:180:0x08a9, B:182:0x08b3, B:183:0x08c4, B:148:0x075c, B:186:0x0919, B:188:0x0921, B:189:0x092b, B:190:0x0937, B:192:0x093d, B:193:0x094d, B:127:0x06a2, B:22:0x011b, B:85:0x04c2, B:86:0x04c8, B:88:0x04ce, B:92:0x04e1, B:96:0x04f6, B:100:0x0504, B:102:0x0528, B:25:0x017a, B:76:0x0445, B:79:0x0456, B:81:0x045c, B:28:0x01dd, B:71:0x03fe, B:73:0x0402, B:67:0x03a5), top: B:197:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:151:0x076e A[Catch: Exception -> 0x01fc, TryCatch #0 {Exception -> 0x01fc, blocks: (B:17:0x00ab, B:108:0x0628, B:110:0x0636, B:114:0x0647, B:116:0x064f, B:118:0x0655, B:121:0x065d, B:123:0x0669, B:124:0x067e, B:104:0x056f, B:134:0x06d4, B:136:0x06da, B:138:0x06e4, B:139:0x0713, B:141:0x0719, B:143:0x074b, B:145:0x0751, B:147:0x0757, B:149:0x0764, B:151:0x076e, B:154:0x077d, B:156:0x0783, B:158:0x0791, B:160:0x0799, B:164:0x07da, B:167:0x07e9, B:169:0x082a, B:172:0x0837, B:174:0x0871, B:171:0x0830, B:175:0x0884, B:177:0x0898, B:179:0x089f, B:180:0x08a9, B:182:0x08b3, B:183:0x08c4, B:148:0x075c, B:186:0x0919, B:188:0x0921, B:189:0x092b, B:190:0x0937, B:192:0x093d, B:193:0x094d, B:127:0x06a2, B:22:0x011b, B:85:0x04c2, B:86:0x04c8, B:88:0x04ce, B:92:0x04e1, B:96:0x04f6, B:100:0x0504, B:102:0x0528, B:25:0x017a, B:76:0x0445, B:79:0x0456, B:81:0x045c, B:28:0x01dd, B:71:0x03fe, B:73:0x0402, B:67:0x03a5), top: B:197:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:154:0x077d A[Catch: Exception -> 0x01fc, TryCatch #0 {Exception -> 0x01fc, blocks: (B:17:0x00ab, B:108:0x0628, B:110:0x0636, B:114:0x0647, B:116:0x064f, B:118:0x0655, B:121:0x065d, B:123:0x0669, B:124:0x067e, B:104:0x056f, B:134:0x06d4, B:136:0x06da, B:138:0x06e4, B:139:0x0713, B:141:0x0719, B:143:0x074b, B:145:0x0751, B:147:0x0757, B:149:0x0764, B:151:0x076e, B:154:0x077d, B:156:0x0783, B:158:0x0791, B:160:0x0799, B:164:0x07da, B:167:0x07e9, B:169:0x082a, B:172:0x0837, B:174:0x0871, B:171:0x0830, B:175:0x0884, B:177:0x0898, B:179:0x089f, B:180:0x08a9, B:182:0x08b3, B:183:0x08c4, B:148:0x075c, B:186:0x0919, B:188:0x0921, B:189:0x092b, B:190:0x0937, B:192:0x093d, B:193:0x094d, B:127:0x06a2, B:22:0x011b, B:85:0x04c2, B:86:0x04c8, B:88:0x04ce, B:92:0x04e1, B:96:0x04f6, B:100:0x0504, B:102:0x0528, B:25:0x017a, B:76:0x0445, B:79:0x0456, B:81:0x045c, B:28:0x01dd, B:71:0x03fe, B:73:0x0402, B:67:0x03a5), top: B:197:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:158:0x0791 A[Catch: Exception -> 0x01fc, TryCatch #0 {Exception -> 0x01fc, blocks: (B:17:0x00ab, B:108:0x0628, B:110:0x0636, B:114:0x0647, B:116:0x064f, B:118:0x0655, B:121:0x065d, B:123:0x0669, B:124:0x067e, B:104:0x056f, B:134:0x06d4, B:136:0x06da, B:138:0x06e4, B:139:0x0713, B:141:0x0719, B:143:0x074b, B:145:0x0751, B:147:0x0757, B:149:0x0764, B:151:0x076e, B:154:0x077d, B:156:0x0783, B:158:0x0791, B:160:0x0799, B:164:0x07da, B:167:0x07e9, B:169:0x082a, B:172:0x0837, B:174:0x0871, B:171:0x0830, B:175:0x0884, B:177:0x0898, B:179:0x089f, B:180:0x08a9, B:182:0x08b3, B:183:0x08c4, B:148:0x075c, B:186:0x0919, B:188:0x0921, B:189:0x092b, B:190:0x0937, B:192:0x093d, B:193:0x094d, B:127:0x06a2, B:22:0x011b, B:85:0x04c2, B:86:0x04c8, B:88:0x04ce, B:92:0x04e1, B:96:0x04f6, B:100:0x0504, B:102:0x0528, B:25:0x017a, B:76:0x0445, B:79:0x0456, B:81:0x045c, B:28:0x01dd, B:71:0x03fe, B:73:0x0402, B:67:0x03a5), top: B:197:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:160:0x0799 A[Catch: Exception -> 0x01fc, TryCatch #0 {Exception -> 0x01fc, blocks: (B:17:0x00ab, B:108:0x0628, B:110:0x0636, B:114:0x0647, B:116:0x064f, B:118:0x0655, B:121:0x065d, B:123:0x0669, B:124:0x067e, B:104:0x056f, B:134:0x06d4, B:136:0x06da, B:138:0x06e4, B:139:0x0713, B:141:0x0719, B:143:0x074b, B:145:0x0751, B:147:0x0757, B:149:0x0764, B:151:0x076e, B:154:0x077d, B:156:0x0783, B:158:0x0791, B:160:0x0799, B:164:0x07da, B:167:0x07e9, B:169:0x082a, B:172:0x0837, B:174:0x0871, B:171:0x0830, B:175:0x0884, B:177:0x0898, B:179:0x089f, B:180:0x08a9, B:182:0x08b3, B:183:0x08c4, B:148:0x075c, B:186:0x0919, B:188:0x0921, B:189:0x092b, B:190:0x0937, B:192:0x093d, B:193:0x094d, B:127:0x06a2, B:22:0x011b, B:85:0x04c2, B:86:0x04c8, B:88:0x04ce, B:92:0x04e1, B:96:0x04f6, B:100:0x0504, B:102:0x0528, B:25:0x017a, B:76:0x0445, B:79:0x0456, B:81:0x045c, B:28:0x01dd, B:71:0x03fe, B:73:0x0402, B:67:0x03a5), top: B:197:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:162:0x07d5  */
    /* JADX WARN: Code duplicated, block: B:163:0x07d8  */
    /* JADX WARN: Code duplicated, block: B:166:0x07e8  */
    /* JADX WARN: Code duplicated, block: B:169:0x082a A[Catch: Exception -> 0x01fc, TryCatch #0 {Exception -> 0x01fc, blocks: (B:17:0x00ab, B:108:0x0628, B:110:0x0636, B:114:0x0647, B:116:0x064f, B:118:0x0655, B:121:0x065d, B:123:0x0669, B:124:0x067e, B:104:0x056f, B:134:0x06d4, B:136:0x06da, B:138:0x06e4, B:139:0x0713, B:141:0x0719, B:143:0x074b, B:145:0x0751, B:147:0x0757, B:149:0x0764, B:151:0x076e, B:154:0x077d, B:156:0x0783, B:158:0x0791, B:160:0x0799, B:164:0x07da, B:167:0x07e9, B:169:0x082a, B:172:0x0837, B:174:0x0871, B:171:0x0830, B:175:0x0884, B:177:0x0898, B:179:0x089f, B:180:0x08a9, B:182:0x08b3, B:183:0x08c4, B:148:0x075c, B:186:0x0919, B:188:0x0921, B:189:0x092b, B:190:0x0937, B:192:0x093d, B:193:0x094d, B:127:0x06a2, B:22:0x011b, B:85:0x04c2, B:86:0x04c8, B:88:0x04ce, B:92:0x04e1, B:96:0x04f6, B:100:0x0504, B:102:0x0528, B:25:0x017a, B:76:0x0445, B:79:0x0456, B:81:0x045c, B:28:0x01dd, B:71:0x03fe, B:73:0x0402, B:67:0x03a5), top: B:197:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:171:0x0830 A[Catch: Exception -> 0x01fc, TryCatch #0 {Exception -> 0x01fc, blocks: (B:17:0x00ab, B:108:0x0628, B:110:0x0636, B:114:0x0647, B:116:0x064f, B:118:0x0655, B:121:0x065d, B:123:0x0669, B:124:0x067e, B:104:0x056f, B:134:0x06d4, B:136:0x06da, B:138:0x06e4, B:139:0x0713, B:141:0x0719, B:143:0x074b, B:145:0x0751, B:147:0x0757, B:149:0x0764, B:151:0x076e, B:154:0x077d, B:156:0x0783, B:158:0x0791, B:160:0x0799, B:164:0x07da, B:167:0x07e9, B:169:0x082a, B:172:0x0837, B:174:0x0871, B:171:0x0830, B:175:0x0884, B:177:0x0898, B:179:0x089f, B:180:0x08a9, B:182:0x08b3, B:183:0x08c4, B:148:0x075c, B:186:0x0919, B:188:0x0921, B:189:0x092b, B:190:0x0937, B:192:0x093d, B:193:0x094d, B:127:0x06a2, B:22:0x011b, B:85:0x04c2, B:86:0x04c8, B:88:0x04ce, B:92:0x04e1, B:96:0x04f6, B:100:0x0504, B:102:0x0528, B:25:0x017a, B:76:0x0445, B:79:0x0456, B:81:0x045c, B:28:0x01dd, B:71:0x03fe, B:73:0x0402, B:67:0x03a5), top: B:197:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:173:0x0862  */
    /* JADX WARN: Code duplicated, block: B:177:0x0898 A[Catch: Exception -> 0x01fc, TryCatch #0 {Exception -> 0x01fc, blocks: (B:17:0x00ab, B:108:0x0628, B:110:0x0636, B:114:0x0647, B:116:0x064f, B:118:0x0655, B:121:0x065d, B:123:0x0669, B:124:0x067e, B:104:0x056f, B:134:0x06d4, B:136:0x06da, B:138:0x06e4, B:139:0x0713, B:141:0x0719, B:143:0x074b, B:145:0x0751, B:147:0x0757, B:149:0x0764, B:151:0x076e, B:154:0x077d, B:156:0x0783, B:158:0x0791, B:160:0x0799, B:164:0x07da, B:167:0x07e9, B:169:0x082a, B:172:0x0837, B:174:0x0871, B:171:0x0830, B:175:0x0884, B:177:0x0898, B:179:0x089f, B:180:0x08a9, B:182:0x08b3, B:183:0x08c4, B:148:0x075c, B:186:0x0919, B:188:0x0921, B:189:0x092b, B:190:0x0937, B:192:0x093d, B:193:0x094d, B:127:0x06a2, B:22:0x011b, B:85:0x04c2, B:86:0x04c8, B:88:0x04ce, B:92:0x04e1, B:96:0x04f6, B:100:0x0504, B:102:0x0528, B:25:0x017a, B:76:0x0445, B:79:0x0456, B:81:0x045c, B:28:0x01dd, B:71:0x03fe, B:73:0x0402, B:67:0x03a5), top: B:197:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:179:0x089f A[Catch: Exception -> 0x01fc, TryCatch #0 {Exception -> 0x01fc, blocks: (B:17:0x00ab, B:108:0x0628, B:110:0x0636, B:114:0x0647, B:116:0x064f, B:118:0x0655, B:121:0x065d, B:123:0x0669, B:124:0x067e, B:104:0x056f, B:134:0x06d4, B:136:0x06da, B:138:0x06e4, B:139:0x0713, B:141:0x0719, B:143:0x074b, B:145:0x0751, B:147:0x0757, B:149:0x0764, B:151:0x076e, B:154:0x077d, B:156:0x0783, B:158:0x0791, B:160:0x0799, B:164:0x07da, B:167:0x07e9, B:169:0x082a, B:172:0x0837, B:174:0x0871, B:171:0x0830, B:175:0x0884, B:177:0x0898, B:179:0x089f, B:180:0x08a9, B:182:0x08b3, B:183:0x08c4, B:148:0x075c, B:186:0x0919, B:188:0x0921, B:189:0x092b, B:190:0x0937, B:192:0x093d, B:193:0x094d, B:127:0x06a2, B:22:0x011b, B:85:0x04c2, B:86:0x04c8, B:88:0x04ce, B:92:0x04e1, B:96:0x04f6, B:100:0x0504, B:102:0x0528, B:25:0x017a, B:76:0x0445, B:79:0x0456, B:81:0x045c, B:28:0x01dd, B:71:0x03fe, B:73:0x0402, B:67:0x03a5), top: B:197:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:182:0x08b3 A[Catch: Exception -> 0x01fc, TryCatch #0 {Exception -> 0x01fc, blocks: (B:17:0x00ab, B:108:0x0628, B:110:0x0636, B:114:0x0647, B:116:0x064f, B:118:0x0655, B:121:0x065d, B:123:0x0669, B:124:0x067e, B:104:0x056f, B:134:0x06d4, B:136:0x06da, B:138:0x06e4, B:139:0x0713, B:141:0x0719, B:143:0x074b, B:145:0x0751, B:147:0x0757, B:149:0x0764, B:151:0x076e, B:154:0x077d, B:156:0x0783, B:158:0x0791, B:160:0x0799, B:164:0x07da, B:167:0x07e9, B:169:0x082a, B:172:0x0837, B:174:0x0871, B:171:0x0830, B:175:0x0884, B:177:0x0898, B:179:0x089f, B:180:0x08a9, B:182:0x08b3, B:183:0x08c4, B:148:0x075c, B:186:0x0919, B:188:0x0921, B:189:0x092b, B:190:0x0937, B:192:0x093d, B:193:0x094d, B:127:0x06a2, B:22:0x011b, B:85:0x04c2, B:86:0x04c8, B:88:0x04ce, B:92:0x04e1, B:96:0x04f6, B:100:0x0504, B:102:0x0528, B:25:0x017a, B:76:0x0445, B:79:0x0456, B:81:0x045c, B:28:0x01dd, B:71:0x03fe, B:73:0x0402, B:67:0x03a5), top: B:197:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:188:0x0921 A[Catch: Exception -> 0x01fc, TryCatch #0 {Exception -> 0x01fc, blocks: (B:17:0x00ab, B:108:0x0628, B:110:0x0636, B:114:0x0647, B:116:0x064f, B:118:0x0655, B:121:0x065d, B:123:0x0669, B:124:0x067e, B:104:0x056f, B:134:0x06d4, B:136:0x06da, B:138:0x06e4, B:139:0x0713, B:141:0x0719, B:143:0x074b, B:145:0x0751, B:147:0x0757, B:149:0x0764, B:151:0x076e, B:154:0x077d, B:156:0x0783, B:158:0x0791, B:160:0x0799, B:164:0x07da, B:167:0x07e9, B:169:0x082a, B:172:0x0837, B:174:0x0871, B:171:0x0830, B:175:0x0884, B:177:0x0898, B:179:0x089f, B:180:0x08a9, B:182:0x08b3, B:183:0x08c4, B:148:0x075c, B:186:0x0919, B:188:0x0921, B:189:0x092b, B:190:0x0937, B:192:0x093d, B:193:0x094d, B:127:0x06a2, B:22:0x011b, B:85:0x04c2, B:86:0x04c8, B:88:0x04ce, B:92:0x04e1, B:96:0x04f6, B:100:0x0504, B:102:0x0528, B:25:0x017a, B:76:0x0445, B:79:0x0456, B:81:0x045c, B:28:0x01dd, B:71:0x03fe, B:73:0x0402, B:67:0x03a5), top: B:197:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:192:0x093d A[Catch: Exception -> 0x01fc, LOOP:3: B:190:0x0937->B:192:0x093d, LOOP_END, TryCatch #0 {Exception -> 0x01fc, blocks: (B:17:0x00ab, B:108:0x0628, B:110:0x0636, B:114:0x0647, B:116:0x064f, B:118:0x0655, B:121:0x065d, B:123:0x0669, B:124:0x067e, B:104:0x056f, B:134:0x06d4, B:136:0x06da, B:138:0x06e4, B:139:0x0713, B:141:0x0719, B:143:0x074b, B:145:0x0751, B:147:0x0757, B:149:0x0764, B:151:0x076e, B:154:0x077d, B:156:0x0783, B:158:0x0791, B:160:0x0799, B:164:0x07da, B:167:0x07e9, B:169:0x082a, B:172:0x0837, B:174:0x0871, B:171:0x0830, B:175:0x0884, B:177:0x0898, B:179:0x089f, B:180:0x08a9, B:182:0x08b3, B:183:0x08c4, B:148:0x075c, B:186:0x0919, B:188:0x0921, B:189:0x092b, B:190:0x0937, B:192:0x093d, B:193:0x094d, B:127:0x06a2, B:22:0x011b, B:85:0x04c2, B:86:0x04c8, B:88:0x04ce, B:92:0x04e1, B:96:0x04f6, B:100:0x0504, B:102:0x0528, B:25:0x017a, B:76:0x0445, B:79:0x0456, B:81:0x045c, B:28:0x01dd, B:71:0x03fe, B:73:0x0402, B:67:0x03a5), top: B:197:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:200:0x0913 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:201:0x077b A[ADDED_TO_REGION, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:211:0x04e0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:48:0x02d5  */
    /* JADX WARN: Code duplicated, block: B:51:0x0311  */
    /* JADX WARN: Code duplicated, block: B:54:0x0329  */
    /* JADX WARN: Code duplicated, block: B:79:0x0456 A[Catch: Exception -> 0x01fc, TryCatch #0 {Exception -> 0x01fc, blocks: (B:17:0x00ab, B:108:0x0628, B:110:0x0636, B:114:0x0647, B:116:0x064f, B:118:0x0655, B:121:0x065d, B:123:0x0669, B:124:0x067e, B:104:0x056f, B:134:0x06d4, B:136:0x06da, B:138:0x06e4, B:139:0x0713, B:141:0x0719, B:143:0x074b, B:145:0x0751, B:147:0x0757, B:149:0x0764, B:151:0x076e, B:154:0x077d, B:156:0x0783, B:158:0x0791, B:160:0x0799, B:164:0x07da, B:167:0x07e9, B:169:0x082a, B:172:0x0837, B:174:0x0871, B:171:0x0830, B:175:0x0884, B:177:0x0898, B:179:0x089f, B:180:0x08a9, B:182:0x08b3, B:183:0x08c4, B:148:0x075c, B:186:0x0919, B:188:0x0921, B:189:0x092b, B:190:0x0937, B:192:0x093d, B:193:0x094d, B:127:0x06a2, B:22:0x011b, B:85:0x04c2, B:86:0x04c8, B:88:0x04ce, B:92:0x04e1, B:96:0x04f6, B:100:0x0504, B:102:0x0528, B:25:0x017a, B:76:0x0445, B:79:0x0456, B:81:0x045c, B:28:0x01dd, B:71:0x03fe, B:73:0x0402, B:67:0x03a5), top: B:197:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Code duplicated, block: B:88:0x04ce A[Catch: Exception -> 0x01fc, TryCatch #0 {Exception -> 0x01fc, blocks: (B:17:0x00ab, B:108:0x0628, B:110:0x0636, B:114:0x0647, B:116:0x064f, B:118:0x0655, B:121:0x065d, B:123:0x0669, B:124:0x067e, B:104:0x056f, B:134:0x06d4, B:136:0x06da, B:138:0x06e4, B:139:0x0713, B:141:0x0719, B:143:0x074b, B:145:0x0751, B:147:0x0757, B:149:0x0764, B:151:0x076e, B:154:0x077d, B:156:0x0783, B:158:0x0791, B:160:0x0799, B:164:0x07da, B:167:0x07e9, B:169:0x082a, B:172:0x0837, B:174:0x0871, B:171:0x0830, B:175:0x0884, B:177:0x0898, B:179:0x089f, B:180:0x08a9, B:182:0x08b3, B:183:0x08c4, B:148:0x075c, B:186:0x0919, B:188:0x0921, B:189:0x092b, B:190:0x0937, B:192:0x093d, B:193:0x094d, B:127:0x06a2, B:22:0x011b, B:85:0x04c2, B:86:0x04c8, B:88:0x04ce, B:92:0x04e1, B:96:0x04f6, B:100:0x0504, B:102:0x0528, B:25:0x017a, B:76:0x0445, B:79:0x0456, B:81:0x045c, B:28:0x01dd, B:71:0x03fe, B:73:0x0402, B:67:0x03a5), top: B:197:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:96:0x04f6 A[Catch: Exception -> 0x01fc, TryCatch #0 {Exception -> 0x01fc, blocks: (B:17:0x00ab, B:108:0x0628, B:110:0x0636, B:114:0x0647, B:116:0x064f, B:118:0x0655, B:121:0x065d, B:123:0x0669, B:124:0x067e, B:104:0x056f, B:134:0x06d4, B:136:0x06da, B:138:0x06e4, B:139:0x0713, B:141:0x0719, B:143:0x074b, B:145:0x0751, B:147:0x0757, B:149:0x0764, B:151:0x076e, B:154:0x077d, B:156:0x0783, B:158:0x0791, B:160:0x0799, B:164:0x07da, B:167:0x07e9, B:169:0x082a, B:172:0x0837, B:174:0x0871, B:171:0x0830, B:175:0x0884, B:177:0x0898, B:179:0x089f, B:180:0x08a9, B:182:0x08b3, B:183:0x08c4, B:148:0x075c, B:186:0x0919, B:188:0x0921, B:189:0x092b, B:190:0x0937, B:192:0x093d, B:193:0x094d, B:127:0x06a2, B:22:0x011b, B:85:0x04c2, B:86:0x04c8, B:88:0x04ce, B:92:0x04e1, B:96:0x04f6, B:100:0x0504, B:102:0x0528, B:25:0x017a, B:76:0x0445, B:79:0x0456, B:81:0x045c, B:28:0x01dd, B:71:0x03fe, B:73:0x0402, B:67:0x03a5), top: B:197:0x0038 }] */
    /* JADX WARN: Code duplicated, block: B:98:0x0502  */
    /* JADX WARN: Code duplicated, block: B:99:0x0503  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:107:0x0613 -> B:108:0x0628). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:51:0x0311 -> B:52:0x0321). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public static final java.lang.Object fetchMacSeriesInfo(com.gunes.tv.MainActivity r39, com.gunes.tv.VodSource r40, java.lang.String r41, kotlin.coroutines.Continuation<? super com.gunes.tv.ParsedSeriesData> r42) {
        /*
            Method dump skipped, instruction units count: 2446
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityMacVodKt.fetchMacSeriesInfo(com.gunes.tv.MainActivity, com.gunes.tv.VodSource, java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }
}
