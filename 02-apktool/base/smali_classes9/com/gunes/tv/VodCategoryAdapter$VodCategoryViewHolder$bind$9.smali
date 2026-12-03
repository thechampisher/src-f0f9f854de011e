.class final Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodCategoryAdapter.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->bind(Lcom/gunes/tv/VodCategory;)V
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
    c = "com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$bind$9"
    f = "VodCategoryAdapter.kt"
    i = {
        0x1
    }
    l = {
        0x119,
        0x11a
    }
    m = "invokeSuspend"
    n = {
        "items"
    }
    s = {
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $newKey:Ljava/lang/String;

.field final synthetic $vodCategory:Lcom/gunes/tv/VodCategory;

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodCategoryAdapter;

.field final synthetic this$1:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodCategoryAdapter;Lcom/gunes/tv/VodCategory;Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodCategoryAdapter;",
            "Lcom/gunes/tv/VodCategory;",
            "Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->this$0:Lcom/gunes/tv/VodCategoryAdapter;

    iput-object p2, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->$vodCategory:Lcom/gunes/tv/VodCategory;

    iput-object p3, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->this$1:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    iput-object p4, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->$newKey:Ljava/lang/String;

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

    new-instance v0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;

    iget-object v1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->this$0:Lcom/gunes/tv/VodCategoryAdapter;

    iget-object v2, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->$vodCategory:Lcom/gunes/tv/VodCategory;

    iget-object v3, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->this$1:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    iget-object v4, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->$newKey:Ljava/lang/String;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;-><init>(Lcom/gunes/tv/VodCategoryAdapter;Lcom/gunes/tv/VodCategory;Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 280
    iget v1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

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

    .line 281
    iget-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->this$0:Lcom/gunes/tv/VodCategoryAdapter;

    invoke-static {p1}, Lcom/gunes/tv/VodCategoryAdapter;->access$getOnLoadItems$p(Lcom/gunes/tv/VodCategoryAdapter;)Lkotlin/jvm/functions/Function2;

    move-result-object p1

    iget-object v1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->$vodCategory:Lcom/gunes/tv/VodCategory;

    invoke-virtual {v1}, Lcom/gunes/tv/VodCategory;->getName()Ljava/lang/String;

    move-result-object v1

    iput v3, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->label:I

    invoke-interface {p1, v1, p0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto :goto_1

    .line 280
    :cond_3
    :goto_0
    move-object v6, p1

    check-cast v6, Ljava/util/List;

    .line 282
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;

    iget-object v4, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->this$1:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    iget-object v5, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->$vodCategory:Lcom/gunes/tv/VodCategory;

    iget-object v7, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->this$0:Lcom/gunes/tv/VodCategoryAdapter;

    iget-object v8, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->$newKey:Ljava/lang/String;

    const/4 v9, 0x0

    invoke-direct/range {v3 .. v9}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;-><init>(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Lcom/gunes/tv/VodCategory;Ljava/util/List;Lcom/gunes/tv/VodCategoryAdapter;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->label:I

    invoke-static {p1, v3, v1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    :goto_1
    return-object v0

    .line 292
    :cond_4
    :goto_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
