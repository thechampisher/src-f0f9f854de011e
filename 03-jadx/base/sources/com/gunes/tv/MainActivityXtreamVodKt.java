package com.gunes.tv;

import android.content.Context;
import android.util.Log;
import androidx.browser.trusted.sharing.ShareTarget;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import androidx.tvprovider.media.tv.TvContractCompat;
import androidx.webkit.ProxyConfig;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonToken;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.util.ArrayList;
import java.util.Map;
import java.util.Set;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Deferred;
import org.conscrypt.metrics.ConscryptStatsLog;
import org.json.JSONObject;
import org.mozilla.geckoview.WebRequestError;

/* JADX INFO: compiled from: MainActivityXtreamVod.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000X\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010#\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a\"\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0081@¢\u0006\u0002\u0010\u0007\u001a.\u0010\b\u001a\u00020\t*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u0012\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\f0\u000bH\u0083@¢\u0006\u0002\u0010\r\u001aP\u0010\u000e\u001a\u00020\u00012\u0006\u0010\u000f\u001a\u00020\f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\f2\u0012\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\f0\u000b2\u0006\u0010\u0005\u001a\u00020\u00062\f\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\f0\u0015H\u0083@¢\u0006\u0002\u0010\u0016\u001a\u001a\u0010\u0017\u001a\u0004\u0018\u00010\u00182\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u0012\u001a\u00020\fH\u0002\u001a0\u0010\u001b\u001a\u0004\u0018\u00010\u001c*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u001d\u001a\u00020\u00112\n\b\u0002\u0010\u001e\u001a\u0004\u0018\u00010\fH\u0081@¢\u0006\u0002\u0010\u001f\u001a0\u0010 \u001a\u0004\u0018\u00010!*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u0006\u0010\"\u001a\u00020\u00112\n\b\u0002\u0010\u001e\u001a\u0004\u0018\u00010\fH\u0081@¢\u0006\u0002\u0010\u001f¨\u0006#"}, d2 = {"fetchXtreamVod", "", "Lcom/gunes/tv/MainActivity;", "source", "Lcom/gunes/tv/VodSource;", "dao", "Lcom/gunes/tv/VodDao;", "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchXtreamExpiryMetadata", "Lcom/gunes/tv/XtreamExpiryMetadata;", "headersMap", "", "", "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "parseAndInsertStream", "urlStr", "sourceId", "", "type", "categoryMap", "seenIdsTracker", "", "(Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Lcom/gunes/tv/VodDao;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "parseSingleVodItem", "Lcom/gunes/tv/TempVodItem;", "reader", "Lcom/google/gson/stream/JsonReader;", "fetchSeriesInfo", "Lcom/gunes/tv/ParsedSeriesData;", "seriesId", "macOriginalId", "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "fetchMovieInfo", "Lcom/gunes/tv/MovieInfo;", "vodId", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MainActivityXtreamVodKt {

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityXtreamVodKt$fetchMovieInfo$1, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityXtreamVod.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityXtreamVodKt", f = "MainActivityXtreamVod.kt", i = {0, 0, 0, 0, 1, 1, 1, 1, 1, 1}, l = {439, 450}, m = "fetchMovieInfo", n = {"$this$fetchMovieInfo", "source", "macOriginalId", "vodId", "$this$fetchMovieInfo", "source", "macOriginalId", "finalUrl", "headersMap", "vodId"}, s = {"L$0", "L$1", "L$2", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "I$0"}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
        int I$0;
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
            return MainActivityXtreamVodKt.fetchMovieInfo(null, null, 0, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityXtreamVodKt$fetchSeriesInfo$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityXtreamVod.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityXtreamVodKt", f = "MainActivityXtreamVod.kt", i = {0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1}, l = {335, 346}, m = "fetchSeriesInfo", n = {"$this$fetchSeriesInfo", "source", "macOriginalId", "realId", "seriesId", "$this$fetchSeriesInfo", "source", "macOriginalId", "finalUrl", "headersMap", "seriesId"}, s = {"L$0", "L$1", "L$2", "L$3", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "I$0"}, v = 1)
    static final class C06331 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        C06331(Continuation<? super C06331> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainActivityXtreamVodKt.fetchSeriesInfo(null, null, 0, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityXtreamVodKt$fetchXtreamExpiryMetadata$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityXtreamVod.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityXtreamVodKt", f = "MainActivityXtreamVod.kt", i = {0, 0, 0, 0}, l = {WebRequestError.ERROR_BAD_HSTS_CERT}, m = "fetchXtreamExpiryMetadata", n = {"$this$fetchXtreamExpiryMetadata", "source", "headersMap", "metadataUrl"}, s = {"L$0", "L$1", "L$2", "L$3"}, v = 1)
    static final class C06341 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        C06341(Continuation<? super C06341> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainActivityXtreamVodKt.fetchXtreamExpiryMetadata(null, null, null, this);
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityXtreamVodKt$fetchXtreamVod$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: MainActivityXtreamVod.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityXtreamVodKt", f = "MainActivityXtreamVod.kt", i = {0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3}, l = {WebRequestError.ERROR_UNKNOWN_SOCKET_TYPE, WebRequestError.ERROR_OFFLINE, 119, ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA}, m = "fetchXtreamVod", n = {"$this$fetchXtreamVod", "source", "dao", "headersMap", "categoryNameMap", "vodCatUrl", "seriesCatUrl", "$this$fetchXtreamVod", "source", "dao", "headersMap", "categoryNameMap", "$this$fetchXtreamVod", "source", "dao", "headersMap", "categoryNameMap", "existingStreamIds", "seenStreamIds", "vodUrl", "seriesUrl", "$this$fetchXtreamVod", "source", "dao", "headersMap", "categoryNameMap", "existingStreamIds", "seenStreamIds", "vodUrl", "seriesUrl", "staleStreamIds", "$this$forEach$iv", "element$iv", "chunk", "anySuccess", "$i$f$forEach", "$i$a$-forEach-MainActivityXtreamVodKt$fetchXtreamVod$6"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$0", "L$1", "L$2", "L$3", "L$4", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "L$10", "L$12", "L$13", "Z$0", "I$0", "I$1"}, v = 1)
    static final class C06351 extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        Object L$1;
        Object L$10;
        Object L$11;
        Object L$12;
        Object L$13;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        boolean Z$0;
        int label;
        /* synthetic */ Object result;

        C06351(Continuation<? super C06351> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return MainActivityXtreamVodKt.fetchXtreamVod(null, null, null, this);
        }
    }

    /* JADX WARN: Code duplicated, block: B:102:0x0424  */
    /* JADX WARN: Code duplicated, block: B:105:0x048f  */
    /* JADX WARN: Code duplicated, block: B:107:0x04aa  */
    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    /* JADX WARN: Code duplicated, block: B:96:0x03e0  */
    /* JADX WARN: Code duplicated, block: B:99:0x0400  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:105:0x048f -> B:106:0x049e). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public static final java.lang.Object fetchXtreamVod(com.gunes.tv.MainActivity r27, com.gunes.tv.VodSource r28, com.gunes.tv.VodDao r29, kotlin.coroutines.Continuation<? super java.lang.Boolean> r30) {
        /*
            Method dump skipped, instruction units count: 1206
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityXtreamVodKt.fetchXtreamVod(com.gunes.tv.MainActivity, com.gunes.tv.VodSource, com.gunes.tv.VodDao, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityXtreamVodKt$fetchXtreamVod$4, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityXtreamVod.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityXtreamVodKt$fetchXtreamVod$4", f = "MainActivityXtreamVod.kt", i = {}, l = {WebRequestError.ERROR_CONTENT_CRASHED}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Map<String, String> $headersMap;
        final /* synthetic */ VodSource $source;
        final /* synthetic */ MainActivity $this_fetchXtreamVod;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass4(MainActivity mainActivity, VodSource vodSource, Map<String, String> map, Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
            this.$this_fetchXtreamVod = mainActivity;
            this.$source = vodSource;
            this.$headersMap = map;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass4(this.$this_fetchXtreamVod, this.$source, this.$headersMap, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = MainActivityXtreamVodKt.fetchXtreamExpiryMetadata(this.$this_fetchXtreamVod, this.$source, this.$headersMap, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            XtreamExpiryMetadata xtreamExpiryMetadata = (XtreamExpiryMetadata) obj;
            if (xtreamExpiryMetadata.getRequestSucceeded()) {
                VodSourceCardMetadataStore vodSourceCardMetadataStore = VodSourceCardMetadataStore.INSTANCE;
                Context applicationContext = this.$this_fetchXtreamVod.getApplicationContext();
                Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
                vodSourceCardMetadataStore.saveXtreamExpiryEpochSeconds(applicationContext, this.$source.getId(), xtreamExpiryMetadata.getExpirySeconds());
            }
            return Unit.INSTANCE;
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.MainActivityXtreamVodKt$fetchXtreamVod$5, reason: invalid class name */
    /* JADX INFO: compiled from: MainActivityXtreamVod.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "Lkotlin/Pair;", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.MainActivityXtreamVodKt$fetchXtreamVod$5", f = "MainActivityXtreamVod.kt", i = {0, 0, 0, 1, 1, 1}, l = {86, 86}, m = "invokeSuspend", n = {"$this$coroutineScope", "vodDeferred", "seriesDeferred", "$this$coroutineScope", "vodDeferred", "seriesDeferred"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2"}, v = 1)
    static final class AnonymousClass5 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Pair<? extends String, ? extends String>>, Object> {
        final /* synthetic */ Map<String, String> $headersMap;
        final /* synthetic */ String $seriesCatUrl;
        final /* synthetic */ MainActivity $this_fetchXtreamVod;
        final /* synthetic */ String $vodCatUrl;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass5(MainActivity mainActivity, String str, Map<String, String> map, String str2, Continuation<? super AnonymousClass5> continuation) {
            super(2, continuation);
            this.$this_fetchXtreamVod = mainActivity;
            this.$vodCatUrl = str;
            this.$headersMap = map;
            this.$seriesCatUrl = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass5 anonymousClass5 = new AnonymousClass5(this.$this_fetchXtreamVod, this.$vodCatUrl, this.$headersMap, this.$seriesCatUrl, continuation);
            anonymousClass5.L$0 = obj;
            return anonymousClass5;
        }

        @Override // kotlin.jvm.functions.Function2
        public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super Pair<? extends String, ? extends String>> continuation) {
            return invoke2(coroutineScope, (Continuation<? super Pair<String, String>>) continuation);
        }

        /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
        public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super Pair<String, String>> continuation) {
            return ((AnonymousClass5) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Deferred deferredAsync$default;
            Deferred deferred;
            Object obj2;
            CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            if (i != 0) {
                if (i == 1) {
                    deferredAsync$default = (Deferred) this.L$2;
                    deferred = (Deferred) this.L$1;
                    ResultKt.throwOnFailure(obj);
                } else {
                    if (i != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    obj2 = this.L$3;
                    ResultKt.throwOnFailure(obj);
                }
                return TuplesKt.to(obj2, obj);
            }
            ResultKt.throwOnFailure(obj);
            Deferred deferredAsync$default2 = BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new MainActivityXtreamVodKt$fetchXtreamVod$5$vodDeferred$1(this.$this_fetchXtreamVod, this.$vodCatUrl, this.$headersMap, null), 3, null);
            deferredAsync$default = BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new MainActivityXtreamVodKt$fetchXtreamVod$5$seriesDeferred$1(this.$this_fetchXtreamVod, this.$seriesCatUrl, this.$headersMap, null), 3, null);
            this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
            this.L$1 = SpillingKt.nullOutSpilledVariable(deferredAsync$default2);
            this.L$2 = deferredAsync$default;
            this.label = 1;
            Object objAwait = deferredAsync$default2.await(this);
            if (objAwait != coroutine_suspended) {
                deferred = deferredAsync$default2;
                obj = objAwait;
            }
            return coroutine_suspended;
            this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
            this.L$1 = SpillingKt.nullOutSpilledVariable(deferred);
            this.L$2 = SpillingKt.nullOutSpilledVariable(deferredAsync$default);
            this.L$3 = obj;
            this.label = 2;
            Object objAwait2 = deferredAsync$default.await(this);
            if (objAwait2 != coroutine_suspended) {
                obj2 = obj;
                obj = objAwait2;
                return TuplesKt.to(obj2, obj);
            }
            return coroutine_suspended;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public static final Object fetchXtreamExpiryMetadata(MainActivity mainActivity, VodSource vodSource, Map<String, String> map, Continuation<? super XtreamExpiryMetadata> continuation) {
        C06341 c06341;
        String strOptString;
        String string;
        if (continuation instanceof C06341) {
            c06341 = (C06341) continuation;
            if ((c06341.label & Integer.MIN_VALUE) != 0) {
                c06341.label -= Integer.MIN_VALUE;
            } else {
                c06341 = new C06341(continuation);
            }
        } else {
            c06341 = new C06341(continuation);
        }
        Object objExecuteCronetRequest = c06341.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = c06341.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(objExecuteCronetRequest);
                String str = vodSource.getServerUrl() + "/player_api.php?username=" + vodSource.getUsername() + "&password=" + vodSource.getPassword();
                c06341.L$0 = SpillingKt.nullOutSpilledVariable(mainActivity);
                c06341.L$1 = SpillingKt.nullOutSpilledVariable(vodSource);
                c06341.L$2 = SpillingKt.nullOutSpilledVariable(map);
                c06341.L$3 = SpillingKt.nullOutSpilledVariable(str);
                c06341.label = 1;
                objExecuteCronetRequest = MainActivityChannelFetchKt.executeCronetRequest(mainActivity, str, map, c06341);
                if (objExecuteCronetRequest == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(objExecuteCronetRequest);
            }
            JSONObject jSONObjectOptJSONObject = new JSONObject((String) objExecuteCronetRequest).optJSONObject("user_info");
            return new XtreamExpiryMetadata(true, (jSONObjectOptJSONObject == null || (strOptString = jSONObjectOptJSONObject.optString("exp_date", null)) == null || (string = StringsKt.trim((CharSequence) strOptString).toString()) == null) ? null : StringsKt.toLongOrNull(string));
        } catch (Exception e) {
            Log.w("VOD_STREAM", "Xtream hesap suresi okunamadi: " + e.getMessage());
            return new XtreamExpiryMetadata(false, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:111:? A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:72:0x01b2  */
    /* JADX WARN: Code duplicated, block: B:78:0x01be  */
    /* JADX WARN: Code duplicated, block: B:85:0x01ad A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:91:0x01b9 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    public static final Object parseAndInsertStream(String str, int i, String str2, Map<String, String> map, VodDao vodDao, Set<String> set, Continuation<? super Boolean> continuation) throws Throwable {
        HttpURLConnection httpURLConnection;
        String str3;
        str2 = str2;
        map = map;
        JsonReader jsonReader = null;
        try {
            URLConnection uRLConnectionOpenConnection = new URL(str).openConnection();
            Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
            HttpURLConnection httpURLConnection2 = (HttpURLConnection) uRLConnectionOpenConnection;
            try {
                httpURLConnection2.setConnectTimeout(15000);
                httpURLConnection2.setReadTimeout(30000);
                httpURLConnection2.setRequestMethod(ShareTarget.METHOD_GET);
                httpURLConnection2.connect();
                if (httpURLConnection2.getResponseCode() != 200) {
                    Boolean boolBoxBoolean = Boxing.boxBoolean(false);
                    httpURLConnection2.disconnect();
                    return boolBoxBoolean;
                }
                try {
                    JsonReader jsonReader2 = new JsonReader(new InputStreamReader(httpURLConnection2.getInputStream(), "UTF-8"));
                    try {
                        try {
                            jsonReader2.beginArray();
                            try {
                                char c = 500;
                                ArrayList arrayList = new ArrayList(500);
                                long jCurrentTimeMillis = System.currentTimeMillis();
                                long j = 0;
                                while (jsonReader2.hasNext()) {
                                    TempVodItem singleVodItem = parseSingleVodItem(jsonReader2, str2);
                                    if (singleVodItem != null) {
                                        if (Intrinsics.areEqual(str2, "series")) {
                                            try {
                                                str3 = map.get("s_" + singleVodItem.getCategoryId());
                                                if (str3 == null) {
                                                    str3 = "Diziler";
                                                }
                                            } catch (Exception unused) {
                                                httpURLConnection = httpURLConnection2;
                                                jsonReader = jsonReader2;
                                                try {
                                                    Boolean boolBoxBoolean2 = Boxing.boxBoolean(false);
                                                    if (jsonReader != null) {
                                                        try {
                                                            jsonReader.close();
                                                        } catch (Exception unused2) {
                                                        }
                                                    }
                                                    if (httpURLConnection != null) {
                                                        httpURLConnection.disconnect();
                                                    }
                                                    return boolBoxBoolean2;
                                                } catch (Throwable th) {
                                                    th = th;
                                                    if (jsonReader != null) {
                                                        try {
                                                            jsonReader.close();
                                                        } catch (Exception unused3) {
                                                        }
                                                    }
                                                    if (httpURLConnection == null) {
                                                        throw th;
                                                    }
                                                    httpURLConnection.disconnect();
                                                    throw th;
                                                }
                                            } catch (Throwable th2) {
                                                th = th2;
                                                httpURLConnection = httpURLConnection2;
                                                jsonReader = jsonReader2;
                                                if (jsonReader != null) {
                                                    jsonReader.close();
                                                }
                                                if (httpURLConnection == null) {
                                                    throw th;
                                                }
                                                httpURLConnection.disconnect();
                                                throw th;
                                            }
                                        } else {
                                            str3 = map.get(singleVodItem.getCategoryId());
                                            if (str3 == null) {
                                                str3 = "Filmler";
                                            }
                                        }
                                        String strNormalizeVodCategory = VodStreamIdsKt.normalizeVodCategory(str3);
                                        String strBuildXtreamVodStreamId = VodStreamIdsKt.buildXtreamVodStreamId(str2, singleVodItem.getStreamIdInternal(), strNormalizeVodCategory);
                                        Long addedDate = MainActivityM3u8VodKt.parseAddedDate(singleVodItem.getAdded());
                                        long j2 = j + 1;
                                        ArrayList arrayList2 = arrayList;
                                        JsonReader jsonReader3 = jsonReader2;
                                        HttpURLConnection httpURLConnection3 = httpURLConnection2;
                                        arrayList2.add(new VodItem(0, i, strBuildXtreamVodStreamId, singleVodItem.getStreamIdInternal(), singleVodItem.getName(), singleVodItem.getPosterUrl(), str2, strNormalizeVodCategory, singleVodItem.getPlot(), null, singleVodItem.getContainerExtension(), addedDate != null ? addedDate.longValue() : jCurrentTimeMillis + j, null, null, null, null, null, null, null, 520193, null));
                                        set.add(strBuildXtreamVodStreamId);
                                        if (arrayList2.size() >= 500) {
                                            vodDao.insertAllItemsSync(arrayList2);
                                            arrayList2.clear();
                                        }
                                        c = 500;
                                        arrayList = arrayList2;
                                        j = j2;
                                        httpURLConnection2 = httpURLConnection3;
                                        jsonReader2 = jsonReader3;
                                    } else {
                                        httpURLConnection2 = httpURLConnection2;
                                    }
                                }
                                ArrayList arrayList3 = arrayList;
                                HttpURLConnection httpURLConnection4 = httpURLConnection2;
                                JsonReader jsonReader4 = jsonReader2;
                                if (!arrayList3.isEmpty()) {
                                    vodDao.insertAllItemsSync(arrayList3);
                                }
                                jsonReader4.endArray();
                                Boolean boolBoxBoolean3 = Boxing.boxBoolean(true);
                                try {
                                    jsonReader4.close();
                                } catch (Exception unused4) {
                                }
                                httpURLConnection4.disconnect();
                                return boolBoxBoolean3;
                            } catch (Exception unused5) {
                                httpURLConnection = httpURLConnection2;
                                JsonReader jsonReader5 = jsonReader2;
                                jsonReader = jsonReader5;
                                Boolean boolBoxBoolean4 = Boxing.boxBoolean(false);
                                if (jsonReader != null) {
                                    jsonReader.close();
                                }
                                if (httpURLConnection != null) {
                                    httpURLConnection.disconnect();
                                }
                                return boolBoxBoolean4;
                            }
                        } catch (Exception unused6) {
                            Boolean boolBoxBoolean5 = Boxing.boxBoolean(false);
                            try {
                                jsonReader2.close();
                            } catch (Exception unused7) {
                            }
                            httpURLConnection2.disconnect();
                            return boolBoxBoolean5;
                        }
                    } catch (Throwable th3) {
                        th = th3;
                        httpURLConnection = httpURLConnection2;
                        JsonReader jsonReader6 = jsonReader2;
                        jsonReader = jsonReader6;
                        if (jsonReader != null) {
                            jsonReader.close();
                        }
                        if (httpURLConnection == null) {
                            throw th;
                        }
                        httpURLConnection.disconnect();
                        throw th;
                    }
                } catch (Exception unused8) {
                } catch (Throwable th4) {
                    th = th4;
                }
            } catch (Exception unused9) {
                httpURLConnection = httpURLConnection2;
            } catch (Throwable th5) {
                th = th5;
                httpURLConnection = httpURLConnection2;
            }
        } catch (Exception unused10) {
            httpURLConnection = null;
        } catch (Throwable th6) {
            th = th6;
            httpURLConnection = null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:110:0x0010 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:78:0x006b A[SYNTHETIC] */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private static final TempVodItem parseSingleVodItem(JsonReader jsonReader, String str) throws IOException {
        String strNextString;
        jsonReader.beginObject();
        int iNextInt = -1;
        String string = null;
        String str2 = null;
        String strNextString2 = null;
        String strNextString3 = null;
        String strNextString4 = SessionDescription.SUPPORTED_SDP_VERSION;
        String strNextString5 = "mp4";
        while (jsonReader.hasNext()) {
            String strNextName = jsonReader.nextName();
            if (jsonReader.peek() == JsonToken.NULL) {
                jsonReader.skipValue();
            } else {
                if (strNextName != null) {
                    switch (strNextName.hashCode()) {
                        case -1454475775:
                            if (strNextName.equals("container_extension")) {
                                strNextString5 = jsonReader.nextString();
                                Intrinsics.checkNotNullExpressionValue(strNextString5, "nextString(...)");
                            }
                            break;
                        case -569586717:
                            if (strNextName.equals(TvContractCompat.ProgramColumns.COLUMN_SERIES_ID)) {
                                iNextInt = jsonReader.nextInt();
                            }
                            break;
                        case -315624902:
                            if (strNextName.equals("stream_id")) {
                                iNextInt = jsonReader.nextInt();
                            }
                            break;
                        case -28366254:
                            if (strNextName.equals("last_modified")) {
                                strNextString3 = jsonReader.nextString();
                            }
                            break;
                        case 109446:
                            if (strNextName.equals("num")) {
                                jsonReader.skipValue();
                            }
                            break;
                        case 3373707:
                            if (strNextName.equals("name")) {
                                String strNextString6 = jsonReader.nextString();
                                Intrinsics.checkNotNullExpressionValue(strNextString6, "nextString(...)");
                                string = StringsKt.trim((CharSequence) strNextString6).toString();
                            }
                            break;
                        case 3443937:
                            if (strNextName.equals("plot")) {
                                strNextString2 = jsonReader.nextString();
                            }
                            break;
                        case 92659968:
                            if (strNextName.equals("added")) {
                                strNextString3 = jsonReader.nextString();
                            }
                            break;
                        case 94852023:
                            if (strNextName.equals("cover")) {
                                strNextString = jsonReader.nextString();
                                Intrinsics.checkNotNull(strNextString);
                                if (StringsKt.startsWith$default(strNextString, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                    str2 = strNextString;
                                }
                            }
                            break;
                        case 1537780732:
                            if (strNextName.equals("category_id")) {
                                strNextString4 = jsonReader.nextString();
                                Intrinsics.checkNotNullExpressionValue(strNextString4, "nextString(...)");
                            }
                            break;
                        case 1627149784:
                            if (strNextName.equals("stream_icon")) {
                                strNextString = jsonReader.nextString();
                                Intrinsics.checkNotNull(strNextString);
                                if (StringsKt.startsWith$default(strNextString, ProxyConfig.MATCH_HTTP, false, 2, (Object) null)) {
                                    str2 = strNextString;
                                }
                            }
                            break;
                        default:
                            break;
                    }
                }
                jsonReader.skipValue();
            }
        }
        jsonReader.endObject();
        if (iNextInt == -1 || string == null) {
            return null;
        }
        return new TempVodItem(iNextInt, string, str2, strNextString2, strNextString4, strNextString5, strNextString3);
    }

    /* JADX WARN: Code duplicated, block: B:156:0x0355  */
    /* JADX WARN: Code duplicated, block: B:166:0x0373  */
    /* JADX WARN: Code duplicated, block: B:56:0x0178 A[Catch: Exception -> 0x0051, TryCatch #4 {Exception -> 0x0051, blocks: (B:13:0x004c, B:46:0x014f, B:49:0x0165, B:51:0x016b, B:70:0x01a3, B:72:0x01a9, B:76:0x01b5, B:78:0x01bb, B:82:0x01c4, B:84:0x01cc, B:88:0x01d8, B:90:0x01e0, B:94:0x01ee, B:96:0x01f4, B:100:0x0202, B:102:0x0213, B:105:0x0225, B:107:0x022c, B:112:0x0252, B:114:0x0258, B:119:0x026a, B:56:0x0178, B:58:0x0181, B:63:0x018e, B:65:0x0194, B:43:0x0123), top: B:208:0x0030 }] */
    /* JADX WARN: Code duplicated, block: B:61:0x018b  */
    /* JADX WARN: Code duplicated, block: B:69:0x01a1 A[PHI: r10
      0x01a1: PHI (r10v20 java.lang.String) = (r10v8 java.lang.String), (r10v9 java.lang.String), (r10v22 java.lang.String) binds: [B:62:0x018c, B:67:0x019d, B:55:0x0176] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:7:0x001f  */
    /* JADX WARN: Code restructure failed: missing block: B:44:0x014c, code lost:
    
        if (r2 == r6) goto L45;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final java.lang.Object fetchSeriesInfo(com.gunes.tv.MainActivity r30, com.gunes.tv.VodSource r31, int r32, java.lang.String r33, kotlin.coroutines.Continuation<? super com.gunes.tv.ParsedSeriesData> r34) {
        /*
            Method dump skipped, instruction units count: 1087
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityXtreamVodKt.fetchSeriesInfo(com.gunes.tv.MainActivity, com.gunes.tv.VodSource, int, java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }

    public static /* synthetic */ Object fetchSeriesInfo$default(MainActivity mainActivity, VodSource vodSource, int i, String str, Continuation continuation, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            str = null;
        }
        return fetchSeriesInfo(mainActivity, vodSource, i, str, continuation);
    }

    /* JADX WARN: Code duplicated, block: B:122:0x0238 A[Catch: Exception -> 0x0299, TryCatch #0 {Exception -> 0x0299, blocks: (B:13:0x0047, B:42:0x0131, B:45:0x014a, B:47:0x0150, B:55:0x0165, B:57:0x016b, B:83:0x01ab, B:63:0x017a, B:65:0x0180, B:72:0x0190, B:74:0x0196, B:52:0x015b, B:85:0x01bf, B:87:0x01c5, B:91:0x01d1, B:93:0x01d9, B:97:0x01e4, B:99:0x01ec, B:103:0x01f8, B:105:0x0200, B:109:0x020c, B:111:0x0215, B:115:0x0221, B:117:0x022b, B:156:0x0289, B:122:0x0238, B:124:0x023e, B:132:0x0250, B:134:0x0256, B:141:0x0266, B:143:0x026c, B:39:0x0105), top: B:160:0x002b }] */
    /* JADX WARN: Code duplicated, block: B:124:0x023e A[Catch: Exception -> 0x0299, TryCatch #0 {Exception -> 0x0299, blocks: (B:13:0x0047, B:42:0x0131, B:45:0x014a, B:47:0x0150, B:55:0x0165, B:57:0x016b, B:83:0x01ab, B:63:0x017a, B:65:0x0180, B:72:0x0190, B:74:0x0196, B:52:0x015b, B:85:0x01bf, B:87:0x01c5, B:91:0x01d1, B:93:0x01d9, B:97:0x01e4, B:99:0x01ec, B:103:0x01f8, B:105:0x0200, B:109:0x020c, B:111:0x0215, B:115:0x0221, B:117:0x022b, B:156:0x0289, B:122:0x0238, B:124:0x023e, B:132:0x0250, B:134:0x0256, B:141:0x0266, B:143:0x026c, B:39:0x0105), top: B:160:0x002b }] */
    /* JADX WARN: Code duplicated, block: B:126:0x0247  */
    /* JADX WARN: Code duplicated, block: B:127:0x0248  */
    /* JADX WARN: Code duplicated, block: B:129:0x024b  */
    /* JADX WARN: Code duplicated, block: B:131:0x024e  */
    /* JADX WARN: Code duplicated, block: B:139:0x0263  */
    /* JADX WARN: Code duplicated, block: B:147:0x0279 A[PHI: r4
      0x0279: PHI (r4v19 java.lang.String) = (r4v13 java.lang.String), (r4v15 java.lang.String), (r4v16 java.lang.String), (r4v21 java.lang.String) binds: [B:130:0x024c, B:140:0x0264, B:145:0x0275, B:121:0x0236] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:62:0x0178  */
    /* JADX WARN: Code duplicated, block: B:70:0x018d  */
    /* JADX WARN: Code duplicated, block: B:78:0x01a3 A[PHI: r3
      0x01a3: PHI (r3v11 java.lang.String) = (r3v8 java.lang.String), (r3v9 java.lang.String), (r3v14 java.lang.String) binds: [B:71:0x018e, B:76:0x019f, B:61:0x0176] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:7:0x001a  */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x012e, code lost:
    
        if (r2 == r4) goto L41;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final java.lang.Object fetchMovieInfo(com.gunes.tv.MainActivity r22, com.gunes.tv.VodSource r23, int r24, java.lang.String r25, kotlin.coroutines.Continuation<? super com.gunes.tv.MovieInfo> r26) {
        /*
            Method dump skipped, instruction units count: 666
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.MainActivityXtreamVodKt.fetchMovieInfo(com.gunes.tv.MainActivity, com.gunes.tv.VodSource, int, java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }

    public static /* synthetic */ Object fetchMovieInfo$default(MainActivity mainActivity, VodSource vodSource, int i, String str, Continuation continuation, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            str = null;
        }
        return fetchMovieInfo(mainActivity, vodSource, i, str, continuation);
    }
}
