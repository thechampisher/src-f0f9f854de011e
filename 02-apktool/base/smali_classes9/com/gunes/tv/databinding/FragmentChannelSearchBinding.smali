.class public final Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;
.super Ljava/lang/Object;
.source "FragmentChannelSearchBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final btnBack:Landroid/widget/ImageButton;

.field public final btnClearQuery:Landroid/widget/ImageButton;

.field public final btnToggleKeyboard:Landroid/widget/ImageButton;

.field public final chipGroupHistory:Lcom/google/android/material/chip/ChipGroup;

.field public final chipSearchAll:Landroid/widget/TextView;

.field public final chipSearchChannels:Landroid/widget/TextView;

.field public final chipSearchRadio:Landroid/widget/TextView;

.field public final chipSearchVod:Landroid/widget/TextView;

.field public final chipSearchWeb:Landroid/widget/TextView;

.field public final keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

.field public final layoutHistory:Landroid/widget/LinearLayout;

.field public final layoutLeftPanel:Landroid/widget/LinearLayout;

.field public final layoutResultsContainer:Landroid/widget/FrameLayout;

.field public final layoutSearchInput:Landroid/widget/LinearLayout;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final scrollSearchCategories:Landroid/widget/HorizontalScrollView;

.field public final searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

.field public final tvHistoryLabel:Landroid/widget/TextView;

.field public final tvNoResults:Landroid/widget/TextView;

.field public final tvSearchQuery:Landroid/widget/EditText;


