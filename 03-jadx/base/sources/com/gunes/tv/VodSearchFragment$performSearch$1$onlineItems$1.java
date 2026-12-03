package com.gunes.tv;

import androidx.media3.exoplayer.analytics.AnalyticsListener;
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

/* JADX INFO: compiled from: VodSearchFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/VodItem;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.VodSearchFragment$performSearch$1$onlineItems$1", f = "VodSearchFragment.kt", i = {}, l = {AnalyticsListener.EVENT_AUDIO_TRACK_RELEASED}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class VodSearchFragment$performSearch$1$onlineItems$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends VodItem>>, Object> {
    final /* synthetic */ VodSource $targetMHubSource;
    final /* synthetic */ String $trimmedQuery;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    VodSearchFragment$performSearch$1$onlineItems$1(VodSource vodSource, String str, Continuation<? super VodSearchFragment$performSearch$1$onlineItems$1> continuation) {
        super(2, continuation);
        this.$targetMHubSource = vodSource;
        this.$trimmedQuery = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new VodSearchFragment$performSearch$1$onlineItems$1(this.$targetMHubSource, this.$trimmedQuery, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends VodItem>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super List<VodItem>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<VodItem>> continuation) {
        return ((VodSearchFragment$performSearch$1$onlineItems$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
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
        Object objSearchMHubVodOnline = MainActivityMediaHubVodKt.searchMHubVodOnline(this.$targetMHubSource, this.$trimmedQuery, this);
        return objSearchMHubVodOnline == coroutine_suspended ? coroutine_suspended : objSearchMHubVodOnline;
    }
}
