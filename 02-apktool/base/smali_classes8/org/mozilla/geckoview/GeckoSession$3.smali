.class Lorg/mozilla/geckoview/GeckoSession$3;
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
        "Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public static synthetic $r8$lambda$WkxMEOyCqhSyclTyR-QsT_xqwP4(Lorg/mozilla/geckoview/GeckoSession$3;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$3;->lambda$handleMessage$1(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uD0qg4lk6VP5IhOLmmUW0X3CZ6k(Lorg/mozilla/geckoview/GeckoSession$3;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$3;->lambda$handleMessage$0(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V

    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V
    .locals 0

    .line 551
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSessionHandler;-><init>(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$handleMessage$0(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V
    .locals 1

    .line 633
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, v0, p2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onExternalResponse(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebResponse;)V

    return-void
.end method

.method private synthetic lambda$handleMessage$1(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V
    .locals 1

    .line 632
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/geckoview/GeckoSession$3;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Lorg/mozilla/geckoview/WebResponse;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$handleMessage$2(Lorg/mozilla/gecko/util/EventCallback;Ljava/lang/Throwable;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 636
    const-string p1, "Failed to create response"

    invoke-interface {p0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public bridge synthetic handleMessage(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 0

    .line 551
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$3;->handleMessage(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    return-void
.end method

.method public handleMessage(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 10

    .line 558
    const-string v0, "GeckoView:ContentCrash"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 559
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->close()V

    .line 560
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onCrash(Lorg/mozilla/geckoview/GeckoSession;)V

    return-void

    .line 561
    :cond_0
    const-string v0, "GeckoView:ContentKill"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 562
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->close()V

    .line 563
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onKill(Lorg/mozilla/geckoview/GeckoSession;)V

    return-void

    .line 564
    :cond_1
    const-string v0, "GeckoView:ContextMenu"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "title"

    if-eqz v0, :cond_2

    .line 565
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;

    const-string p2, "baseUri"

    .line 567
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo p2, "uri"

    .line 568
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 569
    invoke-virtual {p3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string p2, "alt"

    .line 570
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string p2, "elementType"

    .line 571
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string p2, "elementSrc"

    .line 572
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string p2, "textContent"

    .line 573
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct/range {v2 .. v9}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 575
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    const-string p4, "screenX"

    .line 576
    invoke-virtual {p3, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p4

    const-string v0, "screenY"

    invoke-virtual {p3, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p3

    .line 575
    invoke-interface {p1, p2, p4, p3, v2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onContextMenu(Lorg/mozilla/geckoview/GeckoSession;IILorg/mozilla/geckoview/GeckoSession$ContentDelegate$ContextElement;)V

    return-void

    .line 578
    :cond_2
    const-string v0, "GeckoView:DOMMetaViewportFit"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 579
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    const-string/jumbo p4, "viewportfit"

    invoke-virtual {p3, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onMetaViewportFitChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V

    return-void

    .line 580
    :cond_3
    const-string v0, "GeckoView:PageTitleChanged"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 581
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onTitleChange(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V

    return-void

    .line 582
    :cond_4
    const-string v0, "GeckoView:FocusRequest"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 583
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onFocusRequest(Lorg/mozilla/geckoview/GeckoSession;)V

    return-void

    .line 584
    :cond_5
    const-string v0, "GeckoView:DOMWindowClose"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 585
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    move-result-object p2

    if-eqz p2, :cond_6

    .line 586
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    move-result-object p2

    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p2, p3}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;->onDismissClipboardPermissionRequest(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 588
    :cond_6
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onCloseRequest(Lorg/mozilla/geckoview/GeckoSession;)V

    return-void

    .line 589
    :cond_7
    const-string v0, "GeckoView:FullScreenEnter"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 590
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    const/4 p3, 0x1

    invoke-interface {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onFullScreen(Lorg/mozilla/geckoview/GeckoSession;Z)V

    return-void

    .line 591
    :cond_8
    const-string v0, "GeckoView:FullScreenExit"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 592
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    const/4 p3, 0x0

    invoke-interface {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onFullScreen(Lorg/mozilla/geckoview/GeckoSession;Z)V

    return-void

    .line 593
    :cond_9
    const-string v0, "GeckoView:WebAppManifest"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 594
    const-string p2, "manifest"

    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    if-nez p2, :cond_a

    goto/16 :goto_0

    .line 600
    :cond_a
    :try_start_0
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    .line 601
    invoke-virtual {p2}, Lorg/mozilla/gecko/util/GeckoBundle;->toJSONObject()Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoSession;->-$$Nest$smfixupWebAppManifest(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p2

    .line 600
    invoke-interface {p1, p3, p2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onWebAppManifest(Lorg/mozilla/geckoview/GeckoSession;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 603
    const-string p2, "GeckoSession"

    const-string p3, "Failed to convert web app manifest to JSON"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_0

    .line 605
    :cond_b
    const-string v0, "GeckoView:FirstContentfulPaint"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 606
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onFirstContentfulPaint(Lorg/mozilla/geckoview/GeckoSession;)V

    return-void

    .line 607
    :cond_c
    const-string v0, "GeckoView:PaintStatusReset"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 608
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onPaintStatusReset(Lorg/mozilla/geckoview/GeckoSession;)V

    return-void

    .line 609
    :cond_d
    const-string v0, "GeckoView:PreviewImage"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 610
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    const-string p4, "previewImageUrl"

    invoke-virtual {p3, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onPreviewImage(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;)V

    return-void

    .line 611
    :cond_e
    const-string v0, "GeckoView:CookieBannerEvent:Detected"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 612
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onCookieBannerDetected(Lorg/mozilla/geckoview/GeckoSession;)V

    return-void

    .line 613
    :cond_f
    const-string v0, "GeckoView:CookieBannerEvent:Handled"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 614
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, p2}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onCookieBannerHandled(Lorg/mozilla/geckoview/GeckoSession;)V

    return-void

    .line 615
    :cond_10
    const-string v0, "GeckoView:SavePdf"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_12

    .line 616
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$3;->this$0:Lorg/mozilla/geckoview/GeckoSession;

    const-string/jumbo p2, "url"

    .line 619
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string p2, "filename"

    .line 620
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string p2, "originalUrl"

    .line 621
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string p2, "skipConfirmation"

    .line 622
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    const-string p2, "requestExternalApp"

    .line 623
    invoke-virtual {p3, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    .line 617
    invoke-static/range {v0 .. v5}, Lorg/mozilla/geckoview/SessionPdfFileSaver;->createResponse(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    if-nez p2, :cond_11

    if-eqz p4, :cond_12

    .line 626
    const-string p1, "Failed to create response"

    invoke-interface {p4, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    return-void

    .line 630
    :cond_11
    new-instance p3, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p1}, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/GeckoSession$3;Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;)V

    new-instance p1, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda1;

    invoke-direct {p1, p4}, Lorg/mozilla/geckoview/GeckoSession$3$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/gecko/util/EventCallback;)V

    invoke-virtual {p2, p3, p1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    :cond_12
    :goto_0
    return-void
.end method