# direct methods
.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Lcom/google/android/material/chip/ChipGroup;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/FrameLayout;Landroid/widget/LinearLayout;Landroid/widget/HorizontalScrollView;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/EditText;)V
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
            "chipSearchAll",
            "chipSearchChannels",
            "chipSearchRadio",
            "chipSearchVod",
            "chipSearchWeb",
            "keyboardRecycler",
            "layoutHistory",
            "layoutLeftPanel",
            "layoutResultsContainer",
            "layoutSearchInput",
            "scrollSearchCategories",
            "searchResultsRecycler",
            "tvHistoryLabel",
            "tvNoResults",
            "tvSearchQuery"
        }
    .end annotation

    .line 199
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 200
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->rootView:Landroid/widget/LinearLayout;

    .line 201
    iput-object p2, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnBack:Landroid/widget/ImageButton;

    .line 202
    iput-object p3, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnClearQuery:Landroid/widget/ImageButton;

    .line 203
    iput-object p4, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnToggleKeyboard:Landroid/widget/ImageButton;

    .line 204
    iput-object p5, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipGroupHistory:Lcom/google/android/material/chip/ChipGroup;

    .line 205
    iput-object p6, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipSearchAll:Landroid/widget/TextView;

    .line 206
    iput-object p7, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipSearchChannels:Landroid/widget/TextView;

    .line 207
    iput-object p8, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipSearchRadio:Landroid/widget/TextView;

    .line 208
    iput-object p9, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipSearchVod:Landroid/widget/TextView;

    .line 209
    iput-object p10, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipSearchWeb:Landroid/widget/TextView;

    .line 210
    iput-object p11, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    .line 211
    iput-object p12, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->layoutHistory:Landroid/widget/LinearLayout;

    .line 212
    iput-object p13, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->layoutLeftPanel:Landroid/widget/LinearLayout;

    .line 213
    iput-object p14, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->layoutResultsContainer:Landroid/widget/FrameLayout;

    .line 214
    iput-object p15, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->layoutSearchInput:Landroid/widget/LinearLayout;

    move-object/from16 p1, p16

    .line 215
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->scrollSearchCategories:Landroid/widget/HorizontalScrollView;

    move-object/from16 p1, p17

    .line 216
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    move-object/from16 p1, p18

    .line 217
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvHistoryLabel:Landroid/widget/TextView;

    move-object/from16 p1, p19

    .line 218
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvNoResults:Landroid/widget/TextView;

    move-object/from16 p1, p20

    .line 219
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;
    .locals 24
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rootView"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 249
    sget v1, Lcom/gunes/tv/R$id;->btn_back:I

    .line 250
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/widget/ImageButton;

    if-eqz v5, :cond_0

    .line 255
    sget v1, Lcom/gunes/tv/R$id;->btn_clear_query:I

    .line 256
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Landroid/widget/ImageButton;

    if-eqz v6, :cond_0

    .line 261
    sget v1, Lcom/gunes/tv/R$id;->btn_toggle_keyboard:I

    .line 262
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Landroid/widget/ImageButton;

    if-eqz v7, :cond_0

    .line 267
    sget v1, Lcom/gunes/tv/R$id;->chip_group_history:I

    .line 268
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/google/android/material/chip/ChipGroup;

    if-eqz v8, :cond_0

    .line 273
    sget v1, Lcom/gunes/tv/R$id;->chip_search_all:I

    .line 274
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroid/widget/TextView;

    .line 276
    sget v1, Lcom/gunes/tv/R$id;->chip_search_channels:I

    .line 277
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Landroid/widget/TextView;

    .line 279
    sget v1, Lcom/gunes/tv/R$id;->chip_search_radio:I

    .line 280
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Landroid/widget/TextView;

    .line 282
    sget v1, Lcom/gunes/tv/R$id;->chip_search_vod:I

    .line 283
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Landroid/widget/TextView;

    .line 285
    sget v1, Lcom/gunes/tv/R$id;->chip_search_web:I

    .line 286
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v13, v1

    check-cast v13, Landroid/widget/TextView;

    .line 288
    sget v1, Lcom/gunes/tv/R$id;->keyboard_recycler:I

    .line 289
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v14, :cond_0

    .line 294
    sget v1, Lcom/gunes/tv/R$id;->layout_history:I

    .line 295
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Landroid/widget/LinearLayout;

    if-eqz v15, :cond_0

    .line 300
    sget v1, Lcom/gunes/tv/R$id;->layout_left_panel:I

    .line 301
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object/from16 v16, v1

    check-cast v16, Landroid/widget/LinearLayout;

    .line 303
    sget v1, Lcom/gunes/tv/R$id;->layout_results_container:I

    .line 304
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object/from16 v17, v1

    check-cast v17, Landroid/widget/FrameLayout;

    .line 306
    sget v1, Lcom/gunes/tv/R$id;->layout_search_input:I

    .line 307
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v18, v2

    check-cast v18, Landroid/widget/LinearLayout;

    if-eqz v18, :cond_0

    .line 312
    sget v1, Lcom/gunes/tv/R$id;->scroll_search_categories:I

    .line 313
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object/from16 v19, v1

    check-cast v19, Landroid/widget/HorizontalScrollView;

    .line 315
    sget v1, Lcom/gunes/tv/R$id;->search_results_recycler:I

    .line 316
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v20, v2

    check-cast v20, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v20, :cond_0

    .line 321
    sget v1, Lcom/gunes/tv/R$id;->tv_history_label:I

    .line 322
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v21, v2

    check-cast v21, Landroid/widget/TextView;

    if-eqz v21, :cond_0

    .line 327
    sget v1, Lcom/gunes/tv/R$id;->tv_no_results:I

    .line 328
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v22, v2

    check-cast v22, Landroid/widget/TextView;

    if-eqz v22, :cond_0

    .line 333
    sget v1, Lcom/gunes/tv/R$id;->tv_search_query:I

    .line 334
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v23, v2

    check-cast v23, Landroid/widget/EditText;

    if-eqz v23, :cond_0

    .line 339
    new-instance v3, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-object v4, v0

    check-cast v4, Landroid/widget/LinearLayout;

    invoke-direct/range {v3 .. v23}, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Lcom/google/android/material/chip/ChipGroup;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/FrameLayout;Landroid/widget/LinearLayout;Landroid/widget/HorizontalScrollView;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/EditText;)V

    return-object v3

    .line 345
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    .line 346
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Missing required view with ID: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;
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

    .line 230
    invoke-static {p0, v0, v1}, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;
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

    .line 236
    sget v0, Lcom/gunes/tv/R$layout;->fragment_channel_search:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 238
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 240
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->bind(Landroid/view/View;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 24
    invoke-virtual {p0}, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
    .locals 1

    .line 225
    iget-object v0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->rootView:Landroid/widget/LinearLayout;

    return-object v0
.end method
