.class public Lorg/mozilla/geckoview/SessionAccessibility;
.super Ljava/lang/Object;
.source "SessionAccessibility.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;,
        Lorg/mozilla/geckoview/SessionAccessibility$Settings;,
        Lorg/mozilla/geckoview/SessionAccessibility$NodeProvider;
    }
.end annotation


# static fields
.field private static final ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE:Ljava/lang/String; = "ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE"

.field private static final BRAILLE_CLICK_BASE_INDEX:I = -0x10642ac0

.field private static final CLASSNAMES:[Ljava/lang/String;

.field static final CLASSNAME_BUTTON:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_CHECKBOX:I = 0x2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_DIALOG:I = 0x3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_EDITTEXT:I = 0x4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_GRIDVIEW:I = 0x5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_IMAGE:I = 0x6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_LISTVIEW:I = 0x7
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_MENUITEM:I = 0x8
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_PROGRESSBAR:I = 0x9
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_RADIOBUTTON:I = 0xa
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_SEEKBAR:I = 0xb
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_SPINNER:I = 0xc
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_TABWIDGET:I = 0xd
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_TOGGLEBUTTON:I = 0xe
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_UNKNOWN:I = -0x1

.field static final CLASSNAME_VIEW:I = 0x0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final CLASSNAME_WEBVIEW:I = 0xf
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_ACCESSIBILITY_FOCUSED:I = 0x0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_CHECKABLE:I = 0x2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_CHECKED:I = 0x4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_CLICKABLE:I = 0x8
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_CONTENT_INVALID:I = 0x10
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_CONTEXT_CLICKABLE:I = 0x20
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_EDITABLE:I = 0x40
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_ENABLED:I = 0x80
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_EXPANDABLE:I = 0x20000
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_EXPANDED:I = 0x40000
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_FOCUSABLE:I = 0x100
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_FOCUSED:I = 0x200
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_LONG_CLICKABLE:I = 0x400
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_MULTI_LINE:I = 0x800
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_PASSWORD:I = 0x1000
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_SCROLLABLE:I = 0x2000
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_SELECTABLE:I = 0x10000
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_SELECTED:I = 0x4000
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final FLAG_VISIBLE_TO_USER:I = 0x8000
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_ARTICLE:I = 0x0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_BUTTON:I = 0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_CHECKBOX:I = 0x2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_COMBOBOX:I = 0x3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_CONTROL:I = 0x4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_DEFAULT:I = -0x1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_FOCUSABLE:I = 0x5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_FRAME:I = 0x6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_GRAPHIC:I = 0x7
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_H1:I = 0x8
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_H2:I = 0x9
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_H3:I = 0xa
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_H4:I = 0xb
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_H5:I = 0xc
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_H6:I = 0xd
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_HEADING:I = 0xe
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_LANDMARK:I = 0xf
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_LINK:I = 0x10
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_LIST:I = 0x11
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_LIST_ITEM:I = 0x12
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_MAIN:I = 0x13
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_MEDIA:I = 0x14
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_RADIO:I = 0x15
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_SECTION:I = 0x16
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_TABLE:I = 0x17
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_TEXT_FIELD:I = 0x18
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_UNVISITED_LINK:I = 0x19
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field static final HTML_GRANULARITY_VISITED_LINK:I = 0x1a
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end field

.field private static final LOGTAG:Ljava/lang/String; = "GeckoAccessibility"

.field private static sHtmlGranularities:[Ljava/lang/String;


# instance fields
.field private mAccessibilityFocusedNode:I

.field private mAttached:Z

.field private mEndOffset:I

.field private mFocusedNode:I

.field final mSession:Lorg/mozilla/geckoview/GeckoSession;

.field private mStartOffset:I

.field private mView:Landroid/view/View;

.field private mViewFocusRequested:Z

.field final nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAccessibilityFocusedNode(Lorg/mozilla/geckoview/SessionAccessibility;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAccessibilityFocusedNode:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmAttached(Lorg/mozilla/geckoview/SessionAccessibility;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAttached:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmEndOffset(Lorg/mozilla/geckoview/SessionAccessibility;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mEndOffset:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmFocusedNode(Lorg/mozilla/geckoview/SessionAccessibility;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mFocusedNode:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmStartOffset(Lorg/mozilla/geckoview/SessionAccessibility;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mStartOffset:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmView(Lorg/mozilla/geckoview/SessionAccessibility;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmAttached(Lorg/mozilla/geckoview/SessionAccessibility;Z)V
    .locals 0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAttached:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mpivot(Lorg/mozilla/geckoview/SessionAccessibility;ILjava/lang/String;ZZ)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/SessionAccessibility;->pivot(ILjava/lang/String;ZZ)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mrequestViewFocus(Lorg/mozilla/geckoview/SessionAccessibility;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/SessionAccessibility;->requestViewFocus()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetsHtmlGranularities()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lorg/mozilla/geckoview/SessionAccessibility;->sHtmlGranularities:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smgetClassName(I)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/SessionAccessibility;->getClassName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 28

    .line 84
    const-string v15, "android.widget.ToggleButton"

    const-string v16, "android.webkit.WebView"

    const-string v1, "android.view.View"

    const-string v2, "android.widget.Button"

    const-string v3, "android.widget.CheckBox"

    const-string v4, "android.app.Dialog"

    const-string v5, "android.widget.EditText"

    const-string v6, "android.widget.GridView"

    const-string v7, "android.widget.Image"

    const-string v8, "android.widget.ListView"

    const-string v9, "android.view.MenuItem"

    const-string v10, "android.widget.ProgressBar"

    const-string v11, "android.widget.RadioButton"

    const-string v12, "android.widget.SeekBar"

    const-string v13, "android.widget.Spinner"

    const-string v14, "android.widget.TabWidget"

    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/SessionAccessibility;->CLASSNAMES:[Ljava/lang/String;

    .line 132
    const-string v26, "UNVISITED_LINK"

    const-string v27, "VISITED_LINK"

    const-string v1, "ARTICLE"

    const-string v2, "BUTTON"

    const-string v3, "CHECKBOX"

    const-string v4, "COMBOBOX"

    const-string v5, "CONTROL"

    const-string v6, "FOCUSABLE"

    const-string v7, "FRAME"

    const-string v8, "GRAPHIC"

    const-string v9, "H1"

    const-string v10, "H2"

    const-string v11, "H3"

    const-string v12, "H4"

    const-string v13, "H5"

    const-string v14, "H6"

    const-string v15, "HEADING"

    const-string v16, "LANDMARK"

    const-string v17, "LINK"

    const-string v18, "LIST"

    const-string v19, "LIST_ITEM"

    const-string v20, "MAIN"

    const-string v21, "MEDIA"

    const-string v22, "RADIO"

    const-string v23, "SECTION"

    const-string v24, "TABLE"

    const-string v25, "TEXT_FIELD"

    filled-new-array/range {v1 .. v27}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/SessionAccessibility;->sHtmlGranularities:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 392
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 382
    new-instance v0, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;-><init>(Lorg/mozilla/geckoview/SessionAccessibility;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    const/4 v0, 0x0

    .line 383
    iput-boolean v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAttached:Z

    .line 385
    iput v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAccessibilityFocusedNode:I

    .line 387
    iput v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mFocusedNode:I

    const/4 v1, -0x1

    .line 388
    iput v1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mStartOffset:I

    .line 389
    iput v1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mEndOffset:I

    .line 390
    iput-boolean v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mViewFocusRequested:Z

    .line 393
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 394
    invoke-static {}, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->updateAccessibilitySettings()V

    return-void
.end method

.method private static getClassName(I)Ljava/lang/String;
    .locals 2

    if-ltz p0, :cond_0

    .line 163
    sget-object v0, Lorg/mozilla/geckoview/SessionAccessibility;->CLASSNAMES:[Ljava/lang/String;

    array-length v1, v0

    if-ge p0, v1, :cond_0

    .line 164
    aget-object p0, v0, p0

    return-object p0

    .line 167
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Index "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " our of CLASSNAME bounds."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "GeckoAccessibility"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    const-string p0, "android.view.View"

    return-object p0
.end method

.method private isInTest()Z
    .locals 1

    .line 459
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private pivot(ILjava/lang/String;ZZ)Z
    .locals 2

    const/4 v0, -0x1

    if-nez p3, :cond_0

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 637
    :cond_0
    sget-object v1, Lorg/mozilla/geckoview/SessionAccessibility;->sHtmlGranularities:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p2

    .line 638
    iget-object v1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v1, p1, p2, p3, p4}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->pivotNative(IIZZ)Z

    move-result p1

    if-nez p1, :cond_1

    if-nez p3, :cond_1

    const/16 p1, 0xf

    const/4 p2, 0x0

    const p3, 0x8000

    .line 641
    invoke-virtual {p0, p3, v0, p1, p2}, Lorg/mozilla/geckoview/SessionAccessibility;->sendEvent(IIILorg/mozilla/gecko/util/GeckoBundle;)V

    const/4 p1, 0x1

    :cond_1
    return p1
.end method

.method private requestViewFocus()V
    .locals 1

    .line 463
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isFocused()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lorg/mozilla/geckoview/SessionAccessibility;->isInTest()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 464
    iput-boolean v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mViewFocusRequested:Z

    .line 465
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method static setForceEnabled(Z)V
    .locals 0

    .line 398
    invoke-static {p0}, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->setForceEnabled(Z)V

    return-void
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 407
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 409
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    return-object v0
.end method

.method public onMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 526
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 528
    invoke-static {}, Lorg/mozilla/geckoview/SessionAccessibility$Settings;->isTouchExplorationEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 532
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v0

    const/16 v2, 0x1002

    if-eq v0, v2, :cond_1

    return v1

    .line 536
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x7

    if-eq v0, v2, :cond_2

    const/16 v2, 0x9

    if-eq v0, v2, :cond_2

    const/16 v2, 0xa

    if-eq v0, v2, :cond_2

    return v1

    .line 543
    :cond_2
    invoke-direct {p0}, Lorg/mozilla/geckoview/SessionAccessibility;->requestViewFocus()V

    .line 545
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 546
    iget v1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAccessibilityFocusedNode:I

    if-eqz v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, -0x1

    .line 547
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    .line 548
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 545
    invoke-virtual {v0, v1, v2, p1}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->exploreByTouch(IFF)V

    const/4 p1, 0x1

    return p1
.end method

.method sendEvent(IIILorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 5

    .line 555
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 556
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    if-eqz v0, :cond_b

    iget-boolean v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAttached:Z

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 560
    :cond_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mViewFocusRequested:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/16 v0, 0xf

    if-ne p3, v0, :cond_1

    .line 563
    iput-boolean v1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mViewFocusRequested:Z

    return-void

    .line 567
    :cond_1
    invoke-static {p1}, Landroid/view/accessibility/AccessibilityEvent;->obtain(I)Landroid/view/accessibility/AccessibilityEvent;

    move-result-object v0

    .line 568
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/accessibility/AccessibilityEvent;->setPackageName(Ljava/lang/CharSequence;)V

    .line 569
    iget-object v2, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    invoke-virtual {v0, v2, p2}, Landroid/view/accessibility/AccessibilityEvent;->setSource(Landroid/view/View;I)V

    const/4 v2, 0x1

    .line 570
    invoke-virtual {v0, v2}, Landroid/view/accessibility/AccessibilityEvent;->setEnabled(Z)V

    const/4 v3, -0x1

    if-ne p3, v3, :cond_2

    .line 574
    iget-object p3, p0, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {p3, p2}, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;->getNodeClassName(I)I

    move-result p3

    .line 576
    :cond_2
    invoke-static {p3}, Lorg/mozilla/geckoview/SessionAccessibility;->getClassName(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityEvent;->setClassName(Ljava/lang/CharSequence;)V

    if-eqz p4, :cond_5

    .line 579
    const-string p3, "text"

    invoke-virtual {p4, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 580
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityEvent;->getText()Ljava/util/List;

    move-result-object v4

    invoke-virtual {p4, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-interface {v4, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 582
    :cond_3
    const-string p3, "description"

    const-string v4, ""

    invoke-virtual {p4, p3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityEvent;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 583
    const-string p3, "addedCount"

    invoke-virtual {p4, p3, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityEvent;->setAddedCount(I)V

    .line 584
    const-string p3, "removedCount"

    invoke-virtual {p4, p3, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityEvent;->setRemovedCount(I)V

    .line 585
    const-string p3, "fromIndex"

    invoke-virtual {p4, p3, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityEvent;->setFromIndex(I)V

    .line 586
    const-string p3, "itemCount"

    invoke-virtual {p4, p3, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityEvent;->setItemCount(I)V

    .line 587
    const-string p3, "currentItemIndex"

    invoke-virtual {p4, p3, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityEvent;->setCurrentItemIndex(I)V

    .line 588
    const-string p3, "beforeText"

    invoke-virtual {p4, p3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityEvent;->setBeforeText(Ljava/lang/CharSequence;)V

    .line 589
    const-string p3, "toIndex"

    invoke-virtual {p4, p3, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityEvent;->setToIndex(I)V

    .line 590
    const-string p3, "scrollX"

    invoke-virtual {p4, p3, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityEvent;->setScrollX(I)V

    .line 591
    const-string p3, "scrollY"

    invoke-virtual {p4, p3, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityEvent;->setScrollY(I)V

    .line 592
    const-string p3, "maxScrollX"

    invoke-virtual {p4, p3, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityEvent;->setMaxScrollX(I)V

    .line 593
    const-string p3, "maxScrollY"

    invoke-virtual {p4, p3, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/view/accessibility/AccessibilityEvent;->setMaxScrollY(I)V

    .line 594
    const-string p3, "flags"

    invoke-virtual {p4, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result p3

    and-int/lit8 p3, p3, 0x4

    if-eqz p3, :cond_4

    goto :goto_0

    :cond_4
    move v2, v1

    :goto_0
    invoke-virtual {v0, v2}, Landroid/view/accessibility/AccessibilityEvent;->setChecked(Z)V

    :cond_5
    const/16 p3, 0x8

    if-eq p1, p3, :cond_9

    const p3, 0x8000

    if-eq p1, p3, :cond_8

    const/high16 p3, 0x10000

    if-eq p1, p3, :cond_7

    const/high16 p2, 0x20000

    if-eq p1, p2, :cond_6

    goto :goto_1

    .line 617
    :cond_6
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityEvent;->getFromIndex()I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mStartOffset:I

    .line 618
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityEvent;->getToIndex()I

    move-result p1

    iput p1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mEndOffset:I

    goto :goto_1

    .line 600
    :cond_7
    iget p1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAccessibilityFocusedNode:I

    if-ne p1, p2, :cond_a

    .line 601
    iput v1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAccessibilityFocusedNode:I

    goto :goto_1

    .line 605
    :cond_8
    iput v3, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mStartOffset:I

    .line 606
    iput v3, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mEndOffset:I

    .line 607
    iput p2, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mAccessibilityFocusedNode:I

    goto :goto_1

    .line 610
    :cond_9
    iput p2, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mFocusedNode:I

    .line 611
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->isFocused()Z

    move-result p1

    if-nez p1, :cond_a

    invoke-direct {p0}, Lorg/mozilla/geckoview/SessionAccessibility;->isInTest()Z

    move-result p1

    if-nez p1, :cond_a

    goto :goto_2

    .line 623
    :cond_a
    :goto_1
    :try_start_0
    iget-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    move-object p2, p1

    check-cast p2, Landroid/view/ViewParent;

    invoke-interface {p2, p1, v0}, Landroid/view/ViewParent;->requestSendAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_b
    :goto_2
    return-void
.end method

.method public setView(Landroid/view/View;)V
    .locals 2

    .line 419
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 421
    iget-object v0, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 422
    invoke-virtual {v0, v1}, Landroid/view/View;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    .line 425
    :cond_0
    iput-object p1, p0, Lorg/mozilla/geckoview/SessionAccessibility;->mView:Landroid/view/View;

    if-nez p1, :cond_1

    return-void

    .line 431
    :cond_1
    new-instance v0, Lorg/mozilla/geckoview/SessionAccessibility$1;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/SessionAccessibility$1;-><init>(Lorg/mozilla/geckoview/SessionAccessibility;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    return-void
.end method
