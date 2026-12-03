.class public final Lcom/gunes/tv/databinding/FragmentVodSearchBinding;
.super Ljava/lang/Object;
.source "FragmentVodSearchBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final btnBack:Landroid/widget/ImageButton;

.field public final btnClearQuery:Landroid/widget/ImageButton;

.field public final btnToggleKeyboard:Landroid/widget/ImageButton;

.field public final chipGroupHistory:Lcom/google/android/material/chip/ChipGroup;

.field public final keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

.field public final layoutHistory:Landroid/widget/LinearLayout;

.field public final layoutLeftPanel:Landroid/widget/LinearLayout;

.field public final layoutOnlineSearchStatus:Landroid/widget/LinearLayout;

.field public final layoutResultsContainer:Landroid/widget/LinearLayout;

.field public final layoutSearchInput:Landroid/widget/LinearLayout;

.field public final pbOnlineSearch:Landroid/widget/ProgressBar;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

.field public final tvHistoryLabel:Landroid/widget/TextView;

.field public final tvNoResults:Landroid/widget/TextView;

.field public final tvOnlineSearchStatus:Landroid/widget/TextView;

.field public final tvSearchQuery:Landroid/widget/EditText;


# direct methods
.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Lcom/google/android/material/chip/ChipGroup;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/EditText;)V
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
            "btnBack",
            "btnClearQuery",
            "btnToggleKeyboard",
            "chipGroupHistory",
            "keyboardRecycler",
            "layoutHistory",
            "layoutLeftPanel",
            "layoutOnlineSearchStatus",
            "layoutResultsContainer",
            "layoutSearchInput",
            "pbOnlineSearch",
            "searchResultsRecycler",
            "tvHistoryLabel",
            "tvNoResults",
            "tvOnlineSearchStatus",
            "tvSearchQuery"
        }
    .end annotation

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->rootView:Landroid/widget/LinearLayout;

    .line 111
    iput-object p2, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnBack:Landroid/widget/ImageButton;

    .line 112
    iput-object p3, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    .line 113
    iput-object p4, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnToggleKeyboard:Landroid/widget/ImageButton;

    .line 114
    iput-object p5, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->chipGroupHistory:Lcom/google/android/material/chip/ChipGroup;

    .line 115
    iput-object p6, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    .line 116
    iput-object p7, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->layoutHistory:Landroid/widget/LinearLayout;

    .line 117
    iput-object p8, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->layoutLeftPanel:Landroid/widget/LinearLayout;

    .line 118
    iput-object p9, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->layoutOnlineSearchStatus:Landroid/widget/LinearLayout;

    .line 119
    iput-object p10, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->layoutResultsContainer:Landroid/widget/LinearLayout;

    .line 120
    iput-object p11, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->layoutSearchInput:Landroid/widget/LinearLayout;

    .line 121
    iput-object p12, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->pbOnlineSearch:Landroid/widget/ProgressBar;

    .line 122
    iput-object p13, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    .line 123
    iput-object p14, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvHistoryLabel:Landroid/widget/TextView;

    .line 124
    iput-object p15, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvNoResults:Landroid/widget/TextView;

    move-object/from16 p1, p16

    .line 125
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvOnlineSearchStatus:Landroid/widget/TextView;

    move-object/from16 p1, p17

    .line 126
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/gunes/tv/databinding/FragmentVodSearchBinding;
    .locals 21
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rootView"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 156
    sget v1, Lcom/gunes/tv/R$id;->btn_back:I

    .line 157
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/widget/ImageButton;

    if-eqz v5, :cond_0

    .line 162
    sget v1, Lcom/gunes/tv/R$id;->btn_clear_query:I

    .line 163
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Landroid/widget/ImageButton;

    if-eqz v6, :cond_0

    .line 168
    sget v1, Lcom/gunes/tv/R$id;->btn_toggle_keyboard:I

    .line 169
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Landroid/widget/ImageButton;

    if-eqz v7, :cond_0

    .line 174
    sget v1, Lcom/gunes/tv/R$id;->chip_group_history:I

    .line 175
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/google/android/material/chip/ChipGroup;

    if-eqz v8, :cond_0

    .line 180
    sget v1, Lcom/gunes/tv/R$id;->keyboard_recycler:I

    .line 181
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v9, :cond_0

    .line 186
    sget v1, Lcom/gunes/tv/R$id;->layout_history:I

    .line 187
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Landroid/widget/LinearLayout;

    if-eqz v10, :cond_0

    .line 192
    sget v1, Lcom/gunes/tv/R$id;->layout_left_panel:I

    .line 193
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Landroid/widget/LinearLayout;

    .line 195
    sget v1, Lcom/gunes/tv/R$id;->layout_online_search_status:I

    .line 196
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Landroid/widget/LinearLayout;

    if-eqz v12, :cond_0

    .line 201
    sget v1, Lcom/gunes/tv/R$id;->layout_results_container:I

    .line 202
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v13, v1

    check-cast v13, Landroid/widget/LinearLayout;

    .line 204
    sget v1, Lcom/gunes/tv/R$id;->layout_search_input:I

    .line 205
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Landroid/widget/LinearLayout;

    if-eqz v14, :cond_0

    .line 210
    sget v1, Lcom/gunes/tv/R$id;->pb_online_search:I

    .line 211
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Landroid/widget/ProgressBar;

    if-eqz v15, :cond_0

    .line 216
    sget v1, Lcom/gunes/tv/R$id;->search_results_recycler:I

    .line 217
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v16, :cond_0

    .line 222
    sget v1, Lcom/gunes/tv/R$id;->tv_history_label:I

    .line 223
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v17, v2

    check-cast v17, Landroid/widget/TextView;

    if-eqz v17, :cond_0

    .line 228
    sget v1, Lcom/gunes/tv/R$id;->tv_no_results:I

    .line 229
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v18, v2

    check-cast v18, Landroid/widget/TextView;

    if-eqz v18, :cond_0

    .line 234
    sget v1, Lcom/gunes/tv/R$id;->tv_online_search_status:I

    .line 235
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v19, v2

    check-cast v19, Landroid/widget/TextView;

    if-eqz v19, :cond_0

    .line 240
    sget v1, Lcom/gunes/tv/R$id;->tv_search_query:I

    .line 241
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v20, v2

    check-cast v20, Landroid/widget/EditText;

    if-eqz v20, :cond_0

    .line 246
    new-instance v3, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-object v4, v0

    check-cast v4, Landroid/widget/LinearLayout;

    invoke-direct/range {v3 .. v20}, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Lcom/google/android/material/chip/ChipGroup;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/EditText;)V

    return-object v3

    .line 251
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    .line 252
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Missing required view with ID: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/gunes/tv/databinding/FragmentVodSearchBinding;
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

    .line 137
    invoke-static {p0, v0, v1}, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentVodSearchBinding;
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

    .line 143
    sget v0, Lcom/gunes/tv/R$layout;->fragment_vod_search:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 145
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 147
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->bind(Landroid/view/View;)Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 23
    invoke-virtual {p0}, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
    .locals 1

    .line 132
    iget-object v0, p0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->rootView:Landroid/widget/LinearLayout;

    return-object v0
.end method
