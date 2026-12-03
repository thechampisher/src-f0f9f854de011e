.class Lorg/mozilla/geckoview/GeckoSession$8;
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
        "Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V
    .locals 0

    .line 996
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 996
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$8;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 2

    .line 1003
    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "handleMessage "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " uri="

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v0, "uri"

    invoke-virtual {p3, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const-string v1, "GeckoSession"

    invoke-static {v1, p4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1004
    const-string p4, "GeckoView:PageStart"

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_1

    .line 1005
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 1006
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    move-result-object p2

    iget-object p4, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p2, p4}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;->onDismissClipboardPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1008
    :cond_0
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p3, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;->onPageStart(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V

    return-void

    .line 1009
    :cond_1
    const-string p4, "GeckoView:PageStop"

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_2

    .line 1010
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    const-string p4, "success"

    invoke-virtual {p3, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p3

    invoke-interface {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;->onPageStop(Lorg/mozilla/geckoview/GeckoSession;Z)V

    return-void

    .line 1011
    :cond_2
    const-string p4, "GeckoView:ProgressChanged"

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_3

    .line 1012
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    const-string p4, "progress"

    invoke-virtual {p3, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p3

    invoke-interface {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;->onProgressChange(Lorg/mozilla/geckoview/GeckoSession;I)V

    return-void

    .line 1013
    :cond_3
    const-string p4, "GeckoView:SecurityChanged"

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_4

    .line 1014
    const-string p2, "identity"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    .line 1015
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    new-instance p4, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;

    invoke-direct {p4, p2}, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    invoke-interface {p1, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;->onSecurityChange(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate$SecurityInformation;)V

    return-void

    .line 1017
    :cond_4
    const-string p4, "GeckoView:StateUpdated"

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 1018
    const-string p2, "data"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    if-eqz p2, :cond_5

    .line 1020
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p3}, Lorg/mozilla/geckoview/GeckoSession;->getHistoryDelegate()Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;

    move-result-object p3

    if-nez p3, :cond_5

    .line 1021
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmStateCache(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$SessionState;

    move-result-object p3

    invoke-virtual {p3, p2}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->updateSessionState(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1022
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$fgetmStateCache(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$SessionState;

    move-result-object p3

    invoke-direct {p2, p3}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;)V

    .line 1023
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_5

    .line 1024
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$8;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p3, p2}, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;->onSessionStateChange(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$SessionState;)V

    :cond_5
    return-void
.end method
