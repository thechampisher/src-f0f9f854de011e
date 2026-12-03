.class final Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "YouTubeHubFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/YouTubeHubFragment;->renderChannelChipsAndLoadFeed(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYouTubeHubFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 YouTubeHubFragment.kt\ncom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1047:1\n1563#2:1048\n1634#2,3:1049\n*S KotlinDebug\n*F\n+ 1 YouTubeHubFragment.kt\ncom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5\n*L\n697#1:1048\n697#1:1049,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.gunes.tv.YouTubeHubFragment$renderChannelChipsAndLoadFeed$5"
    f = "YouTubeHubFragment.kt"
    i = {}
    l = {
        0x2a8
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $forceRefresh:Z

.field final synthetic $targetChannels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeSavedChannel;",
            ">;"
        }
    .end annotation
.end field

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/YouTubeHubFragment;


# direct methods
.method public static synthetic $r8$lambda$i9UU18EJqRlMmKxGJvJNCBqO2P4(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;Lcom/gunes/tv/YouTubeFeedVideo;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->invokeSuspend$lambda$1(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;Lcom/gunes/tv/YouTubeFeedVideo;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;ZLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/YouTubeHubFragment;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeSavedChannel;",
            ">;Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->$targetChannels:Ljava/util/List;

    iput-boolean p3, p0, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->$forceRefresh:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$1(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;Lcom/gunes/tv/YouTubeFeedVideo;)Lkotlin/Unit;
    .locals 6

    .line 699
    invoke-virtual {p0}, Lcom/gunes/tv/YouTubeHubFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of v0, p0, Lcom/gunes/tv/MainActivity;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/gunes/tv/MainActivity;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    move-object v0, p0

    if-eqz v0, :cond_1

    .line 700
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeFeedVideo;->getVideoId()Ljava/lang/String;

    move-result-object v1

    .line 701
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeFeedVideo;->getTitle()Ljava/lang/String;

    move-result-object v2

    .line 702
    invoke-virtual {p2}, Lcom/gunes/tv/YouTubeFeedVideo;->getChannelName()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    move-object v4, p1

    .line 699
    invoke-virtual/range {v0 .. v5}, Lcom/gunes/tv/MainActivity;->openYouTubeVideo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Z)V

    .line 706
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance p1, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;

    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    iget-object v1, p0, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->$targetChannels:Ljava/util/List;

    iget-boolean v2, p0, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->$forceRefresh:Z

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;-><init>(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;ZLkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 679
    iget v1, p0, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->label:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 680
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1;

    iget-object v4, p0, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->$targetChannels:Ljava/util/List;

    iget-boolean v5, p0, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->$forceRefresh:Z

    invoke-direct {v1, v4, v5, v3}, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$allVideos$1;-><init>(Ljava/util/List;ZLkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->label:I

    invoke-static {p1, v1, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    .line 679
    :cond_2
    :goto_0
    check-cast p1, Ljava/util/List;

    .line 689
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/YouTubeHubFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_3

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 690
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    invoke-static {v0}, Lcom/gunes/tv/YouTubeHubFragment;->access$getProgressFeed$p(Lcom/gunes/tv/YouTubeHubFragment;)Landroid/widget/ProgressBar;

    move-result-object v0

    if-nez v0, :cond_4

    const-string v0, "progressFeed"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_4
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 691
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const-string/jumbo v2, "rvChannelVideos"

    const-string/jumbo v4, "tvChannelsEmpty"

    if-eqz v0, :cond_8

    .line 692
    iget-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    invoke-static {p1}, Lcom/gunes/tv/YouTubeHubFragment;->access$getTvChannelsEmpty$p(Lcom/gunes/tv/YouTubeHubFragment;)Landroid/widget/TextView;

    move-result-object p1

    if-nez p1, :cond_5

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v3

    :cond_5
    const-string v0, "Kanallardan hen\u00fcz video al\u0131namad\u0131. Yenile butonuna basabilirsin."

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 693
    iget-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    invoke-static {p1}, Lcom/gunes/tv/YouTubeHubFragment;->access$getTvChannelsEmpty$p(Lcom/gunes/tv/YouTubeHubFragment;)Landroid/widget/TextView;

    move-result-object p1

    if-nez p1, :cond_6

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v3

    :cond_6
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 694
    iget-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    invoke-static {p1}, Lcom/gunes/tv/YouTubeHubFragment;->access$getRvChannelVideos$p(Lcom/gunes/tv/YouTubeHubFragment;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object p1

    if-nez p1, :cond_7

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v3

    :cond_7
    invoke-virtual {p1, v3}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    goto :goto_3

    .line 696
    :cond_8
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    invoke-static {v0}, Lcom/gunes/tv/YouTubeHubFragment;->access$getTvChannelsEmpty$p(Lcom/gunes/tv/YouTubeHubFragment;)Landroid/widget/TextView;

    move-result-object v0

    if-nez v0, :cond_9

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_9
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 697
    move-object v0, p1

    check-cast v0, Ljava/lang/Iterable;

    .line 1048
    new-instance v1, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v0, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 1049
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1050
    check-cast v4, Lcom/gunes/tv/YouTubeFeedVideo;

    .line 697
    new-instance v5, Lcom/gunes/tv/YouTubeQueueItem;

    invoke-virtual {v4}, Lcom/gunes/tv/YouTubeFeedVideo;->getVideoId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Lcom/gunes/tv/YouTubeFeedVideo;->getTitle()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4}, Lcom/gunes/tv/YouTubeFeedVideo;->getChannelName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v6, v7, v4}, Lcom/gunes/tv/YouTubeQueueItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1050
    invoke-interface {v1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1051
    :cond_a
    check-cast v1, Ljava/util/List;

    .line 698
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    invoke-static {v0}, Lcom/gunes/tv/YouTubeHubFragment;->access$getRvChannelVideos$p(Lcom/gunes/tv/YouTubeHubFragment;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    if-nez v0, :cond_b

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_b
    move-object v3, v0

    :goto_2
    new-instance v0, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;

    iget-object v2, p0, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    new-instance v4, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$$ExternalSyntheticLambda0;

    invoke-direct {v4, v2, v1}, Lcom/gunes/tv/YouTubeHubFragment$renderChannelChipsAndLoadFeed$5$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;)V

    invoke-direct {v0, v2, p1, v4}, Lcom/gunes/tv/YouTubeHubFragment$YouTubeFeedCardAdapter;-><init>(Lcom/gunes/tv/YouTubeHubFragment;Ljava/util/List;Lkotlin/jvm/functions/Function1;)V

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v3, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 708
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
