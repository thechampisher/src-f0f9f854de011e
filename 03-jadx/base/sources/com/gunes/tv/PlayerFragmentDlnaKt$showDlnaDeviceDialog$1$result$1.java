package com.gunes.tv;

import java.util.List;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: PlayerFragmentDlna.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00030\u00020\u0001*\u00020\u0004H\n"}, d2 = {"<anonymous>", "Lkotlin/Result;", "", "Lcom/gunes/tv/DlnaDevice;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$result$1", f = "PlayerFragmentDlna.kt", i = {0, 0, 0}, l = {33}, m = "invokeSuspend", n = {"$this$withContext", "$this$invokeSuspend_u24lambda_u240", "$i$a$-runCatching-PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$result$1$1"}, s = {"L$0", "L$1", "I$0"}, v = 1)
final class PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$result$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Result<? extends List<? extends DlnaDevice>>>, Object> {
    final /* synthetic */ DlnaController $controller;
    int I$0;
    private /* synthetic */ Object L$0;
    Object L$1;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$result$1(DlnaController dlnaController, Continuation<? super PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$result$1> continuation) {
        super(2, continuation);
        this.$controller = dlnaController;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$result$1 playerFragmentDlnaKt$showDlnaDeviceDialog$1$result$1 = new PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$result$1(this.$controller, continuation);
        playerFragmentDlnaKt$showDlnaDeviceDialog$1$result$1.L$0 = obj;
        return playerFragmentDlnaKt$showDlnaDeviceDialog$1$result$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super Result<? extends List<? extends DlnaDevice>>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super Result<? extends List<DlnaDevice>>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super Result<? extends List<DlnaDevice>>> continuation) {
        return ((PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$result$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objM11376constructorimpl;
        CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        try {
            if (i == 0) {
                ResultKt.throwOnFailure(obj);
                DlnaController dlnaController = this.$controller;
                Result.Companion companion = Result.INSTANCE;
                this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.L$1 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.I$0 = 0;
                this.label = 1;
                obj = DlnaController.discoverDevices$default(dlnaController, 0, this, 1, null);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            objM11376constructorimpl = Result.m11376constructorimpl((List) obj);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        return Result.m11375boximpl(objM11376constructorimpl);
    }
}
