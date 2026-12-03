package com.gunes.tv;

import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: ChannelListFragmentEpg.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/EpgUpdateResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.ChannelListFragmentEpgKt$startEpgFlow$1$epgUpdates$1", f = "ChannelListFragmentEpg.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class ChannelListFragmentEpgKt$startEpgFlow$1$epgUpdates$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super EpgUpdateResult>, Object> {
    final /* synthetic */ EpgParser.EpgResult $result;
    final /* synthetic */ ChannelListFragment $this_startEpgFlow;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ChannelListFragmentEpgKt$startEpgFlow$1$epgUpdates$1(ChannelListFragment channelListFragment, EpgParser.EpgResult epgResult, Continuation<? super ChannelListFragmentEpgKt$startEpgFlow$1$epgUpdates$1> continuation) {
        super(2, continuation);
        this.$this_startEpgFlow = channelListFragment;
        this.$result = epgResult;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new ChannelListFragmentEpgKt$startEpgFlow$1$epgUpdates$1(this.$this_startEpgFlow, this.$result, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super EpgUpdateResult> continuation) {
        return ((ChannelListFragmentEpgKt$startEpgFlow$1$epgUpdates$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        return ChannelListFragmentEpgKt.calculateEpgUpdates(this.$this_startEpgFlow, this.$result);
    }
}
