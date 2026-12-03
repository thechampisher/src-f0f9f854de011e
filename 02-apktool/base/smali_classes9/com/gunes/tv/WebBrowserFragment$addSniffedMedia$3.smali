.class final Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WebBrowserFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WebBrowserFragment;->addSniffedMedia(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V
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
    c = "com.gunes.tv.WebBrowserFragment$addSniffedMedia$3"
    f = "WebBrowserFragment.kt"
    i = {
        0x1
    }
    l = {
        0xf6a,
        0xf6b
    }
    m = "invokeSuspend"
    n = {
        "validation"
    }
    s = {
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $capturedSessionId:J

.field final synthetic $cleanUrl:Ljava/lang/String;

.field final synthetic $effectiveHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $media:Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

.field final synthetic $tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/WebBrowserFragment;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;JLcom/gunes/tv/WebBrowserFragment$SniffedMedia;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/gunes/tv/WebBrowserFragment;",
            "Lcom/gunes/tv/WebBrowserFragment$BrowserTab;",
            "J",
            "Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->$cleanUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->$effectiveHeaders:Ljava/util/Map;

    iput-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p4, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iput-wide p5, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->$capturedSessionId:J

    iput-object p7, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->$media:Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9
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

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->$cleanUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->$effectiveHeaders:Ljava/util/Map;

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iget-wide v5, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->$capturedSessionId:J

    iget-object v7, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->$media:Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;JLcom/gunes/tv/WebBrowserFragment$SniffedMedia;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 3945
    iget v1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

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

    .line 3946
    sget-object p1, Lcom/gunes/tv/StreamProbeValidator;->INSTANCE:Lcom/gunes/tv/StreamProbeValidator;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->$cleanUrl:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->$effectiveHeaders:Ljava/util/Map;

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput v3, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->label:I

    invoke-virtual {p1, v1, v4, v5}, Lcom/gunes/tv/StreamProbeValidator;->probeStream(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto :goto_1

    .line 3945
    :cond_3
    :goto_0
    move-object v9, p1

    check-cast v9, Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    .line 3947
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v5, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iget-wide v6, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->$capturedSessionId:J

    iget-object v8, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->$media:Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    iget-object v10, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->$cleanUrl:Ljava/lang/String;

    const/4 v11, 0x0

    invoke-direct/range {v3 .. v11}, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;-><init>(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;JLcom/gunes/tv/WebBrowserFragment$SniffedMedia;Lcom/gunes/tv/StreamProbeValidator$ValidationResult;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->label:I

    invoke-static {p1, v3, v1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    :goto_1
    return-object v0

    .line 3975
    :cond_4
    :goto_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
