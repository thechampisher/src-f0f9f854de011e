.class final Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodDetailFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodDetailFragment;->observeVodItemWithSource()V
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
    value = "SMAP\nVodDetailFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VodDetailFragment.kt\ncom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1\n+ 2 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1904:1\n1069#2,2:1905\n434#2:1907\n507#2,5:1908\n1#3:1913\n*S KotlinDebug\n*F\n+ 1 VodDetailFragment.kt\ncom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1\n*L\n715#1:1905,2\n717#1:1907\n717#1:1908,5\n*E\n"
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
    c = "com.gunes.tv.VodDetailFragment$observeVodItemWithSource$1"
    f = "VodDetailFragment.kt"
    i = {
        0x1
    }
    l = {
        0x29a,
        0x2a1
    }
    m = "invokeSuspend"
    n = {
        "resolvedItem"
    }
    s = {
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodDetailFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodDetailFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodDetailFragment;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1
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

    new-instance p1, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;

    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-direct {p1, v0, p2}, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;-><init>(Lcom/gunes/tv/VodDetailFragment;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 665
    iget v1, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodItemWithSource;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 666
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1$resolvedItem$1;

    iget-object v5, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-direct {v1, v5, v3}, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1$resolvedItem$1;-><init>(Lcom/gunes/tv/VodDetailFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput v4, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->label:I

    invoke-static {p1, v1, v5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto :goto_1

    .line 665
    :cond_3
    :goto_0
    check-cast p1, Lcom/gunes/tv/VodItemWithSource;

    .line 670
    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v1}, Lcom/gunes/tv/VodDetailFragment;->access$get_binding$p(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object v1

    if-eqz v1, :cond_23

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/VodDetailFragment;->isAdded()Z

    move-result v1

    if-nez v1, :cond_4

    goto/16 :goto_f

    :cond_4
    if-nez p1, :cond_9

    .line 673
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1$watchlistItem$1;

    iget-object v5, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-direct {v4, v5, v3}, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1$watchlistItem$1;-><init>(Lcom/gunes/tv/VodDetailFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->label:I

    invoke-static {v1, v4, v5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    :goto_1
    return-object v0

    .line 665
    :cond_5
    :goto_2
    check-cast p1, Lcom/gunes/tv/WatchlistItem;

    .line 679
    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v0}, Lcom/gunes/tv/VodDetailFragment;->access$getSourceId$p(Lcom/gunes/tv/VodDetailFragment;)I

    move-result v0

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v1}, Lcom/gunes/tv/VodDetailFragment;->access$getItemStreamId$p(Lcom/gunes/tv/VodDetailFragment;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Detay i\u00e7in VOD kayd\u0131 bulunamad\u0131. sourceId="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", streamId="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 677
    const-string v1, "VodDetailFragment"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 681
    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    if-eqz p1, :cond_6

    .line 682
    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistItem;->getName()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_6
    move-object v1, v3

    :goto_3
    if-eqz p1, :cond_7

    .line 683
    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v2

    goto :goto_4

    :cond_7
    move-object v2, v3

    :goto_4
    if-eqz p1, :cond_8

    .line 684
    invoke-virtual {p1}, Lcom/gunes/tv/WatchlistItem;->getType()Ljava/lang/String;

    move-result-object v3

    .line 681
    :cond_8
    invoke-static {v0, v1, v2, v3}, Lcom/gunes/tv/VodDetailFragment;->access$showUnavailableState(Lcom/gunes/tv/VodDetailFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 686
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 689
    :cond_9
    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v0, p1}, Lcom/gunes/tv/VodDetailFragment;->access$setCurrentVodItemWithSource$p(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/VodItemWithSource;)V

    .line 690
    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithSource;->getItem()Lcom/gunes/tv/VodItem;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gunes/tv/VodDetailFragment;->access$updateUiWithBasicInfo(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/VodItem;)V

    .line 691
    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithSource;->getItem()Lcom/gunes/tv/VodItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gunes/tv/VodDetailFragment;->access$observeDownloadState(Lcom/gunes/tv/VodDetailFragment;Ljava/lang/String;)V

    .line 693
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithSource;->getItem()Lcom/gunes/tv/VodItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "series"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "movie"

    if-eqz v0, :cond_a

    .line 694
    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithSource;->getSource()Lcom/gunes/tv/VodSource;

    move-result-object v5

    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithSource;->getItem()Lcom/gunes/tv/VodItem;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/VodItem;->getStreamIdInternal()I

    move-result v6

    invoke-static {v0, v5, v6}, Lcom/gunes/tv/VodDetailFragment;->access$fetchAndDisplaySeriesDetails(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/VodSource;I)V

    goto :goto_5

    .line 695
    :cond_a
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithSource;->getItem()Lcom/gunes/tv/VodItem;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 696
    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithSource;->getSource()Lcom/gunes/tv/VodSource;

    move-result-object v5

    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithSource;->getItem()Lcom/gunes/tv/VodItem;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/VodItem;->getStreamIdInternal()I

    move-result v6

    invoke-static {v0, v5, v6}, Lcom/gunes/tv/VodDetailFragment;->access$fetchAndDisplayMovieInfo(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/VodSource;I)V

    .line 697
    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v0}, Lcom/gunes/tv/VodDetailFragment;->access$checkMovieResumeState(Lcom/gunes/tv/VodDetailFragment;)V

    .line 698
    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v0}, Lcom/gunes/tv/VodDetailFragment;->access$checkLocalDownloadStatus(Lcom/gunes/tv/VodDetailFragment;)V

    .line 701
    :cond_b
    :goto_5
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithSource;->getItem()Lcom/gunes/tv/VodItem;

    move-result-object p1

    .line 702
    invoke-virtual {p1}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    .line 703
    invoke-virtual {p1}, Lcom/gunes/tv/VodItem;->getImdbId()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_c

    invoke-virtual {p1}, Lcom/gunes/tv/VodItem;->getImdb()Ljava/lang/String;

    move-result-object v1

    .line 704
    :cond_c
    move-object v5, v1

    check-cast v5, Ljava/lang/CharSequence;

    const-string/jumbo v6, "tt"

    const/4 v7, 0x0

    if-eqz v5, :cond_1a

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_d

    goto/16 :goto_a

    .line 705
    :cond_d
    invoke-static {v1, v6, v4}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_e

    .line 706
    iget-object v8, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v8, v1}, Lcom/gunes/tv/VodDetailFragment;->access$setDetectedImdbId$p(Lcom/gunes/tv/VodDetailFragment;Ljava/lang/String;)V

    goto/16 :goto_a

    .line 709
    :cond_e
    const-string/jumbo v8, "tmdb_movie_"

    invoke-static {v1, v8, v4}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    const/16 v9, 0xb

    const-string/jumbo v10, "substring(...)"

    if-eqz v8, :cond_f

    invoke-virtual {v1, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto/16 :goto_7

    .line 710
    :cond_f
    const-string/jumbo v8, "tmdb-movie-"

    invoke-static {v1, v8, v4}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_10

    invoke-virtual {v1, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_7

    .line 711
    :cond_10
    const-string/jumbo v8, "tmdb_tv_"

    invoke-static {v1, v8, v4}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    const/16 v9, 0x8

    if-eqz v8, :cond_11

    invoke-virtual {v1, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_7

    .line 712
    :cond_11
    const-string/jumbo v8, "tmdb-tv-"

    invoke-static {v1, v8, v4}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_12

    invoke-virtual {v1, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_7

    .line 713
    :cond_12
    const-string/jumbo v8, "tmdb_"

    invoke-static {v1, v8, v4}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    const/4 v9, 0x5

    if-eqz v8, :cond_13

    invoke-virtual {v1, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_7

    .line 714
    :cond_13
    const-string/jumbo v8, "tmdb-"

    invoke-static {v1, v8, v4}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_14

    invoke-virtual {v1, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_7

    :cond_14
    move v8, v7

    .line 1905
    :goto_6
    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-ge v8, v9, :cond_16

    invoke-interface {v5, v8}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v9

    int-to-char v9, v9

    int-to-char v9, v9

    .line 715
    invoke-static {v9}, Ljava/lang/Character;->isDigit(C)Z

    move-result v9

    if-nez v9, :cond_15

    move-object v8, v3

    goto :goto_7

    :cond_15
    add-int/lit8 v8, v8, 0x1

    goto :goto_6

    :cond_16
    move-object v8, v1

    :goto_7
    if-eqz v8, :cond_19

    .line 1907
    check-cast v8, Ljava/lang/CharSequence;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    check-cast v9, Ljava/lang/Appendable;

    .line 1908
    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v10

    move v11, v7

    :goto_8
    if-ge v11, v10, :cond_18

    .line 1909
    invoke-interface {v8, v11}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v12

    int-to-char v12, v12

    int-to-char v13, v12

    .line 717
    invoke-static {v13}, Ljava/lang/Character;->isDigit(C)Z

    move-result v13

    if-eqz v13, :cond_17

    .line 1910
    invoke-interface {v9, v12}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    :cond_17
    add-int/lit8 v11, v11, 0x1

    goto :goto_8

    .line 1912
    :cond_18
    check-cast v9, Ljava/lang/StringBuilder;

    .line 1907
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_19

    .line 717
    move-object v9, v8

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_19

    goto :goto_9

    :cond_19
    move-object v8, v3

    :goto_9
    if-eqz v8, :cond_1a

    .line 719
    iget-object v9, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v9, v8}, Lcom/gunes/tv/VodDetailFragment;->access$setDetectedTmdbId$p(Lcom/gunes/tv/VodDetailFragment;Ljava/lang/String;)V

    :cond_1a
    :goto_a
    if-eqz v5, :cond_1c

    .line 725
    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1b

    goto :goto_b

    :cond_1b
    invoke-static {v1, v6, v4}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_1c

    .line 726
    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {p1, v1}, Lcom/gunes/tv/VodDetailFragment;->access$fetchAndDisplayTmdbMetadata(Lcom/gunes/tv/VodDetailFragment;Ljava/lang/String;)V

    goto/16 :goto_e

    .line 729
    :cond_1c
    :goto_b
    invoke-virtual {p1}, Lcom/gunes/tv/VodItem;->getPlaybackUrl()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v5, v6, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOfNotNull([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 733
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_21

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 734
    new-instance v6, Lkotlin/text/Regex;

    const-string/jumbo v8, "tmdb[-_]tv[-_](\\d+)"

    sget-object v9, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v6, v8, v9}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v6, v5, v7, v2, v3}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v6

    if-eqz v6, :cond_1e

    .line 736
    invoke-interface {v6}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    move v4, v7

    goto :goto_d

    .line 740
    :cond_1e
    new-instance v6, Lkotlin/text/Regex;

    const-string/jumbo v8, "tmdb[-_]movie[-_](\\d+)"

    sget-object v9, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v6, v8, v9}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    invoke-static {v6, v5, v7, v2, v3}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v6

    if-eqz v6, :cond_1f

    .line 742
    invoke-interface {v6}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_d

    .line 746
    :cond_1f
    new-instance v6, Lkotlin/text/Regex;

    const-string/jumbo v8, "tmdb[-_](\\d+)"

    sget-object v9, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v6, v8, v9}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    invoke-static {v6, v5, v7, v2, v3}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v6

    if-eqz v6, :cond_20

    .line 748
    invoke-interface {v6}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_c

    .line 751
    :cond_20
    new-instance v6, Lkotlin/text/Regex;

    const-string v8, "mh_[ms]_(\\d+)"

    sget-object v9, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v6, v8, v9}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    invoke-static {v6, v5, v7, v2, v3}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v5

    if-eqz v5, :cond_1d

    .line 753
    invoke-interface {v5}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    :cond_21
    :goto_c
    move v4, v0

    :goto_d
    if-eqz v3, :cond_22

    .line 759
    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/gunes/tv/VodDetailFragment;->access$setDetectedTmdbId$p(Lcom/gunes/tv/VodDetailFragment;Ljava/lang/String;)V

    .line 760
    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {p1, v0, v4}, Lcom/gunes/tv/VodDetailFragment;->access$fetchAndDisplayTmdbMetadataById(Lcom/gunes/tv/VodDetailFragment;IZ)V

    goto :goto_e

    .line 763
    :cond_22
    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$observeVodItemWithSource$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/gunes/tv/VodItem;->getYear()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, v2, p1, v0}, Lcom/gunes/tv/VodDetailFragment;->access$fetchAndDisplayTmdbMetadataBySearch(Lcom/gunes/tv/VodDetailFragment;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 766
    :goto_e
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 670
    :cond_23
    :goto_f
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
