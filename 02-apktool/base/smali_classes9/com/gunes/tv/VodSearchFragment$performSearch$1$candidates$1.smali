.class final Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;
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
    c = "com.gunes.tv.VodSearchFragment$performSearch$1$candidates$1"
    f = "VodSearchFragment.kt"
    i = {}
    l = {
        0x3ce
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $subterms:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodSearchFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodSearchFragment;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodSearchFragment;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;->this$0:Lcom/gunes/tv/VodSearchFragment;

    iput-object p2, p0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;->$subterms:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance p1, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;

    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;->this$0:Lcom/gunes/tv/VodSearchFragment;

    iget-object v1, p0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;->$subterms:Ljava/util/List;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;-><init>(Lcom/gunes/tv/VodSearchFragment;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 973
    iget v2, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 974
    iget-object v2, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;->this$0:Lcom/gunes/tv/VodSearchFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodSearchFragment;->access$getVodDao(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/VodDao;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 975
    iget-object v2, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;->this$0:Lcom/gunes/tv/VodSearchFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodSearchFragment;->access$getSourceId$p(Lcom/gunes/tv/VodSearchFragment;)I

    move-result v5

    .line 976
    iget-object v2, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;->$subterms:Ljava/util/List;

    const/4 v6, 0x0

    invoke-static {v2, v6}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Ljava/lang/String;

    .line 977
    iget-object v2, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;->$subterms:Ljava/util/List;

    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Ljava/lang/String;

    .line 978
    iget-object v2, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;->$subterms:Ljava/util/List;

    const/4 v8, 0x2

    invoke-static {v2, v8}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Ljava/lang/String;

    .line 979
    iget-object v2, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;->$subterms:Ljava/util/List;

    const/4 v9, 0x3

    invoke-static {v2, v9}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Ljava/lang/String;

    .line 980
    iget-object v2, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;->$subterms:Ljava/util/List;

    const/4 v10, 0x4

    invoke-static {v2, v10}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Ljava/lang/String;

    .line 981
    iget-object v2, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;->$subterms:Ljava/util/List;

    const/4 v11, 0x5

    invoke-static {v2, v11}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Ljava/lang/String;

    .line 982
    iget-object v2, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;->$subterms:Ljava/util/List;

    const/4 v12, 0x6

    invoke-static {v2, v12}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Ljava/lang/String;

    .line 983
    iget-object v2, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;->$subterms:Ljava/util/List;

    const/4 v13, 0x7

    invoke-static {v2, v13}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Ljava/lang/String;

    .line 984
    move-object v15, v0

    check-cast v15, Lkotlin/coroutines/Continuation;

    .line 974
    iput v3, v0, Lcom/gunes/tv/VodSearchFragment$performSearch$1$candidates$1;->label:I

    const/16 v14, 0x96

    invoke-interface/range {v4 .. v15}, Lcom/gunes/tv/VodDao;->searchVodFuzzyCandidates(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_2

    return-object v1

    :cond_2
    :goto_0
    check-cast v2, Ljava/util/List;

    if-nez v2, :cond_3

    goto :goto_1

    :cond_3
    return-object v2

    .line 985
    :cond_4
    :goto_1
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1
.end method
