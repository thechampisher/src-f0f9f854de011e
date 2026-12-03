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

/* JADX INFO: compiled from: PlayerFragmentSetup.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/MediaSourceType;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$detectedFormat$1$1", f = "PlayerFragmentSetup.kt", i = {}, l = {1528}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$detectedFormat$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super MediaSourceType>, Object> {
    final /* synthetic */ Map<String, String> $headers;
    final /* synthetic */ String $sourceUrl;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$detectedFormat$1$1(String str, Map<String, String> map, Continuation<? super PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$detectedFormat$1$1> continuation) {
        super(2, continuation);
        this.$sourceUrl = str;
        this.$headers = map;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$detectedFormat$1$1(this.$sourceUrl, this.$headers, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super MediaSourceType> continuation) {
        return ((PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$detectedFormat$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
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
        Object objDetectFormat = FormatDetector.INSTANCE.detectFormat(this.$sourceUrl, this.$headers, this);
        return objDetectFormat == coroutine_suspended ? coroutine_suspended : objDetectFormat;
    }
}
