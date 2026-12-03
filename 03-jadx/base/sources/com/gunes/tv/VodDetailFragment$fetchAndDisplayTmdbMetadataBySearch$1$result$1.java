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
@DebugMetadata(c = "com.gunes.tv.VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1$result$1", f = "VodDetailFragment.kt", i = {}, l = {1280}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1$result$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super TmdbMetadataFetcher.TmdbResult>, Object> {
    final /* synthetic */ boolean $isMovie;
    final /* synthetic */ String $title;
    final /* synthetic */ String $year;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1$result$1(String str, String str2, boolean z, Continuation<? super VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1$result$1> continuation) {
        super(2, continuation);
        this.$title = str;
        this.$year = str2;
        this.$isMovie = z;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1$result$1(this.$title, this.$year, this.$isMovie, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super TmdbMetadataFetcher.TmdbResult> continuation) {
        return ((VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1$result$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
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
        Object objFetchMetadataBySearch = TmdbMetadataFetcher.INSTANCE.fetchMetadataBySearch(this.$title, this.$year, this.$isMovie, this);
        return objFetchMetadataBySearch == coroutine_suspended ? coroutine_suspended : objFetchMetadataBySearch;
    }
}
