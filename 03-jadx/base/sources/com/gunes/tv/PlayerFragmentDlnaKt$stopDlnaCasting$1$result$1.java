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
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\n\u0012\u0004\u0012\u00020\u0002\u0018\u00010\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "Lkotlin/Result;", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.PlayerFragmentDlnaKt$stopDlnaCasting$1$result$1", f = "PlayerFragmentDlna.kt", i = {}, l = {149}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class PlayerFragmentDlnaKt$stopDlnaCasting$1$result$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Result<? extends Unit>>, Object> {
    final /* synthetic */ DlnaDevice $activeDevice;
    final /* synthetic */ PlayerFragment $this_stopDlnaCasting;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PlayerFragmentDlnaKt$stopDlnaCasting$1$result$1(PlayerFragment playerFragment, DlnaDevice dlnaDevice, Continuation<? super PlayerFragmentDlnaKt$stopDlnaCasting$1$result$1> continuation) {
        super(2, continuation);
        this.$this_stopDlnaCasting = playerFragment;
        this.$activeDevice = dlnaDevice;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PlayerFragmentDlnaKt$stopDlnaCasting$1$result$1(this.$this_stopDlnaCasting, this.$activeDevice, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super Result<? extends Unit>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super Result<Unit>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super Result<Unit>> continuation) {
        return ((PlayerFragmentDlnaKt$stopDlnaCasting$1$result$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objM10804stopPlaybackgIAlus;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            DlnaController dlnaController = this.$this_stopDlnaCasting.getDlnaController();
            if (dlnaController == null) {
                return null;
            }
            this.label = 1;
            objM10804stopPlaybackgIAlus = dlnaController.m10804stopPlaybackgIAlus(this.$activeDevice, this);
            if (objM10804stopPlaybackgIAlus == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            objM10804stopPlaybackgIAlus = ((Result) obj).getValue();
        }
        return Result.m11375boximpl(objM10804stopPlaybackgIAlus);
    }
}
