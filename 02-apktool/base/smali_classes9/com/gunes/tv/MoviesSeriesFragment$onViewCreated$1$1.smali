.class final Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MoviesSeriesFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Ljava/util/List<",
        "+",
        "Lcom/gunes/tv/VodSourceCardSummary;",
        ">;",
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
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "summaries",
        "",
        "Lcom/gunes/tv/VodSourceCardSummary;"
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
    c = "com.gunes.tv.MoviesSeriesFragment$onViewCreated$1$1"
    f = "MoviesSeriesFragment.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/MoviesSeriesFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/MoviesSeriesFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MoviesSeriesFragment;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance v0, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;

    iget-object v1, p0, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    invoke-direct {v0, v1, p2}, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;-><init>(Lcom/gunes/tv/MoviesSeriesFragment;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/util/List;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;->invoke(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodSourceCardSummary;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 62
    iget v1, p0, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;->label:I

    if-nez v1, :cond_5

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 64
    iget-object p1, p0, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    invoke-static {p1}, Lcom/gunes/tv/MoviesSeriesFragment;->access$get_binding$p(Lcom/gunes/tv/MoviesSeriesFragment;)Lcom/gunes/tv/databinding/FragmentMoviesSeriesBinding;

    move-result-object p1

    if-nez p1, :cond_0

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 66
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " VOD kayna\u011f\u0131 y\u00fcklendi."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "MoviesSeriesFragment"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    iget-object p1, p0, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    invoke-static {p1}, Lcom/gunes/tv/MoviesSeriesFragment;->access$getVodSourceAdapter$p(Lcom/gunes/tv/MoviesSeriesFragment;)Lcom/gunes/tv/VodSourceAdapter;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_1

    const-string/jumbo p1, "vodSourceAdapter"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_1
    iget-object v2, p0, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/MoviesSeriesFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    const-string/jumbo v3, "requireContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v0}, Lcom/gunes/tv/VodSourceCardMetadataKt;->buildVodSourceCardUiModels(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/gunes/tv/VodSourceAdapter;->updateSources(Ljava/util/List;)V

    .line 68
    iget-object p1, p0, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    invoke-static {p1}, Lcom/gunes/tv/MoviesSeriesFragment;->access$updateButtonStates(Lcom/gunes/tv/MoviesSeriesFragment;)V

    .line 71
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 72
    iget-object p1, p0, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    invoke-static {p1, v1}, Lcom/gunes/tv/MoviesSeriesFragment;->access$setPendingRestoreSourceId$p(Lcom/gunes/tv/MoviesSeriesFragment;Ljava/lang/Integer;)V

    .line 73
    iget-object p1, p0, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/gunes/tv/MoviesSeriesFragment;->access$setHasAppliedInitialRecyclerFocus$p(Lcom/gunes/tv/MoviesSeriesFragment;Z)V

    goto :goto_0

    .line 75
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    invoke-static {p1}, Lcom/gunes/tv/MoviesSeriesFragment;->access$getPendingRestoreSourceId$p(Lcom/gunes/tv/MoviesSeriesFragment;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 76
    iget-object p1, p0, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    invoke-static {p1}, Lcom/gunes/tv/MoviesSeriesFragment;->access$getPendingRestoreSourceId$p(Lcom/gunes/tv/MoviesSeriesFragment;)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {p1, v0}, Lcom/gunes/tv/MoviesSeriesFragment;->access$requestFocusForSource(Lcom/gunes/tv/MoviesSeriesFragment;I)V

    goto :goto_0

    .line 78
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    invoke-static {p1}, Lcom/gunes/tv/MoviesSeriesFragment;->access$getHasAppliedInitialRecyclerFocus$p(Lcom/gunes/tv/MoviesSeriesFragment;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 79
    iget-object p1, p0, Lcom/gunes/tv/MoviesSeriesFragment$onViewCreated$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/VodSourceCardSummary;

    invoke-virtual {v0}, Lcom/gunes/tv/VodSourceCardSummary;->getSource()Lcom/gunes/tv/VodSource;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v0

    invoke-static {p1, v0}, Lcom/gunes/tv/MoviesSeriesFragment;->access$requestFocusForSource(Lcom/gunes/tv/MoviesSeriesFragment;I)V

    .line 82
    :cond_4
    :goto_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 62
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
