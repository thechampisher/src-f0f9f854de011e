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
import kotlin.jvm.internal.Ref;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: PlayerFragmentSetup.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/ResolvedStreamCandidate;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.PlayerFragmentSetupKt$setupPlayer$1$directCandidate$1", f = "PlayerFragmentSetup.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class PlayerFragmentSetupKt$setupPlayer$1$directCandidate$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super ResolvedStreamCandidate>, Object> {
    final /* synthetic */ Ref.ObjectRef<Map<String, String>> $headersMap;
    final /* synthetic */ Ref.ObjectRef<String> $preparedUrl;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PlayerFragmentSetupKt$setupPlayer$1$directCandidate$1(Ref.ObjectRef<String> objectRef, Ref.ObjectRef<Map<String, String>> objectRef2, Continuation<? super PlayerFragmentSetupKt$setupPlayer$1$directCandidate$1> continuation) {
        super(2, continuation);
        this.$preparedUrl = objectRef;
        this.$headersMap = objectRef2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PlayerFragmentSetupKt$setupPlayer$1$directCandidate$1(this.$preparedUrl, this.$headersMap, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super ResolvedStreamCandidate> continuation) {
        return ((PlayerFragmentSetupKt$setupPlayer$1$directCandidate$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        return IframeResolverPipeline.INSTANCE.tryResolveNativeSync(this.$preparedUrl.element, this.$headersMap.element);
    }
}
