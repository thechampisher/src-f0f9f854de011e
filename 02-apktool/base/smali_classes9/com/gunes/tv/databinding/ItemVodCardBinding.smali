.class public final Lcom/gunes/tv/databinding/ItemVodCardBinding;
.super Ljava/lang/Object;
.source "ItemVodCardBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field private final rootView:Landroidx/cardview/widget/CardView;

.field public final vodEpisodeBadge:Landroid/widget/TextView;

.field public final vodEpisodeTitle:Landroid/widget/TextView;

.field public final vodImdbBadge:Landroid/widget/TextView;

.field public final vodPoster:Landroid/widget/ImageView;

.field public final vodProgressBar:Landroid/widget/ProgressBar;

.field public final vodSourceBadge:Landroid/widget/TextView;

.field public final vodTitle:Landroid/widget/TextView;

.field public final vodWatchedBadge:Landroid/widget/TextView;

.field public final vodYearBadge:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroidx/cardview/widget/CardView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
            "vodEpisodeBadge",
            "vodEpisodeTitle",
            "vodImdbBadge",
            "vodPoster",
            "vodProgressBar",
            "vodSourceBadge",
            "vodTitle",
            "vodWatchedBadge",
            "vodYearBadge"
        }
    .end annotation

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p1, p0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->rootView:Landroidx/cardview/widget/CardView;

    .line 57
    iput-object p2, p0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodEpisodeBadge:Landroid/widget/TextView;

    .line 58
    iput-object p3, p0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodEpisodeTitle:Landroid/widget/TextView;

    .line 59
    iput-object p4, p0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodImdbBadge:Landroid/widget/TextView;

    .line 60
    iput-object p5, p0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodPoster:Landroid/widget/ImageView;

    .line 61
    iput-object p6, p0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodProgressBar:Landroid/widget/ProgressBar;

    .line 62
    iput-object p7, p0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodSourceBadge:Landroid/widget/TextView;

    .line 63
    iput-object p8, p0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodTitle:Landroid/widget/TextView;

    .line 64
    iput-object p9, p0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodWatchedBadge:Landroid/widget/TextView;

    .line 65
    iput-object p10, p0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->vodYearBadge:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/gunes/tv/databinding/ItemVodCardBinding;
    .locals 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rootView"
        }
    .end annotation

    .line 95
    sget v0, Lcom/gunes/tv/R$id;->vod_episode_badge:I

    .line 96
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/TextView;

    if-eqz v4, :cond_0

    .line 101
    sget v0, Lcom/gunes/tv/R$id;->vod_episode_title:I

    .line 102
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/TextView;

    if-eqz v5, :cond_0

    .line 107
    sget v0, Lcom/gunes/tv/R$id;->vod_imdb_badge:I

    .line 108
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/widget/TextView;

    if-eqz v6, :cond_0

    .line 113
    sget v0, Lcom/gunes/tv/R$id;->vod_poster:I

    .line 114
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/ImageView;

    if-eqz v7, :cond_0

    .line 119
    sget v0, Lcom/gunes/tv/R$id;->vod_progress_bar:I

    .line 120
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroid/widget/ProgressBar;

    if-eqz v8, :cond_0

    .line 125
    sget v0, Lcom/gunes/tv/R$id;->vod_source_badge:I

    .line 126
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroid/widget/TextView;

    if-eqz v9, :cond_0

    .line 131
    sget v0, Lcom/gunes/tv/R$id;->vod_title:I

    .line 132
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Landroid/widget/TextView;

    if-eqz v10, :cond_0

    .line 137
    sget v0, Lcom/gunes/tv/R$id;->vod_watched_badge:I

    .line 138
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Landroid/widget/TextView;

    if-eqz v11, :cond_0

    .line 143
    sget v0, Lcom/gunes/tv/R$id;->vod_year_badge:I

    .line 144
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Landroid/widget/TextView;

    if-eqz v12, :cond_0

    .line 149
    new-instance v2, Lcom/gunes/tv/databinding/ItemVodCardBinding;

    move-object v3, p0

    check-cast v3, Landroidx/cardview/widget/CardView;

    invoke-direct/range {v2 .. v12}, Lcom/gunes/tv/databinding/ItemVodCardBinding;-><init>(Landroidx/cardview/widget/CardView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object v2

    .line 153
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 154
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/gunes/tv/databinding/ItemVodCardBinding;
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

    .line 76
    invoke-static {p0, v0, v1}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/ItemVodCardBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/ItemVodCardBinding;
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

    .line 82
    sget v0, Lcom/gunes/tv/R$layout;->item_vod_card:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 84
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 86
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->bind(Landroid/view/View;)Lcom/gunes/tv/databinding/ItemVodCardBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 20
    invoke-virtual {p0}, Lcom/gunes/tv/databinding/ItemVodCardBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroidx/cardview/widget/CardView;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/gunes/tv/databinding/ItemVodCardBinding;->rootView:Landroidx/cardview/widget/CardView;

    return-object v0
.end method
