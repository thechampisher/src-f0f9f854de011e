.class public final Lcom/gunes/tv/databinding/FragmentVodDetailBinding;
.super Ljava/lang/Object;
.source "FragmentVodDetailBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final backdropContainer:Landroid/widget/FrameLayout;

.field public final btnBack:Landroid/widget/ImageButton;

.field public final btnDownload:Landroid/widget/Button;

.field public final btnPlay:Landroid/widget/Button;

.field public final btnResume:Landroid/widget/Button;

.field public final btnReverseEpisodes:Landroid/widget/Button;

.field public final btnTrailer:Landroid/widget/Button;

.field public final btnWatchlist:Landroid/widget/Button;

.field public final contentLayout:Landroidx/core/widget/NestedScrollView;

.field public final ivBackdrop:Landroid/widget/ImageView;

.field public final ivPoster:Lcom/google/android/material/imageview/ShapeableImageView;

.field public final layoutButtons:Landroid/widget/LinearLayout;

.field public final layoutCredits:Landroid/widget/LinearLayout;

.field public final layoutMetaChips:Landroid/widget/LinearLayout;

.field public final layoutMovieDetails:Landroid/widget/LinearLayout;

.field public final loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

.field public final loadingLayout:Landroid/widget/FrameLayout;

.field public final progressBar:Landroid/widget/ProgressBar;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final seasonsLayout:Landroid/widget/LinearLayout;

.field public final seasonsRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field public final tvCast:Landroid/widget/TextView;

.field public final tvDescription:Landroid/widget/TextView;

.field public final tvDirector:Landroid/widget/TextView;

.field public final tvGenres:Landroid/widget/TextView;

.field public final tvPlatform:Landroid/widget/TextView;

.field public final tvQualityBadge:Landroid/widget/TextView;

.field public final tvRating:Landroid/widget/TextView;

.field public final tvSourceBadge:Landroid/widget/TextView;

.field public final tvSubtitlesBadge:Landroid/widget/TextView;

.field public final tvTitle:Landroid/widget/TextView;

