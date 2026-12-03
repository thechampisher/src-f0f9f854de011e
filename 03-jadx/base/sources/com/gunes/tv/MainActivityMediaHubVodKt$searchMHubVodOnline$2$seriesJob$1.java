package com.gunes.tv;

import androidx.constraintlayout.core.motion.utils.TypedValues;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: MainActivityMediaHubVod.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/VodItem;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.MainActivityMediaHubVodKt$searchMHubVodOnline$2$seriesJob$1", f = "MainActivityMediaHubVod.kt", i = {}, l = {TypedValues.CycleType.TYPE_VISIBILITY}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class MainActivityMediaHubVodKt$searchMHubVodOnline$2$seriesJob$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends VodItem>>, Object> {
    final /* synthetic */ long $baseTimestamp;
    final /* synthetic */ String $catalogBaseUrl;
    final /* synthetic */ VodSource $source;
    final /* synthetic */ String $trimmed;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MainActivityMediaHubVodKt$searchMHubVodOnline$2$seriesJob$1(String str, VodSource vodSource, long j, String str2, Continuation<? super MainActivityMediaHubVodKt$searchMHubVodOnline$2$seriesJob$1> continuation) {
        super(2, continuation);
        this.$catalogBaseUrl = str;
        this.$source = vodSource;
        this.$baseTimestamp = j;
        this.$trimmed = str2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new MainActivityMediaHubVodKt$searchMHubVodOnline$2$seriesJob$1(this.$catalogBaseUrl, this.$source, this.$baseTimestamp, this.$trimmed, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends VodItem>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super List<VodItem>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<VodItem>> continuation) {
        return ((MainActivityMediaHubVodKt$searchMHubVodOnline$2$seriesJob$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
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
        Object objFetchMHubV2CatalogForType = MainActivityMediaHubVodKt.fetchMHubV2CatalogForType(this.$catalogBaseUrl, "series", "series", "series", this.$source, this.$baseTimestamp, 1000, 2, this.$trimmed, this);
        return objFetchMHubV2CatalogForType == coroutine_suspended ? coroutine_suspended : objFetchMHubV2CatalogForType;
    }
}
