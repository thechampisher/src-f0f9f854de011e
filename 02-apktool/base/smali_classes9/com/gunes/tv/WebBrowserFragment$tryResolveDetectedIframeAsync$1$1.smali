.class final Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WebBrowserFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.WebBrowserFragment$tryResolveDetectedIframeAsync$1$1"
    f = "WebBrowserFragment.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $candidate:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Lcom/gunes/tv/ResolvedStreamCandidate;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $capturedSessionId:J

.field final synthetic $targetTab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/WebBrowserFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/WebBrowserFragment;",
            "Lcom/gunes/tv/WebBrowserFragment$BrowserTab;",
            "J",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Lcom/gunes/tv/ResolvedStreamCandidate;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->$targetTab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iput-wide p3, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->$capturedSessionId:J

    iput-object p5, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->$candidate:Lkotlin/jvm/internal/Ref$ObjectRef;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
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

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->$targetTab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iget-wide v3, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->$capturedSessionId:J

    iget-object v5, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->$candidate:Lkotlin/jvm/internal/Ref$ObjectRef;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;-><init>(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 4505
    iget v0, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->label:I

    if-nez v0, :cond_4

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 4506
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->$targetTab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getPageSessionId()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->$capturedSessionId:J

    cmp-long p1, v0, v2

    if-eqz p1, :cond_0

    goto/16 :goto_1

    .line 4507
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$getTAG$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->$candidate:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/ResolvedStreamCandidate;

    invoke-virtual {v0}, Lcom/gunes/tv/ResolvedStreamCandidate;->getResolverId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->$candidate:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v1, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/ResolvedStreamCandidate;

    invoke-virtual {v1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x96

    invoke-static {v1, v2}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u26a1 [GeckoBrowser] Tespit edilen player iframe native pipeline ile \u00e7\u00f6z\u00fcld\u00fc ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "): "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 4508
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    .line 4509
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->$candidate:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object p1, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p1, Lcom/gunes/tv/ResolvedStreamCandidate;

    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getStreamUrl()Ljava/lang/String;

    move-result-object v2

    .line 4510
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->$candidate:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object p1, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p1, Lcom/gunes/tv/ResolvedStreamCandidate;

    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getHeaders()Ljava/util/Map;

    move-result-object v3

    .line 4511
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->$candidate:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object p1, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p1, Lcom/gunes/tv/ResolvedStreamCandidate;

    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getResolverId()Ljava/lang/String;

    move-result-object v4

    .line 4512
    iget-object v8, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->$targetTab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    const/16 v9, 0x38

    const/4 v10, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 4508
    invoke-static/range {v1 .. v10}, Lcom/gunes/tv/WebBrowserFragment;->addSniffedMedia$default(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;ILjava/lang/Object;)V

    .line 4514
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->$candidate:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object p1, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p1, Lcom/gunes/tv/ResolvedStreamCandidate;

    invoke-virtual {p1}, Lcom/gunes/tv/ResolvedStreamCandidate;->getSubtitles()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    .line 4515
    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLanguage()Ljava/lang/String;

    move-result-object v0

    iget-object v4, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->$targetTab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-static {v1, v2, v3, v0, v4}, Lcom/gunes/tv/WebBrowserFragment;->access$addSniffedSubtitle(Lcom/gunes/tv/WebBrowserFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;)V

    goto :goto_0

    .line 4517
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->$targetTab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment;->getCurrentTab()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 4518
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$tryResolveDetectedIframeAsync$1$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$updatePlayButtonState(Lcom/gunes/tv/WebBrowserFragment;)V

    .line 4520
    :cond_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 4506
    :cond_3
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 4505
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
