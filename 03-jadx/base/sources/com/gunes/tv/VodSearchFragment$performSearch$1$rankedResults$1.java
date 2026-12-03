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
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Ref;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: VodSearchFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/VodListSummary;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.VodSearchFragment$performSearch$1$rankedResults$1", f = "VodSearchFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class VodSearchFragment$performSearch$1$rankedResults$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends VodListSummary>>, Object> {
    final /* synthetic */ Ref.ObjectRef<List<VodListSummary>> $dbResults;
    final /* synthetic */ String $trimmedQuery;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    VodSearchFragment$performSearch$1$rankedResults$1(String str, Ref.ObjectRef<List<VodListSummary>> objectRef, Continuation<? super VodSearchFragment$performSearch$1$rankedResults$1> continuation) {
        super(2, continuation);
        this.$trimmedQuery = str;
        this.$dbResults = objectRef;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new VodSearchFragment$performSearch$1$rankedResults$1(this.$trimmedQuery, this.$dbResults, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends VodListSummary>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super List<VodListSummary>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<VodListSummary>> continuation) {
        return ((VodSearchFragment$performSearch$1$rankedResults$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        List listRank = SearchMatcher.INSTANCE.rank(this.$trimmedQuery, this.$dbResults.element, new Function1() { // from class: com.gunes.tv.VodSearchFragment$performSearch$1$rankedResults$1$$ExternalSyntheticLambda0
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj2) {
                return ((VodListSummary) obj2).getName();
            }
        }, 100);
        String str = this.$trimmedQuery;
        Ref.ObjectRef<List<VodListSummary>> objectRef = this.$dbResults;
        if (listRank.isEmpty()) {
            return str.length() <= 3 ? objectRef.element : CollectionsKt.emptyList();
        }
        return listRank;
    }
}
