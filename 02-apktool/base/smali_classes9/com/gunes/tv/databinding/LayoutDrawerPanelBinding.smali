.class public final Lcom/gunes/tv/databinding/LayoutDrawerPanelBinding;
.super Ljava/lang/Object;
.source "LayoutDrawerPanelBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final btnDrawerDownloads:Landroid/widget/Button;

.field public final btnDrawerEditDone:Landroid/widget/Button;

.field public final btnDrawerFavorites:Landroid/widget/Button;

.field public final btnDrawerWatchlist:Landroid/widget/Button;

.field public final drawerPanelRoot:Landroid/widget/LinearLayout;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final rvDrawerContent:Landroidx/recyclerview/widget/RecyclerView;

.field public final tvDrawerEmpty:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/LinearLayout;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;)V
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
            0x0
        }
        names = {
            "rootView",
            "btnDrawerDownloads",
            "btnDrawerEditDone",
            "btnDrawerFavorites",
            "btnDrawerWatchlist",
            "drawerPanelRoot",
            "rvDrawerContent",
            "tvDrawerEmpty"
        }
    .end annotation

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/gunes/tv/databinding/LayoutDrawerPanelBinding;->rootView:Landroid/widget/LinearLayout;

    .line 51
    iput-object p2, p0, Lcom/gunes/tv/databinding/LayoutDrawerPanelBinding;->btnDrawerDownloads:Landroid/widget/Button;

    .line 52
    iput-object p3, p0, Lcom/gunes/tv/databinding/LayoutDrawerPanelBinding;->btnDrawerEditDone:Landroid/widget/Button;

    .line 53
    iput-object p4, p0, Lcom/gunes/tv/databinding/LayoutDrawerPanelBinding;->btnDrawerFavorites:Landroid/widget/Button;

    .line 54
    iput-object p5, p0, Lcom/gunes/tv/databinding/LayoutDrawerPanelBinding;->btnDrawerWatchlist:Landroid/widget/Button;

    .line 55
    iput-object p6, p0, Lcom/gunes/tv/databinding/LayoutDrawerPanelBinding;->drawerPanelRoot:Landroid/widget/LinearLayout;

    .line 56
    iput-object p7, p0, Lcom/gunes/tv/databinding/LayoutDrawerPanelBinding;->rvDrawerContent:Landroidx/recyclerview/widget/RecyclerView;

    .line 57
    iput-object p8, p0, Lcom/gunes/tv/databinding/LayoutDrawerPanelBinding;->tvDrawerEmpty:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/gunes/tv/databinding/LayoutDrawerPanelBinding;
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rootView"
        }
    .end annotation

    .line 87
    sget v0, Lcom/gunes/tv/R$id;->btn_drawer_downloads:I

    .line 88
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/Button;

    if-eqz v4, :cond_0

    .line 93
    sget v0, Lcom/gunes/tv/R$id;->btn_drawer_edit_done:I

    .line 94
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/Button;

    if-eqz v5, :cond_0

    .line 99
    sget v0, Lcom/gunes/tv/R$id;->btn_drawer_favorites:I

    .line 100
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/widget/Button;

    if-eqz v6, :cond_0

    .line 105
    sget v0, Lcom/gunes/tv/R$id;->btn_drawer_watchlist:I

    .line 106
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/Button;

    if-eqz v7, :cond_0

    .line 111
    move-object v3, p0

    check-cast v3, Landroid/widget/LinearLayout;

    .line 113
    sget v0, Lcom/gunes/tv/R$id;->rv_drawer_content:I

    .line 114
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v9, :cond_0

    .line 119
    sget v0, Lcom/gunes/tv/R$id;->tv_drawer_empty:I

    .line 120
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Landroid/widget/TextView;

    if-eqz v10, :cond_0

    .line 125
    new-instance v2, Lcom/gunes/tv/databinding/LayoutDrawerPanelBinding;

    move-object v8, v3

    invoke-direct/range {v2 .. v10}, Lcom/gunes/tv/databinding/LayoutDrawerPanelBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/LinearLayout;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;)V

    return-object v2

    .line 129
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 130
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/gunes/tv/databinding/LayoutDrawerPanelBinding;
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

    .line 68
    invoke-static {p0, v0, v1}, Lcom/gunes/tv/databinding/LayoutDrawerPanelBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/LayoutDrawerPanelBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/LayoutDrawerPanelBinding;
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

    .line 74
    sget v0, Lcom/gunes/tv/R$layout;->layout_drawer_panel:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 76
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 78
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/databinding/LayoutDrawerPanelBinding;->bind(Landroid/view/View;)Lcom/gunes/tv/databinding/LayoutDrawerPanelBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 20
    invoke-virtual {p0}, Lcom/gunes/tv/databinding/LayoutDrawerPanelBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/gunes/tv/databinding/LayoutDrawerPanelBinding;->rootView:Landroid/widget/LinearLayout;

    return-object v0
.end method
