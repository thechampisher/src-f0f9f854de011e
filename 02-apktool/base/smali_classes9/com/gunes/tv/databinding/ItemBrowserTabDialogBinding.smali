.class public final Lcom/gunes/tv/databinding/ItemBrowserTabDialogBinding;
.super Ljava/lang/Object;
.source "ItemBrowserTabDialogBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final btnDialogTabClose:Landroid/widget/ImageButton;

.field public final itemTabRoot:Landroid/widget/LinearLayout;

.field public final ivDialogTabIcon:Landroid/widget/ImageView;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final tvDialogTabActiveBadge:Landroid/widget/TextView;

.field public final tvDialogTabTitle:Landroid/widget/TextView;

.field public final tvDialogTabUrl:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
            "btnDialogTabClose",
            "itemTabRoot",
            "ivDialogTabIcon",
            "tvDialogTabActiveBadge",
            "tvDialogTabTitle",
            "tvDialogTabUrl"
        }
    .end annotation

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/gunes/tv/databinding/ItemBrowserTabDialogBinding;->rootView:Landroid/widget/LinearLayout;

    .line 47
    iput-object p2, p0, Lcom/gunes/tv/databinding/ItemBrowserTabDialogBinding;->btnDialogTabClose:Landroid/widget/ImageButton;

    .line 48
    iput-object p3, p0, Lcom/gunes/tv/databinding/ItemBrowserTabDialogBinding;->itemTabRoot:Landroid/widget/LinearLayout;

    .line 49
    iput-object p4, p0, Lcom/gunes/tv/databinding/ItemBrowserTabDialogBinding;->ivDialogTabIcon:Landroid/widget/ImageView;

    .line 50
    iput-object p5, p0, Lcom/gunes/tv/databinding/ItemBrowserTabDialogBinding;->tvDialogTabActiveBadge:Landroid/widget/TextView;

    .line 51
    iput-object p6, p0, Lcom/gunes/tv/databinding/ItemBrowserTabDialogBinding;->tvDialogTabTitle:Landroid/widget/TextView;

    .line 52
    iput-object p7, p0, Lcom/gunes/tv/databinding/ItemBrowserTabDialogBinding;->tvDialogTabUrl:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/gunes/tv/databinding/ItemBrowserTabDialogBinding;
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
    sget v0, Lcom/gunes/tv/R$id;->btn_dialog_tab_close:I

    .line 83
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/ImageButton;

    if-eqz v4, :cond_0

    .line 88
    move-object v3, p0

    check-cast v3, Landroid/widget/LinearLayout;

    .line 90
    sget v0, Lcom/gunes/tv/R$id;->iv_dialog_tab_icon:I

    .line 91
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/widget/ImageView;

    if-eqz v6, :cond_0

    .line 96
    sget v0, Lcom/gunes/tv/R$id;->tv_dialog_tab_active_badge:I

    .line 97
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/TextView;

    if-eqz v7, :cond_0

    .line 102
    sget v0, Lcom/gunes/tv/R$id;->tv_dialog_tab_title:I

    .line 103
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroid/widget/TextView;

    if-eqz v8, :cond_0

    .line 108
    sget v0, Lcom/gunes/tv/R$id;->tv_dialog_tab_url:I

    .line 109
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroid/widget/TextView;

    if-eqz v9, :cond_0

    .line 114
    new-instance v2, Lcom/gunes/tv/databinding/ItemBrowserTabDialogBinding;

    move-object v5, v3

    invoke-direct/range {v2 .. v9}, Lcom/gunes/tv/databinding/ItemBrowserTabDialogBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object v2

    .line 117
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 118
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/gunes/tv/databinding/ItemBrowserTabDialogBinding;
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
    invoke-static {p0, v0, v1}, Lcom/gunes/tv/databinding/ItemBrowserTabDialogBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/ItemBrowserTabDialogBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/ItemBrowserTabDialogBinding;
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
    sget v0, Lcom/gunes/tv/R$layout;->item_browser_tab_dialog:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 71
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 73
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/databinding/ItemBrowserTabDialogBinding;->bind(Landroid/view/View;)Lcom/gunes/tv/databinding/ItemBrowserTabDialogBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 20
    invoke-virtual {p0}, Lcom/gunes/tv/databinding/ItemBrowserTabDialogBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/gunes/tv/databinding/ItemBrowserTabDialogBinding;->rootView:Landroid/widget/LinearLayout;

    return-object v0
.end method
