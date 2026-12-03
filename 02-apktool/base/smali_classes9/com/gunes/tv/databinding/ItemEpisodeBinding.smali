.class public final Lcom/gunes/tv/databinding/ItemEpisodeBinding;
.super Ljava/lang/Object;
.source "ItemEpisodeBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final btnEpisodeDownload:Landroid/widget/ImageButton;

.field public final btnEpisodeDownloadAction:Landroid/widget/TextView;

.field public final episodeProgressBar:Landroid/widget/ProgressBar;

.field public final flEpisodeImageContainer:Landroid/widget/FrameLayout;

.field public final ivEpisodeIcon:Landroid/widget/ImageView;

.field private final rootView:Landroidx/cardview/widget/CardView;

.field public final tvEpisodePlot:Landroid/widget/TextView;

.field public final tvEpisodeTitle:Landroid/widget/TextView;

.field public final tvEpisodeWatchedBadge:Landroid/widget/TextView;

.field public final tvEpisodeWatchedBadgeNoImage:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroidx/cardview/widget/CardView;Landroid/widget/ImageButton;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/FrameLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "rootView",
            "btnEpisodeDownload",
            "btnEpisodeDownloadAction",
            "episodeProgressBar",
            "flEpisodeImageContainer",
            "ivEpisodeIcon",
            "tvEpisodePlot",
            "tvEpisodeTitle",
            "tvEpisodeWatchedBadge",
            "tvEpisodeWatchedBadgeNoImage"
        }
    .end annotation

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->rootView:Landroidx/cardview/widget/CardView;

    .line 59
    iput-object p2, p0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownload:Landroid/widget/ImageButton;

    .line 60
    iput-object p3, p0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownloadAction:Landroid/widget/TextView;

    .line 61
    iput-object p4, p0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->episodeProgressBar:Landroid/widget/ProgressBar;

    .line 62
    iput-object p5, p0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->flEpisodeImageContainer:Landroid/widget/FrameLayout;

    .line 63
    iput-object p6, p0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->ivEpisodeIcon:Landroid/widget/ImageView;

    .line 64
    iput-object p7, p0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->tvEpisodePlot:Landroid/widget/TextView;

    .line 65
    iput-object p8, p0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->tvEpisodeTitle:Landroid/widget/TextView;

    .line 66
    iput-object p9, p0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->tvEpisodeWatchedBadge:Landroid/widget/TextView;

    .line 67
    iput-object p10, p0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->tvEpisodeWatchedBadgeNoImage:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/gunes/tv/databinding/ItemEpisodeBinding;
    .locals 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rootView"
        }
    .end annotation

    .line 97
    sget v0, Lcom/gunes/tv/R$id;->btn_episode_download:I

    .line 98
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/ImageButton;

    if-eqz v4, :cond_0

    .line 103
    sget v0, Lcom/gunes/tv/R$id;->btn_episode_download_action:I

    .line 104
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/TextView;

    if-eqz v5, :cond_0

    .line 109
    sget v0, Lcom/gunes/tv/R$id;->episode_progress_bar:I

    .line 110
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/widget/ProgressBar;

    if-eqz v6, :cond_0

    .line 115
    sget v0, Lcom/gunes/tv/R$id;->fl_episode_image_container:I

    .line 116
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/FrameLayout;

    if-eqz v7, :cond_0

    .line 121
    sget v0, Lcom/gunes/tv/R$id;->iv_episode_icon:I

    .line 122
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroid/widget/ImageView;

    if-eqz v8, :cond_0

    .line 127
    sget v0, Lcom/gunes/tv/R$id;->tv_episode_plot:I

    .line 128
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroid/widget/TextView;

    if-eqz v9, :cond_0

    .line 133
    sget v0, Lcom/gunes/tv/R$id;->tv_episode_title:I

    .line 134
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Landroid/widget/TextView;

    if-eqz v10, :cond_0

    .line 139
    sget v0, Lcom/gunes/tv/R$id;->tv_episode_watched_badge:I

    .line 140
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Landroid/widget/TextView;

    if-eqz v11, :cond_0

    .line 145
    sget v0, Lcom/gunes/tv/R$id;->tv_episode_watched_badge_no_image:I

    .line 146
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Landroid/widget/TextView;

    if-eqz v12, :cond_0

    .line 151
    new-instance v2, Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    move-object v3, p0

    check-cast v3, Landroidx/cardview/widget/CardView;

    invoke-direct/range {v2 .. v12}, Lcom/gunes/tv/databinding/ItemEpisodeBinding;-><init>(Landroidx/cardview/widget/CardView;Landroid/widget/ImageButton;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/FrameLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object v2

    .line 155
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 156
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/gunes/tv/databinding/ItemEpisodeBinding;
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

    .line 78
    invoke-static {p0, v0, v1}, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/ItemEpisodeBinding;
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

    .line 84
    sget v0, Lcom/gunes/tv/R$layout;->item_episode:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 86
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 88
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->bind(Landroid/view/View;)Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 22
    invoke-virtual {p0}, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroidx/cardview/widget/CardView;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->rootView:Landroidx/cardview/widget/CardView;

    return-object v0
.end method
