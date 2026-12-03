.class public final Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;
.super Ljava/lang/Object;
.source "DialogFullscreenPosterBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final btnClose:Landroid/widget/ImageButton;

.field public final ivFullscreenPoster:Lcom/gunes/tv/ZoomableImageView;

.field public final loadingIndicator:Landroid/widget/ProgressBar;

.field public final rootLayout:Landroid/widget/FrameLayout;

.field private final rootView:Landroid/widget/FrameLayout;


# direct methods
.method private constructor <init>(Landroid/widget/FrameLayout;Landroid/widget/ImageButton;Lcom/gunes/tv/ZoomableImageView;Landroid/widget/ProgressBar;Landroid/widget/FrameLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "rootView",
            "btnClose",
            "ivFullscreenPoster",
            "loadingIndicator",
            "rootLayout"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->rootView:Landroid/widget/FrameLayout;

    .line 40
    iput-object p2, p0, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->btnClose:Landroid/widget/ImageButton;

    .line 41
    iput-object p3, p0, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->ivFullscreenPoster:Lcom/gunes/tv/ZoomableImageView;

    .line 42
    iput-object p4, p0, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->loadingIndicator:Landroid/widget/ProgressBar;

    .line 43
    iput-object p5, p0, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->rootLayout:Landroid/widget/FrameLayout;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rootView"
        }
    .end annotation

    .line 73
    sget v0, Lcom/gunes/tv/R$id;->btn_close:I

    .line 74
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/ImageButton;

    if-eqz v4, :cond_0

    .line 79
    sget v0, Lcom/gunes/tv/R$id;->iv_fullscreen_poster:I

    .line 80
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/gunes/tv/ZoomableImageView;

    if-eqz v5, :cond_0

    .line 85
    sget v0, Lcom/gunes/tv/R$id;->loading_indicator:I

    .line 86
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/widget/ProgressBar;

    if-eqz v6, :cond_0

    .line 91
    move-object v3, p0

    check-cast v3, Landroid/widget/FrameLayout;

    .line 93
    new-instance v2, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-object v7, v3

    invoke-direct/range {v2 .. v7}, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;-><init>(Landroid/widget/FrameLayout;Landroid/widget/ImageButton;Lcom/gunes/tv/ZoomableImageView;Landroid/widget/ProgressBar;Landroid/widget/FrameLayout;)V

    return-object v2

    .line 96
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 97
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "inflater"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 54
    invoke-static {p0, v0, v1}, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "inflater",
            "parent",
            "attachToParent"
        }
    .end annotation

    .line 60
    sget v0, Lcom/gunes/tv/R$layout;->dialog_fullscreen_poster:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 62
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 64
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->bind(Landroid/view/View;)Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 20
    invoke-virtual {p0}, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->getRoot()Landroid/widget/FrameLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/FrameLayout;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/gunes/tv/databinding/DialogFullscreenPosterBinding;->rootView:Landroid/widget/FrameLayout;

    return-object v0
.end method
