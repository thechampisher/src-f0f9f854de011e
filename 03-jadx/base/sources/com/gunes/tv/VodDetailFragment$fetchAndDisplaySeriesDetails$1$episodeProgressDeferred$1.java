package com.gunes.tv;

import java.util.Map;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: VodDetailFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0012\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0010\b\n\u0002\u0018\u0002\u0010\u0000\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001*\u00020\u0004H\n"}, d2 = {"<anonymous>", "", "", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.VodDetailFragment$fetchAndDisplaySeriesDetails$1$episodeProgressDeferred$1", f = "VodDetailFragment.kt", i = {}, l = {1091}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class VodDetailFragment$fetchAndDisplaySeriesDetails$1$episodeProgressDeferred$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Map<String, ? extends Integer>>, Object> {
    int label;
    final /* synthetic */ VodDetailFragment this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    VodDetailFragment$fetchAndDisplaySeriesDetails$1$episodeProgressDeferred$1(VodDetailFragment vodDetailFragment, Continuation<? super VodDetailFragment$fetchAndDisplaySeriesDetails$1$episodeProgressDeferred$1> continuation) {
        super(2, continuation);
        this.this$0 = vodDetailFragment;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new VodDetailFragment$fetchAndDisplaySeriesDetails$1$episodeProgressDeferred$1(this.this$0, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super Map<String, ? extends Integer>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super Map<String, Integer>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super Map<String, Integer>> continuation) {
        return ((VodDetailFragment$fetchAndDisplaySeriesDetails$1$episodeProgressDeferred$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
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
        VodDetailFragment vodDetailFragment = this.this$0;
        this.label = 1;
        Object objLoadEpisodeProgressMap = vodDetailFragment.loadEpisodeProgressMap(vodDetailFragment.itemStreamId, this);
        return objLoadEpisodeProgressMap == coroutine_suspended ? coroutine_suspended : objLoadEpisodeProgressMap;
    }
}
