package com.gunes.tv;

import androidx.appcompat.app.AppCompatDelegate;
import androidx.tvprovider.media.tv.TvContractCompat;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* JADX INFO: compiled from: DlnaController.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.DlnaController", f = "DlnaController.kt", i = {0, 0, 0}, l = {AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR}, m = "setMediaAndPlay-BWLJW6A", n = {"device", "mediaUrl", TvContractCompat.ProgramColumns.COLUMN_TITLE}, s = {"L$0", "L$1", "L$2"}, v = 1)
final class DlnaController$setMediaAndPlay$1 extends ContinuationImpl {
    Object L$0;
    Object L$1;
    Object L$2;
    int label;
    /* synthetic */ Object result;
    final /* synthetic */ DlnaController this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    DlnaController$setMediaAndPlay$1(DlnaController dlnaController, Continuation<? super DlnaController$setMediaAndPlay$1> continuation) {
        super(continuation);
        this.this$0 = dlnaController;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        Object objM10803setMediaAndPlayBWLJW6A = this.this$0.m10803setMediaAndPlayBWLJW6A(null, null, null, this);
        return objM10803setMediaAndPlayBWLJW6A == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objM10803setMediaAndPlayBWLJW6A : Result.m11375boximpl(objM10803setMediaAndPlayBWLJW6A);
    }
}
