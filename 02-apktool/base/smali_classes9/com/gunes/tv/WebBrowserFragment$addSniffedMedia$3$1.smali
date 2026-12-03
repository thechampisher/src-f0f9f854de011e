.class final Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "WebBrowserFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.WebBrowserFragment$addSniffedMedia$3$1"
    f = "WebBrowserFragment.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $capturedSessionId:J

.field final synthetic $cleanUrl:Ljava/lang/String;

.field final synthetic $media:Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

.field final synthetic $tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

.field final synthetic $validation:Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/WebBrowserFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;JLcom/gunes/tv/WebBrowserFragment$SniffedMedia;Lcom/gunes/tv/StreamProbeValidator$ValidationResult;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/WebBrowserFragment;",
            "Lcom/gunes/tv/WebBrowserFragment$BrowserTab;",
            "J",
            "Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;",
            "Lcom/gunes/tv/StreamProbeValidator$ValidationResult;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iput-object p2, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iput-wide p3, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$capturedSessionId:J

    iput-object p5, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$media:Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    iput-object p6, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$validation:Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    iput-object p7, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$cleanUrl:Ljava/lang/String;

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

    new-instance v0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    iget-object v2, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iget-wide v3, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$capturedSessionId:J

    iget-object v5, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$media:Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    iget-object v6, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$validation:Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    iget-object v7, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$cleanUrl:Ljava/lang/String;

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;-><init>(Lcom/gunes/tv/WebBrowserFragment;Lcom/gunes/tv/WebBrowserFragment$BrowserTab;JLcom/gunes/tv/WebBrowserFragment$SniffedMedia;Lcom/gunes/tv/StreamProbeValidator$ValidationResult;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 3947
    iget v0, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->label:I

    if-nez v0, :cond_8

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 3948
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getPageSessionId()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$capturedSessionId:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_7

    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getSniffedVideos()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$media:Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 3949
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$validation:Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    .line 3950
    instance-of v0, p1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidVod;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 3951
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$media:Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    invoke-virtual {p1, v2}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->setValidated(Z)V

    .line 3952
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$media:Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    invoke-virtual {p1, v2}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->setLikelyMainContent(Z)V

    .line 3953
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$media:Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    invoke-virtual {p1, v1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->setAdOrPreview(Z)V

    .line 3954
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$media:Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->getDurationSec()I

    move-result p1

    if-gtz p1, :cond_1

    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$validation:Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    check-cast p1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidVod;

    invoke-virtual {p1}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidVod;->getDurationSec()D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double p1, v0, v2

    if-lez p1, :cond_1

    .line 3955
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$media:Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$validation:Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    check-cast v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidVod;

    invoke-virtual {v0}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidVod;->getDurationSec()D

    move-result-wide v0

    double-to-int v0, v0

    invoke-virtual {p1, v0}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->setDurationSec(I)V

    .line 3957
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment;->getCurrentTab()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$updatePlayButtonState(Lcom/gunes/tv/WebBrowserFragment;)V

    goto/16 :goto_0

    .line 3959
    :cond_2
    instance-of v0, p1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidLive;

    if-eqz v0, :cond_3

    .line 3960
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$media:Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    invoke-virtual {p1, v2}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->setValidated(Z)V

    .line 3961
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$media:Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    invoke-virtual {p1, v2}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->setLikelyMainContent(Z)V

    .line 3962
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$media:Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    invoke-virtual {p1, v1}, Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;->setAdOrPreview(Z)V

    .line 3963
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment;->getCurrentTab()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$updatePlayButtonState(Lcom/gunes/tv/WebBrowserFragment;)V

    goto :goto_0

    .line 3965
    :cond_3
    instance-of v0, p1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;

    if-eqz v0, :cond_4

    .line 3966
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$getTAG$p(Lcom/gunes/tv/WebBrowserFragment;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$validation:Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    check-cast v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;

    invoke-virtual {v0}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;->getReason()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$cleanUrl:Ljava/lang/String;

    const/16 v2, 0x78

    invoke-static {v1, v2}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\ud83d\udeab [GeckoBrowser Probe Reddedildi] "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3967
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    invoke-virtual {p1}, Lcom/gunes/tv/WebBrowserFragment$BrowserTab;->getSniffedVideos()Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$media:Lcom/gunes/tv/WebBrowserFragment$SniffedMedia;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 3968
    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->$tab:Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    iget-object v0, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/WebBrowserFragment;->getCurrentTab()Lcom/gunes/tv/WebBrowserFragment$BrowserTab;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/gunes/tv/WebBrowserFragment$addSniffedMedia$3$1;->this$0:Lcom/gunes/tv/WebBrowserFragment;

    invoke-static {p1}, Lcom/gunes/tv/WebBrowserFragment;->access$updatePlayButtonState(Lcom/gunes/tv/WebBrowserFragment;)V

    goto :goto_0

    .line 3970
    :cond_4
    instance-of p1, p1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Indeterminate;

    if-eqz p1, :cond_6

    .line 3974
    :cond_5
    :goto_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 3949
    :cond_6
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 3948
    :cond_7
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 3947
    :cond_8
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
