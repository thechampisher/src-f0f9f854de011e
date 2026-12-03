package com.gunes.tv;

import android.util.Log;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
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
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: MainActivityXtreamVod.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1", f = "MainActivityXtreamVod.kt", i = {0, 0, 0}, l = {129}, m = "invokeSuspend", n = {"$this$async", "$this$invokeSuspend_u24lambda_u240", "$i$a$-runCatching-MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1$1"}, s = {"L$0", "L$1", "I$0"}, v = 1)
final class MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
    final /* synthetic */ Map<String, String> $categoryNameMap;
    final /* synthetic */ VodDao $dao;
    final /* synthetic */ ConcurrentHashMap.KeySetView<String, Boolean> $seenStreamIds;
    final /* synthetic */ String $seriesUrl;
    final /* synthetic */ VodSource $source;
    int I$0;
    private /* synthetic */ Object L$0;
    Object L$1;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1(String str, VodSource vodSource, Map<String, String> map, VodDao vodDao, ConcurrentHashMap.KeySetView<String, Boolean> keySetView, Continuation<? super MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1> continuation) {
        super(2, continuation);
        this.$seriesUrl = str;
        this.$source = vodSource;
        this.$categoryNameMap = map;
        this.$dao = vodDao;
        this.$seenStreamIds = keySetView;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1 mainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1 = new MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1(this.$seriesUrl, this.$source, this.$categoryNameMap, this.$dao, this.$seenStreamIds, continuation);
        mainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1.L$0 = obj;
        return mainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
        return ((MainActivityXtreamVodKt$fetchXtreamVod$anySuccess$1$seriesDeferred$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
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
                String str = this.$seriesUrl;
                VodSource vodSource = this.$source;
                Map<String, String> map = this.$categoryNameMap;
                VodDao vodDao = this.$dao;
                ConcurrentHashMap.KeySetView<String, Boolean> keySetView = this.$seenStreamIds;
                Result.Companion companion = Result.INSTANCE;
                int id = vodSource.getId();
                Intrinsics.checkNotNull(keySetView);
                this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.L$1 = SpillingKt.nullOutSpilledVariable(coroutineScope);
                this.I$0 = 0;
                this.label = 1;
                obj = MainActivityXtreamVodKt.parseAndInsertStream(str, id, "series", map, vodDao, keySetView, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
            }
            objM11376constructorimpl = Result.m11376constructorimpl(Boxing.boxBoolean(((Boolean) obj).booleanValue()));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.e("VOD_STREAM", "Dizi streaming hatasi", thM11379exceptionOrNullimpl);
        }
        return Result.m11382isFailureimpl(objM11376constructorimpl) ? Boxing.boxBoolean(false) : objM11376constructorimpl;
    }
}
