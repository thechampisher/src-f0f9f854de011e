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

/* JADX INFO: compiled from: YouTubeHubFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/YouTubeFeedVideo;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1$1$1", f = "YouTubeHubFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends YouTubeFeedVideo>>, Object> {
    final /* synthetic */ YouTubeCatalogChannel $activeDiscoverChannel;
    final /* synthetic */ YouTubeCatalogChannel $ch;
    final /* synthetic */ boolean $forceRefresh;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1$1$1(YouTubeCatalogChannel youTubeCatalogChannel, boolean z, YouTubeCatalogChannel youTubeCatalogChannel2, Continuation<? super YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1$1$1> continuation) {
        super(2, continuation);
        this.$ch = youTubeCatalogChannel;
        this.$forceRefresh = z;
        this.$activeDiscoverChannel = youTubeCatalogChannel2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1$1$1(this.$ch, this.$forceRefresh, this.$activeDiscoverChannel, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends YouTubeFeedVideo>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super List<YouTubeFeedVideo>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<YouTubeFeedVideo>> continuation) {
        return ((YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws Throwable {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        List<YouTubeFeedVideo> listFetchChannelFeedRss = YouTubeLibraryManager.INSTANCE.fetchChannelFeedRss(this.$ch.getChannelId(), this.$forceRefresh);
        return this.$activeDiscoverChannel == null ? CollectionsKt.take(listFetchChannelFeedRss, 5) : listFetchChannelFeedRss;
    }
}
