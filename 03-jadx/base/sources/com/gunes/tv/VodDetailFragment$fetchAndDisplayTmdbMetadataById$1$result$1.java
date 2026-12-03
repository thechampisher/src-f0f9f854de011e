package com.gunes.tv;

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
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.VodDetailFragment$fetchAndDisplayTmdbMetadataById$1$result$1", f = "VodDetailFragment.kt", i = {}, l = {1270}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class VodDetailFragment$fetchAndDisplayTmdbMetadataById$1$result$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super TmdbMetadataFetcher.TmdbResult>, Object> {
    final /* synthetic */ boolean $isMovie;
    final /* synthetic */ int $tmdbId;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    VodDetailFragment$fetchAndDisplayTmdbMetadataById$1$result$1(int i, boolean z, Continuation<? super VodDetailFragment$fetchAndDisplayTmdbMetadataById$1$result$1> continuation) {
        super(2, continuation);
        this.$tmdbId = i;
        this.$isMovie = z;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new VodDetailFragment$fetchAndDisplayTmdbMetadataById$1$result$1(this.$tmdbId, this.$isMovie, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super TmdbMetadataFetcher.TmdbResult> continuation) {
        return ((VodDetailFragment$fetchAndDisplayTmdbMetadataById$1$result$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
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
        Object objFetchMetadataByTmdbId = TmdbMetadataFetcher.INSTANCE.fetchMetadataByTmdbId(this.$tmdbId, this.$isMovie, this);
        return objFetchMetadataByTmdbId == coroutine_suspended ? coroutine_suspended : objFetchMetadataByTmdbId;
    }
}
