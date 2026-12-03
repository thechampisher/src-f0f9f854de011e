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
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: WebBrowserFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.WebBrowserFragment$launchResolvedPlayer$2$result$1", f = "WebBrowserFragment.kt", i = {}, l = {5292}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class WebBrowserFragment$launchResolvedPlayer$2$result$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super QualityAndMasterStreamResolver.ResolutionResult>, Object> {
    final /* synthetic */ Map<String, String> $headers;
    final /* synthetic */ Map<String, String> $knownQualities;
    final /* synthetic */ String $rawUrl;
    int label;
    final /* synthetic */ WebBrowserFragment this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    WebBrowserFragment$launchResolvedPlayer$2$result$1(String str, Map<String, String> map, WebBrowserFragment webBrowserFragment, Map<String, String> map2, Continuation<? super WebBrowserFragment$launchResolvedPlayer$2$result$1> continuation) {
        super(2, continuation);
        this.$rawUrl = str;
        this.$headers = map;
        this.this$0 = webBrowserFragment;
        this.$knownQualities = map2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new WebBrowserFragment$launchResolvedPlayer$2$result$1(this.$rawUrl, this.$headers, this.this$0, this.$knownQualities, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super QualityAndMasterStreamResolver.ResolutionResult> continuation) {
        return ((WebBrowserFragment$launchResolvedPlayer$2$result$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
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
        QualityAndMasterStreamResolver qualityAndMasterStreamResolver = QualityAndMasterStreamResolver.INSTANCE;
        String str = this.$rawUrl;
        Map<String, String> map = this.$headers;
        Context contextRequireContext = this.this$0.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        this.label = 1;
        Object objResolveBestMasterOrQualities = qualityAndMasterStreamResolver.resolveBestMasterOrQualities(str, map, contextRequireContext, this.$knownQualities, this);
        return objResolveBestMasterOrQualities == coroutine_suspended ? coroutine_suspended : objResolveBestMasterOrQualities;
    }
}
