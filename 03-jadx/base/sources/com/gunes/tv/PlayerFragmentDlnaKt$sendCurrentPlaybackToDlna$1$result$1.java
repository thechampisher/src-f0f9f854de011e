package com.gunes.tv;

import kotlin.Metadata;
import kotlin.Result;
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
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "Lkotlin/Result;", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1$result$1", f = "PlayerFragmentDlna.kt", i = {}, l = {106}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1$result$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Result<? extends Unit>>, Object> {
    final /* synthetic */ DlnaDevice $device;
    final /* synthetic */ String $dlnaUrl;
    final /* synthetic */ PlayerFragment $this_sendCurrentPlaybackToDlna;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1$result$1(PlayerFragment playerFragment, DlnaDevice dlnaDevice, String str, Continuation<? super PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1$result$1> continuation) {
        super(2, continuation);
        this.$this_sendCurrentPlaybackToDlna = playerFragment;
        this.$device = dlnaDevice;
        this.$dlnaUrl = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1$result$1(this.$this_sendCurrentPlaybackToDlna, this.$device, this.$dlnaUrl, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super Result<? extends Unit>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super Result<Unit>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super Result<Unit>> continuation) {
        return ((PlayerFragmentDlnaKt$sendCurrentPlaybackToDlna$1$result$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objM11376constructorimpl;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            DlnaController dlnaController = this.$this_sendCurrentPlaybackToDlna.getDlnaController();
            if (dlnaController != null) {
                this.label = 1;
                objM11376constructorimpl = dlnaController.m10803setMediaAndPlayBWLJW6A(this.$device, this.$dlnaUrl, this.$this_sendCurrentPlaybackToDlna.getCurrentChannelName(), this);
                if (objM11376constructorimpl == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                Result.Companion companion = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(new IllegalStateException("DLNA controller hazir degil")));
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            objM11376constructorimpl = ((Result) obj).getValue();
        }
        return Result.m11375boximpl(objM11376constructorimpl);
    }
}
