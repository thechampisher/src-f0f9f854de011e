.class final Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodDetailFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodDetailFragment;->updateUiWithBasicInfo(Lcom/gunes/tv/VodItem;)V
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
    c = "com.gunes.tv.VodDetailFragment$updateUiWithBasicInfo$1"
    f = "VodDetailFragment.kt"
    i = {
        0x1
    }
    l = {
        0x384,
        0x385
    }
    m = "invokeSuspend"
    n = {
        "inList"
    }
    s = {
        "Z$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $currentSource:Lcom/gunes/tv/VodSource;

.field final synthetic $dao:Lcom/gunes/tv/VodDao;

.field final synthetic $item:Lcom/gunes/tv/VodItem;

.field Z$0:Z

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodDetailFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodDao;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodItem;Lcom/gunes/tv/VodDetailFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodDao;",
            "Lcom/gunes/tv/VodSource;",
            "Lcom/gunes/tv/VodItem;",
            "Lcom/gunes/tv/VodDetailFragment;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;->$dao:Lcom/gunes/tv/VodDao;

    iput-object p2, p0, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;->$currentSource:Lcom/gunes/tv/VodSource;

    iput-object p3, p0, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;->$item:Lcom/gunes/tv/VodItem;

    iput-object p4, p0, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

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

    new-instance v0, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;->$dao:Lcom/gunes/tv/VodDao;

    iget-object v2, p0, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;->$currentSource:Lcom/gunes/tv/VodSource;

    iget-object v3, p0, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;->$item:Lcom/gunes/tv/VodItem;

    iget-object v4, p0, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;-><init>(Lcom/gunes/tv/VodDao;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodItem;Lcom/gunes/tv/VodDetailFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 899
    iget v1, p0, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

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

    .line 900
    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;->$dao:Lcom/gunes/tv/VodDao;

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;->$currentSource:Lcom/gunes/tv/VodSource;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v1

    iget-object v4, p0, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;->$item:Lcom/gunes/tv/VodItem;

    invoke-virtual {v4}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v4

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput v3, p0, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;->label:I

    invoke-static {p1, v1, v4, v5}, Lcom/gunes/tv/VodPlaybackResolverKt;->isInWatchlistForStream(Lcom/gunes/tv/VodDao;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto :goto_1

    :cond_3
    :goto_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 901
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1$1;

    iget-object v4, p0, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    const/4 v5, 0x0

    invoke-direct {v3, v4, p1, v5}, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1$1;-><init>(Lcom/gunes/tv/VodDetailFragment;ZLkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput-boolean p1, p0, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;->Z$0:Z

    iput v2, p0, Lcom/gunes/tv/VodDetailFragment$updateUiWithBasicInfo$1;->label:I

    invoke-static {v1, v3, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    :goto_1
    return-object v0

    .line 904
    :cond_4
    :goto_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
