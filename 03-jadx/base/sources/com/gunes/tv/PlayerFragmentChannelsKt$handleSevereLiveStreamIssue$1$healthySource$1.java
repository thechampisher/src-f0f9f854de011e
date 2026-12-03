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
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/ChannelStreamSource;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$1$healthySource$1", f = "PlayerFragmentChannels.kt", i = {}, l = {717}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$1$healthySource$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super ChannelStreamSource>, Object> {
    final /* synthetic */ String $activeUrl;
    final /* synthetic */ Channel $channel;
    final /* synthetic */ String $providerId;
    final /* synthetic */ PlayerFragment $this_handleSevereLiveStreamIssue;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$1$healthySource$1(Channel channel, PlayerFragment playerFragment, String str, String str2, Continuation<? super PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$1$healthySource$1> continuation) {
        super(2, continuation);
        this.$channel = channel;
        this.$this_handleSevereLiveStreamIssue = playerFragment;
        this.$activeUrl = str;
        this.$providerId = str2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$1$healthySource$1(this.$channel, this.$this_handleSevereLiveStreamIssue, this.$activeUrl, this.$providerId, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super ChannelStreamSource> continuation) {
        return ((PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$1$healthySource$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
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
        Object objFindFirstHealthyBackupSource$default = ChannelStreamHealthManager.findFirstHealthyBackupSource$default(ChannelStreamHealthManager.INSTANCE, this.$channel, this.$this_handleSevereLiveStreamIssue.getTriedBackupUrlsInCycle$app_release(), this.$this_handleSevereLiveStreamIssue.getProviderLevelHeaders$app_release(), this.$activeUrl, true, 2800L, this.$providerId, false, this, 128, null);
        return objFindFirstHealthyBackupSource$default == coroutine_suspended ? coroutine_suspended : objFindFirstHealthyBackupSource$default;
    }
}
