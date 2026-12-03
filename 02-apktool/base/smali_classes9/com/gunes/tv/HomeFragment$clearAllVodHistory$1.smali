.class final Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "HomeFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/HomeFragment;->clearAllVodHistory(Ljava/lang/String;)V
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
    value = "SMAP\nHomeFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HomeFragment.kt\ncom/gunes/tv/HomeFragment$clearAllVodHistory$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,2331:1\n774#2:2332\n865#2,2:2333\n1869#2,2:2335\n*S KotlinDebug\n*F\n+ 1 HomeFragment.kt\ncom/gunes/tv/HomeFragment$clearAllVodHistory$1\n*L\n2014#1:2332\n2014#1:2333,2\n2015#1:2335,2\n*E\n"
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
    c = "com.gunes.tv.HomeFragment$clearAllVodHistory$1"
    f = "HomeFragment.kt"
    i = {
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2
    }
    l = {
        0x7dd,
        0x7e0,
        0x7e2
    }
    m = "invokeSuspend"
    n = {
        "allItems",
        "itemsToDelete",
        "$this$forEach$iv",
        "element$iv",
        "item",
        "$i$f$forEach",
        "$i$a$-forEach-HomeFragment$clearAllVodHistory$1$1",
        "allItems",
        "itemsToDelete"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$5",
        "L$6",
        "I$0",
        "I$1",
        "L$0",
        "L$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $appContext:Landroid/content/Context;

.field final synthetic $type:Ljava/lang/String;

.field I$0:I

.field I$1:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/HomeFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/HomeFragment;Landroid/content/Context;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/HomeFragment;",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->this$0:Lcom/gunes/tv/HomeFragment;

    iput-object p2, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->$appContext:Landroid/content/Context;

    iput-object p3, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->$type:Ljava/lang/String;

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

    new-instance p1, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;

    iget-object v0, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->this$0:Lcom/gunes/tv/HomeFragment;

    iget-object v1, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->$appContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->$type:Ljava/lang/String;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;-><init>(Lcom/gunes/tv/HomeFragment;Landroid/content/Context;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 2012
    iget v1, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v1, :cond_3

    if-eq v1, v5, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v0, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget v1, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->I$0:I

    iget-object v5, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$6:Ljava/lang/Object;

    check-cast v5, Lcom/gunes/tv/VodItemWithProgress;

    iget-object v5, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$4:Ljava/lang/Object;

    check-cast v5, Ljava/util/Iterator;

    iget-object v6, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$3:Ljava/lang/Object;

    check-cast v6, Lcom/gunes/tv/HomeFragment;

    iget-object v7, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$2:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Iterable;

    iget-object v8, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$1:Ljava/lang/Object;

    check-cast v8, Ljava/util/List;

    iget-object v9, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$0:Ljava/lang/Object;

    check-cast v9, Ljava/util/List;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2013
    iget-object p1, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->this$0:Lcom/gunes/tv/HomeFragment;

    iget-object v1, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->$appContext:Landroid/content/Context;

    move-object v6, p0

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput v5, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->label:I

    invoke-static {p1, v1, v6}, Lcom/gunes/tv/HomeFragment;->access$loadRecentlyWatchedVodItems(Lcom/gunes/tv/HomeFragment;Landroid/content/Context;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    goto/16 :goto_3

    .line 2012
    :cond_4
    :goto_0
    check-cast p1, Ljava/util/List;

    .line 2014
    move-object v1, p1

    check-cast v1, Ljava/lang/Iterable;

    iget-object v5, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->$type:Ljava/lang/String;

    .line 2332
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .line 2333
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lcom/gunes/tv/VodItemWithProgress;

    .line 2014
    invoke-virtual {v8}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object v8

    invoke-virtual {v8}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 2333
    invoke-interface {v6, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 2334
    :cond_6
    check-cast v6, Ljava/util/List;

    .line 2015
    move-object v1, v6

    check-cast v1, Ljava/lang/Iterable;

    iget-object v5, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->this$0:Lcom/gunes/tv/HomeFragment;

    .line 2335
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move-object v9, p1

    move-object v8, v6

    move-object v6, v5

    move-object v5, v7

    move-object v7, v1

    move v1, v2

    :cond_7
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    move-object v10, p1

    check-cast v10, Lcom/gunes/tv/VodItemWithProgress;

    .line 2016
    invoke-static {v6}, Lcom/gunes/tv/HomeFragment;->access$getVodDao(Lcom/gunes/tv/HomeFragment;)Lcom/gunes/tv/VodDao;

    move-result-object v11

    if-eqz v11, :cond_7

    invoke-virtual {v10}, Lcom/gunes/tv/VodItemWithProgress;->getPlaybackStreamId()Ljava/lang/String;

    move-result-object v12

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    iput-object v13, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$0:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    iput-object v13, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$1:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    iput-object v13, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$2:Ljava/lang/Object;

    iput-object v6, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$3:Ljava/lang/Object;

    iput-object v5, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$4:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$5:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$6:Ljava/lang/Object;

    iput v1, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->I$0:I

    iput v2, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->I$1:I

    iput v4, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->label:I

    invoke-interface {v11, v12, p0}, Lcom/gunes/tv/VodDao;->deletePlaybackState(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_7

    goto :goto_3

    .line 2018
    :cond_8
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1$2;

    iget-object v2, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->this$0:Lcom/gunes/tv/HomeFragment;

    const/4 v4, 0x0

    invoke-direct {v1, v2, v4}, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1$2;-><init>(Lcom/gunes/tv/HomeFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    move-object v2, p0

    check-cast v2, Lkotlin/coroutines/Continuation;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$0:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$1:Ljava/lang/Object;

    iput-object v4, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$2:Ljava/lang/Object;

    iput-object v4, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$3:Ljava/lang/Object;

    iput-object v4, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$4:Ljava/lang/Object;

    iput-object v4, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$5:Ljava/lang/Object;

    iput-object v4, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->L$6:Ljava/lang/Object;

    iput v3, p0, Lcom/gunes/tv/HomeFragment$clearAllVodHistory$1;->label:I

    invoke-static {p1, v1, v2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_9

    :goto_3
    return-object v0

    .line 2023
    :cond_9
    :goto_4
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
