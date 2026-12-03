.class final Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodCategoryAdapter.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.VodCategoryAdapter$VodCategoryViewHolder$bind$9$1"
    f = "VodCategoryAdapter.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodListSummary;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $newKey:Ljava/lang/String;

.field final synthetic $vodCategory:Lcom/gunes/tv/VodCategory;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

.field final synthetic this$1:Lcom/gunes/tv/VodCategoryAdapter;


# direct methods
.method public static synthetic $r8$lambda$_gqWEdKet58uVI5fIqAh1FkzVZE(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->invokeSuspend$lambda$0(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Lcom/gunes/tv/VodCategory;Ljava/util/List;Lcom/gunes/tv/VodCategoryAdapter;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;",
            "Lcom/gunes/tv/VodCategory;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodListSummary;",
            ">;",
            "Lcom/gunes/tv/VodCategoryAdapter;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    iput-object p2, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->$vodCategory:Lcom/gunes/tv/VodCategory;

    iput-object p3, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->$items:Ljava/util/List;

    iput-object p4, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->this$1:Lcom/gunes/tv/VodCategoryAdapter;

    iput-object p5, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->$newKey:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    .line 286
    invoke-static {p0, p1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->access$restoreScrollState(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Ljava/lang/String;)V

    .line 287
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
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

    new-instance v0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;

    iget-object v1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    iget-object v2, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->$vodCategory:Lcom/gunes/tv/VodCategory;

    iget-object v3, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->$items:Ljava/util/List;

    iget-object v4, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->this$1:Lcom/gunes/tv/VodCategoryAdapter;

    iget-object v5, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->$newKey:Ljava/lang/String;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;-><init>(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Lcom/gunes/tv/VodCategory;Ljava/util/List;Lcom/gunes/tv/VodCategoryAdapter;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 282
    iget v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->label:I

    if-nez v0, :cond_3

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 283
    iget-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    invoke-static {p1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->access$getLastBoundCategoryName$p(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->$vodCategory:Lcom/gunes/tv/VodCategory;

    invoke-virtual {v0}, Lcom/gunes/tv/VodCategory;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->$items:Ljava/util/List;

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 284
    iget-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    invoke-static {p1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->access$getInnerVodAdapter$p(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)Lcom/gunes/tv/VodAdapter;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->this$1:Lcom/gunes/tv/VodCategoryAdapter;

    invoke-virtual {v0}, Lcom/gunes/tv/VodCategoryAdapter;->getProgressMap()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/gunes/tv/VodAdapter;->updateProgressMap(Ljava/util/Map;)V

    .line 285
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    invoke-static {p1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->access$getInnerVodAdapter$p(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)Lcom/gunes/tv/VodAdapter;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->$items:Ljava/util/List;

    iget-object v1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    iget-object v2, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->$newKey:Ljava/lang/String;

    new-instance v3, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1, v2}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Ljava/lang/String;)V

    invoke-virtual {p1, v0, v3}, Lcom/gunes/tv/VodAdapter;->updateItems(Ljava/util/List;Lkotlin/jvm/functions/Function0;)V

    .line 288
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->access$setLoaded$p(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;Z)V

    .line 289
    iget-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->this$1:Lcom/gunes/tv/VodCategoryAdapter;

    invoke-static {p1}, Lcom/gunes/tv/VodCategoryAdapter;->access$getOnDataLoaded$p(Lcom/gunes/tv/VodCategoryAdapter;)Lkotlin/jvm/functions/Function2;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->$vodCategory:Lcom/gunes/tv/VodCategory;

    invoke-virtual {v0}, Lcom/gunes/tv/VodCategory;->getCacheKey()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$bind$9$1;->$items:Ljava/util/List;

    invoke-interface {p1, v0, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    :cond_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 282
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
