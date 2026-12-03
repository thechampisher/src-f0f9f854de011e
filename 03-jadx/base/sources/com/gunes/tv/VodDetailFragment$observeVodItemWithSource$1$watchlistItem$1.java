package com.gunes.tv;

import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: VodDetailFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/WatchlistItem;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.VodDetailFragment$observeVodItemWithSource$1$watchlistItem$1", f = "VodDetailFragment.kt", i = {0}, l = {675}, m = "invokeSuspend", n = {"streamId"}, s = {"L$0"}, v = 1)
final class VodDetailFragment$observeVodItemWithSource$1$watchlistItem$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super WatchlistItem>, Object> {
    Object L$0;
    int label;
    final /* synthetic */ VodDetailFragment this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    VodDetailFragment$observeVodItemWithSource$1$watchlistItem$1(VodDetailFragment vodDetailFragment, Continuation<? super VodDetailFragment$observeVodItemWithSource$1$watchlistItem$1> continuation) {
        super(2, continuation);
        this.this$0 = vodDetailFragment;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new VodDetailFragment$observeVodItemWithSource$1$watchlistItem$1(this.this$0, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super WatchlistItem> continuation) {
        return ((VodDetailFragment$observeVodItemWithSource$1$watchlistItem$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        VodDao vodDao;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            String str = this.this$0.itemStreamId;
            if (str == null || (vodDao = this.this$0.getVodDao()) == null) {
                return null;
            }
            this.L$0 = SpillingKt.nullOutSpilledVariable(str);
            this.label = 1;
            obj = VodPlaybackResolverKt.resolveWatchlistItemForStream(vodDao, this.this$0.sourceId, str, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
        }
        return (WatchlistItem) obj;
    }
}
