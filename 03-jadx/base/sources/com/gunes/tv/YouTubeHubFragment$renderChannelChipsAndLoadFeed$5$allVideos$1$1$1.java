package com.gunes.tv;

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

/* JADX INFO: compiled from: YouTubeHubFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/YouTubeFeedVideo;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1$1$1", f = "YouTubeHubFragment.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
final class YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends YouTubeFeedVideo>>, Object> {
    final /* synthetic */ YouTubeSavedChannel $ch;
    final /* synthetic */ boolean $forceRefresh;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1$1$1(YouTubeSavedChannel youTubeSavedChannel, boolean z, Continuation<? super YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1$1$1> continuation) {
        super(2, continuation);
        this.$ch = youTubeSavedChannel;
        this.$forceRefresh = z;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1$1$1(this.$ch, this.$forceRefresh, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends YouTubeFeedVideo>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super List<YouTubeFeedVideo>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<YouTubeFeedVideo>> continuation) {
        return ((YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1$1$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        ResultKt.throwOnFailure(obj);
        return YouTubeLibraryManager.INSTANCE.fetchChannelFeedRss(this.$ch.getChannelId(), this.$forceRefresh);
    }
}
