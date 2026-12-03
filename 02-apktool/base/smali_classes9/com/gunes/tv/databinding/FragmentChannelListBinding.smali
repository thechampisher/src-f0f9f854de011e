.class public final Lcom/gunes/tv/databinding/FragmentChannelListBinding;
.super Ljava/lang/Object;
.source "FragmentChannelListBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final btnCategoryFilter:Lcom/google/android/material/button/MaterialButton;

.field public final btnGridBack:Landroid/widget/ImageButton;

.field public final btnOpenSearch:Landroid/widget/ImageButton;

.field public final btnPreviewFullscreen:Landroid/widget/Button;

.field public final btnProviderSwitch:Landroid/widget/TextView;

.field public final btnSort:Lcom/google/android/material/button/MaterialButton;

.field public final categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field public final contentLayout:Landroid/view/View;

.field public final errorAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

.field public final errorLayout:Landroid/widget/LinearLayout;

.field public final errorTextView:Landroid/widget/TextView;

.field public final ivPreviewBackdrop:Landroid/widget/ImageView;

.field public final liveMiniPlayerCard:Lcom/google/android/material/card/MaterialCardView;

.field public final liveMiniPlayerView:Landroidx/media3/ui/PlayerView;

.field public final loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

.field public final previewEpgBar:Landroid/widget/ProgressBar;

.field public final previewLoadingSpinner:Landroid/widget/ProgressBar;

.field public final refreshStatusTextView:Landroid/widget/TextView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final topMenuContainer:Landroid/widget/HorizontalScrollView;

.field public final tvPreviewBadgeLive:Landroid/widget/TextView;

.field public final tvPreviewChannelEpg:Landroid/widget/TextView;

.field public final tvPreviewStreamInfo:Landroid/widget/TextView;

