.class final Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodDetailFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodDetailFragment;->fetchAndDisplaySeriesDetails(Lcom/gunes/tv/VodSource;I)V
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
    c = "com.gunes.tv.VodDetailFragment$fetchAndDisplaySeriesDetails$1"
    f = "VodDetailFragment.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x445,
        0x47f
    }
    m = "invokeSuspend"
    n = {
        "$this$launch",
        "episodeProgressDeferred",
        "$this$launch",
        "episodeProgressDeferred",
        "parsedData"
    }
    s = {
        "L$0",
        "L$1",
        "L$0",
        "L$1",
        "L$2"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $seriesStreamId:I

.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodDetailFragment;


# direct methods
.method public static synthetic $r8$lambda$0qnGQLfcrV0bCiTUSD9mc6HVaY4(Lcom/gunes/tv/VodDetailFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->invokeSuspend$lambda$0(Lcom/gunes/tv/VodDetailFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$i6XstNBWu5vJtU9OocFbRHWdnkE(Lcom/gunes/tv/VodDetailFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->invokeSuspend$lambda$0$0(Lcom/gunes/tv/VodDetailFragment;)V

    return-void
.end method

.method constructor <init>(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/VodSource;ILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodDetailFragment;",
            "Lcom/gunes/tv/VodSource;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iput-object p2, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->$source:Lcom/gunes/tv/VodSource;

    iput p3, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->$seriesStreamId:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0(Lcom/gunes/tv/VodDetailFragment;)V
    .locals 4

    .line 1146
    invoke-static {p0}, Lcom/gunes/tv/VodDetailFragment;->access$getBinding(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->seasonsRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/VodDetailFragment;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroidx/recyclerview/widget/RecyclerView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static final invokeSuspend$lambda$0$0(Lcom/gunes/tv/VodDetailFragment;)V
    .locals 0

    .line 1147
    invoke-static {p0}, Lcom/gunes/tv/VodDetailFragment;->access$tryFocusFirstEpisodeFromScroll(Lcom/gunes/tv/VodDetailFragment;)V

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

    new-instance v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iget-object v2, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->$source:Lcom/gunes/tv/VodSource;

    iget v3, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->$seriesStreamId:I

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;-><init>(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/VodSource;ILkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->L$0:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1089
    iget v3, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->label:I

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eqz v3, :cond_2

    if-eq v3, v9, :cond_1

    if-ne v3, v8, :cond_0

    iget-object v1, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->L$2:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/ParsedSeriesData;

    iget-object v1, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->L$1:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/Deferred;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto/16 :goto_4

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-object v3, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->L$1:Ljava/lang/Object;

    check-cast v3, Lkotlinx/coroutines/Deferred;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v4, p1

    goto :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1090
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$episodeProgressDeferred$1;

    iget-object v5, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    const/4 v10, 0x0

    invoke-direct {v4, v5, v10}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$episodeProgressDeferred$1;-><init>(Lcom/gunes/tv/VodDetailFragment;Lkotlin/coroutines/Continuation;)V

    move-object v5, v4

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v3

    .line 1093
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;

    iget-object v6, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->$source:Lcom/gunes/tv/VodSource;

    iget-object v7, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iget v11, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->$seriesStreamId:I

    invoke-direct {v5, v6, v7, v11, v10}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;-><init>(Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDetailFragment;ILkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v6, v0

    check-cast v6, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->L$0:Ljava/lang/Object;

    iput-object v3, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->L$1:Ljava/lang/Object;

    iput v9, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->label:I

    invoke-static {v4, v5, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_3

    goto/16 :goto_3

    .line 1089
    :cond_3
    :goto_0
    check-cast v4, Lcom/gunes/tv/ParsedSeriesData;

    .line 1112
    iget-object v5, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v5}, Lcom/gunes/tv/VodDetailFragment;->access$get_binding$p(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object v5

    if-eqz v5, :cond_12

    iget-object v5, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-virtual {v5}, Lcom/gunes/tv/VodDetailFragment;->isAdded()Z

    move-result v5

    if-nez v5, :cond_4

    goto/16 :goto_7

    .line 1114
    :cond_4
    const-string v5, "VodDetailFragment"

    if-nez v4, :cond_6

    .line 1115
    iget-object v1, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/gunes/tv/VodDetailFragment;->access$setCurrentSeasonList$p(Lcom/gunes/tv/VodDetailFragment;Ljava/util/List;)V

    .line 1116
    const-string v1, "fetchSeriesInfo \'null\' d\u00f6nd\u00fcrd\u00fc."

    invoke-static {v5, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1117
    iget-object v1, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v1}, Lcom/gunes/tv/VodDetailFragment;->access$getBinding(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->seasonsLayout:Landroid/widget/LinearLayout;

    sget v2, Lcom/gunes/tv/R$id;->tv_category_name:I

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v1, :cond_5

    .line 1118
    iget-object v2, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    sget v3, Lcom/gunes/tv/R$string;->vod_detail_episode_info_unavailable:I

    invoke-virtual {v2, v3}, Lcom/gunes/tv/VodDetailFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    .line 1117
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1119
    :cond_5
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 1122
    :cond_6
    invoke-virtual {v4}, Lcom/gunes/tv/ParsedSeriesData;->getSeriesInfo()Lcom/gunes/tv/SeriesInfo;

    move-result-object v6

    if-eqz v6, :cond_b

    .line 1123
    invoke-virtual {v4}, Lcom/gunes/tv/ParsedSeriesData;->getSeriesInfo()Lcom/gunes/tv/SeriesInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/SeriesInfo;->getTmdbId()Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    if-eqz v6, :cond_8

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_7

    goto :goto_1

    .line 1124
    :cond_7
    iget-object v6, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-virtual {v4}, Lcom/gunes/tv/ParsedSeriesData;->getSeriesInfo()Lcom/gunes/tv/SeriesInfo;

    move-result-object v7

    invoke-virtual {v7}, Lcom/gunes/tv/SeriesInfo;->getTmdbId()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/gunes/tv/VodDetailFragment;->access$setDetectedTmdbId$p(Lcom/gunes/tv/VodDetailFragment;Ljava/lang/String;)V

    .line 1126
    :cond_8
    :goto_1
    invoke-virtual {v4}, Lcom/gunes/tv/ParsedSeriesData;->getSeriesInfo()Lcom/gunes/tv/SeriesInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/SeriesInfo;->getImdbId()Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    if-eqz v6, :cond_a

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_9

    goto :goto_2

    .line 1127
    :cond_9
    iget-object v6, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-virtual {v4}, Lcom/gunes/tv/ParsedSeriesData;->getSeriesInfo()Lcom/gunes/tv/SeriesInfo;

    move-result-object v7

    invoke-virtual {v7}, Lcom/gunes/tv/SeriesInfo;->getImdbId()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/gunes/tv/VodDetailFragment;->access$setDetectedImdbId$p(Lcom/gunes/tv/VodDetailFragment;Ljava/lang/String;)V

    .line 1129
    :cond_a
    :goto_2
    iget-object v6, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-virtual {v4}, Lcom/gunes/tv/ParsedSeriesData;->getSeriesInfo()Lcom/gunes/tv/SeriesInfo;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/gunes/tv/VodDetailFragment;->access$setCurrentSeriesInfo$p(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/SeriesInfo;)V

    .line 1130
    iget-object v9, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    .line 1131
    invoke-virtual {v4}, Lcom/gunes/tv/ParsedSeriesData;->getSeriesInfo()Lcom/gunes/tv/SeriesInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/SeriesInfo;->getPlot()Ljava/lang/String;

    move-result-object v10

    .line 1132
    invoke-virtual {v4}, Lcom/gunes/tv/ParsedSeriesData;->getSeriesInfo()Lcom/gunes/tv/SeriesInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/SeriesInfo;->getPosterUrl()Ljava/lang/String;

    move-result-object v11

    .line 1133
    invoke-virtual {v4}, Lcom/gunes/tv/ParsedSeriesData;->getSeriesInfo()Lcom/gunes/tv/SeriesInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/SeriesInfo;->getRating()Ljava/lang/String;

    move-result-object v12

    .line 1134
    invoke-virtual {v4}, Lcom/gunes/tv/ParsedSeriesData;->getSeriesInfo()Lcom/gunes/tv/SeriesInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/SeriesInfo;->getDirector()Ljava/lang/String;

    move-result-object v13

    .line 1135
    invoke-virtual {v4}, Lcom/gunes/tv/ParsedSeriesData;->getSeriesInfo()Lcom/gunes/tv/SeriesInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/SeriesInfo;->getCast()Ljava/lang/String;

    move-result-object v14

    .line 1136
    invoke-virtual {v4}, Lcom/gunes/tv/ParsedSeriesData;->getSeriesInfo()Lcom/gunes/tv/SeriesInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/SeriesInfo;->getTrailer()Ljava/lang/String;

    move-result-object v15

    .line 1137
    invoke-virtual {v4}, Lcom/gunes/tv/ParsedSeriesData;->getSeriesInfo()Lcom/gunes/tv/SeriesInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/SeriesInfo;->getCoverImageUrl()Ljava/lang/String;

    move-result-object v16

    .line 1130
    invoke-static/range {v9 .. v16}, Lcom/gunes/tv/VodDetailFragment;->access$updateUiWithFetchedDetails(Lcom/gunes/tv/VodDetailFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1141
    :cond_b
    invoke-virtual {v4}, Lcom/gunes/tv/ParsedSeriesData;->getSeasons()Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_10

    .line 1142
    invoke-virtual {v4}, Lcom/gunes/tv/ParsedSeriesData;->getSeasons()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " sezon bulundu."

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1143
    iget-object v5, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-virtual {v4}, Lcom/gunes/tv/ParsedSeriesData;->getSeasons()Ljava/util/List;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/gunes/tv/VodDetailFragment;->access$setCurrentSeasonList$p(Lcom/gunes/tv/VodDetailFragment;Ljava/util/List;)V

    .line 1145
    iget-object v5, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v5}, Lcom/gunes/tv/VodDetailFragment;->access$getSeasonAdapter$p(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/SeasonAdapter;

    move-result-object v5

    if-eqz v5, :cond_c

    invoke-virtual {v4}, Lcom/gunes/tv/ParsedSeriesData;->getSeasons()Ljava/util/List;

    move-result-object v6

    iget-object v7, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    new-instance v9, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$$ExternalSyntheticLambda0;

    invoke-direct {v9, v7}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/VodDetailFragment;)V

    invoke-virtual {v5, v6, v9}, Lcom/gunes/tv/SeasonAdapter;->submitList(Ljava/util/List;Ljava/lang/Runnable;)V

    .line 1150
    :cond_c
    iget-object v5, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v5}, Lcom/gunes/tv/VodDetailFragment;->access$refreshSeriesEpisodeDownloadStates(Lcom/gunes/tv/VodDetailFragment;)V

    .line 1151
    move-object v5, v0

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->L$0:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->L$1:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->L$2:Ljava/lang/Object;

    iput v8, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->label:I

    invoke-interface {v3, v5}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_d

    :goto_3
    return-object v1

    .line 1089
    :cond_d
    :goto_4
    check-cast v2, Ljava/util/Map;

    .line 1152
    iget-object v1, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v1}, Lcom/gunes/tv/VodDetailFragment;->access$get_binding$p(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object v1

    if-eqz v1, :cond_f

    iget-object v1, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/VodDetailFragment;->isAdded()Z

    move-result v1

    if-nez v1, :cond_e

    goto :goto_5

    .line 1153
    :cond_e
    iget-object v1, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v1}, Lcom/gunes/tv/VodDetailFragment;->access$getSeasonAdapter$p(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/SeasonAdapter;

    move-result-object v1

    if-eqz v1, :cond_11

    invoke-virtual {v1, v2}, Lcom/gunes/tv/SeasonAdapter;->updatePlaybackStates(Ljava/util/Map;)V

    goto :goto_6

    .line 1152
    :cond_f
    :goto_5
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 1155
    :cond_10
    iget-object v1, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/gunes/tv/VodDetailFragment;->access$setCurrentSeasonList$p(Lcom/gunes/tv/VodDetailFragment;Ljava/util/List;)V

    .line 1156
    iget-object v1, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v1}, Lcom/gunes/tv/VodDetailFragment;->access$getBinding(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->seasonsLayout:Landroid/widget/LinearLayout;

    sget v2, Lcom/gunes/tv/R$id;->tv_category_name:I

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v1, :cond_11

    .line 1157
    iget-object v2, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    sget v3, Lcom/gunes/tv/R$string;->vod_detail_episode_not_found:I

    invoke-virtual {v2, v3}, Lcom/gunes/tv/VodDetailFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    .line 1156
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1159
    :cond_11
    :goto_6
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 1112
    :cond_12
    :goto_7
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
