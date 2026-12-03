.class public final Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;
.super Ljava/lang/Object;
.source "FragmentAddChannelToUserListBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final btnCancel:Landroid/widget/Button;

.field public final btnSave:Landroid/widget/Button;

.field public final btnSelectCategory:Landroid/widget/Button;

.field public final btnSelectList:Landroid/widget/Button;

.field public final etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

.field public final etChannelName:Lcom/google/android/material/textfield/TextInputEditText;

.field public final etListName:Lcom/google/android/material/textfield/TextInputEditText;

.field public final ivChannelLogo:Landroid/widget/ImageView;

.field private final rootView:Landroid/widget/ScrollView;

.field public final tvChannelMeta:Landroid/widget/TextView;

.field public final tvChannelName:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/widget/ScrollView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Lcom/google/android/material/textfield/TextInputEditText;Lcom/google/android/material/textfield/TextInputEditText;Lcom/google/android/material/textfield/TextInputEditText;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
            0x0,
            0x0
        }
        names = {
            "rootView",
            "btnCancel",
            "btnSave",
            "btnSelectCategory",
            "btnSelectList",
            "etCategoryName",
            "etChannelName",
            "etListName",
            "ivChannelLogo",
            "tvChannelMeta",
            "tvChannelName"
        }
    .end annotation

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->rootView:Landroid/widget/ScrollView;

    .line 62
    iput-object p2, p0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->btnCancel:Landroid/widget/Button;

    .line 63
    iput-object p3, p0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->btnSave:Landroid/widget/Button;

    .line 64
    iput-object p4, p0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->btnSelectCategory:Landroid/widget/Button;

    .line 65
    iput-object p5, p0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->btnSelectList:Landroid/widget/Button;

    .line 66
    iput-object p6, p0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

    .line 67
    iput-object p7, p0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etChannelName:Lcom/google/android/material/textfield/TextInputEditText;

    .line 68
    iput-object p8, p0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etListName:Lcom/google/android/material/textfield/TextInputEditText;

    .line 69
    iput-object p9, p0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->ivChannelLogo:Landroid/widget/ImageView;

    .line 70
    iput-object p10, p0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->tvChannelMeta:Landroid/widget/TextView;

    .line 71
    iput-object p11, p0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->tvChannelName:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;
    .locals 14
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rootView"
        }
    .end annotation

    .line 101
    sget v0, Lcom/gunes/tv/R$id;->btn_cancel:I

    .line 102
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/Button;

    if-eqz v4, :cond_0

    .line 107
    sget v0, Lcom/gunes/tv/R$id;->btn_save:I

    .line 108
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/Button;

    if-eqz v5, :cond_0

    .line 113
    sget v0, Lcom/gunes/tv/R$id;->btn_select_category:I

    .line 114
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/widget/Button;

    if-eqz v6, :cond_0

    .line 119
    sget v0, Lcom/gunes/tv/R$id;->btn_select_list:I

    .line 120
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/Button;

    if-eqz v7, :cond_0

    .line 125
    sget v0, Lcom/gunes/tv/R$id;->et_category_name:I

    .line 126
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lcom/google/android/material/textfield/TextInputEditText;

    if-eqz v8, :cond_0

    .line 131
    sget v0, Lcom/gunes/tv/R$id;->et_channel_name:I

    .line 132
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lcom/google/android/material/textfield/TextInputEditText;

    if-eqz v9, :cond_0

    .line 137
    sget v0, Lcom/gunes/tv/R$id;->et_list_name:I

    .line 138
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lcom/google/android/material/textfield/TextInputEditText;

    if-eqz v10, :cond_0

    .line 143
    sget v0, Lcom/gunes/tv/R$id;->iv_channel_logo:I

    .line 144
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Landroid/widget/ImageView;

    if-eqz v11, :cond_0

    .line 149
    sget v0, Lcom/gunes/tv/R$id;->tv_channel_meta:I

    .line 150
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Landroid/widget/TextView;

    if-eqz v12, :cond_0

    .line 155
    sget v0, Lcom/gunes/tv/R$id;->tv_channel_name:I

    .line 156
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v13, v1

    check-cast v13, Landroid/widget/TextView;

    if-eqz v13, :cond_0

    .line 161
    new-instance v2, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-object v3, p0

    check-cast v3, Landroid/widget/ScrollView;

    invoke-direct/range {v2 .. v13}, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;-><init>(Landroid/widget/ScrollView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Lcom/google/android/material/textfield/TextInputEditText;Lcom/google/android/material/textfield/TextInputEditText;Lcom/google/android/material/textfield/TextInputEditText;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object v2

    .line 165
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 166
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;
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

    .line 82
    invoke-static {p0, v0, v1}, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;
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

    .line 88
    sget v0, Lcom/gunes/tv/R$layout;->fragment_add_channel_to_user_list:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 90
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 92
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->bind(Landroid/view/View;)Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 21
    invoke-virtual {p0}, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/ScrollView;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->rootView:Landroid/widget/ScrollView;

    return-object v0
.end method
