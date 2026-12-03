package com.gunes.tv;

import android.content.Context;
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

/* JADX INFO: compiled from: WebBrowserFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$triggerResolvedDownload$2$result$1", f = "WebBrowserFragment.kt", i = {}, l = {4898}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class WebBrowserFragment$triggerResolvedDownload$2$result$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super QualityAndMasterStreamResolver.ResolutionResult>, Object> {
    final /* synthetic */ Context $ctx;
    final /* synthetic */ Map<String, String> $headers;
    final /* synthetic */ Map<String, String> $knownQualities;
    final /* synthetic */ String $rawUrl;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    WebBrowserFragment$triggerResolvedDownload$2$result$1(String str, Map<String, String> map, Context context, Map<String, String> map2, Continuation<? super WebBrowserFragment$triggerResolvedDownload$2$result$1> continuation) {
        super(2, continuation);
        this.$rawUrl = str;
        this.$headers = map;
        this.$ctx = context;
        this.$knownQualities = map2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new WebBrowserFragment$triggerResolvedDownload$2$result$1(this.$rawUrl, this.$headers, this.$ctx, this.$knownQualities, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super QualityAndMasterStreamResolver.ResolutionResult> continuation) {
        return ((WebBrowserFragment$triggerResolvedDownload$2$result$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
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
        Object objResolveBestMasterOrQualities = QualityAndMasterStreamResolver.INSTANCE.resolveBestMasterOrQualities(this.$rawUrl, this.$headers, this.$ctx, this.$knownQualities, this);
        return objResolveBestMasterOrQualities == coroutine_suspended ? coroutine_suspended : objResolveBestMasterOrQualities;
    }
}
