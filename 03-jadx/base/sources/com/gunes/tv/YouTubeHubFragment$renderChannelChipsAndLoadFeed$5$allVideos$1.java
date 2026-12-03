package com.gunes.tv;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.AwaitKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: compiled from: YouTubeHubFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lcom/gunes/tv/YouTubeFeedVideo;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
@DebugMetadata(c = "com.gunes.tv.YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1", f = "YouTubeHubFragment.kt", i = {0}, l = {683}, m = "invokeSuspend", n = {"$this$withContext"}, s = {"L$0"}, v = 1)
final class YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends YouTubeFeedVideo>>, Object> {
    final /* synthetic */ boolean $forceRefresh;
    final /* synthetic */ List<YouTubeSavedChannel> $targetChannels;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1(List<YouTubeSavedChannel> list, boolean z, Continuation<? super YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1> continuation) {
        super(2, continuation);
        this.$targetChannels = list;
        this.$forceRefresh = z;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1 youTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1 = new YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1(this.$targetChannels, this.$forceRefresh, continuation);
        youTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1.L$0 = obj;
        return youTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1;
    }

    @Override // kotlin.jvm.functions.Function2
    public /* bridge */ /* synthetic */ Object invoke(CoroutineScope coroutineScope, Continuation<? super List<? extends YouTubeFeedVideo>> continuation) {
        return invoke2(coroutineScope, (Continuation<? super List<YouTubeFeedVideo>>) continuation);
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final Object invoke2(CoroutineScope coroutineScope, Continuation<? super List<YouTubeFeedVideo>> continuation) {
        return ((YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            List<YouTubeSavedChannel> list = this.$targetChannels;
            boolean z = this.$forceRefresh;
            ArrayList arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
            Iterator<T> it = list.iterator();
            while (it.hasNext()) {
                arrayList.add(BuildersKt__Builders_commonKt.async$default(coroutineScope, null, null, new YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1$1$1((YouTubeSavedChannel) it.next(), z, null), 3, null));
            }
            this.L$0 = SpillingKt.nullOutSpilledVariable(coroutineScope);
            this.label = 1;
            obj = AwaitKt.awaitAll(arrayList, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
        }
        List listFlatten = CollectionsKt.flatten((Iterable) obj);
        HashSet hashSet = new HashSet();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj2 : listFlatten) {
            if (hashSet.add(((YouTubeFeedVideo) obj2).getVideoId())) {
                arrayList2.add(obj2);
            }
        }
        return CollectionsKt.take(CollectionsKt.sortedWith(arrayList2, new Comparator() { // from class: com.gunes.tv.YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1$invokeSuspend$$inlined$sortedByDescending$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Long.valueOf(((YouTubeFeedVideo) t2).getPublishedEpochMs()), Long.valueOf(((YouTubeFeedVideo) t).getPublishedEpochMs()));
            }
        }), 35);
    }
}
