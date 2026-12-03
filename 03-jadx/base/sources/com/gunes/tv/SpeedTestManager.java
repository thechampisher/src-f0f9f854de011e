package com.gunes.tv;

import android.util.Log;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.core.app.FrameMetricsAggregator;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import com.google.firebase.remoteconfig.RemoteConfigConstants;
import java.io.IOException;
import java.util.List;
import java.util.concurrent.CancellationException;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import org.mozilla.geckoview.WebRequestError;

/* JADX INFO: compiled from: SpeedTestManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000b\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\b\u0004\b\u0007\u0018\u0000 )2\u00020\u0001:\u0001)B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0018J\u0006\u0010\u0019\u001a\u00020\u0016J\u000e\u0010\u001a\u001a\u00020\u0016H\u0082@¢\u0006\u0002\u0010\u001bJ\u0010\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u001fH\u0002J\u0016\u0010 \u001a\u00020\u001d2\f\u0010!\u001a\b\u0012\u0004\u0012\u00020\u001d0\"H\u0002J \u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\u0006\u0010'\u001a\u00020\u001d2\u0006\u0010(\u001a\u00020\u001dH\u0002R\u001b\u0010\u0004\u001a\u00020\u00058BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\b\u0010\t\u001a\u0004\b\u0006\u0010\u0007R\u0014\u0010\n\u001a\b\u0012\u0004\u0012\u00020\f0\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0017\u0010\r\u001a\b\u0012\u0004\u0012\u00020\f0\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0012X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006*"}, d2 = {"Lcom/gunes/tv/SpeedTestManager;", "", "<init>", "()V", "httpClient", "Lokhttp3/OkHttpClient;", "getHttpClient", "()Lokhttp3/OkHttpClient;", "httpClient$delegate", "Lkotlin/Lazy;", "_state", "Lkotlinx/coroutines/flow/MutableStateFlow;", "Lcom/gunes/tv/SpeedTestState;", RemoteConfigConstants.ResponseFieldKey.STATE, "Lkotlinx/coroutines/flow/StateFlow;", "getState", "()Lkotlinx/coroutines/flow/StateFlow;", "testJob", "Lkotlinx/coroutines/Job;", "isRunning", "Ljava/util/concurrent/atomic/AtomicBoolean;", "startTest", "", "coroutineScope", "Lkotlinx/coroutines/CoroutineScope;", "cancelTest", "runSpeedTest", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "measureSinglePing", "", ImagesContract.URL, "", "calculateJitter", "samples", "", "calculateVerdict", "Lcom/gunes/tv/StreamQualityVerdict;", "speedMbps", "", "pingMs", "jitterMs", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class SpeedTestManager {
    private static final int PARALLEL_STREAMS = 2;
    private static final String TAG = "SpeedTestManager";
    private static final long TEST_DURATION_MS = 6000;
    private final MutableStateFlow<SpeedTestState> _state;

    /* JADX INFO: renamed from: httpClient$delegate, reason: from kotlin metadata */
    private final Lazy httpClient = LazyKt.lazy(new Function0() { // from class: com.gunes.tv.SpeedTestManager$$ExternalSyntheticLambda0
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return SpeedTestManager.httpClient_delegate$lambda$0();
        }
    });
    private final AtomicBoolean isRunning;
    private final StateFlow<SpeedTestState> state;
    private Job testJob;
    public static final int $stable = 8;
    private static final List<String> PING_ENDPOINTS = CollectionsKt.listOf((Object[]) new String[]{"https://speed.cloudflare.com/__down?bytes=0", "https://1.1.1.1/cdn-cgi/trace", "https://www.google.com/generate_204", "https://speed.cloudflare.com/__down?bytes=0"});
    private static final List<String> DOWNLOAD_ENDPOINTS = CollectionsKt.listOf((Object[]) new String[]{"https://speed.cloudflare.com/__down?bytes=25000000", "https://speed.cloudflare.com/__down?bytes=15000000", "https://speed.cloudflare.com/__down?bytes=10000000"});

    /* JADX INFO: renamed from: com.gunes.tv.SpeedTestManager$runSpeedTest$1, reason: invalid class name */
    /* JADX INFO: compiled from: SpeedTestManager.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SpeedTestManager", f = "SpeedTestManager.kt", i = {0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}, l = {WebRequestError.ERROR_PORT_BLOCKED, 219}, m = "runSpeedTest", n = {"pingSamples", ImagesContract.URL, FirebaseAnalytics.Param.INDEX, "ping", "pingProgress", "currentAvgPing", "currentJitter", "pingSamples", "totalBytesReceived", "downloadActive", "downloadJobs", "finalPing", "finalJitter", "startTime", "lastSampleTime", "lastSampleBytes", "smoothedSpeedMbps", "peakSpeedMbps", "now", "totalElapsed", "sampleElapsed"}, s = {"L$0", "L$2", "I$1", "J$0", "I$2", "J$1", "J$2", "L$0", "L$1", "L$2", "L$3", "J$0", "J$1", "J$2", "J$3", "J$4", "D$0", "D$1", "J$5", "J$6", "J$7"}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
        double D$0;
        double D$1;
        int I$0;
        int I$1;
        int I$2;
        long J$0;
        long J$1;
        long J$2;
        long J$3;
        long J$4;
        long J$5;
        long J$6;
        long J$7;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SpeedTestManager.this.runSpeedTest(this);
        }
    }

    public SpeedTestManager() {
        MutableStateFlow<SpeedTestState> MutableStateFlow = StateFlowKt.MutableStateFlow(new SpeedTestState(null, 0L, 0L, FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE, FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE, FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE, 0, null, null, FrameMetricsAggregator.EVERY_DURATION, null));
        this._state = MutableStateFlow;
        this.state = FlowKt.asStateFlow(MutableStateFlow);
        this.isRunning = new AtomicBoolean(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final OkHttpClient getHttpClient() {
        return (OkHttpClient) this.httpClient.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final OkHttpClient httpClient_delegate$lambda$0() {
        return AppHttpSecurityKt.newSafeOkHttpBuilder().connectTimeout(5L, TimeUnit.SECONDS).readTimeout(8L, TimeUnit.SECONDS).writeTimeout(5L, TimeUnit.SECONDS).retryOnConnectionFailure(true).build();
    }

    public final StateFlow<SpeedTestState> getState() {
        return this.state;
    }

    public final void startTest(CoroutineScope coroutineScope) {
        Intrinsics.checkNotNullParameter(coroutineScope, "coroutineScope");
        if (this.isRunning.getAndSet(true)) {
            return;
        }
        Job job = this.testJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.testJob = BuildersKt__Builders_commonKt.launch$default(coroutineScope, Dispatchers.getIO(), null, new C06741(null), 2, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.SpeedTestManager$startTest$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: SpeedTestManager.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.SpeedTestManager$startTest$1", f = "SpeedTestManager.kt", i = {}, l = {86}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class C06741 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        C06741(Continuation<? super C06741> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return SpeedTestManager.this.new C06741(continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06741) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i = this.label;
            try {
                if (i == 0) {
                    ResultKt.throwOnFailure(obj);
                    this.label = 1;
                    if (SpeedTestManager.this.runSpeedTest(this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    if (i != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    ResultKt.throwOnFailure(obj);
                }
            } catch (CancellationException unused) {
                Log.d(SpeedTestManager.TAG, "Speed test iptal edildi");
            } catch (Exception e) {
                Log.e(SpeedTestManager.TAG, "Speed test hatası", e);
                MutableStateFlow mutableStateFlow = SpeedTestManager.this._state;
                SpeedTestState speedTestState = (SpeedTestState) SpeedTestManager.this._state.getValue();
                SpeedTestStage speedTestStage = SpeedTestStage.ERROR;
                String localizedMessage = e.getLocalizedMessage();
                if (localizedMessage == null) {
                    localizedMessage = "Bağlantı hatası";
                }
                mutableStateFlow.setValue(speedTestState.copy((254 & 1) != 0 ? speedTestState.stage : speedTestStage, (254 & 2) != 0 ? speedTestState.pingMs : 0L, (254 & 4) != 0 ? speedTestState.jitterMs : 0L, (254 & 8) != 0 ? speedTestState.currentSpeedMbps : FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE, (254 & 16) != 0 ? speedTestState.currentSpeedMbs : FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE, (254 & 32) != 0 ? speedTestState.peakSpeedMbps : FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE, (254 & 64) != 0 ? speedTestState.progressPercent : 0, (254 & 128) != 0 ? speedTestState.verdict : null, (254 & 256) != 0 ? speedTestState.errorMessage : localizedMessage));
            } finally {
                SpeedTestManager.this.isRunning.set(false);
            }
            return Unit.INSTANCE;
        }
    }

    public final void cancelTest() {
        this.isRunning.set(false);
        Job job = this.testJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        getHttpClient().dispatcher().cancelAll();
        this._state.setValue(new SpeedTestState(SpeedTestStage.IDLE, 0L, 0L, FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE, FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE, FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE, 0, null, null, TypedValues.PositionType.TYPE_POSITION_TYPE, null));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:43:0x0222  */
    /* JADX WARN: Code duplicated, block: B:45:0x0235  */
    /* JADX WARN: Code duplicated, block: B:47:0x023d  */
    /* JADX WARN: Code duplicated, block: B:49:0x024e  */
    /* JADX WARN: Code duplicated, block: B:52:0x0259  */
    /* JADX WARN: Code duplicated, block: B:55:0x026e  */
    /* JADX WARN: Code duplicated, block: B:56:0x0271  */
    /* JADX WARN: Code duplicated, block: B:59:0x02ba  */
    /* JADX WARN: Code duplicated, block: B:63:0x0304  */
    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:63:0x0304 -> B:64:0x0315). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object runSpeedTest(kotlin.coroutines.Continuation<? super kotlin.Unit> r64) {
        /*
            Method dump skipped, instruction units count: 927
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.SpeedTestManager.runSpeedTest(kotlin.coroutines.Continuation):java.lang.Object");
    }

    private final long measureSinglePing(String url) {
        try {
            long jCurrentTimeMillis = System.currentTimeMillis();
            Response responseExecute = getHttpClient().newCall(new Request.Builder().url(url).header("User-Agent", "GunesTV-SpeedTest/1.0").header("Cache-Control", "no-cache").build()).execute();
            try {
                long jCurrentTimeMillis2 = responseExecute.getIsSuccessful() ? System.currentTimeMillis() - jCurrentTimeMillis : -1L;
                CloseableKt.closeFinally(responseExecute, null);
                return jCurrentTimeMillis2;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(responseExecute, th);
                    throw th2;
                }
            }
        } catch (IOException unused) {
            return -1L;
        }
    }

    private final long calculateJitter(List<Long> samples) {
        long jAbs = 0;
        if (samples.size() < 2) {
            return 0L;
        }
        int size = samples.size() - 1;
        int i = 0;
        while (i < size) {
            int i2 = i + 1;
            jAbs += Math.abs(samples.get(i2).longValue() - samples.get(i).longValue());
            i = i2;
        }
        return jAbs / ((long) (samples.size() - 1));
    }

    private final StreamQualityVerdict calculateVerdict(double speedMbps, long pingMs, long jitterMs) {
        if (speedMbps >= 30.0d && pingMs < 120) {
            return StreamQualityVerdict.EXCELLENT;
        }
        if (speedMbps >= 12.0d && pingMs < 200) {
            return StreamQualityVerdict.GOOD;
        }
        return StreamQualityVerdict.POOR;
    }
}
