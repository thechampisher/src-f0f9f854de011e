package com.gunes.tv;

import java.io.InputStream;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicLong;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.ResponseBody;

/* JADX INFO: compiled from: SpeedTestManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.SpeedTestManager$runSpeedTest$downloadJobs$1$1", f = "SpeedTestManager.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class SpeedTestManager$runSpeedTest$downloadJobs$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ AtomicBoolean $downloadActive;
    final /* synthetic */ int $streamIndex;
    final /* synthetic */ AtomicLong $totalBytesReceived;
    private /* synthetic */ Object L$0;
    int label;
    final /* synthetic */ SpeedTestManager this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    SpeedTestManager$runSpeedTest$downloadJobs$1$1(int i, AtomicBoolean atomicBoolean, SpeedTestManager speedTestManager, AtomicLong atomicLong, Continuation<? super SpeedTestManager$runSpeedTest$downloadJobs$1$1> continuation) {
        super(2, continuation);
        this.$streamIndex = i;
        this.$downloadActive = atomicBoolean;
        this.this$0 = speedTestManager;
        this.$totalBytesReceived = atomicLong;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        SpeedTestManager$runSpeedTest$downloadJobs$1$1 speedTestManager$runSpeedTest$downloadJobs$1$1 = new SpeedTestManager$runSpeedTest$downloadJobs$1$1(this.$streamIndex, this.$downloadActive, this.this$0, this.$totalBytesReceived, continuation);
        speedTestManager$runSpeedTest$downloadJobs$1$1.L$0 = obj;
        return speedTestManager$runSpeedTest$downloadJobs$1$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((SpeedTestManager$runSpeedTest$downloadJobs$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ResponseBody responseBodyBody;
        InputStream inputStreamByteStream;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label == 0) {
            ResultKt.throwOnFailure(obj);
            String str = (String) SpeedTestManager.DOWNLOAD_ENDPOINTS.get(this.$streamIndex % SpeedTestManager.DOWNLOAD_ENDPOINTS.size());
            while (this.$downloadActive.get() && this.this$0.isRunning.get()) {
                SpeedTestManager speedTestManager = this.this$0;
                AtomicBoolean atomicBoolean = this.$downloadActive;
                AtomicLong atomicLong = this.$totalBytesReceived;
                try {
                    Result.Companion companion = Result.INSTANCE;
                    Response responseExecute = speedTestManager.getHttpClient().newCall(new Request.Builder().url(str).header("User-Agent", "GunesTV-SpeedTest/1.0").header("Cache-Control", "no-cache").build()).execute();
                    try {
                        Response response = responseExecute;
                        if (response.getIsSuccessful() && (responseBodyBody = response.body()) != null && (inputStreamByteStream = responseBodyBody.byteStream()) != null) {
                            byte[] bArr = new byte[32768];
                            for (int i = inputStreamByteStream.read(bArr); atomicBoolean.get() && speedTestManager.isRunning.get() && i != -1; i = inputStreamByteStream.read(bArr)) {
                                atomicLong.addAndGet(i);
                            }
                        }
                        Unit unit = Unit.INSTANCE;
                        CloseableKt.closeFinally(responseExecute, null);
                        Result.m11376constructorimpl(Unit.INSTANCE);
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
                    Result.m11376constructorimpl(ResultKt.createFailure(th3));
                }
            }
            return Unit.INSTANCE;
        }
        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
    }
}
