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

/* JADX INFO: compiled from: IframeVideoExtractorResult.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.IframeVideoExtractorResultKt$deliverBestResult$1$2$resolutionResult$1", f = "IframeVideoExtractorResult.kt", i = {}, l = {104}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class IframeVideoExtractorResultKt$deliverBestResult$1$2$resolutionResult$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super QualityAndMasterStreamResolver.ResolutionResult>, Object> {
    final /* synthetic */ Map<String, String> $navigationHeaders;
    final /* synthetic */ IframeVideoExtractor $this_deliverBestResult;
    final /* synthetic */ IframeVideoExtractor.ValidatedVideoCandidate $validatedCandidate;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    IframeVideoExtractorResultKt$deliverBestResult$1$2$resolutionResult$1(IframeVideoExtractor.ValidatedVideoCandidate validatedVideoCandidate, Map<String, String> map, IframeVideoExtractor iframeVideoExtractor, Continuation<? super IframeVideoExtractorResultKt$deliverBestResult$1$2$resolutionResult$1> continuation) {
        super(2, continuation);
        this.$validatedCandidate = validatedVideoCandidate;
        this.$navigationHeaders = map;
        this.$this_deliverBestResult = iframeVideoExtractor;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new IframeVideoExtractorResultKt$deliverBestResult$1$2$resolutionResult$1(this.$validatedCandidate, this.$navigationHeaders, this.$this_deliverBestResult, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super QualityAndMasterStreamResolver.ResolutionResult> continuation) {
        return ((IframeVideoExtractorResultKt$deliverBestResult$1$2$resolutionResult$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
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
        Object objResolveBestMasterOrQualities$default = QualityAndMasterStreamResolver.resolveBestMasterOrQualities$default(QualityAndMasterStreamResolver.INSTANCE, this.$validatedCandidate.getUrl(), this.$navigationHeaders, this.$this_deliverBestResult.getContext(), null, this, 8, null);
        return objResolveBestMasterOrQualities$default == coroutine_suspended ? coroutine_suspended : objResolveBestMasterOrQualities$default;
    }
}
