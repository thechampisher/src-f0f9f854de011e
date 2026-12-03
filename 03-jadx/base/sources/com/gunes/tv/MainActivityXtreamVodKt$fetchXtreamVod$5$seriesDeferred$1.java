package com.gunes.tv;

import java.util.Map;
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
import org.mozilla.geckoview.WebRequestError;

/* JADX INFO: compiled from: MainActivityXtreamVod.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.MainActivityXtreamVodKt$fetchXtreamVod$5$seriesDeferred$1", f = "MainActivityXtreamVod.kt", i = {0, 0, 0}, l = {WebRequestError.ERROR_FILE_NOT_FOUND}, m = "invokeSuspend", n = {"$this$async", "$this$invokeSuspend_u24lambda_u240", "$i$a$-runCatching-MainActivityXtreamVodKt$fetchXtreamVod$5$seriesDeferred$1$1"}, s = {"L$0", "L$1", "I$0"}, v = 1)
final class MainActivityXtreamVodKt$fetchXtreamVod$5$seriesDeferred$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super String>, Object> {
    final /* synthetic */ Map<String, String> $headersMap;
    final /* synthetic */ String $seriesCatUrl;
    final /* synthetic */ MainActivity $this_fetchXtreamVod;
    int I$0;
    private /* synthetic */ Object L$0;
    Object L$1;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MainActivityXtreamVodKt$fetchXtreamVod$5$seriesDeferred$1(MainActivity mainActivity, String str, Map<String, String> map, Continuation<? super MainActivityXtreamVodKt$fetchXtreamVod$5$seriesDeferred$1> continuation) {
        super(2, continuation);
        this.$this_fetchXtreamVod = mainActivity;
        this.$seriesCatUrl = str;
        this.$headersMap = map;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        MainActivityXtreamVodKt$fetchXtreamVod$5$seriesDeferred$1 mainActivityXtreamVodKt$fetchXtreamVod$5$seriesDeferred$1 = new MainActivityXtreamVodKt$fetchXtreamVod$5$seriesDeferred$1(this.$this_fetchXtreamVod, this.$seriesCatUrl, this.$headersMap, continuation);
        mainActivityXtreamVodKt$fetchXtreamVod$5$seriesDeferred$1.L$0 = obj;
        return mainActivityXtreamVodKt$fetchXtreamVod$5$seriesDeferred$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super String> continuation) {
        return ((MainActivityXtreamVodKt$fetchXtreamVod$5$seriesDeferred$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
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
                MainActivity mainActivity = this.$this_fetchXtreamVod;
                String str = this.$seriesCatUrl;
                Map<String, String> map = this.$headersMap;
                Result.Companion companion = Result.INSTANCE;
                this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.L$1 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.I$0 = 0;
                this.label = 1;
                obj = MainActivityChannelFetchKt.executeCronetRequest(mainActivity, str, map, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            objM11376constructorimpl = Result.m11376constructorimpl((String) obj);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        return Result.m11382isFailureimpl(objM11376constructorimpl) ? "" : objM11376constructorimpl;
    }
}
