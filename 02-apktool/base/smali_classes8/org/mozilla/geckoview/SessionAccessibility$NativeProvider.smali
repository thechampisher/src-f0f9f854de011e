.class final Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;
.super Lorg/mozilla/gecko/mozglue/JNIObject;
.source "SessionAccessibility.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/SessionAccessibility;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "NativeProvider"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/mozilla/geckoview/SessionAccessibility;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/SessionAccessibility;)V
    .locals 0

    .line 649
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-direct {p0}, Lorg/mozilla/gecko/mozglue/JNIObject;-><init>()V

    return-void
.end method

.method private populateNodeCollectionInfo(Landroid/view/accessibility/AccessibilityNodeInfo;IIIZ)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 869
    invoke-static {p2, p3, p5, p4}, Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;->obtain(IIZI)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;

    move-result-object p2

    .line 870
    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCollectionInfo(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;)V

    return-void
.end method

.method private populateNodeCollectionItemInfo(Landroid/view/accessibility/AccessibilityNodeInfo;IIII)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    const/4 v0, 0x0

    .line 857
    invoke-static {p2, p3, p4, p5, v0}, Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;->obtain(IIIIZ)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;

    move-result-object p2

    .line 858
    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCollectionItemInfo(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;)V

    return-void
.end method

.method private populateNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;II[III[ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 17
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p4

    move/from16 v4, p5

    move-object/from16 v5, p8

    move-object/from16 v6, p9

    move-object/from16 v7, p10

    move-object/from16 v8, p11

    move-object/from16 v9, p12

    move/from16 v10, p14

    .line 723
    iget-object v11, v0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v11}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object v11

    if-nez v11, :cond_0

    return-void

    :cond_0
    const/4 v11, -0x1

    const/4 v12, 0x0

    const/4 v13, 0x1

    if-ne v2, v11, :cond_1

    move v11, v13

    goto :goto_0

    :cond_1
    move v11, v12

    :goto_0
    if-eqz v11, :cond_3

    .line 729
    iget-object v14, v0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v14}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object v14

    invoke-virtual {v14}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v14

    if-eqz v14, :cond_2

    .line 731
    iget-object v14, v0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v14}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object v14

    invoke-virtual {v14, v1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    :cond_2
    const/16 v14, 0x2000

    .line 733
    invoke-virtual {v1, v14}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    const/16 v14, 0x1000

    .line 734
    invoke-virtual {v1, v14}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    goto :goto_1

    .line 736
    :cond_3
    iget-object v14, v0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v14}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object v14

    move/from16 v15, p3

    invoke-virtual {v1, v14, v15}, Landroid/view/accessibility/AccessibilityNodeInfo;->setParent(Landroid/view/View;I)V

    .line 740
    :goto_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v14

    invoke-virtual {v14}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Landroid/view/accessibility/AccessibilityNodeInfo;->setPackageName(Ljava/lang/CharSequence;)V

    .line 741
    invoke-static/range {p6 .. p6}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$smgetClassName(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v1, v14}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    if-eqz v5, :cond_4

    .line 744
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    if-eqz v6, :cond_5

    .line 748
    invoke-virtual {v1, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_5
    const/16 v5, 0x400

    .line 752
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    const/16 v5, 0x800

    .line 753
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    const/16 v5, 0x200

    .line 754
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    const/16 v5, 0x100

    .line 755
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    const/16 v5, 0xf

    .line 756
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setMovementGranularities(I)V

    and-int/lit8 v5, v4, 0x8

    if-eqz v5, :cond_6

    const/16 v6, 0x10

    .line 762
    invoke-virtual {v1, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    :cond_6
    and-int/lit8 v6, v4, 0x2

    if-eqz v6, :cond_7

    move v6, v13

    goto :goto_2

    :cond_7
    move v6, v12

    .line 766
    :goto_2
    invoke-virtual {v1, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCheckable(Z)V

    and-int/lit8 v6, v4, 0x4

    if-eqz v6, :cond_8

    move v6, v13

    goto :goto_3

    :cond_8
    move v6, v12

    .line 767
    :goto_3
    invoke-virtual {v1, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setChecked(Z)V

    if-eqz v5, :cond_9

    move v5, v13

    goto :goto_4

    :cond_9
    move v5, v12

    .line 768
    :goto_4
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClickable(Z)V

    and-int/lit16 v5, v4, 0x80

    if-eqz v5, :cond_a

    move v5, v13

    goto :goto_5

    :cond_a
    move v5, v12

    .line 769
    :goto_5
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setEnabled(Z)V

    and-int/lit16 v5, v4, 0x100

    if-eqz v5, :cond_b

    move v5, v13

    goto :goto_6

    :cond_b
    move v5, v12

    .line 770
    :goto_6
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setFocusable(Z)V

    and-int/lit16 v5, v4, 0x400

    if-eqz v5, :cond_c

    move v5, v13

    goto :goto_7

    :cond_c
    move v5, v12

    .line 771
    :goto_7
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setLongClickable(Z)V

    and-int/lit16 v5, v4, 0x1000

    if-eqz v5, :cond_d

    move v5, v13

    goto :goto_8

    :cond_d
    move v5, v12

    .line 772
    :goto_8
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setPassword(Z)V

    and-int/lit16 v5, v4, 0x2000

    if-eqz v5, :cond_e

    move v5, v13

    goto :goto_9

    :cond_e
    move v5, v12

    .line 773
    :goto_9
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setScrollable(Z)V

    and-int/lit16 v5, v4, 0x4000

    if-eqz v5, :cond_f

    move v5, v13

    goto :goto_a

    :cond_f
    move v5, v12

    .line 774
    :goto_a
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSelected(Z)V

    const v5, 0x8000

    and-int v6, v4, v5

    if-eqz v6, :cond_10

    move v6, v13

    goto :goto_b

    :cond_10
    move v6, v12

    .line 775
    :goto_b
    invoke-virtual {v1, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setVisibleToUser(Z)V

    .line 780
    iget-object v6, v0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v6}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmAccessibilityFocusedNode(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result v6

    if-ne v6, v2, :cond_11

    const/16 v6, 0x80

    .line 781
    invoke-virtual {v1, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 782
    invoke-virtual {v1, v13}, Landroid/view/accessibility/AccessibilityNodeInfo;->setAccessibilityFocused(Z)V

    goto :goto_c

    :cond_11
    const/16 v6, 0x40

    .line 784
    invoke-virtual {v1, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 786
    :goto_c
    iget-object v6, v0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v6}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmFocusedNode(Lorg/mozilla/geckoview/SessionAccessibility;)I

    move-result v6

    if-ne v6, v2, :cond_12

    move v2, v13

    goto :goto_d

    :cond_12
    move v2, v12

    :goto_d
    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setFocused(Z)V

    .line 788
    new-instance v2, Landroid/graphics/Rect;

    aget v6, p7, v12

    aget v14, p7, v13

    const/4 v15, 0x2

    aget v15, p7, v15

    const/16 v16, 0x3

    aget v12, p7, v16

    invoke-direct {v2, v6, v14, v15, v12}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 789
    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInParent(Landroid/graphics/Rect;)V

    .line 791
    array-length v2, v3

    const/4 v6, 0x0

    :goto_e
    if-ge v6, v2, :cond_13

    aget v12, v3, v6

    .line 792
    iget-object v14, v0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v14}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;

    move-result-object v14

    invoke-virtual {v1, v14, v12}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/view/View;I)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_e

    :cond_13
    move-object/from16 v6, p13

    .line 795
    invoke-virtual {v1, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setViewIdResourceName(Ljava/lang/String;)V

    and-int/lit8 v2, v4, 0x40

    const/high16 v3, 0x20000

    if-eqz v2, :cond_14

    .line 798
    invoke-virtual {v1, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    const/high16 v2, 0x10000

    .line 799
    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    const/16 v2, 0x4000

    .line 800
    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 801
    invoke-virtual {v1, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 802
    invoke-virtual {v1, v13}, Landroid/view/accessibility/AccessibilityNodeInfo;->setEditable(Z)V

    :cond_14
    and-int/lit16 v2, v4, 0x800

    if-eqz v2, :cond_15

    move v2, v13

    goto :goto_f

    :cond_15
    const/4 v2, 0x0

    .line 805
    :goto_f
    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setMultiLine(Z)V

    and-int/lit8 v2, v4, 0x10

    if-eqz v2, :cond_16

    move v2, v13

    goto :goto_10

    :cond_16
    const/4 v2, 0x0

    .line 806
    :goto_10
    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContentInvalid(Z)V

    .line 809
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    if-eqz v7, :cond_17

    .line 811
    const-string v5, "AccessibilityNodeInfo.hint"

    invoke-virtual {v2, v5, v7}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 812
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1a

    if-lt v5, v6, :cond_17

    .line 813
    invoke-static {v1, v7}, Landroidx/media3/common/C$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/CharSequence;)V

    :cond_17
    if-eqz v8, :cond_18

    .line 817
    const-string v5, "AccessibilityNodeInfo.geckoRole"

    invoke-virtual {v2, v5, v8}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    :cond_18
    if-eqz v9, :cond_19

    .line 820
    const-string v5, "AccessibilityNodeInfo.roleDescription"

    invoke-virtual {v2, v5, v9}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    :cond_19
    if-eqz v11, :cond_1a

    .line 825
    const-string v5, ","

    invoke-static {}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$sfgetsHtmlGranularities()[Ljava/lang/String;

    move-result-object v6

    .line 826
    invoke-static {v5, v6}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 825
    const-string v6, "ACTION_ARGUMENT_HTML_ELEMENT_STRING_VALUES"

    invoke-virtual {v2, v6, v5}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    :cond_1a
    if-eqz v10, :cond_1b

    .line 830
    invoke-virtual {v1, v10}, Landroid/view/accessibility/AccessibilityNodeInfo;->setInputType(I)V

    :cond_1b
    and-int v2, v4, v3

    if-eqz v2, :cond_1d

    const/high16 v2, 0x40000

    and-int/2addr v2, v4

    if-eqz v2, :cond_1c

    .line 835
    sget-object v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_EXPAND:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->removeAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)Z

    .line 836
    sget-object v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_COLLAPSE:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    goto :goto_11

    .line 838
    :cond_1c
    sget-object v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_COLLAPSE:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->removeAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)Z

    .line 839
    sget-object v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_EXPAND:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    :cond_1d
    :goto_11
    and-int/lit8 v2, v4, 0x20

    if-eqz v2, :cond_1e

    move v12, v13

    goto :goto_12

    :cond_1e
    const/4 v12, 0x0

    .line 845
    :goto_12
    invoke-virtual {v1, v12}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContextClickable(Z)V

    return-void
.end method

.method private populateNodeRangeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;IFFF)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 880
    invoke-static {p2, p3, p4, p5}, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;->obtain(IFFF)Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;

    move-result-object p2

    .line 881
    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setRangeInfo(Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;)V

    return-void
.end method

.method private sendEventNative(IIILorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
        stubName = "SendEvent"
    .end annotation

    .line 698
    new-instance v0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider$1;-><init>(Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;IIILorg/mozilla/gecko/util/GeckoBundle;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private setAttached(Z)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
    .end annotation

    .line 652
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->this$0:Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/SessionAccessibility;->-$$Nest$fputmAttached(Lorg/mozilla/geckoview/SessionAccessibility;Z)V

    return-void
.end method


# virtual methods
.method public native click(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public native copy(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public native cut(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method protected disposeNative()V
    .locals 1

    .line 658
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public native exploreByTouch(IFF)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public native getNodeClassName(I)I
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "current"
    .end annotation
.end method

.method public native getNodeInfo(ILandroid/view/accessibility/AccessibilityNodeInfo;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "current"
    .end annotation
.end method

.method public native navigateText(IIIIZZ)Z
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "current"
    .end annotation
.end method

.method public native paste(I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public native pivotNative(IIZZ)Z
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "current"
        stubName = "Pivot"
    .end annotation
.end method

.method public native setSelection(III)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public native setText(ILjava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method
