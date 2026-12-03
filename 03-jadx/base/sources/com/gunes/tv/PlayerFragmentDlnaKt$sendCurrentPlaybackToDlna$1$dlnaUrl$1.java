package com.gunes.tv;

import java.util.Map;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: PlayerFragmentDlna.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1$dlnaUrl$1", f = "PlayerFragmentDlna.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1$dlnaUrl$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super String>, Object> {
    final /* synthetic */ Map<String, String> $effectiveHeaders;
    final /* synthetic */ String $rawUrl;
    final /* synthetic */ PlayerFragment $this_sendCurrentPlaybackToDlna;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1$dlnaUrl$1(PlayerFragment playerFragment, String str, Map<String, String> map, Continuation<? super PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1$dlnaUrl$1> continuation) {
        super(2, continuation);
        this.$this_sendCurrentPlaybackToDlna = playerFragment;
        this.$rawUrl = str;
        this.$effectiveHeaders = map;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1$dlnaUrl$1(this.$this_sendCurrentPlaybackToDlna, this.$rawUrl, this.$effectiveHeaders, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super String> continuation) {
        return ((PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1$dlnaUrl$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label == 0) {
            ResultKt.throwOnFailure(obj);
            return PlayerFragmentDlnaKt.buildDlnaPlaybackUrl(this.$this_sendCurrentPlaybackToDlna, this.$rawUrl, this.$effectiveHeaders);
        }
        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
    }
}