.field public final tvYear:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/FrameLayout;Landroid/widget/ImageButton;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroidx/core/widget/NestedScrollView;Landroid/widget/ImageView;Lcom/google/android/material/imageview/ShapeableImageView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lcom/airbnb/lottie/LottieAnimationView;Landroid/widget/FrameLayout;Landroid/widget/ProgressBar;Landroid/widget/LinearLayout;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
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
            "backdropContainer",
            "btnBack",
            "btnDownload",
            "btnPlay",
            "btnResume",
            "btnReverseEpisodes",
            "btnTrailer",
            "btnWatchlist",
            "contentLayout",
            "ivBackdrop",
            "ivPoster",
            "layoutButtons",
            "layoutCredits",
            "layoutMetaChips",
            "layoutMovieDetails",
            "loadingAnimationView",
            "loadingLayout",
            "progressBar",
            "seasonsLayout",
            "seasonsRecyclerView",
            "tvCast",
            "tvDescription",
            "tvDirector",
            "tvGenres",
            "tvPlatform",
            "tvQualityBadge",
            "tvRating",
            "tvSourceBadge",
            "tvSubtitlesBadge",
            "tvTitle",
            "tvYear"
        }
    .end annotation

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 139
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 140
    iput-object p2, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->backdropContainer:Landroid/widget/FrameLayout;

    .line 141
    iput-object p3, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->btnBack:Landroid/widget/ImageButton;

    .line 142
    iput-object p4, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->btnDownload:Landroid/widget/Button;

    .line 143
    iput-object p5, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->btnPlay:Landroid/widget/Button;

    .line 144
    iput-object p6, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->btnResume:Landroid/widget/Button;

    .line 145
    iput-object p7, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->btnReverseEpisodes:Landroid/widget/Button;

    .line 146
    iput-object p8, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->btnTrailer:Landroid/widget/Button;

    .line 147
    iput-object p9, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->btnWatchlist:Landroid/widget/Button;

    .line 148
    iput-object p10, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->contentLayout:Landroidx/core/widget/NestedScrollView;

    .line 149
    iput-object p11, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->ivBackdrop:Landroid/widget/ImageView;

    .line 150
    iput-object p12, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->ivPoster:Lcom/google/android/material/imageview/ShapeableImageView;

    .line 151
    iput-object p13, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->layoutButtons:Landroid/widget/LinearLayout;

    .line 152
    iput-object p14, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->layoutCredits:Landroid/widget/LinearLayout;

    .line 153
    iput-object p15, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->layoutMetaChips:Landroid/widget/LinearLayout;

    move-object/from16 p1, p16

    .line 154
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->layoutMovieDetails:Landroid/widget/LinearLayout;

    move-object/from16 p1, p17

    .line 155
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    move-object/from16 p1, p18

    .line 156
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->loadingLayout:Landroid/widget/FrameLayout;

    move-object/from16 p1, p19

    .line 157
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->progressBar:Landroid/widget/ProgressBar;

    move-object/from16 p1, p20

    .line 158
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->seasonsLayout:Landroid/widget/LinearLayout;

    move-object/from16 p1, p21

    .line 159
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->seasonsRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    move-object/from16 p1, p22

    .line 160
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->tvCast:Landroid/widget/TextView;

    move-object/from16 p1, p23

    .line 161
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->tvDescription:Landroid/widget/TextView;

    move-object/from16 p1, p24

    .line 162
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->tvDirector:Landroid/widget/TextView;

    move-object/from16 p1, p25

    .line 163
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->tvGenres:Landroid/widget/TextView;

    move-object/from16 p1, p26

    .line 164
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->tvPlatform:Landroid/widget/TextView;

    move-object/from16 p1, p27

    .line 165
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->tvQualityBadge:Landroid/widget/TextView;

    move-object/from16 p1, p28

    .line 166
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->tvRating:Landroid/widget/TextView;

    move-object/from16 p1, p29

    .line 167
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->tvSourceBadge:Landroid/widget/TextView;

    move-object/from16 p1, p30

    .line 168
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->tvSubtitlesBadge:Landroid/widget/TextView;

    move-object/from16 p1, p31

    .line 169
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->tvTitle:Landroid/widget/TextView;

    move-object/from16 p1, p32

    .line 170
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->tvYear:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;
    .locals 36
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rootView"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 200
    sget v1, Lcom/gunes/tv/R$id;->backdrop_container:I

    .line 201
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/widget/FrameLayout;

    if-eqz v5, :cond_0

    .line 206
    sget v1, Lcom/gunes/tv/R$id;->btn_back:I

    .line 207
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Landroid/widget/ImageButton;

    if-eqz v6, :cond_0

    .line 212
    sget v1, Lcom/gunes/tv/R$id;->btn_download:I

    .line 213
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Landroid/widget/Button;

    if-eqz v7, :cond_0

    .line 218
    sget v1, Lcom/gunes/tv/R$id;->btn_play:I

    .line 219
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Landroid/widget/Button;

    if-eqz v8, :cond_0

    .line 224
    sget v1, Lcom/gunes/tv/R$id;->btn_resume:I

    .line 225
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Landroid/widget/Button;

    if-eqz v9, :cond_0

    .line 230
    sget v1, Lcom/gunes/tv/R$id;->btn_reverse_episodes:I

    .line 231
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Landroid/widget/Button;

    if-eqz v10, :cond_0

    .line 236
    sget v1, Lcom/gunes/tv/R$id;->btn_trailer:I

    .line 237
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Landroid/widget/Button;

    if-eqz v11, :cond_0

    .line 242
    sget v1, Lcom/gunes/tv/R$id;->btn_watchlist:I

    .line 243
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Landroid/widget/Button;

    if-eqz v12, :cond_0

    .line 248
    sget v1, Lcom/gunes/tv/R$id;->content_layout:I

    .line 249
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Landroidx/core/widget/NestedScrollView;

    if-eqz v13, :cond_0

    .line 254
    sget v1, Lcom/gunes/tv/R$id;->iv_backdrop:I

    .line 255
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Landroid/widget/ImageView;

    if-eqz v14, :cond_0

    .line 260
    sget v1, Lcom/gunes/tv/R$id;->iv_poster:I

    .line 261
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Lcom/google/android/material/imageview/ShapeableImageView;

    if-eqz v15, :cond_0

    .line 266
    sget v1, Lcom/gunes/tv/R$id;->layout_buttons:I

    .line 267
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Landroid/widget/LinearLayout;

    if-eqz v16, :cond_0

    .line 272
    sget v1, Lcom/gunes/tv/R$id;->layout_credits:I

    .line 273
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v17, v2

    check-cast v17, Landroid/widget/LinearLayout;

    if-eqz v17, :cond_0

    .line 278
    sget v1, Lcom/gunes/tv/R$id;->layout_meta_chips:I

    .line 279
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v18, v2

    check-cast v18, Landroid/widget/LinearLayout;

    if-eqz v18, :cond_0

    .line 284
    sget v1, Lcom/gunes/tv/R$id;->layout_movie_details:I

    .line 285
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v19, v2

    check-cast v19, Landroid/widget/LinearLayout;

    if-eqz v19, :cond_0

    .line 290
    sget v1, Lcom/gunes/tv/R$id;->loading_animation_view:I

    .line 291
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v20, v2

    check-cast v20, Lcom/airbnb/lottie/LottieAnimationView;

    if-eqz v20, :cond_0

    .line 296
    sget v1, Lcom/gunes/tv/R$id;->loading_layout:I

    .line 297
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v21, v2

    check-cast v21, Landroid/widget/FrameLayout;

    if-eqz v21, :cond_0

    .line 302
    sget v1, Lcom/gunes/tv/R$id;->progress_bar:I

    .line 303
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v22, v2

    check-cast v22, Landroid/widget/ProgressBar;

    if-eqz v22, :cond_0

    .line 308
    sget v1, Lcom/gunes/tv/R$id;->seasons_layout:I

    .line 309
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v23, v2

    check-cast v23, Landroid/widget/LinearLayout;

    if-eqz v23, :cond_0

    .line 314
    sget v1, Lcom/gunes/tv/R$id;->seasons_recycler_view:I

    .line 315
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v24, v2

    check-cast v24, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v24, :cond_0

    .line 320
    sget v1, Lcom/gunes/tv/R$id;->tv_cast:I

    .line 321
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v25, v2

    check-cast v25, Landroid/widget/TextView;

    if-eqz v25, :cond_0

    .line 326
    sget v1, Lcom/gunes/tv/R$id;->tv_description:I

    .line 327
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v26, v2

    check-cast v26, Landroid/widget/TextView;

    if-eqz v26, :cond_0

    .line 332
    sget v1, Lcom/gunes/tv/R$id;->tv_director:I

    .line 333
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v27, v2

    check-cast v27, Landroid/widget/TextView;

    if-eqz v27, :cond_0

    .line 338
    sget v1, Lcom/gunes/tv/R$id;->tv_genres:I

    .line 339
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v28, v2

    check-cast v28, Landroid/widget/TextView;

    if-eqz v28, :cond_0

    .line 344
    sget v1, Lcom/gunes/tv/R$id;->tv_platform:I

    .line 345
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v29, v2

    check-cast v29, Landroid/widget/TextView;

    if-eqz v29, :cond_0

    .line 350
    sget v1, Lcom/gunes/tv/R$id;->tv_quality_badge:I

    .line 351
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v30, v2

    check-cast v30, Landroid/widget/TextView;

    if-eqz v30, :cond_0

    .line 356
    sget v1, Lcom/gunes/tv/R$id;->tv_rating:I

    .line 357
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v31, v2

    check-cast v31, Landroid/widget/TextView;

    if-eqz v31, :cond_0

    .line 362
    sget v1, Lcom/gunes/tv/R$id;->tv_source_badge:I

    .line 363
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v32, v2

    check-cast v32, Landroid/widget/TextView;

    if-eqz v32, :cond_0

    .line 368
    sget v1, Lcom/gunes/tv/R$id;->tv_subtitles_badge:I

    .line 369
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v33, v2

    check-cast v33, Landroid/widget/TextView;

    if-eqz v33, :cond_0

    .line 374
    sget v1, Lcom/gunes/tv/R$id;->tv_title:I

    .line 375
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v34, v2

    check-cast v34, Landroid/widget/TextView;

    if-eqz v34, :cond_0

    .line 380
    sget v1, Lcom/gunes/tv/R$id;->tv_year:I

    .line 381
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v35, v2

    check-cast v35, Landroid/widget/TextView;

    if-eqz v35, :cond_0

    .line 386
    new-instance v3, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-object v4, v0

    check-cast v4, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-direct/range {v3 .. v35}, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/FrameLayout;Landroid/widget/ImageButton;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroidx/core/widget/NestedScrollView;Landroid/widget/ImageView;Lcom/google/android/material/imageview/ShapeableImageView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lcom/airbnb/lottie/LottieAnimationView;Landroid/widget/FrameLayout;Landroid/widget/ProgressBar;Landroid/widget/LinearLayout;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object v3

    .line 393
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    .line 394
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Missing required view with ID: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;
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

    .line 181
    invoke-static {p0, v0, v1}, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;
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

    .line 187
    sget v0, Lcom/gunes/tv/R$layout;->fragment_vod_detail:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 189
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 191
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->bind(Landroid/view/View;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 28
    invoke-virtual {p0}, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

    return-object v0
.end method
