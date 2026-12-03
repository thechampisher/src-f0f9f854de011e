.class public final Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;
.super Ljava/lang/Object;
.source "DialogAddBrowserShortcutBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final btnCancelShortcut:Landroid/widget/Button;

.field public final btnCloseShortcutDialog:Landroid/widget/ImageButton;

.field public final btnResetShortcutsDefault:Landroid/widget/Button;

.field public final btnSaveShortcut:Landroid/widget/Button;

.field public final btnUseCurrentPage:Landroid/widget/Button;

.field public final etShortcutTitle:Landroid/widget/EditText;

.field public final etShortcutUrl:Landroid/widget/EditText;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final tvDialogShortcutTitle:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/Button;Landroid/widget/ImageButton;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;)V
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
            "btnCancelShortcut",
            "btnCloseShortcutDialog",
            "btnResetShortcutsDefault",
            "btnSaveShortcut",
            "btnUseCurrentPage",
            "etShortcutTitle",
            "etShortcutUrl",
            "tvDialogShortcutTitle"
        }
    .end annotation

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;->rootView:Landroid/widget/LinearLayout;

    .line 55
    iput-object p2, p0, Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;->btnCancelShortcut:Landroid/widget/Button;

    .line 56
    iput-object p3, p0, Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;->btnCloseShortcutDialog:Landroid/widget/ImageButton;

    .line 57
    iput-object p4, p0, Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;->btnResetShortcutsDefault:Landroid/widget/Button;

    .line 58
    iput-object p5, p0, Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;->btnSaveShortcut:Landroid/widget/Button;

    .line 59
    iput-object p6, p0, Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;->btnUseCurrentPage:Landroid/widget/Button;

    .line 60
    iput-object p7, p0, Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;->etShortcutTitle:Landroid/widget/EditText;

    .line 61
    iput-object p8, p0, Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;->etShortcutUrl:Landroid/widget/EditText;

    .line 62
    iput-object p9, p0, Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;->tvDialogShortcutTitle:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rootView"
        }
    .end annotation

    .line 92
    sget v0, Lcom/gunes/tv/R$id;->btn_cancel_shortcut:I

    .line 93
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/Button;

    if-eqz v4, :cond_0

    .line 98
    sget v0, Lcom/gunes/tv/R$id;->btn_close_shortcut_dialog:I

    .line 99
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/ImageButton;

    if-eqz v5, :cond_0

    .line 104
    sget v0, Lcom/gunes/tv/R$id;->btn_reset_shortcuts_default:I

    .line 105
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/widget/Button;

    if-eqz v6, :cond_0

    .line 110
    sget v0, Lcom/gunes/tv/R$id;->btn_save_shortcut:I

    .line 111
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/Button;

    if-eqz v7, :cond_0

    .line 116
    sget v0, Lcom/gunes/tv/R$id;->btn_use_current_page:I

    .line 117
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroid/widget/Button;

    if-eqz v8, :cond_0

    .line 122
    sget v0, Lcom/gunes/tv/R$id;->et_shortcut_title:I

    .line 123
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroid/widget/EditText;

    if-eqz v9, :cond_0

    .line 128
    sget v0, Lcom/gunes/tv/R$id;->et_shortcut_url:I

    .line 129
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Landroid/widget/EditText;

    if-eqz v10, :cond_0

    .line 134
    sget v0, Lcom/gunes/tv/R$id;->tv_dialog_shortcut_title:I

    .line 135
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Landroid/widget/TextView;

    if-eqz v11, :cond_0

    .line 140
    new-instance v2, Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;

    move-object v3, p0

    check-cast v3, Landroid/widget/LinearLayout;

    invoke-direct/range {v2 .. v11}, Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/Button;Landroid/widget/ImageButton;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;)V

    return-object v2

    .line 144
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 145
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;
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

    .line 73
    invoke-static {p0, v0, v1}, Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;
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

    .line 79
    sget v0, Lcom/gunes/tv/R$layout;->dialog_add_browser_shortcut:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 81
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 83
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;->bind(Landroid/view/View;)Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 21
    invoke-virtual {p0}, Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/gunes/tv/databinding/DialogAddBrowserShortcutBinding;->rootView:Landroid/widget/LinearLayout;

    return-object v0
.end method