.field public final tvPreviewTimeRemaining:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/google/android/material/button/MaterialButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/Button;Landroid/widget/TextView;Lcom/google/android/material/button/MaterialButton;Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;Lcom/airbnb/lottie/LottieAnimationView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/ImageView;Lcom/google/android/material/card/MaterialCardView;Landroidx/media3/ui/PlayerView;Lcom/airbnb/lottie/LottieAnimationView;Landroid/widget/ProgressBar;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/HorizontalScrollView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "rootView",
            "btnCategoryFilter",
            "btnGridBack",
            "btnOpenSearch",
            "btnPreviewFullscreen",
            "btnProviderSwitch",
            "btnSort",
            "categoryRecyclerView",
            "contentLayout",
            "errorAnimationView",
            "errorLayout",
            "errorTextView",
            "ivPreviewBackdrop",
            "liveMiniPlayerCard",
            "liveMiniPlayerView",
            "loadingAnimationView",
            "previewEpgBar",
            "previewLoadingSpinner",
            "refreshStatusTextView",
            "topMenuContainer",
            "tvPreviewBadgeLive",
            "tvPreviewChannelEpg",
            "tvPreviewStreamInfo",
            "tvPreviewTimeRemaining"
        }
    .end annotation

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 116
    iput-object p2, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnCategoryFilter:Lcom/google/android/material/button/MaterialButton;

    .line 117
    iput-object p3, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnGridBack:Landroid/widget/ImageButton;

    .line 118
    iput-object p4, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnOpenSearch:Landroid/widget/ImageButton;

    .line 119
    iput-object p5, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnPreviewFullscreen:Landroid/widget/Button;

    .line 120
    iput-object p6, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnProviderSwitch:Landroid/widget/TextView;

    .line 121
    iput-object p7, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnSort:Lcom/google/android/material/button/MaterialButton;

    .line 122
    iput-object p8, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 123
    iput-object p9, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->contentLayout:Landroid/view/View;

    .line 124
    iput-object p10, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->errorAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    .line 125
    iput-object p11, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->errorLayout:Landroid/widget/LinearLayout;

    .line 126
    iput-object p12, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->errorTextView:Landroid/widget/TextView;

    .line 127
    iput-object p13, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->ivPreviewBackdrop:Landroid/widget/ImageView;

    .line 128
    iput-object p14, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->liveMiniPlayerCard:Lcom/google/android/material/card/MaterialCardView;

    .line 129
    iput-object p15, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->liveMiniPlayerView:Landroidx/media3/ui/PlayerView;

    move-object/from16 p1, p16

    .line 130
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    move-object/from16 p1, p17

    .line 131
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->previewEpgBar:Landroid/widget/ProgressBar;

    move-object/from16 p1, p18

    .line 132
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->previewLoadingSpinner:Landroid/widget/ProgressBar;

    move-object/from16 p1, p19

    .line 133
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->refreshStatusTextView:Landroid/widget/TextView;

    move-object/from16 p1, p20

    .line 134
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->topMenuContainer:Landroid/widget/HorizontalScrollView;

    move-object/from16 p1, p21

    .line 135
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->tvPreviewBadgeLive:Landroid/widget/TextView;

    move-object/from16 p1, p22

    .line 136
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->tvPreviewChannelEpg:Landroid/widget/TextView;

    move-object/from16 p1, p23

    .line 137
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->tvPreviewStreamInfo:Landroid/widget/TextView;

    move-object/from16 p1, p24

    .line 138
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->tvPreviewTimeRemaining:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/gunes/tv/databinding/FragmentChannelListBinding;
    .locals 28
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rootView"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 168
    sget v1, Lcom/gunes/tv/R$id;->btn_category_filter:I

    .line 169
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/google/android/material/button/MaterialButton;

    if-eqz v5, :cond_0

    .line 174
    sget v1, Lcom/gunes/tv/R$id;->btn_grid_back:I

    .line 175
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Landroid/widget/ImageButton;

    if-eqz v6, :cond_0

    .line 180
    sget v1, Lcom/gunes/tv/R$id;->btn_open_search:I

    .line 181
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Landroid/widget/ImageButton;

    if-eqz v7, :cond_0

    .line 186
    sget v1, Lcom/gunes/tv/R$id;->btn_preview_fullscreen:I

    .line 187
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Landroid/widget/Button;

    if-eqz v8, :cond_0

    .line 192
    sget v1, Lcom/gunes/tv/R$id;->btn_provider_switch:I

    .line 193
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Landroid/widget/TextView;

    if-eqz v9, :cond_0

    .line 198
    sget v1, Lcom/gunes/tv/R$id;->btn_sort:I

    .line 199
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/google/android/material/button/MaterialButton;

    if-eqz v10, :cond_0

    .line 204
    sget v1, Lcom/gunes/tv/R$id;->category_recycler_view:I

    .line 205
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v11, :cond_0

    .line 210
    sget v1, Lcom/gunes/tv/R$id;->content_layout:I

    .line 211
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v12

    if-eqz v12, :cond_0

    .line 216
    sget v1, Lcom/gunes/tv/R$id;->error_animation_view:I

    .line 217
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lcom/airbnb/lottie/LottieAnimationView;

    if-eqz v13, :cond_0

    .line 222
    sget v1, Lcom/gunes/tv/R$id;->error_layout:I

    .line 223
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Landroid/widget/LinearLayout;

    if-eqz v14, :cond_0

    .line 228
    sget v1, Lcom/gunes/tv/R$id;->error_text_view:I

    .line 229
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Landroid/widget/TextView;

    if-eqz v15, :cond_0

    .line 234
    sget v1, Lcom/gunes/tv/R$id;->iv_preview_backdrop:I

    .line 235
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Landroid/widget/ImageView;

    if-eqz v16, :cond_0

    .line 240
    sget v1, Lcom/gunes/tv/R$id;->live_mini_player_card:I

    .line 241
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v17, v2

    check-cast v17, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v17, :cond_0

    .line 246
    sget v1, Lcom/gunes/tv/R$id;->live_mini_player_view:I

    .line 247
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v18, v2

    check-cast v18, Landroidx/media3/ui/PlayerView;

    if-eqz v18, :cond_0

    .line 252
    sget v1, Lcom/gunes/tv/R$id;->loading_animation_view:I

    .line 253
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v19, v2

    check-cast v19, Lcom/airbnb/lottie/LottieAnimationView;

    if-eqz v19, :cond_0

    .line 258
    sget v1, Lcom/gunes/tv/R$id;->preview_epg_bar:I

    .line 259
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v20, v2

    check-cast v20, Landroid/widget/ProgressBar;

    if-eqz v20, :cond_0

    .line 264
    sget v1, Lcom/gunes/tv/R$id;->preview_loading_spinner:I

    .line 265
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v21, v2

    check-cast v21, Landroid/widget/ProgressBar;

    if-eqz v21, :cond_0

    .line 270
    sget v1, Lcom/gunes/tv/R$id;->refresh_status_text_view:I

    .line 271
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v22, v2

    check-cast v22, Landroid/widget/TextView;

    if-eqz v22, :cond_0

    .line 276
    sget v1, Lcom/gunes/tv/R$id;->top_menu_container:I

    .line 277
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v23, v2

    check-cast v23, Landroid/widget/HorizontalScrollView;

    if-eqz v23, :cond_0

    .line 282
    sget v1, Lcom/gunes/tv/R$id;->tv_preview_badge_live:I

    .line 283
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v24, v2

    check-cast v24, Landroid/widget/TextView;

    if-eqz v24, :cond_0

    .line 288
    sget v1, Lcom/gunes/tv/R$id;->tv_preview_channel_epg:I

    .line 289
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v25, v2

    check-cast v25, Landroid/widget/TextView;

    if-eqz v25, :cond_0

    .line 294
    sget v1, Lcom/gunes/tv/R$id;->tv_preview_stream_info:I

    .line 295
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v26, v2

    check-cast v26, Landroid/widget/TextView;

    if-eqz v26, :cond_0

    .line 300
    sget v1, Lcom/gunes/tv/R$id;->tv_preview_time_remaining:I

    .line 301
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v27, v2

    check-cast v27, Landroid/widget/TextView;

    if-eqz v27, :cond_0

    .line 306
    new-instance v3, Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-object v4, v0

    check-cast v4, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-direct/range {v3 .. v27}, Lcom/gunes/tv/databinding/FragmentChannelListBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/google/android/material/button/MaterialButton;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/Button;Landroid/widget/TextView;Lcom/google/android/material/button/MaterialButton;Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;Lcom/airbnb/lottie/LottieAnimationView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/ImageView;Lcom/google/android/material/card/MaterialCardView;Landroidx/media3/ui/PlayerView;Lcom/airbnb/lottie/LottieAnimationView;Landroid/widget/ProgressBar;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/HorizontalScrollView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object v3

    .line 313
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    .line 314
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Missing required view with ID: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/gunes/tv/databinding/FragmentChannelListBinding;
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

    .line 149
    invoke-static {p0, v0, v1}, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentChannelListBinding;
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

    .line 155
    sget v0, Lcom/gunes/tv/R$layout;->fragment_channel_list:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 157
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 159
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->bind(Landroid/view/View;)Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 29
    invoke-virtual {p0}, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

    return-object v0
.end method
