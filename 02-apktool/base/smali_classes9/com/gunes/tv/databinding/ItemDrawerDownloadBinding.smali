.class public final Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;
.super Ljava/lang/Object;
.source "ItemDrawerDownloadBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final btnDrawerDownloadDelete:Landroid/widget/ImageButton;

.field public final ivDrawerDownloadIcon:Landroid/widget/ImageView;

.field public final ivDrawerDownloadPoster:Landroid/widget/ImageView;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final tvDrawerDownloadBadge:Landroid/widget/TextView;

.field public final tvDrawerDownloadName:Landroid/widget/TextView;

.field public final tvDrawerDownloadQuality:Landroid/widget/TextView;

.field public final tvDrawerDownloadSize:Landroid/widget/TextView;

.field public final tvDrawerDownloadSubtitle:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
            0x0
        }
        names = {
            "rootView",
            "btnDrawerDownloadDelete",
            "ivDrawerDownloadIcon",
            "ivDrawerDownloadPoster",
            "tvDrawerDownloadBadge",
            "tvDrawerDownloadName",
            "tvDrawerDownloadQuality",
            "tvDrawerDownloadSize",
            "tvDrawerDownloadSubtitle"
        }
    .end annotation

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;->rootView:Landroid/widget/LinearLayout;

    .line 54
    iput-object p2, p0, Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;->btnDrawerDownloadDelete:Landroid/widget/ImageButton;

    .line 55
    iput-object p3, p0, Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;->ivDrawerDownloadIcon:Landroid/widget/ImageView;

    .line 56
    iput-object p4, p0, Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;->ivDrawerDownloadPoster:Landroid/widget/ImageView;

    .line 57
    iput-object p5, p0, Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;->tvDrawerDownloadBadge:Landroid/widget/TextView;

    .line 58
    iput-object p6, p0, Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;->tvDrawerDownloadName:Landroid/widget/TextView;

    .line 59
    iput-object p7, p0, Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;->tvDrawerDownloadQuality:Landroid/widget/TextView;

    .line 60
    iput-object p8, p0, Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;->tvDrawerDownloadSize:Landroid/widget/TextView;

    .line 61
    iput-object p9, p0, Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;->tvDrawerDownloadSubtitle:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rootView"
        }
    .end annotation

    .line 91
    sget v0, Lcom/gunes/tv/R$id;->btn_drawer_download_delete:I

    .line 92
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/ImageButton;

    if-eqz v4, :cond_0

    .line 97
    sget v0, Lcom/gunes/tv/R$id;->iv_drawer_download_icon:I

    .line 98
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/ImageView;

    if-eqz v5, :cond_0

    .line 103
    sget v0, Lcom/gunes/tv/R$id;->iv_drawer_download_poster:I

    .line 104
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/widget/ImageView;

    if-eqz v6, :cond_0

    .line 109
    sget v0, Lcom/gunes/tv/R$id;->tv_drawer_download_badge:I

    .line 110
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/TextView;

    if-eqz v7, :cond_0

    .line 115
    sget v0, Lcom/gunes/tv/R$id;->tv_drawer_download_name:I

    .line 116
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroid/widget/TextView;

    if-eqz v8, :cond_0

    .line 121
    sget v0, Lcom/gunes/tv/R$id;->tv_drawer_download_quality:I

    .line 122
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroid/widget/TextView;

    if-eqz v9, :cond_0

    .line 127
    sget v0, Lcom/gunes/tv/R$id;->tv_drawer_download_size:I

    .line 128
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Landroid/widget/TextView;

    if-eqz v10, :cond_0

    .line 133
    sget v0, Lcom/gunes/tv/R$id;->tv_drawer_download_subtitle:I

    .line 134
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Landroid/widget/TextView;

    if-eqz v11, :cond_0

    .line 139
    new-instance v2, Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;

    move-object v3, p0

    check-cast v3, Landroid/widget/LinearLayout;

    invoke-direct/range {v2 .. v11}, Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object v2

    .line 143
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 144
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;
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

    .line 72
    invoke-static {p0, v0, v1}, Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;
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

    .line 78
    sget v0, Lcom/gunes/tv/R$layout;->item_drawer_download:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 80
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 82
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;->bind(Landroid/view/View;)Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 20
    invoke-virtual {p0}, Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/gunes/tv/databinding/ItemDrawerDownloadBinding;->rootView:Landroid/widget/LinearLayout;

    return-object v0
.end method
