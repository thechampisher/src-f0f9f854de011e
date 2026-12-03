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
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: compiled from: VodListFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.VodListFragment$setupPlatformButton$1$1", f = "VodListFragment.kt", i = {}, l = {1054}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class VodListFragment$setupPlatformButton$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    int label;
    final /* synthetic */ VodListFragment this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    VodListFragment$setupPlatformButton$1$1(VodListFragment vodListFragment, Continuation<? super VodListFragment$setupPlatformButton$1$1> continuation) {
        super(2, continuation);
        this.this$0 = vodListFragment;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new VodListFragment$setupPlatformButton$1$1(this.this$0, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((VodListFragment$setupPlatformButton$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0044  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Flow<List<String>> distinctPlatforms;
        List listEmptyList;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            VodDao vodDao = this.this$0.getVodDao();
            if (vodDao == null || (distinctPlatforms = vodDao.getDistinctPlatforms(this.this$0.sourceId, this.this$0.currentFilterType)) == null) {
                listEmptyList = CollectionsKt.emptyList();
            } else {
                this.label = 1;
                obj = FlowKt.first(distinctPlatforms, this);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            VodListFragment vodListFragment = this.this$0;
            vodListFragment.showPlatformSelectionDialog(vodListFragment.cleanPlatformNames(listEmptyList));
            return Unit.INSTANCE;
        }
        if (i != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        listEmptyList = (List) obj;
        if (listEmptyList == null) {
            listEmptyList = CollectionsKt.emptyList();
        }
        VodListFragment vodListFragment2 = this.this$0;
        vodListFragment2.showPlatformSelectionDialog(vodListFragment2.cleanPlatformNames(listEmptyList));
        return Unit.INSTANCE;
    }
}
