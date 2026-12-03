.class final Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WebBrowserFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WebBrowserFragment;->triggerResolvedDownload(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)V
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
    c = "com.gunes.tv.WebBrowserFragment$triggerResolvedDownload$1"
    f = "WebBrowserFragment.kt"
    i = {}
    l = {
        0x12ff
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $act:Landroidx/fragment/app/FragmentActivity;

.field final synthetic $cleanTitle:Ljava/lang/String;

.field final synthetic $combinedSubtitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $ctx:Landroid/content/Context;

.field final synthetic $headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $lower:Ljava/lang/String;

.field final synthetic $poster:Ljava/lang/String;

.field final synthetic $rawUrl:Ljava/lang/String;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/WebBrowserFragment;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/WebBrowserFragment;Landroidx/fragment/app/FragmentActivity;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/gunes/tv/WebBrowserFragment;",
            "Landroidx/fragment/app/FragmentActivity;",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$lower:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$rawUrl:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$headers:Ljava/util/Map;

    iput-object p4, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p5, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$act:Landroidx/fragment/app/FragmentActivity;

    iput-object p6, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$ctx:Landroid/content/Context;

    iput-object p7, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$cleanTitle:Ljava/lang/String;

    iput-object p8, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$combinedSubtitles:Ljava/util/List;

    iput-object p9, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$poster:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p10}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 11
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

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$lower:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$rawUrl:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$headers:Ljava/util/Map;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v5, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$act:Landroidx/fragment/app/FragmentActivity;

    iget-object v6, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$ctx:Landroid/content/Context;

    iget-object v7, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$cleanTitle:Ljava/lang/String;

    iget-object v8, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$combinedSubtitles:Ljava/util/List;

    iget-object v9, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$poster:Ljava/lang/String;

    move-object v10, p2

    invoke-direct/range {v0 .. v10}, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/WebBrowserFragment;Landroidx/fragment/app/FragmentActivity;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 4862
    iget v1, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->label:I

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

    .line 4863
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1$finalUrl$1;

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$lower:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$rawUrl:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$headers:Ljava/util/Map;

    const/4 v6, 0x0

    invoke-direct {v1, v3, v4, v5, v6}, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1$finalUrl$1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->label:I

    invoke-static {p1, v1, v3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    .line 4862
    :cond_2
    :goto_0
    move-object v7, p1

    check-cast v7, Ljava/lang/String;

    .line 4878
    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$act:Landroidx/fragment/app/FragmentActivity;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$ctx:Landroid/content/Context;

    iget-object v3, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$cleanTitle:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$combinedSubtitles:Ljava/util/List;

    iget-object v5, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$headers:Ljava/util/Map;

    iget-object v6, p0, Lcom/gunes/tv/WebBrowserFragment$triggerResolvedDownload$1;->$poster:Ljava/lang/String;

    invoke-static/range {v0 .. v7}, Lcom/gunes/tv/WebBrowserFragment;->access$triggerResolvedDownload$dispatchDownload(Lcom/gunes/tv/WebBrowserFragment;Landroidx/fragment/app/FragmentActivity;Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    .line 4879
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
