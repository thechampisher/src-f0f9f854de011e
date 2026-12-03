package com.gunes.tv;

import android.util.Log;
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

/* JADX INFO: compiled from: DlnaController.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "Lkotlin/Result;", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.DlnaController$setMediaAndPlay$2", f = "DlnaController.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class DlnaController$setMediaAndPlay$2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Result<? extends Unit>>, Object> {
    final /* synthetic */ DlnaDevice $device;
    final /* synthetic */ String $mediaUrl;
    final /* synthetic */ String $title;
    private /* synthetic */ Object L$0;
    int label;
    final /* synthetic */ DlnaController this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    DlnaController$setMediaAndPlay$2(DlnaController dlnaController, DlnaDevice dlnaDevice, String str, String str2, Continuation<? super DlnaController$setMediaAndPlay$2> continuation) {
        super(2, continuation);
        this.this$0 = dlnaController;
        this.$device = dlnaDevice;
        this.$mediaUrl = str;
        this.$title = str2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        DlnaController$setMediaAndPlay$2 dlnaController$setMediaAndPlay$2 = new DlnaController$setMediaAndPlay$2(this.this$0, this.$device, this.$mediaUrl, this.$title, continuation);
        dlnaController$setMediaAndPlay$2.L$0 = obj;
        return dlnaController$setMediaAndPlay$2;
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super Result<? extends Unit>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super Result<Unit>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super Result<Unit>> continuation) {
        return ((DlnaController$setMediaAndPlay$2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objM11376constructorimpl;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        DlnaController dlnaController = this.this$0;
        DlnaDevice dlnaDevice = this.$device;
        String str = this.$mediaUrl;
        String str2 = this.$title;
        try {
            Result.Companion companion = Result.INSTANCE;
            try {
                dlnaController.setAvTransportUri(dlnaDevice, str, "");
            } catch (Exception e) {
                Log.w("DlnaController", "SetAVTransportURI (empty metadata) failed, retrying with DIDL metadata: " + e.getMessage());
                dlnaController.setAvTransportUri(dlnaDevice, str, dlnaController.xmlEscape(dlnaController.buildDidlMetadata(str, str2)));
            }
            dlnaController.play(dlnaDevice);
            objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        return Result.m11375boximpl(objM11376constructorimpl);
    }
}
