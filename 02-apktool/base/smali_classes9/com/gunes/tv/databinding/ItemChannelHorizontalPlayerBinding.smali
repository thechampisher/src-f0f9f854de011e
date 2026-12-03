.class public final Lcom/gunes/tv/databinding/ItemChannelHorizontalPlayerBinding;
.super Ljava/lang/Object;
.source "ItemChannelHorizontalPlayerBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final channelLogo:Landroid/widget/ImageView;

.field public final channelName:Landroid/widget/TextView;

.field public final channelNumber:Landroid/widget/TextView;

.field public final channelProgressBar:Landroid/widget/ProgressBar;

.field private final rootView:Landroidx/cardview/widget/CardView;

.field public final tvPlayingBadge:Landroid/widget/TextView;

.field public final tvProgramName:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroidx/cardview/widget/CardView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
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
            "channelLogo",
            "channelName",
            "channelNumber",
            "channelProgressBar",
            "tvPlayingBadge",
            "tvProgramName"
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/gunes/tv/databinding/ItemChannelHorizontalPlayerBinding;->rootView:Landroidx/cardview/widget/CardView;

    .line 47
    iput-object p2, p0, Lcom/gunes/tv/databinding/ItemChannelHorizontalPlayerBinding;->channelLogo:Landroid/widget/ImageView;

    .line 48
    iput-object p3, p0, Lcom/gunes/tv/databinding/ItemChannelHorizontalPlayerBinding;->channelName:Landroid/widget/TextView;

    .line 49
    iput-object p4, p0, Lcom/gunes/tv/databinding/ItemChannelHorizontalPlayerBinding;->channelNumber:Landroid/widget/TextView;

    .line 50
    iput-object p5, p0, Lcom/gunes/tv/databinding/ItemChannelHorizontalPlayerBinding;->channelProgressBar:Landroid/widget/ProgressBar;

    .line 51
    iput-object p6, p0, Lcom/gunes/tv/databinding/ItemChannelHorizontalPlayerBinding;->tvPlayingBadge:Landroid/widget/TextView;

    .line 52
    iput-object p7, p0, Lcom/gunes/tv/databinding/ItemChannelHorizontalPlayerBinding;->tvProgramName:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/gunes/tv/databinding/ItemChannelHorizontalPlayerBinding;
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rootView"
        }
    .end annotation

    .line 82
    sget v0, Lcom/gunes/tv/R$id;->channel_logo:I

    .line 83
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/ImageView;

    if-eqz v4, :cond_0

    .line 88
    sget v0, Lcom/gunes/tv/R$id;->channel_name:I

    .line 89
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/TextView;

    if-eqz v5, :cond_0

    .line 94
    sget v0, Lcom/gunes/tv/R$id;->channel_number:I

    .line 95
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/widget/TextView;

    if-eqz v6, :cond_0

    .line 100
    sget v0, Lcom/gunes/tv/R$id;->channel_progress_bar:I

    .line 101
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/ProgressBar;

    if-eqz v7, :cond_0

    .line 106
    sget v0, Lcom/gunes/tv/R$id;->tv_playing_badge:I

    .line 107
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroid/widget/TextView;

    if-eqz v8, :cond_0

    .line 112
    sget v0, Lcom/gunes/tv/R$id;->tv_program_name:I

    .line 113
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroid/widget/TextView;

    if-eqz v9, :cond_0

    .line 118
    new-instance v2, Lcom/gunes/tv/databinding/ItemChannelHorizontalPlayerBinding;

    move-object v3, p0

    check-cast v3, Landroidx/cardview/widget/CardView;

    invoke-direct/range {v2 .. v9}, Lcom/gunes/tv/databinding/ItemChannelHorizontalPlayerBinding;-><init>(Landroidx/cardview/widget/CardView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object v2

    .line 121
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 122
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/gunes/tv/databinding/ItemChannelHorizontalPlayerBinding;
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

    .line 63
    invoke-static {p0, v0, v1}, Lcom/gunes/tv/databinding/ItemChannelHorizontalPlayerBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/ItemChannelHorizontalPlayerBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/ItemChannelHorizontalPlayerBinding;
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

    .line 69
    sget v0, Lcom/gunes/tv/R$layout;->item_channel_horizontal_player:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 71
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 73
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/databinding/ItemChannelHorizontalPlayerBinding;->bind(Landroid/view/View;)Lcom/gunes/tv/databinding/ItemChannelHorizontalPlayerBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 20
    invoke-virtual {p0}, Lcom/gunes/tv/databinding/ItemChannelHorizontalPlayerBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroidx/cardview/widget/CardView;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/gunes/tv/databinding/ItemChannelHorizontalPlayerBinding;->rootView:Landroidx/cardview/widget/CardView;

    return-object v0
.end method
