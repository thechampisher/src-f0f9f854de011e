.class final Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MoviesSeriesFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MoviesSeriesFragment;->showRemoveDialog(Lcom/gunes/tv/VodSource;)V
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
    c = "com.gunes.tv.MoviesSeriesFragment$showRemoveDialog$1$1"
    f = "MoviesSeriesFragment.kt"
    i = {}
    l = {
        0x108
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/MoviesSeriesFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/MoviesSeriesFragment;Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MoviesSeriesFragment;",
            "Lcom/gunes/tv/VodSource;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    iput-object p2, p0, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;->$source:Lcom/gunes/tv/VodSource;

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

    new-instance p1, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;

    iget-object v0, p0, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    iget-object v1, p0, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;->$source:Lcom/gunes/tv/VodSource;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;-><init>(Lcom/gunes/tv/MoviesSeriesFragment;Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 262
    iget v1, p0, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 263
    sget-object p1, Lcom/gunes/tv/VodSourceCardMetadataStore;->INSTANCE:Lcom/gunes/tv/VodSourceCardMetadataStore;

    iget-object v1, p0, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/MoviesSeriesFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v3, "requireContext(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v3}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v3

    invoke-virtual {p1, v1, v3}, Lcom/gunes/tv/VodSourceCardMetadataStore;->clearSource(Landroid/content/Context;I)V

    .line 264
    iget-object p1, p0, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    invoke-static {p1}, Lcom/gunes/tv/MoviesSeriesFragment;->access$getVodDao(Lcom/gunes/tv/MoviesSeriesFragment;)Lcom/gunes/tv/VodDao;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object v1, p0, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v1

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;->label:I

    invoke-interface {p1, v1, v3}, Lcom/gunes/tv/VodDao;->deleteSourceAndItsContent(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    .line 265
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/MoviesSeriesFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    sget v1, Lcom/gunes/tv/R$string;->toast_vod_source_removed_format:I

    iget-object v2, p0, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v2}, Lcom/gunes/tv/VodSource;->getName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/gunes/tv/MoviesSeriesFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 266
    iget-object p1, p0, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    invoke-static {p1}, Lcom/gunes/tv/MoviesSeriesFragment;->access$getVodSourceAdapter$p(Lcom/gunes/tv/MoviesSeriesFragment;)Lcom/gunes/tv/VodSourceAdapter;

    move-result-object p1

    const/4 v0, 0x0

    const-string/jumbo v2, "vodSourceAdapter"

    if-nez p1, :cond_3

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v0

    :cond_3
    invoke-virtual {p1}, Lcom/gunes/tv/VodSourceAdapter;->getItemCount()I

    move-result p1

    if-nez p1, :cond_5

    .line 267
    iget-object p1, p0, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    invoke-static {p1}, Lcom/gunes/tv/MoviesSeriesFragment;->access$getVodSourceAdapter$p(Lcom/gunes/tv/MoviesSeriesFragment;)Lcom/gunes/tv/VodSourceAdapter;

    move-result-object p1

    if-nez p1, :cond_4

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    move-object v0, p1

    :goto_1
    invoke-virtual {v0, v1}, Lcom/gunes/tv/VodSourceAdapter;->toggleRemoveMode(Z)V

    .line 268
    iget-object p1, p0, Lcom/gunes/tv/MoviesSeriesFragment$showRemoveDialog$1$1;->this$0:Lcom/gunes/tv/MoviesSeriesFragment;

    invoke-static {p1}, Lcom/gunes/tv/MoviesSeriesFragment;->access$updateButtonStates(Lcom/gunes/tv/MoviesSeriesFragment;)V

    .line 270
    :cond_5
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
