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

/* JADX INFO: compiled from: PlayerFragmentChannels.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/ChannelStreamSource;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.PlayerFragmentChannelsKt$updatePlayerUrl$9$fastestSource$1", f = "PlayerFragmentChannels.kt", i = {}, l = {395}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class PlayerFragmentChannelsKt$updatePlayerUrl$9$fastestSource$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super ChannelStreamSource>, Object> {
    final /* synthetic */ Channel $nextChannel;
    final /* synthetic */ String $providerId;
    final /* synthetic */ PlayerFragment $this_updatePlayerUrl;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PlayerFragmentChannelsKt$updatePlayerUrl$9$fastestSource$1(Channel channel, PlayerFragment playerFragment, String str, Continuation<? super PlayerFragmentChannelsKt$updatePlayerUrl$9$fastestSource$1> continuation) {
        super(2, continuation);
        this.$nextChannel = channel;
        this.$this_updatePlayerUrl = playerFragment;
        this.$providerId = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PlayerFragmentChannelsKt$updatePlayerUrl$9$fastestSource$1(this.$nextChannel, this.$this_updatePlayerUrl, this.$providerId, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super ChannelStreamSource> continuation) {
        return ((PlayerFragmentChannelsKt$updatePlayerUrl$9$fastestSource$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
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
        Object objResolveFastestSourcePreFlight = ChannelStreamHealthManager.INSTANCE.resolveFastestSourcePreFlight(this.$nextChannel, this.$this_updatePlayerUrl.getProviderLevelHeaders$app_release(), 450L, this.$providerId, this);
        return objResolveFastestSourcePreFlight == coroutine_suspended ? coroutine_suspended : objResolveFastestSourcePreFlight;
    }
}
