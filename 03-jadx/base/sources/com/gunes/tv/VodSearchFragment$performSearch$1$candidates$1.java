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
@DebugMetadata(c = "com.gunes.tv.VodSearchFragment$performSearch$1$candidates$1", f = "VodSearchFragment.kt", i = {}, l = {974}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class VodSearchFragment$performSearch$1$candidates$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends VodListSummary>>, Object> {
    final /* synthetic */ List<String> $subterms;
    int label;
    final /* synthetic */ VodSearchFragment this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    VodSearchFragment$performSearch$1$candidates$1(VodSearchFragment vodSearchFragment, List<String> list, Continuation<? super VodSearchFragment$performSearch$1$candidates$1> continuation) {
        super(2, continuation);
        this.this$0 = vodSearchFragment;
        this.$subterms = list;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new VodSearchFragment$performSearch$1$candidates$1(this.this$0, this.$subterms, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends VodListSummary>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super List<VodListSummary>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<VodListSummary>> continuation) {
        return ((VodSearchFragment$performSearch$1$candidates$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objSearchVodFuzzyCandidates;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            VodDao vodDao = this.this$0.getVodDao();
            if (vodDao != null) {
                this.label = 1;
                objSearchVodFuzzyCandidates = vodDao.searchVodFuzzyCandidates(this.this$0.sourceId, (String) CollectionsKt.getOrNull(this.$subterms, 0), (String) CollectionsKt.getOrNull(this.$subterms, 1), (String) CollectionsKt.getOrNull(this.$subterms, 2), (String) CollectionsKt.getOrNull(this.$subterms, 3), (String) CollectionsKt.getOrNull(this.$subterms, 4), (String) CollectionsKt.getOrNull(this.$subterms, 5), (String) CollectionsKt.getOrNull(this.$subterms, 6), (String) CollectionsKt.getOrNull(this.$subterms, 7), 150, this);
                if (objSearchVodFuzzyCandidates == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return CollectionsKt.emptyList();
        }
        if (i != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        objSearchVodFuzzyCandidates = obj;
        List list = (List) objSearchVodFuzzyCandidates;
        if (list != null) {
            return list;
        }
        return CollectionsKt.emptyList();
    }
}
