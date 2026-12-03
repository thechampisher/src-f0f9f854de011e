package com.gunes.tv;

import java.util.List;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: LiveTvFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1", f = "LiveTvFragment.kt", i = {0, 0, 0}, l = {194}, m = "invokeSuspend", n = {"$this$withContext", "$this$invokeSuspend_u24lambda_u240", "$i$a$-runCatching-LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1$1"}, s = {"L$0", "L$1", "I$0"}, v = 1)
final class LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Integer>, Object> {
    final /* synthetic */ MainActivity $mainActivity;
    final /* synthetic */ String $serviceId;
    int I$0;
    private /* synthetic */ Object L$0;
    Object L$1;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1(MainActivity mainActivity, String str, Continuation<? super LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1> continuation) {
        super(2, continuation);
        this.$mainActivity = mainActivity;
        this.$serviceId = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1 liveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1 = new LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1(this.$mainActivity, this.$serviceId, continuation);
        liveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1.L$0 = obj;
        return liveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Integer> continuation) {
        return ((LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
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
                MainActivity mainActivity = this.$mainActivity;
                String str = this.$serviceId;
                Result.Companion companion = Result.INSTANCE;
                LiveChannelCacheDao liveChannelCacheDao = mainActivity.getLiveChannelCacheDatabase$app_release().liveChannelCacheDao();
                this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.L$1 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.I$0 = 0;
                this.label = 1;
                obj = liveChannelCacheDao.getItems(str, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            objM11376constructorimpl = Result.m11376constructorimpl(Boxing.boxInt(((List) obj).size()));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        return Result.m11382isFailureimpl(objM11376constructorimpl) ? Boxing.boxInt(0) : objM11376constructorimpl;
    }
}
