.class final Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodDetailFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodDetailFragment;->fetchAndDisplayTmdbMetadataBySearch(Ljava/lang/String;Ljava/lang/String;Z)V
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
    c = "com.gunes.tv.VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1"
    f = "VodDetailFragment.kt"
    i = {}
    l = {
        0x4ff
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $isMovie:Z

.field final synthetic $title:Ljava/lang/String;

.field final synthetic $year:Ljava/lang/String;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodDetailFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodDetailFragment;Ljava/lang/String;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodDetailFragment;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iput-object p2, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;->$title:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;->$year:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;->$isMovie:Z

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

    new-instance v0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iget-object v2, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;->$title:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;->$year:Ljava/lang/String;

    iget-boolean v4, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;->$isMovie:Z

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;-><init>(Lcom/gunes/tv/VodDetailFragment;Ljava/lang/String;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1278
    iget v1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;->label:I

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

    .line 1279
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1$result$1;

    iget-object v3, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;->$title:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;->$year:Ljava/lang/String;

    iget-boolean v5, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;->$isMovie:Z

    const/4 v6, 0x0

    invoke-direct {v1, v3, v4, v5, v6}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1$result$1;-><init>(Ljava/lang/String;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;->label:I

    invoke-static {p1, v1, v3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    .line 1278
    :cond_2
    :goto_0
    check-cast p1, Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;

    .line 1282
    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v0}, Lcom/gunes/tv/VodDetailFragment;->access$get_binding$p(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/VodDetailFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    if-eqz p1, :cond_4

    .line 1284
    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplayTmdbMetadataBySearch$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v0, p1}, Lcom/gunes/tv/VodDetailFragment;->access$applyTmdbResultToUi(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;)V

    .line 1286
    :cond_4
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 1282
    :cond_5
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
