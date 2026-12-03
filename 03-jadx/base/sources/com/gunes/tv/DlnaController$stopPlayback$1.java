package com.gunes.tv;

import kotlin.Metadata;
import kotlin.Result;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* JADX INFO: compiled from: DlnaController.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.DlnaController", f = "DlnaController.kt", i = {0}, l = {121}, m = "stopPlayback-gIAlu-s", n = {"device"}, s = {"L$0"}, v = 1)
final class DlnaController$stopPlayback$1 extends ContinuationImpl {
    Object L$0;
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ DlnaController this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    DlnaController$stopPlayback$1(DlnaController dlnaController, Continuation<? super DlnaController$stopPlayback$1> continuation) {
        super(continuation);
        this.this$0 = dlnaController;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        Object objM10804stopPlaybackgIAlus = this.this$0.m10804stopPlaybackgIAlus(null, this);
        return objM10804stopPlaybackgIAlus == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objM10804stopPlaybackgIAlus : Result.m11375boximpl(objM10804stopPlaybackgIAlus);
    }
}
