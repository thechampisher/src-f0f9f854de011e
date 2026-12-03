.class final Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodSearchFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodSearchFragment$performSearch$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/VodListSummary;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/gunes/tv/VodListSummary;",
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
    c = "com.gunes.tv.VodSearchFragment$performSearch$1$dbResults$1"
    f = "VodSearchFragment.kt"
    i = {}
    l = {
        0x3b8
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $v1:Lcom/gunes/tv/SearchMatcher$SearchVariants;

.field final synthetic $v2:Lcom/gunes/tv/SearchMatcher$SearchVariants;

.field final synthetic $v3:Lcom/gunes/tv/SearchMatcher$SearchVariants;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodSearchFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/SearchMatcher$SearchVariants;Lcom/gunes/tv/SearchMatcher$SearchVariants;Lcom/gunes/tv/SearchMatcher$SearchVariants;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodSearchFragment;",
            "Lcom/gunes/tv/SearchMatcher$SearchVariants;",
            "Lcom/gunes/tv/SearchMatcher$SearchVariants;",
            "Lcom/gunes/tv/SearchMatcher$SearchVariants;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->this$0:Lcom/gunes/tv/VodSearchFragment;

    iput-object p2, p0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->$v1:Lcom/gunes/tv/SearchMatcher$SearchVariants;

    iput-object p3, p0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->$v2:Lcom/gunes/tv/SearchMatcher$SearchVariants;

    iput-object p4, p0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->$v3:Lcom/gunes/tv/SearchMatcher$SearchVariants;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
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

    new-instance v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;

    iget-object v1, p0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->this$0:Lcom/gunes/tv/VodSearchFragment;

    iget-object v2, p0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->$v1:Lcom/gunes/tv/SearchMatcher$SearchVariants;

    iget-object v3, p0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->$v2:Lcom/gunes/tv/SearchMatcher$SearchVariants;

    iget-object v4, p0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->$v3:Lcom/gunes/tv/SearchMatcher$SearchVariants;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;-><init>(Lcom/gunes/tv/VodSearchFragment;Lcom/gunes/tv/SearchMatcher$SearchVariants;Lcom/gunes/tv/SearchMatcher$SearchVariants;Lcom/gunes/tv/SearchMatcher$SearchVariants;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/VodListSummary;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 951
    iget v2, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto/16 :goto_8

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 952
    iget-object v2, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->this$0:Lcom/gunes/tv/VodSearchFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodSearchFragment;->access$getVodDao(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/VodDao;

    move-result-object v4

    if-eqz v4, :cond_c

    .line 953
    iget-object v2, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->this$0:Lcom/gunes/tv/VodSearchFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodSearchFragment;->access$getSourceId$p(Lcom/gunes/tv/VodSearchFragment;)I

    move-result v5

    .line 954
    iget-object v2, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->$v1:Lcom/gunes/tv/SearchMatcher$SearchVariants;

    invoke-virtual {v2}, Lcom/gunes/tv/SearchMatcher$SearchVariants;->getRaw()Ljava/lang/String;

    move-result-object v6

    .line 955
    iget-object v2, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->$v1:Lcom/gunes/tv/SearchMatcher$SearchVariants;

    invoke-virtual {v2}, Lcom/gunes/tv/SearchMatcher$SearchVariants;->getAscii()Ljava/lang/String;

    move-result-object v7

    .line 956
    iget-object v2, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->$v1:Lcom/gunes/tv/SearchMatcher$SearchVariants;

    invoke-virtual {v2}, Lcom/gunes/tv/SearchMatcher$SearchVariants;->getTrLower()Ljava/lang/String;

    move-result-object v8

    .line 957
    iget-object v2, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->$v1:Lcom/gunes/tv/SearchMatcher$SearchVariants;

    invoke-virtual {v2}, Lcom/gunes/tv/SearchMatcher$SearchVariants;->getTrTitle()Ljava/lang/String;

    move-result-object v9

    .line 958
    iget-object v2, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->$v2:Lcom/gunes/tv/SearchMatcher$SearchVariants;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/gunes/tv/SearchMatcher$SearchVariants;->getRaw()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    .line 959
    :goto_0
    iget-object v11, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->$v2:Lcom/gunes/tv/SearchMatcher$SearchVariants;

    if-eqz v11, :cond_3

    invoke-virtual {v11}, Lcom/gunes/tv/SearchMatcher$SearchVariants;->getAscii()Ljava/lang/String;

    move-result-object v11

    goto :goto_1

    :cond_3
    const/4 v11, 0x0

    .line 960
    :goto_1
    iget-object v12, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->$v2:Lcom/gunes/tv/SearchMatcher$SearchVariants;

    if-eqz v12, :cond_4

    invoke-virtual {v12}, Lcom/gunes/tv/SearchMatcher$SearchVariants;->getTrLower()Ljava/lang/String;

    move-result-object v12

    goto :goto_2

    :cond_4
    const/4 v12, 0x0

    .line 961
    :goto_2
    iget-object v13, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->$v2:Lcom/gunes/tv/SearchMatcher$SearchVariants;

    if-eqz v13, :cond_5

    invoke-virtual {v13}, Lcom/gunes/tv/SearchMatcher$SearchVariants;->getTrTitle()Ljava/lang/String;

    move-result-object v13

    goto :goto_3

    :cond_5
    const/4 v13, 0x0

    .line 962
    :goto_3
    iget-object v14, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->$v3:Lcom/gunes/tv/SearchMatcher$SearchVariants;

    if-eqz v14, :cond_6

    invoke-virtual {v14}, Lcom/gunes/tv/SearchMatcher$SearchVariants;->getRaw()Ljava/lang/String;

    move-result-object v14

    goto :goto_4

    :cond_6
    const/4 v14, 0x0

    .line 963
    :goto_4
    iget-object v15, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->$v3:Lcom/gunes/tv/SearchMatcher$SearchVariants;

    if-eqz v15, :cond_7

    invoke-virtual {v15}, Lcom/gunes/tv/SearchMatcher$SearchVariants;->getAscii()Ljava/lang/String;

    move-result-object v15

    goto :goto_5

    :cond_7
    const/4 v15, 0x0

    .line 964
    :goto_5
    iget-object v10, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->$v3:Lcom/gunes/tv/SearchMatcher$SearchVariants;

    if-eqz v10, :cond_8

    invoke-virtual {v10}, Lcom/gunes/tv/SearchMatcher$SearchVariants;->getTrLower()Ljava/lang/String;

    move-result-object v10

    move-object/from16 v16, v10

    goto :goto_6

    :cond_8
    const/16 v16, 0x0

    .line 965
    :goto_6
    iget-object v10, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->$v3:Lcom/gunes/tv/SearchMatcher$SearchVariants;

    if-eqz v10, :cond_9

    invoke-virtual {v10}, Lcom/gunes/tv/SearchMatcher$SearchVariants;->getTrTitle()Ljava/lang/String;

    move-result-object v10

    move-object/from16 v17, v10

    goto :goto_7

    :cond_9
    const/16 v17, 0x0

    :goto_7
    move-object/from16 v18, v0

    check-cast v18, Lkotlin/coroutines/Continuation;

    .line 952
    iput v3, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$dbResults$1;->label:I

    move-object v10, v2

    invoke-interface/range {v4 .. v18}, Lcom/gunes/tv/VodDao;->searchVodByTokensFast(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_a

    return-object v1

    :cond_a
    :goto_8
    check-cast v2, Ljava/util/List;

    if-nez v2, :cond_b

    goto :goto_9

    :cond_b
    return-object v2

    .line 966
    :cond_c
    :goto_9
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1
.end method
