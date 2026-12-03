.class final Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "YouTubeHubFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Ljava/util/List<",
        "+",
        "Lcom/gunes/tv/YouTubeFeedVideo;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYouTubeHubFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 YouTubeHubFragment.kt\ncom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1047:1\n1563#2:1048\n1634#2,3:1049\n1669#2,8:1052\n1068#2:1060\n*S KotlinDebug\n*F\n+ 1 YouTubeHubFragment.kt\ncom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1\n*L\n512#1:1048\n512#1:1049,3\n520#1:1052,8\n521#1:1060\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/gunes/tv/YouTubeFeedVideo;",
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
    c = "com.gunes.tv.YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1"
    f = "YouTubeHubFragment.kt"
    i = {
        0x0
    }
    l = {
        0x206
    }
    m = "invokeSuspend"
    n = {
        "$this$withContext"
    }
    s = {
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $activeDiscoverChannel:Lcom/gunes/tv/YouTubeCatalogChannel;

.field final synthetic $forceRefresh:Z

.field final synthetic $targetChannels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeCatalogChannel;",
            ">;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/util/List;ZLcom/gunes/tv/YouTubeCatalogChannel;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeCatalogChannel;",
            ">;Z",
            "Lcom/gunes/tv/YouTubeCatalogChannel;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;->$targetChannels:Ljava/util/List;

    iput-boolean p2, p0, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;->$forceRefresh:Z

    iput-object p3, p0, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;->$activeDiscoverChannel:Lcom/gunes/tv/YouTubeCatalogChannel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 4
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

    new-instance v0, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;

    iget-object v1, p0, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;->$targetChannels:Ljava/util/List;

    iget-boolean v2, p0, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;->$forceRefresh:Z

    iget-object v3, p0, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;->$activeDiscoverChannel:Lcom/gunes/tv/YouTubeCatalogChannel;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;-><init>(Ljava/util/List;ZLcom/gunes/tv/YouTubeCatalogChannel;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/util/List<",
            "Lcom/gunes/tv/YouTubeFeedVideo;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;->L$0:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 511
    iget v2, p0, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;->label:I

    const/4 v7, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v7, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 512
    iget-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;->$targetChannels:Ljava/util/List;

    check-cast p1, Ljava/lang/Iterable;

    iget-boolean v8, p0, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;->$forceRefresh:Z

    iget-object v9, p0, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;->$activeDiscoverChannel:Lcom/gunes/tv/YouTubeCatalogChannel;

    .line 1048
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {p1, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    move-object v10, v2

    check-cast v10, Ljava/util/Collection;

    .line 1049
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1050
    check-cast v2, Lcom/gunes/tv/YouTubeCatalogChannel;

    .line 513
    new-instance v3, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1$1$1;

    const/4 v4, 0x0

    invoke-direct {v3, v2, v8, v9, v4}, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1$1$1;-><init>(Lcom/gunes/tv/YouTubeCatalogChannel;ZLcom/gunes/tv/YouTubeCatalogChannel;Lkotlin/coroutines/Continuation;)V

    move-object v4, v3

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v2

    .line 1050
    invoke-interface {v10, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1051
    :cond_2
    check-cast v10, Ljava/util/List;

    .line 1048
    check-cast v10, Ljava/util/Collection;

    move-object p1, p0

    check-cast p1, Lkotlin/coroutines/Continuation;

    .line 518
    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;->L$0:Ljava/lang/Object;

    iput v7, p0, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1;->label:I

    invoke-static {v10, p1}, Lkotlinx/coroutines/AwaitKt;->awaitAll(Ljava/util/Collection;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    .line 511
    :cond_3
    :goto_1
    check-cast p1, Ljava/lang/Iterable;

    .line 519
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->flatten(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 1052
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1053
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1054
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1055
    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/YouTubeFeedVideo;

    .line 520
    invoke-virtual {v3}, Lcom/gunes/tv/YouTubeFeedVideo;->getVideoId()Ljava/lang/String;

    move-result-object v3

    .line 1056
    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1057
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1059
    :cond_5
    check-cast v1, Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    .line 1060
    new-instance p1, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1$invokeSuspend$$inlined$sortedByDescending$1;

    invoke-direct {p1}, Lcom/gunes/tv/YouTubeHubFragment$renderDiscoverSectionAndLoadFeed$7$videos$1$invokeSuspend$$inlined$sortedByDescending$1;-><init>()V

    check-cast p1, Ljava/util/Comparator;

    invoke-static {v1, p1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    const/16 v0, 0x23

    .line 522
    invoke-static {p1, v0}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
