.class public final Lcom/gunes/tv/databinding/DialogHomeSectionsConfigBinding;
.super Ljava/lang/Object;
.source "DialogHomeSectionsConfigBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final btnCloseTop:Landroid/widget/ImageButton;

.field public final btnSectionsCancel:Lcom/google/android/material/button/MaterialButton;

.field public final btnSectionsReset:Lcom/google/android/material/button/MaterialButton;

.field public final btnSectionsSave:Lcom/google/android/material/button/MaterialButton;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final rvHomeSections:Landroidx/recyclerview/widget/RecyclerView;

.field public final tvDialogHint:Landroid/widget/TextView;

.field public final tvDialogTitle:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
            "btnCloseTop",
            "btnSectionsCancel",
            "btnSectionsReset",
            "btnSectionsSave",
            "rvHomeSections",
            "tvDialogHint",
            "tvDialogTitle"
        }
    .end annotation

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogHomeSectionsConfigBinding;->rootView:Landroid/widget/LinearLayout;

    .line 52
    iput-object p2, p0, Lcom/gunes/tv/databinding/DialogHomeSectionsConfigBinding;->btnCloseTop:Landroid/widget/ImageButton;

    .line 53
    iput-object p3, p0, Lcom/gunes/tv/databinding/DialogHomeSectionsConfigBinding;->btnSectionsCancel:Lcom/google/android/material/button/MaterialButton;

    .line 54
    iput-object p4, p0, Lcom/gunes/tv/databinding/DialogHomeSectionsConfigBinding;->btnSectionsReset:Lcom/google/android/material/button/MaterialButton;

    .line 55
    iput-object p5, p0, Lcom/gunes/tv/databinding/DialogHomeSectionsConfigBinding;->btnSectionsSave:Lcom/google/android/material/button/MaterialButton;

    .line 56
    iput-object p6, p0, Lcom/gunes/tv/databinding/DialogHomeSectionsConfigBinding;->rvHomeSections:Landroidx/recyclerview/widget/RecyclerView;

    .line 57
    iput-object p7, p0, Lcom/gunes/tv/databinding/DialogHomeSectionsConfigBinding;->tvDialogHint:Landroid/widget/TextView;

    .line 58
    iput-object p8, p0, Lcom/gunes/tv/databinding/DialogHomeSectionsConfigBinding;->tvDialogTitle:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/gunes/tv/databinding/DialogHomeSectionsConfigBinding;
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rootView"
        }
    .end annotation

    .line 88
    sget v0, Lcom/gunes/tv/R$id;->btn_close_top:I

    .line 89
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/ImageButton;

    if-eqz v4, :cond_0

    .line 94
    sget v0, Lcom/gunes/tv/R$id;->btn_sections_cancel:I

    .line 95
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/google/android/material/button/MaterialButton;

    if-eqz v5, :cond_0

    .line 100
    sget v0, Lcom/gunes/tv/R$id;->btn_sections_reset:I

    .line 101
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lcom/google/android/material/button/MaterialButton;

    if-eqz v6, :cond_0

    .line 106
    sget v0, Lcom/gunes/tv/R$id;->btn_sections_save:I

    .line 107
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lcom/google/android/material/button/MaterialButton;

    if-eqz v7, :cond_0

    .line 112
    sget v0, Lcom/gunes/tv/R$id;->rv_home_sections:I

    .line 113
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v8, :cond_0

    .line 118
    sget v0, Lcom/gunes/tv/R$id;->tv_dialog_hint:I

    .line 119
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroid/widget/TextView;

    if-eqz v9, :cond_0

    .line 124
    sget v0, Lcom/gunes/tv/R$id;->tv_dialog_title:I

    .line 125
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Landroid/widget/TextView;

    if-eqz v10, :cond_0

    .line 130
    new-instance v2, Lcom/gunes/tv/databinding/DialogHomeSectionsConfigBinding;

    move-object v3, p0

    check-cast v3, Landroid/widget/LinearLayout;

    invoke-direct/range {v2 .. v10}, Lcom/gunes/tv/databinding/DialogHomeSectionsConfigBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/button/MaterialButton;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object v2

    .line 134
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 135
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/gunes/tv/databinding/DialogHomeSectionsConfigBinding;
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

    .line 69
    invoke-static {p0, v0, v1}, Lcom/gunes/tv/databinding/DialogHomeSectionsConfigBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/DialogHomeSectionsConfigBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/DialogHomeSectionsConfigBinding;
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

    .line 75
    sget v0, Lcom/gunes/tv/R$layout;->dialog_home_sections_config:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 77
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 79
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/databinding/DialogHomeSectionsConfigBinding;->bind(Landroid/view/View;)Lcom/gunes/tv/databinding/DialogHomeSectionsConfigBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 21
    invoke-virtual {p0}, Lcom/gunes/tv/databinding/DialogHomeSectionsConfigBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/gunes/tv/databinding/DialogHomeSectionsConfigBinding;->rootView:Landroid/widget/LinearLayout;

    return-object v0
.end method
