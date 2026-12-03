.class Lorg/mozilla/geckoview/GeckoSession$2;
.super Lorg/mozilla/geckoview/GeckoSessionHandler;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/geckoview/GeckoSessionHandler<",
        "Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V
    .locals 0

    .line 453
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$0(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Boolean;)V
    .locals 0

    .line 474
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$1(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    const/4 p1, 0x0

    .line 475
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$2(Lorg/mozilla/gecko/util/EventCallback;[Z)V
    .locals 0

    .line 487
    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$3(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    .line 488
    const-string p1, "Failed to fetch visited statuses for URIs"

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 453
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$2;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 4

    .line 460
    const-string v0, "GeckoView:OnVisited"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 461
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    const-string/jumbo v0, "url"

    .line 464
    invoke-virtual {p3, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "lastVisitedURL"

    .line 465
    invoke-virtual {p3, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "flags"

    .line 466
    invoke-virtual {p3, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p3

    .line 462
    invoke-interface {p1, p2, v0, v2, p3}, Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;->onVisited(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;I)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    if-nez p1, :cond_0

    .line 469
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p4, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    return-void

    .line 473
    :cond_0
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$2$$ExternalSyntheticLambda0;

    invoke-direct {p2, p4}, Lorg/mozilla/geckoview/GeckoSession$2$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    new-instance p3, Lorg/mozilla/geckoview/GeckoSession$2$$ExternalSyntheticLambda1;

    invoke-direct {p3, p4}, Lorg/mozilla/geckoview/GeckoSession$2$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    return-void

    .line 476
    :cond_1
    const-string v0, "GeckoView:GetVisited"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 477
    const-string/jumbo p2, "urls"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 479
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p3, p2}, Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;->getVisited(Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    if-nez p1, :cond_2

    const/4 p1, 0x0

    .line 482
    invoke-interface {p4, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    return-void

    .line 486
    :cond_2
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$2$$ExternalSyntheticLambda2;

    invoke-direct {p2, p4}, Lorg/mozilla/geckoview/GeckoSession$2$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    new-instance p3, Lorg/mozilla/geckoview/GeckoSession$2$$ExternalSyntheticLambda3;

    invoke-direct {p3, p4}, Lorg/mozilla/geckoview/GeckoSession$2$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    return-void

    .line 489
    :cond_3
    const-string p4, "GeckoView:StateUpdated"

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 491
    const-string p2, "data"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    if-nez p2, :cond_4

    goto/16 :goto_0

    .line 496
    :cond_4
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmStateCache(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$SessionState;

    move-result-object p3

    invoke-virtual {p3}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->size()I

    move-result p3

    .line 497
    iget-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p4}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmStateCache(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$SessionState;

    move-result-object p4

    invoke-virtual {p4, p2}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->updateSessionState(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 499
    iget-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p4}, Lorg/mozilla/geckoview/GeckoSession;->getProgressDelegate()Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;

    move-result-object p4

    if-eqz p4, :cond_5

    .line 501
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {v2}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmStateCache(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$SessionState;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;)V

    .line 502
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    .line 503
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p4, v2, v0}, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;->onSessionStateChange(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$SessionState;)V

    .line 507
    :cond_5
    const-string p4, "historychange"

    invoke-virtual {p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    if-eqz p2, :cond_6

    .line 508
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    iget-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p4}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmStateCache(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$SessionState;

    move-result-object p4

    invoke-direct {p2, p4}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;)V

    .line 510
    iget-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p4, p2}, Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;->onHistoryStateChange(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryList;)V

    const/4 p1, 0x1

    if-le p3, p1, :cond_6

    .line 516
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->size()I

    move-result p2

    if-ne p2, p1, :cond_6

    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmNavigationHandler(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSessionHandler;

    move-result-object p1

    .line 517
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 518
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmNavigationHandler(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSessionHandler;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2, v1}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onCanGoForward(Lorg/mozilla/geckoview/GeckoSession;Z)V

    .line 519
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmNavigationHandler(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSessionHandler;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$2;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2, v1}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onCanGoBack(Lorg/mozilla/geckoview/GeckoSession;Z)V

    :cond_6
    :goto_0
    return-void
.end method
