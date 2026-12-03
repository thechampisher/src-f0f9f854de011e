.class public final Lcom/gunes/tv/databinding/DialogBrowserAdblockSettingsBinding;
.super Ljava/lang/Object;
.source "DialogBrowserAdblockSettingsBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final btnCloseAdblockDialog:Landroid/widget/ImageButton;

.field public final optAdblockLight:Landroid/widget/LinearLayout;

.field public final optAdblockOff:Landroid/widget/LinearLayout;

.field public final optAdblockStandard:Landroid/widget/LinearLayout;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final tvTitleLight:Landroid/widget/TextView;

.field public final tvTitleOff:Landroid/widget/TextView;

.field public final tvTitleStandard:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
            "btnCloseAdblockDialog",
            "optAdblockLight",
            "optAdblockOff",
            "optAdblockStandard",
            "tvTitleLight",
            "tvTitleOff",
            "tvTitleStandard"
        }
    .end annotation

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogBrowserAdblockSettingsBinding;->rootView:Landroid/widget/LinearLayout;

    .line 50
    iput-object p2, p0, Lcom/gunes/tv/databinding/DialogBrowserAdblockSettingsBinding;->btnCloseAdblockDialog:Landroid/widget/ImageButton;

    .line 51
    iput-object p3, p0, Lcom/gunes/tv/databinding/DialogBrowserAdblockSettingsBinding;->optAdblockLight:Landroid/widget/LinearLayout;

    .line 52
    iput-object p4, p0, Lcom/gunes/tv/databinding/DialogBrowserAdblockSettingsBinding;->optAdblockOff:Landroid/widget/LinearLayout;

    .line 53
    iput-object p5, p0, Lcom/gunes/tv/databinding/DialogBrowserAdblockSettingsBinding;->optAdblockStandard:Landroid/widget/LinearLayout;

    .line 54
    iput-object p6, p0, Lcom/gunes/tv/databinding/DialogBrowserAdblockSettingsBinding;->tvTitleLight:Landroid/widget/TextView;

    .line 55
    iput-object p7, p0, Lcom/gunes/tv/databinding/DialogBrowserAdblockSettingsBinding;->tvTitleOff:Landroid/widget/TextView;

    .line 56
    iput-object p8, p0, Lcom/gunes/tv/databinding/DialogBrowserAdblockSettingsBinding;->tvTitleStandard:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/gunes/tv/databinding/DialogBrowserAdblockSettingsBinding;
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rootView"
        }
    .end annotation

    .line 86
    sget v0, Lcom/gunes/tv/R$id;->btn_close_adblock_dialog:I

    .line 87
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/ImageButton;

    if-eqz v4, :cond_0

    .line 92
    sget v0, Lcom/gunes/tv/R$id;->opt_adblock_light:I

    .line 93
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_0

    .line 98
    sget v0, Lcom/gunes/tv/R$id;->opt_adblock_off:I

    .line 99
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/widget/LinearLayout;

    if-eqz v6, :cond_0

    .line 104
    sget v0, Lcom/gunes/tv/R$id;->opt_adblock_standard:I

    .line 105
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/LinearLayout;

    if-eqz v7, :cond_0

    .line 110
    sget v0, Lcom/gunes/tv/R$id;->tv_title_light:I

    .line 111
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroid/widget/TextView;

    if-eqz v8, :cond_0

    .line 116
    sget v0, Lcom/gunes/tv/R$id;->tv_title_off:I

    .line 117
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroid/widget/TextView;

    if-eqz v9, :cond_0

    .line 122
    sget v0, Lcom/gunes/tv/R$id;->tv_title_standard:I

    .line 123
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Landroid/widget/TextView;

    if-eqz v10, :cond_0

    .line 128
    new-instance v2, Lcom/gunes/tv/databinding/DialogBrowserAdblockSettingsBinding;

    move-object v3, p0

    check-cast v3, Landroid/widget/LinearLayout;

    invoke-direct/range {v2 .. v10}, Lcom/gunes/tv/databinding/DialogBrowserAdblockSettingsBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object v2

    .line 132
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 133
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/gunes/tv/databinding/DialogBrowserAdblockSettingsBinding;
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

    .line 67
    invoke-static {p0, v0, v1}, Lcom/gunes/tv/databinding/DialogBrowserAdblockSettingsBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/DialogBrowserAdblockSettingsBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/DialogBrowserAdblockSettingsBinding;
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

    .line 73
    sget v0, Lcom/gunes/tv/R$layout;->dialog_browser_adblock_settings:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 75
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 77
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/databinding/DialogBrowserAdblockSettingsBinding;->bind(Landroid/view/View;)Lcom/gunes/tv/databinding/DialogBrowserAdblockSettingsBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 19
    invoke-virtual {p0}, Lcom/gunes/tv/databinding/DialogBrowserAdblockSettingsBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/gunes/tv/databinding/DialogBrowserAdblockSettingsBinding;->rootView:Landroid/widget/LinearLayout;

    return-object v0
.end method
