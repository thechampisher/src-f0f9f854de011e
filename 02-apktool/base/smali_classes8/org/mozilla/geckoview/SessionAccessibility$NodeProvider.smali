.class final Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;
.super Landroid/view/accessibility/AccessibilityNodeProvider;
.source "SessionAccessibility.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/SessionAccessibility;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "NodeProvider"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/SessionAccessibility;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/SessionAccessibility;)V
    .locals 0

    .line 171
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-direct {p0}, Landroid/view/accessibility/AccessibilityNodeProvider;-><init>()V

    return-void
.end method

.method private getNodeFromGecko(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 4

    .line 357
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 358
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain(Landroid/view/View;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 359
    iget-object v1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v1, v1, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v1, p1, v0}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->getNodeInfo(ILandroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 363
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    .line 364
    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInParent(Landroid/graphics/Rect;)V

    .line 366
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 367
    iget-object v2, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v2, v2, Lorg/mozilla/geckoview/SessionAccessibility;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/GeckoSession;->getClientToScreenMatrix(Landroid/graphics/Matrix;)V

    const/4 v2, 0x2

    .line 368
    new-array v2, v2, [F

    .line 369
    invoke-virtual {v1, v2}, Landroid/graphics/Matrix;->mapPoints([F)V

    const/4 v1, 0x0

    .line 370
    aget v1, v2, v1

    float-to-int v1, v1

    const/4 v3, 0x1

    aget v2, v2, v3

    float-to-int v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Rect;->offset(II)V

    .line 371
    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInScreen(Landroid/graphics/Rect;)V

    return-object v0
.end method


# virtual methods
.method public createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 2

    .line 175
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmAttached(Lorg/mozilla/geckoview/SessionAccessibility;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 176
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->getNodeFromGecko(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    .line 180
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to retrieve accessible node virtualDescendantId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " mAttached="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {p1}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmAttached(Lorg/mozilla/geckoview/SessionAccessibility;)Z

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GeckoAccessibility"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {p1}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object p1

    const/4 v0, -0x1

    invoke-static {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain(Landroid/view/View;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    .line 187
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 189
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 191
    :cond_1
    const-string v0, "android.webkit.WebView"

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    return-object p1

    :cond_2
    return-object v0
.end method

.method public findFocus(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 342
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmAccessibilityFocusedNode(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result v0

    if-eqz v0, :cond_2

    .line 343
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {p1}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmAccessibilityFocusedNode(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    return-object p1

    .line 347
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmFocusedNode(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result v0

    if-eqz v0, :cond_2

    .line 348
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {p1}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmFocusedNode(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    return-object p1

    .line 353
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroid/view/accessibility/AccessibilityNodeProvider;->findFocus(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    return-object p1
.end method

.method public performAction(IILandroid/os/Bundle;)Z
    .locals 9

    .line 202
    const-string v3, "ACTION_ARGUMENT_HTML_ELEMENT_STRING"

    const-string v4, ""

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/4 v7, 0x0

    const/4 v8, 0x1

    sparse-switch p2, :sswitch_data_0

    .line 335
    iget-object v1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v1}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result v0

    return v0

    :sswitch_0
    if-nez p3, :cond_0

    return v7

    .line 327
    :cond_0
    const-string v0, "ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE"

    .line 328
    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 329
    iget-object v2, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v2}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmAttached(Lorg/mozilla/geckoview/SessionAccessibility;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 330
    iget-object v2, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v2, v2, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v2, p1, v0}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->setText(ILjava/lang/String;)V

    :cond_1
    return v8

    :sswitch_1
    if-nez p3, :cond_2

    return v7

    .line 308
    :cond_2
    const-string v0, "ACTION_ARGUMENT_SELECTION_START_INT"

    .line 309
    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 310
    const-string v3, "ACTION_ARGUMENT_SELECTION_END_INT"

    .line 311
    invoke-virtual {p3, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 312
    iget-object v3, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v3, v3, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v3, p1, v0, v2}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->setSelection(III)V

    return v8

    .line 315
    :sswitch_2
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->cut(I)V

    return v8

    .line 321
    :sswitch_3
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->paste(I)V

    return v8

    .line 318
    :sswitch_4
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->copy(I)V

    return v8

    :sswitch_5
    if-ne p1, v6, :cond_3

    .line 242
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 243
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    .line 245
    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->zero()Lorg/mozilla/geckoview/ScreenLength;

    move-result-object v1

    const-wide v2, -0x4016666666666666L    # -0.8

    .line 246
    invoke-static {v2, v3}, Lorg/mozilla/geckoview/ScreenLength;->fromVisualViewportHeight(D)Lorg/mozilla/geckoview/ScreenLength;

    move-result-object v2

    .line 244
    invoke-virtual {v0, v1, v2, v8}, Lorg/mozilla/geckoview/PanZoomController;->scrollBy(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V

    :cond_3
    return v8

    :sswitch_6
    if-ne p1, v6, :cond_4

    .line 228
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 229
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;

    move-result-object v0

    .line 231
    invoke-static {}, Lorg/mozilla/geckoview/ScreenLength;->zero()Lorg/mozilla/geckoview/ScreenLength;

    move-result-object v1

    const-wide v2, 0x3fe999999999999aL    # 0.8

    .line 232
    invoke-static {v2, v3}, Lorg/mozilla/geckoview/ScreenLength;->fromVisualViewportHeight(D)Lorg/mozilla/geckoview/ScreenLength;

    move-result-object v2

    .line 230
    invoke-virtual {v0, v1, v2, v8}, Lorg/mozilla/geckoview/PanZoomController;->scrollBy(Lorg/mozilla/geckoview/ScreenLength;Lorg/mozilla/geckoview/ScreenLength;I)V

    :cond_4
    return v8

    .line 266
    :sswitch_7
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$mrequestViewFocus(Lorg/mozilla/geckoview/SessionAccessibility;)V

    .line 267
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    if-eqz p3, :cond_5

    .line 270
    invoke-virtual {p3, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 267
    :cond_5
    invoke-static {v0, p1, v4, v7, v7}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$mpivot(Lorg/mozilla/geckoview/SessionAccessibility;ILjava/lang/String;ZZ)Z

    move-result v0

    return v0

    .line 257
    :sswitch_8
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$mrequestViewFocus(Lorg/mozilla/geckoview/SessionAccessibility;)V

    .line 258
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    if-eqz p3, :cond_6

    .line 261
    invoke-virtual {p3, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 258
    :cond_6
    invoke-static {v0, p1, v4, v8, v7}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$mpivot(Lorg/mozilla/geckoview/SessionAccessibility;ILjava/lang/String;ZZ)Z

    move-result v0

    return v0

    :sswitch_9
    if-nez p3, :cond_7

    return v7

    .line 288
    :cond_7
    const-string v3, "ACTION_ARGUMENT_MOVEMENT_GRANULARITY_INT"

    .line 289
    invoke-virtual {p3, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const v4, -0x10642ac0

    if-gt v3, v4, :cond_8

    .line 293
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->click(I)V

    goto :goto_1

    :cond_8
    if-lez v3, :cond_a

    .line 295
    const-string v4, "ACTION_ARGUMENT_EXTEND_SELECTION_BOOLEAN"

    .line 296
    invoke-virtual {p3, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v6

    const/16 v2, 0x100

    if-ne p2, v2, :cond_9

    move v5, v8

    goto :goto_0

    :cond_9
    move v5, v7

    .line 300
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    iget-object v2, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v2}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmStartOffset(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result v2

    iget-object v4, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v4}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmEndOffset(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result v4

    move v1, v3

    move v3, v2

    move v2, v1

    move v1, p1

    invoke-virtual/range {v0 .. v6}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->navigateText(IIIIZZ)Z

    move-result v0

    return v0

    :cond_a
    :goto_1
    return v8

    .line 204
    :sswitch_a
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    const/high16 v2, 0x10000

    invoke-virtual {v0, v2, p1, v6, v5}, Lorg/mozilla/geckoview/SessionAccessibility;->sendEvent(IIILorg/mozilla/gecko/util/GeckoBundle;)V

    return v8

    .line 211
    :sswitch_b
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    if-ne p1, v6, :cond_b

    const/16 v6, 0xf

    :cond_b
    const v2, 0x8000

    invoke-virtual {v0, v2, p1, v6, v5}, Lorg/mozilla/geckoview/SessionAccessibility;->sendEvent(IIILorg/mozilla/gecko/util/GeckoBundle;)V

    :sswitch_c
    return v8

    .line 220
    :sswitch_d
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->click(I)V

    return v8

    .line 254
    :sswitch_e
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v0, v0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->click(I)V

    return v8

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_e
        0x10 -> :sswitch_d
        0x20 -> :sswitch_c
        0x40 -> :sswitch_b
        0x80 -> :sswitch_a
        0x100 -> :sswitch_9
        0x200 -> :sswitch_9
        0x400 -> :sswitch_8
        0x800 -> :sswitch_7
        0x1000 -> :sswitch_6
        0x2000 -> :sswitch_5
        0x4000 -> :sswitch_4
        0x8000 -> :sswitch_3
        0x10000 -> :sswitch_2
        0x20000 -> :sswitch_1
        0x40000 -> :sswitch_d
        0x80000 -> :sswitch_d
        0x200000 -> :sswitch_0
    .end sparse-switch
.end method
