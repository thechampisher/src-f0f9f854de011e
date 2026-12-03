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
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.ChannelListFragmentEpgKt$startEpgFlow$1$xmlText$fetched$1", f = "ChannelListFragmentEpg.kt", i = {}, l = {53}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class ChannelListFragmentEpgKt$startEpgFlow$1$xmlText$fetched$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super String>, Object> {
    final /* synthetic */ String $resolvedUrl;
    final /* synthetic */ ChannelListFragment $this_startEpgFlow;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ChannelListFragmentEpgKt$startEpgFlow$1$xmlText$fetched$1(String str, ChannelListFragment channelListFragment, Continuation<? super ChannelListFragmentEpgKt$startEpgFlow$1$xmlText$fetched$1> continuation) {
        super(2, continuation);
        this.$resolvedUrl = str;
        this.$this_startEpgFlow = channelListFragment;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new ChannelListFragmentEpgKt$startEpgFlow$1$xmlText$fetched$1(this.$resolvedUrl, this.$this_startEpgFlow, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super String> continuation) {
        return ((ChannelListFragmentEpgKt$startEpgFlow$1$xmlText$fetched$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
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
        this.label = 1;
        Object objFetchXmlText = new EpgParser().fetchXmlText(this.$resolvedUrl, this.$this_startEpgFlow.getCustomHeaders$app_release(), this.$this_startEpgFlow.getContext(), this);
        return objFetchXmlText == coroutine_suspended ? coroutine_suspended : objFetchXmlText;
    }
}
