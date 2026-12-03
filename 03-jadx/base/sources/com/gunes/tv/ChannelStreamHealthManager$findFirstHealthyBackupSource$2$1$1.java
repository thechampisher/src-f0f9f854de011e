package com.gunes.tv;

import android.util.Log;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import java.util.Map;
import java.util.concurrent.CancellationException;
import java.util.concurrent.atomic.AtomicInteger;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.text.StringsKt;
import kotlinx.coroutines.CompletableDeferred;
import kotlinx.coroutines.CompletableJob;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;

/* JADX INFO: compiled from: ChannelStreamHealthManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1", f = "ChannelStreamHealthManager.kt", i = {}, l = {TypedValues.TransitionType.TYPE_FROM}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ boolean $allowDeepResolve;
    final /* synthetic */ ChannelStreamSource $candidate;
    final /* synthetic */ Channel $channel;
    final /* synthetic */ boolean $measureSegmentSpeed;
    final /* synthetic */ Map<String, String> $providerHeaders;
    final /* synthetic */ String $providerId;
    final /* synthetic */ CompletableJob $raceParentJob;
    final /* synthetic */ AtomicInteger $remainingProbes;
    final /* synthetic */ CompletableDeferred<ChannelStreamSource> $winnerDeferred;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1(ChannelStreamSource channelStreamSource, Channel channel, Map<String, String> map, boolean z, String str, boolean z2, CompletableDeferred<ChannelStreamSource> completableDeferred, CompletableJob completableJob, AtomicInteger atomicInteger, Continuation<? super ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1> continuation) {
        super(2, continuation);
        this.$candidate = channelStreamSource;
        this.$channel = channel;
        this.$providerHeaders = map;
        this.$measureSegmentSpeed = z;
        this.$providerId = str;
        this.$allowDeepResolve = z2;
        this.$winnerDeferred = completableDeferred;
        this.$raceParentJob = completableJob;
        this.$remainingProbes = atomicInteger;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1(this.$candidate, this.$channel, this.$providerHeaders, this.$measureSegmentSpeed, this.$providerId, this.$allowDeepResolve, this.$winnerDeferred, this.$raceParentJob, this.$remainingProbes, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((ChannelStreamHealthManager$findFirstHealthyBackupSource$2$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                this.label = 1;
                obj = ChannelStreamHealthManager.INSTANCE.performHttpProbe$app_release(this.$candidate, this.$channel, this.$providerHeaders, this.$measureSegmentSpeed, this.$providerId, this.$allowDeepResolve, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            StreamHealthRecord streamHealthRecord = (StreamHealthRecord) obj;
            ChannelStreamHealthManager.storeProbeResult$app_release$default(ChannelStreamHealthManager.INSTANCE, StringsKt.trim((CharSequence) this.$candidate.getUrl()).toString(), streamHealthRecord, false, 4, null);
            if (streamHealthRecord.getStatus() == StreamHealthStatus.HEALTHY && this.$winnerDeferred.complete(this.$candidate)) {
                Log.i("StreamHealthMgr", "✅ [" + this.$channel.getName() + "] Arka planda test edilip OK alınan çalışan yedek bulundu (" + streamHealthRecord.getLatencyMs() + "ms, " + streamHealthRecord.getEstimatedKbps() + " kbps): " + this.$candidate.getUrl());
                Job.DefaultImpls.cancel$default((Job) this.$raceParentJob, (CancellationException) null, 1, (Object) null);
            }
            if (this.$remainingProbes.decrementAndGet() == 0) {
            }
        } catch (Exception unused) {
        } finally {
            if (this.$remainingProbes.decrementAndGet() == 0) {
                this.$winnerDeferred.complete(null);
            }
        }
        return Unit.INSTANCE;
    }
}
