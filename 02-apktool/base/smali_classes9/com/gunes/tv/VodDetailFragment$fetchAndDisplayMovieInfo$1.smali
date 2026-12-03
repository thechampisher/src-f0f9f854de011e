.class final Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodDetailFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodDetailFragment;->fetchAndDisplayMovieInfo(Lcom/gunes/tv/VodSource;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1$WhenMappings;
    }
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
    value = "SMAP\nVodDetailFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VodDetailFragment.kt\ncom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1904:1\n1#2:1905\n*E\n"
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
    c = "com.gunes.tv.VodDetailFragment$fetchAndDisplayMovieInfo$1"
    f = "VodDetailFragment.kt"
    i = {
        0x0,
        0x1,
        0x1,
        0x2,
        0x4
    }
    l = {
        0x416,
        0x41b,
        0x41f,
        0x421,
        0x424
    }
    m = "invokeSuspend"
    n = {
        "item",
        "item",
        "macOriginalId",
        "item",
        "detailedInfo"
    }
    s = {
        "L$0",
        "L$0",
        "L$1",
        "L$0",
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $movieStreamId:I

.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodDetailFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDetailFragment;ILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodSource;",
            "Lcom/gunes/tv/VodDetailFragment;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->$source:Lcom/gunes/tv/VodSource;

    iput-object p2, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iput p3, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->$movieStreamId:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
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

    new-instance p1, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;

    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->$source:Lcom/gunes/tv/VodSource;

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iget v2, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->$movieStreamId:I

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;-><init>(Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDetailFragment;ILkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1042
    iget v2, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->label:I

    const/4 v3, 0x5

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v2, :cond_5

    if-eq v2, v7, :cond_4

    if-eq v2, v6, :cond_3

    if-eq v2, v5, :cond_2

    if-eq v2, v4, :cond_1

    if-ne v2, v3, :cond_0

    iget-object v1, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/MovieInfo;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_a

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto :goto_0

    :cond_2
    iget-object v2, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/gunes/tv/VodItem;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto/16 :goto_2

    :cond_3
    iget-object v2, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v2, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/gunes/tv/VodItem;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto/16 :goto_5

    :cond_4
    iget-object v2, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lcom/gunes/tv/VodItem;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto/16 :goto_7

    :cond_5
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1043
    iget-object v2, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v2}, Lcom/gunes/tv/VodSource;->getSourceType()Lcom/gunes/tv/VodSource$SourceType;

    move-result-object v2

    sget-object v9, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v2}, Lcom/gunes/tv/VodSource$SourceType;->ordinal()I

    move-result v2

    aget v2, v9, v2

    if-eq v2, v7, :cond_f

    if-eq v2, v6, :cond_b

    if-eq v2, v5, :cond_8

    .line 1057
    iget-object v2, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodDetailFragment;->access$getMainActivity(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/MainActivity;

    move-result-object v9

    if-eqz v9, :cond_7

    iget-object v10, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->$source:Lcom/gunes/tv/VodSource;

    iget v11, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->$movieStreamId:I

    move-object v13, v0

    check-cast v13, Lkotlin/coroutines/Continuation;

    iput v4, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->label:I

    const/4 v12, 0x0

    const/4 v14, 0x4

    const/4 v15, 0x0

    invoke-static/range {v9 .. v15}, Lcom/gunes/tv/MainActivityXtreamVodKt;->fetchMovieInfo$default(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;ILjava/lang/String;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_6

    goto/16 :goto_9

    :cond_6
    :goto_0
    check-cast v2, Lcom/gunes/tv/MovieInfo;

    goto/16 :goto_8

    :cond_7
    move-object v2, v8

    goto/16 :goto_8

    .line 1054
    :cond_8
    iget-object v2, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodDetailFragment;->access$getCurrentVodItemWithSource$p(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/VodItemWithSource;

    move-result-object v2

    if-eqz v2, :cond_9

    invoke-virtual {v2}, Lcom/gunes/tv/VodItemWithSource;->getItem()Lcom/gunes/tv/VodItem;

    move-result-object v2

    goto :goto_1

    :cond_9
    move-object v2, v8

    :goto_1
    if-eqz v2, :cond_7

    .line 1055
    iget-object v4, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v4}, Lcom/gunes/tv/VodDetailFragment;->access$getMainActivity(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/MainActivity;

    move-result-object v4

    if-eqz v4, :cond_7

    iget-object v6, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v2}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object v9

    move-object v10, v0

    check-cast v10, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->L$0:Ljava/lang/Object;

    iput v5, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->label:I

    invoke-static {v4, v6, v7, v9, v10}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->fetchMediaHubMovieInfo(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_a

    goto/16 :goto_9

    :cond_a
    :goto_2
    check-cast v2, Lcom/gunes/tv/MovieInfo;

    goto/16 :goto_8

    .line 1049
    :cond_b
    iget-object v2, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodDetailFragment;->access$getCurrentVodItemWithSource$p(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/VodItemWithSource;

    move-result-object v2

    if-eqz v2, :cond_c

    invoke-virtual {v2}, Lcom/gunes/tv/VodItemWithSource;->getItem()Lcom/gunes/tv/VodItem;

    move-result-object v2

    goto :goto_3

    :cond_c
    move-object v2, v8

    :goto_3
    if-eqz v2, :cond_d

    .line 1050
    invoke-virtual {v2}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_d

    const-string v5, "movie"

    invoke-static {v4, v5}, Lcom/gunes/tv/VodStreamIdsKt;->parseMacOriginalId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_4

    :cond_d
    move-object v4, v8

    .line 1051
    :goto_4
    iget-object v5, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v5}, Lcom/gunes/tv/VodDetailFragment;->access$getMainActivity(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/MainActivity;

    move-result-object v5

    if-eqz v5, :cond_7

    iget-object v7, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->$source:Lcom/gunes/tv/VodSource;

    iget v9, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->$movieStreamId:I

    move-object v10, v0

    check-cast v10, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->L$0:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->L$1:Ljava/lang/Object;

    iput v6, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->label:I

    invoke-static {v5, v7, v9, v4, v10}, Lcom/gunes/tv/MainActivityXtreamVodKt;->fetchMovieInfo(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_e

    goto :goto_9

    :cond_e
    :goto_5
    check-cast v2, Lcom/gunes/tv/MovieInfo;

    goto :goto_8

    .line 1045
    :cond_f
    iget-object v2, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodDetailFragment;->access$getCurrentVodItemWithSource$p(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/VodItemWithSource;

    move-result-object v2

    if-eqz v2, :cond_10

    invoke-virtual {v2}, Lcom/gunes/tv/VodItemWithSource;->getItem()Lcom/gunes/tv/VodItem;

    move-result-object v2

    goto :goto_6

    :cond_10
    move-object v2, v8

    :goto_6
    if-eqz v2, :cond_7

    .line 1046
    iget-object v4, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v4}, Lcom/gunes/tv/VodDetailFragment;->access$getMainActivity(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/MainActivity;

    move-result-object v4

    if-eqz v4, :cond_7

    iget-object v5, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v2}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v6

    move-object v9, v0

    check-cast v9, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->L$0:Ljava/lang/Object;

    iput v7, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->label:I

    invoke-static {v4, v5, v6, v9}, Lcom/gunes/tv/MainActivityDizipalVodKt;->fetchDizipalMovieInfo(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_11

    goto :goto_9

    :cond_11
    :goto_7
    check-cast v2, Lcom/gunes/tv/MovieInfo;

    .line 1060
    :goto_8
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v4

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1$1;

    iget-object v6, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-direct {v5, v6, v2, v8}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1$1;-><init>(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/MovieInfo;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v6, v0

    check-cast v6, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->L$0:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->L$1:Ljava/lang/Object;

    iput v3, v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayMovieInfo$1;->label:I

    invoke-static {v4, v5, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_12

    :goto_9
    return-object v1

    .line 1081
    :cond_12
    :goto_a
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
