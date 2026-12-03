.class public final Lcom/gunes/tv/databinding/FragmentVodListBinding;
.super Ljava/lang/Object;
.source "FragmentVodListBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final btnFilterCategory:Landroid/widget/Button;

.field public final btnFilterMovies:Landroid/widget/Button;

.field public final btnFilterPlatform:Landroid/widget/Button;

.field public final btnFilterSeries:Landroid/widget/Button;

.field public final btnGridBack:Landroid/widget/ImageButton;

.field public final btnOpenSearch:Landroid/widget/ImageButton;

.field public final btnSort:Landroid/widget/Button;

.field public final chipsContainer:Landroid/widget/HorizontalScrollView;

.field public final errorAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

.field public final errorLayout:Landroid/widget/LinearLayout;

.field public final errorTextView:Landroid/widget/TextView;

.field public final loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

.field public final refreshStatusTextView:Landroid/widget/LinearLayout;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/Button;Landroid/widget/HorizontalScrollView;Lcom/airbnb/lottie/LottieAnimationView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Lcom/airbnb/lottie/LottieAnimationView;Landroid/widget/LinearLayout;Landroidx/recyclerview/widget/RecyclerView;)V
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
            0x0
        }
        names = {
            "rootView",
            "btnFilterCategory",
            "btnFilterMovies",
            "btnFilterPlatform",
            "btnFilterSeries",
            "btnGridBack",
            "btnOpenSearch",
            "btnSort",
            "chipsContainer",
            "errorAnimationView",
            "errorLayout",
            "errorTextView",
            "loadingAnimationView",
            "refreshStatusTextView",
            "vodRecyclerView"
        }
    .end annotation

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    iput-object p1, p0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 79
    iput-object p2, p0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterCategory:Landroid/widget/Button;

    .line 80
    iput-object p3, p0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterMovies:Landroid/widget/Button;

    .line 81
    iput-object p4, p0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterPlatform:Landroid/widget/Button;

    .line 82
    iput-object p5, p0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnFilterSeries:Landroid/widget/Button;

    .line 83
    iput-object p6, p0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnGridBack:Landroid/widget/ImageButton;

    .line 84
    iput-object p7, p0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnOpenSearch:Landroid/widget/ImageButton;

    .line 85
    iput-object p8, p0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->btnSort:Landroid/widget/Button;

    .line 86
    iput-object p9, p0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->chipsContainer:Landroid/widget/HorizontalScrollView;

    .line 87
    iput-object p10, p0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->errorAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    .line 88
    iput-object p11, p0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->errorLayout:Landroid/widget/LinearLayout;

    .line 89
    iput-object p12, p0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->errorTextView:Landroid/widget/TextView;

    .line 90
    iput-object p13, p0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->loadingAnimationView:Lcom/airbnb/lottie/LottieAnimationView;

    .line 91
    iput-object p14, p0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->refreshStatusTextView:Landroid/widget/LinearLayout;

    .line 92
    iput-object p15, p0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->vodRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/gunes/tv/databinding/FragmentVodListBinding;
    .locals 19
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rootView"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 122
    sget v1, Lcom/gunes/tv/R$id;->btn_filter_category:I

    .line 123
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/widget/Button;

    if-eqz v5, :cond_0

    .line 128
    sget v1, Lcom/gunes/tv/R$id;->btn_filter_movies:I

    .line 129
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Landroid/widget/Button;

    if-eqz v6, :cond_0

    .line 134
    sget v1, Lcom/gunes/tv/R$id;->btn_filter_platform:I

    .line 135
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Landroid/widget/Button;

    if-eqz v7, :cond_0

    .line 140
    sget v1, Lcom/gunes/tv/R$id;->btn_filter_series:I

    .line 141
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Landroid/widget/Button;

    if-eqz v8, :cond_0

    .line 146
    sget v1, Lcom/gunes/tv/R$id;->btn_grid_back:I

    .line 147
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Landroid/widget/ImageButton;

    if-eqz v9, :cond_0

    .line 152
    sget v1, Lcom/gunes/tv/R$id;->btn_open_search:I

    .line 153
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Landroid/widget/ImageButton;

    if-eqz v10, :cond_0

    .line 158
    sget v1, Lcom/gunes/tv/R$id;->btn_sort:I

    .line 159
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Landroid/widget/Button;

    if-eqz v11, :cond_0

    .line 164
    sget v1, Lcom/gunes/tv/R$id;->chips_container:I

    .line 165
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Landroid/widget/HorizontalScrollView;

    if-eqz v12, :cond_0

    .line 170
    sget v1, Lcom/gunes/tv/R$id;->error_animation_view:I

    .line 171
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lcom/airbnb/lottie/LottieAnimationView;

    if-eqz v13, :cond_0

    .line 176
    sget v1, Lcom/gunes/tv/R$id;->error_layout:I

    .line 177
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Landroid/widget/LinearLayout;

    if-eqz v14, :cond_0

    .line 182
    sget v1, Lcom/gunes/tv/R$id;->error_text_view:I

    .line 183
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Landroid/widget/TextView;

    if-eqz v15, :cond_0

    .line 188
    sget v1, Lcom/gunes/tv/R$id;->loading_animation_view:I

    .line 189
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Lcom/airbnb/lottie/LottieAnimationView;

    if-eqz v16, :cond_0

    .line 194
    sget v1, Lcom/gunes/tv/R$id;->refresh_status_text_view:I

    .line 195
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v17, v2

    check-cast v17, Landroid/widget/LinearLayout;

    if-eqz v17, :cond_0

    .line 200
    sget v1, Lcom/gunes/tv/R$id;->vod_recycler_view:I

    .line 201
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v18, v2

    check-cast v18, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v18, :cond_0

    .line 206
    new-instance v3, Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-object v4, v0

    check-cast v4, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-direct/range {v3 .. v18}, Lcom/gunes/tv/databinding/FragmentVodListBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/Button;Landroid/widget/HorizontalScrollView;Lcom/airbnb/lottie/LottieAnimationView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Lcom/airbnb/lottie/LottieAnimationView;Landroid/widget/LinearLayout;Landroidx/recyclerview/widget/RecyclerView;)V

    return-object v3

    .line 211
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    .line 212
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Missing required view with ID: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/gunes/tv/databinding/FragmentVodListBinding;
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

    .line 103
    invoke-static {p0, v0, v1}, Lcom/gunes/tv/databinding/FragmentVodListBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/gunes/tv/databinding/FragmentVodListBinding;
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

    .line 109
    sget v0, Lcom/gunes/tv/R$layout;->fragment_vod_list:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 111
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 113
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/databinding/FragmentVodListBinding;->bind(Landroid/view/View;)Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .locals 1

    .line 24
    invoke-virtual {p0}, Lcom/gunes/tv/databinding/FragmentVodListBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/gunes/tv/databinding/FragmentVodListBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

    return-object v0
.end method
