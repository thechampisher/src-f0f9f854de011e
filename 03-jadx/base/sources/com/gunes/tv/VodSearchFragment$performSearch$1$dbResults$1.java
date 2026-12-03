package com.gunes.tv;

import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: VodSearchFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/VodListSummary;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.VodSearchFragment$performSearch$1$dbResults$1", f = "VodSearchFragment.kt", i = {}, l = {952}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class VodSearchFragment$performSearch$1$dbResults$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends VodListSummary>>, Object> {
    final /* synthetic */ SearchMatcher.SearchVariants $v1;
    final /* synthetic */ SearchMatcher.SearchVariants $v2;
    final /* synthetic */ SearchMatcher.SearchVariants $v3;
    int label;
    final /* synthetic */ VodSearchFragment this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    VodSearchFragment$performSearch$1$dbResults$1(VodSearchFragment vodSearchFragment, SearchMatcher.SearchVariants searchVariants, SearchMatcher.SearchVariants searchVariants2, SearchMatcher.SearchVariants searchVariants3, Continuation<? super VodSearchFragment$performSearch$1$dbResults$1> continuation) {
        super(2, continuation);
        this.this$0 = vodSearchFragment;
        this.$v1 = searchVariants;
        this.$v2 = searchVariants2;
        this.$v3 = searchVariants3;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new VodSearchFragment$performSearch$1$dbResults$1(this.this$0, this.$v1, this.$v2, this.$v3, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends VodListSummary>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super List<VodListSummary>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<VodListSummary>> continuation) {
        return ((VodSearchFragment$performSearch$1$dbResults$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objSearchVodByTokensFast;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            VodDao vodDao = this.this$0.getVodDao();
            if (vodDao != null) {
                int i2 = this.this$0.sourceId;
                String raw = this.$v1.getRaw();
                String ascii = this.$v1.getAscii();
                String trLower = this.$v1.getTrLower();
                String trTitle = this.$v1.getTrTitle();
                SearchMatcher.SearchVariants searchVariants = this.$v2;
                String raw2 = searchVariants != null ? searchVariants.getRaw() : null;
                SearchMatcher.SearchVariants searchVariants2 = this.$v2;
                String ascii2 = searchVariants2 != null ? searchVariants2.getAscii() : null;
                SearchMatcher.SearchVariants searchVariants3 = this.$v2;
                String trLower2 = searchVariants3 != null ? searchVariants3.getTrLower() : null;
                SearchMatcher.SearchVariants searchVariants4 = this.$v2;
                String trTitle2 = searchVariants4 != null ? searchVariants4.getTrTitle() : null;
                SearchMatcher.SearchVariants searchVariants5 = this.$v3;
                String raw3 = searchVariants5 != null ? searchVariants5.getRaw() : null;
                SearchMatcher.SearchVariants searchVariants6 = this.$v3;
                String ascii3 = searchVariants6 != null ? searchVariants6.getAscii() : null;
                SearchMatcher.SearchVariants searchVariants7 = this.$v3;
                String trLower3 = searchVariants7 != null ? searchVariants7.getTrLower() : null;
                SearchMatcher.SearchVariants searchVariants8 = this.$v3;
                String trTitle3 = searchVariants8 != null ? searchVariants8.getTrTitle() : null;
                this.label = 1;
                objSearchVodByTokensFast = vodDao.searchVodByTokensFast(i2, raw, ascii, trLower, trTitle, raw2, ascii2, trLower2, trTitle2, raw3, ascii3, trLower3, trTitle3, this);
                if (objSearchVodByTokensFast == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return CollectionsKt.emptyList();
        }
        if (i != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        objSearchVodByTokensFast = obj;
        List list = (List) objSearchVodByTokensFast;
        if (list != null) {
            return list;
        }
        return CollectionsKt.emptyList();
    }
}
