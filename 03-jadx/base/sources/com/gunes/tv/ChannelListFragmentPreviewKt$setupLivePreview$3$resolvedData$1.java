package com.gunes.tv;

import java.util.Map;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: ChannelListFragmentPreview.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0010$\n\u0002\u0018\u0002\u0010\u0000\u001a\u001a\u0012\u0004\u0012\u00020\u0002\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00020\u00030\u0001*\u00020\u0004H\n"}, d2 = {"<anonymous>", "Lkotlin/Pair;", "", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1", f = "ChannelListFragmentPreview.kt", i = {}, l = {114}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Pair<? extends String, ? extends Map<String, ? extends String>>>, Object> {
    final /* synthetic */ Channel $channel;
    final /* synthetic */ ChannelListFragment $this_setupLivePreview;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1(ChannelListFragment channelListFragment, Channel channel, Continuation<? super ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1> continuation) {
        super(2, continuation);
        this.$this_setupLivePreview = channelListFragment;
        this.$channel = channel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1(this.$this_setupLivePreview, this.$channel, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super Pair<? extends String, ? extends Map<String, ? extends String>>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super Pair<String, ? extends Map<String, String>>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super Pair<String, ? extends Map<String, String>>> continuation) {
        return ((ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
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
        Object objResolvePreviewStream = ChannelListFragmentPreviewKt.resolvePreviewStream(this.$this_setupLivePreview, this.$channel, this);
        return objResolvePreviewStream == coroutine_suspended ? coroutine_suspended : objResolvePreviewStream;
    }
}
