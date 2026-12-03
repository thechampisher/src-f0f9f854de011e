.class public final Lcom/gunes/tv/VodGridAdapter$GridViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "VodListFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/VodGridAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "GridViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0008\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005Jb\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0012\u0010\u001a\u001a\u000e\u0012\u0004\u0012\u00020\u0019\u0012\u0004\u0012\u00020\u00170\u001b2\u0012\u0010\u001c\u001a\u000e\u0012\u0004\u0012\u00020\u0019\u0012\u0004\u0012\u00020\u00170\u001b2\u0012\u0010\u001d\u001a\u000e\u0012\u0004\u0012\u00020\u001f\u0012\u0004\u0012\u00020 0\u001e2\u0016\u0008\u0002\u0010!\u001a\u0010\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020\u001f\u0018\u00010\u001eJ\"\u0010\"\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0012\u0010\u001d\u001a\u000e\u0012\u0004\u0012\u00020\u001f\u0012\u0004\u0012\u00020 0\u001eR\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000b\u001a\u0004\u0018\u00010\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u0004\u0018\u00010\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000e\u001a\u0004\u0018\u00010\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\u00020\u0013X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015\u00a8\u0006#"
    }
    d2 = {
        "Lcom/gunes/tv/VodGridAdapter$GridViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "itemView",
        "Landroid/view/View;",
        "<init>",
        "(Landroid/view/View;)V",
        "imageView",
        "Landroid/widget/ImageView;",
        "nameView",
        "Landroid/widget/TextView;",
        "episodeTitle",
        "episodeBadge",
        "imdbBadge",
        "yearBadge",
        "watchedBadge",
        "sourceBadge",
        "progressBar",
        "Landroid/widget/ProgressBar;",
        "remoteLongPressHandler",
        "Lcom/gunes/tv/RemoteLongPressHandler;",
        "getRemoteLongPressHandler$app_release",
        "()Lcom/gunes/tv/RemoteLongPressHandler;",
        "bind",
        "",
        "item",
        "Lcom/gunes/tv/VodListSummary;",
        "clickListener",
        "Lkotlin/Function1;",
        "longClickListener",
        "progressMap",
        "",
        "",
        "",
        "sourceNameMap",
        "bindProgress",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private final episodeBadge:Landroid/widget/TextView;

.field private final episodeTitle:Landroid/widget/TextView;

.field private final imageView:Landroid/widget/ImageView;

.field private final imdbBadge:Landroid/widget/TextView;

.field private final nameView:Landroid/widget/TextView;

.field private final progressBar:Landroid/widget/ProgressBar;

.field private final remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

.field private final sourceBadge:Landroid/widget/TextView;

.field private final watchedBadge:Landroid/widget/TextView;

.field private final yearBadge:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$55Uw1s-xllzH5M0Pw54D6ORYTcU(Lkotlin/jvm/functions/Function1;Lcom/gunes/tv/VodListSummary;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->bind$lambda$2(Lkotlin/jvm/functions/Function1;Lcom/gunes/tv/VodListSummary;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$88I_saxDIrRoG2UsI4uJXrcoSGQ(Lkotlin/jvm/functions/Function1;Lcom/gunes/tv/VodListSummary;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->bind$lambda$3(Lkotlin/jvm/functions/Function1;Lcom/gunes/tv/VodListSummary;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$SKWAB5zS3p187RWZBhuPjLqCyb8(Lcom/gunes/tv/VodGridAdapter$GridViewHolder;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->bind$lambda$4(Lcom/gunes/tv/VodGridAdapter$GridViewHolder;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$igORs8k0a_Jjof64rPk1BHw0iio(Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->bind$lambda$5(Landroid/view/View;Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 2

    const-string v0, "itemView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1390
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 1391
    sget v0, Lcom/gunes/tv/R$id;->vod_poster:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->imageView:Landroid/widget/ImageView;

    .line 1392
    sget v0, Lcom/gunes/tv/R$id;->vod_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->nameView:Landroid/widget/TextView;

    .line 1393
    sget v0, Lcom/gunes/tv/R$id;->vod_episode_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->episodeTitle:Landroid/widget/TextView;

    .line 1394
    sget v0, Lcom/gunes/tv/R$id;->vod_episode_badge:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->episodeBadge:Landroid/widget/TextView;

    .line 1395
    sget v0, Lcom/gunes/tv/R$id;->vod_imdb_badge:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->imdbBadge:Landroid/widget/TextView;

    .line 1396
    sget v0, Lcom/gunes/tv/R$id;->vod_year_badge:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->yearBadge:Landroid/widget/TextView;

    .line 1397
    sget v0, Lcom/gunes/tv/R$id;->vod_watched_badge:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->watchedBadge:Landroid/widget/TextView;

    .line 1398
    sget v0, Lcom/gunes/tv/R$id;->vod_source_badge:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->sourceBadge:Landroid/widget/TextView;

    .line 1399
    sget v0, Lcom/gunes/tv/R$id;->vod_progress_bar:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->progressBar:Landroid/widget/ProgressBar;

    const/4 v0, 0x0

    const/4 v1, 0x3

    .line 1400
    invoke-static {p1, v0, v0, v1, v0}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->createRemoteLongPressHandler$default(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-void
.end method

.method public static synthetic bind$default(Lcom/gunes/tv/VodGridAdapter$GridViewHolder;Lcom/gunes/tv/VodListSummary;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Ljava/util/Map;Ljava/util/Map;ILjava/lang/Object;)V
    .locals 6

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 1402
    invoke-virtual/range {v0 .. v5}, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->bind(Lcom/gunes/tv/VodListSummary;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Ljava/util/Map;Ljava/util/Map;)V

    return-void
.end method

.method private static final bind$lambda$2(Lkotlin/jvm/functions/Function1;Lcom/gunes/tv/VodListSummary;Landroid/view/View;)V
    .locals 0

    .line 1507
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final bind$lambda$3(Lkotlin/jvm/functions/Function1;Lcom/gunes/tv/VodListSummary;Landroid/view/View;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1509
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method private static final bind$lambda$4(Lcom/gunes/tv/VodGridAdapter$GridViewHolder;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 1513
    iget-object p0, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p2, p3}, Lcom/gunes/tv/RemoteLongPressHandler;->handle(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method private static final bind$lambda$5(Landroid/view/View;Z)V
    .locals 2

    const-wide/16 v0, 0x96

    if-eqz p1, :cond_0

    .line 1517
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const p1, 0x3f8ccccd    # 1.1f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    .line 1519
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method


# virtual methods
.method public final bind(Lcom/gunes/tv/VodListSummary;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Ljava/util/Map;Ljava/util/Map;)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodListSummary;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/VodListSummary;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/gunes/tv/VodListSummary;",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    const-string v6, "item"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "clickListener"

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "longClickListener"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "progressMap"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1403
    iget-object v6, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-virtual {v6}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    .line 1404
    iget-object v6, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    .line 1406
    sget-object v6, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v7, "list_card_bg"

    invoke-virtual {v6, v8, v7}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_8

    .line 1407
    sget-object v6, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    const-string v7, "list_card_border"

    invoke-virtual {v6, v8, v7}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_8

    .line 1408
    sget-object v6, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    const-string v7, "list_card_text"

    invoke-virtual {v6, v8, v7}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto/16 :goto_1

    .line 1435
    :cond_0
    sget-object v6, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    sget v7, Lcom/gunes/tv/R$attr;->backgroundColor:I

    sget-object v9, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v9, v8}, Lcom/gunes/tv/AppColors;->background(Landroid/content/Context;)I

    move-result v9

    invoke-virtual {v6, v8, v7, v9}, Lcom/gunes/tv/AppColors;->resolve(Landroid/content/Context;II)I

    move-result v6

    .line 1437
    sget-object v7, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    sget v9, Lcom/gunes/tv/R$attr;->textColor:I

    sget-object v10, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v10, v8}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v10

    invoke-virtual {v7, v8, v9, v10}, Lcom/gunes/tv/AppColors;->resolve(Landroid/content/Context;II)I

    move-result v7

    .line 1438
    iget-object v9, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->itemView:Landroid/view/View;

    instance-of v10, v9, Landroidx/cardview/widget/CardView;

    if-eqz v10, :cond_1

    check-cast v9, Landroidx/cardview/widget/CardView;

    goto :goto_0

    :cond_1
    const/4 v9, 0x0

    :goto_0
    if-eqz v9, :cond_2

    .line 1439
    sget v10, Lcom/gunes/tv/R$drawable;->vod_card_selector:I

    invoke-virtual {v8, v10}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroidx/cardview/widget/CardView;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 1441
    :cond_2
    iget-object v9, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->nameView:Landroid/widget/TextView;

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 1442
    iget-object v9, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->nameView:Landroid/widget/TextView;

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1443
    iget-object v9, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->episodeTitle:Landroid/widget/TextView;

    if-eqz v9, :cond_3

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 1444
    :cond_3
    iget-object v6, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->episodeTitle:Landroid/widget/TextView;

    if-eqz v6, :cond_4

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1445
    :cond_4
    iget-object v6, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->episodeBadge:Landroid/widget/TextView;

    if-eqz v6, :cond_5

    sget-object v7, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v7, v8}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1446
    :cond_5
    iget-object v6, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->imdbBadge:Landroid/widget/TextView;

    if-eqz v6, :cond_6

    sget-object v7, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v7, v8}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1447
    :cond_6
    iget-object v6, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->yearBadge:Landroid/widget/TextView;

    if-eqz v6, :cond_7

    sget-object v7, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v7, v8}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1448
    :cond_7
    iget-object v6, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->progressBar:Landroid/widget/ProgressBar;

    if-eqz v6, :cond_10

    sget-object v7, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v7, v8}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v7

    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    goto/16 :goto_4

    .line 1411
    :cond_8
    :goto_1
    sget-object v6, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v6, v8}, Lcom/gunes/tv/AppColors;->listCardBackground(Landroid/content/Context;)I

    move-result v6

    .line 1412
    sget-object v7, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v7, v8}, Lcom/gunes/tv/AppColors;->listCardBorder(Landroid/content/Context;)I

    move-result v9

    .line 1413
    sget-object v7, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v7, v8}, Lcom/gunes/tv/AppColors;->listCardText(Landroid/content/Context;)I

    move-result v7

    .line 1415
    iget-object v10, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->itemView:Landroid/view/View;

    instance-of v11, v10, Landroidx/cardview/widget/CardView;

    if-eqz v11, :cond_9

    check-cast v10, Landroidx/cardview/widget/CardView;

    goto :goto_2

    :cond_9
    const/4 v10, 0x0

    :goto_2
    if-eqz v10, :cond_a

    .line 1416
    invoke-virtual {v10, v6}, Landroidx/cardview/widget/CardView;->setCardBackgroundColor(I)V

    move v11, v7

    .line 1417
    sget-object v7, Lcom/gunes/tv/UiColorDrawables;->INSTANCE:Lcom/gunes/tv/UiColorDrawables;

    const/4 v13, 0x4

    const/4 v14, 0x0

    move-object v12, v10

    const/4 v10, 0x0

    move/from16 v16, v11

    const/4 v11, 0x2

    move-object/from16 v17, v12

    const/4 v12, 0x3

    move/from16 v15, v16

    move-object/from16 v3, v17

    invoke-static/range {v7 .. v14}, Lcom/gunes/tv/UiColorDrawables;->buildCardOverlaySelector$default(Lcom/gunes/tv/UiColorDrawables;Landroid/content/Context;IFIIILjava/lang/Object;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v7

    check-cast v7, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, v7}, Landroidx/cardview/widget/CardView;->setForeground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_3

    :cond_a
    move v15, v7

    .line 1425
    :goto_3
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->nameView:Landroid/widget/TextView;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 1426
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->nameView:Landroid/widget/TextView;

    invoke-virtual {v3, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1427
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->episodeTitle:Landroid/widget/TextView;

    if-eqz v3, :cond_b

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 1428
    :cond_b
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->episodeTitle:Landroid/widget/TextView;

    if-eqz v3, :cond_c

    invoke-virtual {v3, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1429
    :cond_c
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->episodeBadge:Landroid/widget/TextView;

    if-eqz v3, :cond_d

    invoke-virtual {v3, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1430
    :cond_d
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->imdbBadge:Landroid/widget/TextView;

    if-eqz v3, :cond_e

    invoke-virtual {v3, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1431
    :cond_e
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->yearBadge:Landroid/widget/TextView;

    if-eqz v3, :cond_f

    invoke-virtual {v3, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1432
    :cond_f
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->progressBar:Landroid/widget/ProgressBar;

    if-eqz v3, :cond_10

    invoke-static {v9}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 1451
    :cond_10
    :goto_4
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1452
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->nameView:Landroid/widget/TextView;

    invoke-virtual {v1}, Lcom/gunes/tv/VodListSummary;->getName()Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1454
    invoke-virtual {v1}, Lcom/gunes/tv/VodListSummary;->getType()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v6, "series"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11

    invoke-virtual {v1}, Lcom/gunes/tv/VodListSummary;->getContainerExtension()Ljava/lang/String;

    move-result-object v3

    goto :goto_5

    :cond_11
    const/4 v3, 0x0

    .line 1455
    :goto_5
    check-cast v3, Ljava/lang/CharSequence;

    const/4 v6, 0x0

    const/16 v7, 0x8

    if-eqz v3, :cond_16

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_12

    goto :goto_6

    .line 1456
    :cond_12
    iget-object v8, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->episodeBadge:Landroid/widget/TextView;

    if-eqz v8, :cond_13

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1457
    :cond_13
    iget-object v8, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->episodeBadge:Landroid/widget/TextView;

    if-eqz v8, :cond_14

    invoke-virtual {v8, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1458
    :cond_14
    iget-object v8, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->episodeTitle:Landroid/widget/TextView;

    if-eqz v8, :cond_15

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1459
    :cond_15
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->episodeTitle:Landroid/widget/TextView;

    if-eqz v3, :cond_18

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_7

    .line 1461
    :cond_16
    :goto_6
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->episodeBadge:Landroid/widget/TextView;

    if-eqz v3, :cond_17

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1462
    :cond_17
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->episodeTitle:Landroid/widget/TextView;

    if-eqz v3, :cond_18

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1466
    :cond_18
    :goto_7
    :try_start_0
    invoke-virtual {v1}, Lcom/gunes/tv/VodListSummary;->getPosterUrl()Ljava/lang/String;

    move-result-object v3

    .line 1468
    iget-object v8, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v8

    .line 1469
    invoke-virtual {v8}, Lcom/bumptech/glide/RequestManager;->asBitmap()Lcom/bumptech/glide/RequestBuilder;

    move-result-object v8

    .line 1470
    invoke-virtual {v8, v3}, Lcom/bumptech/glide/RequestBuilder;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v3

    .line 1471
    new-instance v8, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v8}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    .line 1472
    sget v9, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v8, v9}, Lcom/bumptech/glide/request/RequestOptions;->placeholder(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v8

    check-cast v8, Lcom/bumptech/glide/request/RequestOptions;

    .line 1473
    sget v9, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v8, v9}, Lcom/bumptech/glide/request/RequestOptions;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v8

    .line 1471
    invoke-virtual {v3, v8}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v3

    .line 1474
    iget-object v8, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v3, v8}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    move-result-object v3

    .line 1465
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_8

    .line 1476
    :catch_0
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->imageView:Landroid/widget/ImageView;

    sget v8, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v3, v8}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1480
    :goto_8
    invoke-virtual {v1}, Lcom/gunes/tv/VodListSummary;->getImdb()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_19

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_9

    :cond_19
    const/4 v3, 0x0

    .line 1481
    :goto_9
    move-object v8, v3

    check-cast v8, Ljava/lang/CharSequence;

    if-eqz v8, :cond_1c

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_1a

    goto :goto_a

    :cond_1a
    const-string/jumbo v8, "tt"

    const/4 v9, 0x1

    invoke-static {v3, v8, v9}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-nez v8, :cond_1c

    const-string v8, "0"

    invoke-static {v3, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1c

    const-string v8, "0.0"

    invoke-static {v3, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1c

    const-string v8, "null"

    invoke-static {v3, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1c

    .line 1482
    iget-object v8, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->imdbBadge:Landroid/widget/TextView;

    if-eqz v8, :cond_1b

    new-instance v9, Ljava/lang/StringBuilder;

    const-string/jumbo v10, "\u2605 "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1483
    :cond_1b
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->imdbBadge:Landroid/widget/TextView;

    if-eqz v3, :cond_1d

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_b

    .line 1485
    :cond_1c
    :goto_a
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->imdbBadge:Landroid/widget/TextView;

    if-eqz v3, :cond_1d

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1489
    :cond_1d
    :goto_b
    invoke-virtual {v1}, Lcom/gunes/tv/VodListSummary;->getYear()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_20

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1e

    goto :goto_c

    .line 1490
    :cond_1e
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->yearBadge:Landroid/widget/TextView;

    if-eqz v3, :cond_1f

    invoke-virtual {v1}, Lcom/gunes/tv/VodListSummary;->getYear()Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1491
    :cond_1f
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->yearBadge:Landroid/widget/TextView;

    if-eqz v3, :cond_21

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_d

    .line 1493
    :cond_20
    :goto_c
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->yearBadge:Landroid/widget/TextView;

    if-eqz v3, :cond_21

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_21
    :goto_d
    if-eqz v5, :cond_22

    .line 1497
    invoke-virtual {v1}, Lcom/gunes/tv/VodListSummary;->getSourceId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v15, v3

    check-cast v15, Ljava/lang/String;

    goto :goto_e

    :cond_22
    const/4 v15, 0x0

    .line 1498
    :goto_e
    check-cast v15, Ljava/lang/CharSequence;

    if-eqz v15, :cond_25

    invoke-static {v15}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_23

    goto :goto_f

    .line 1499
    :cond_23
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->sourceBadge:Landroid/widget/TextView;

    if-eqz v3, :cond_24

    invoke-virtual {v3, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1500
    :cond_24
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->sourceBadge:Landroid/widget/TextView;

    if-eqz v3, :cond_26

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_10

    .line 1502
    :cond_25
    :goto_f
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->sourceBadge:Landroid/widget/TextView;

    if-eqz v3, :cond_26

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1505
    :cond_26
    :goto_10
    invoke-virtual {v0, v1, v4}, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->bindProgress(Lcom/gunes/tv/VodListSummary;Ljava/util/Map;)V

    .line 1507
    iget-object v3, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->itemView:Landroid/view/View;

    new-instance v4, Lcom/gunes/tv/VodGridAdapter$GridViewHolder$$ExternalSyntheticLambda0;

    invoke-direct {v4, v2, v1}, Lcom/gunes/tv/VodGridAdapter$GridViewHolder$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function1;Lcom/gunes/tv/VodListSummary;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1508
    iget-object v2, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->itemView:Landroid/view/View;

    const-string v3, "itemView"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lcom/gunes/tv/VodGridAdapter$GridViewHolder$$ExternalSyntheticLambda1;

    move-object/from16 v4, p3

    invoke-direct {v3, v4, v1}, Lcom/gunes/tv/VodGridAdapter$GridViewHolder$$ExternalSyntheticLambda1;-><init>(Lkotlin/jvm/functions/Function1;Lcom/gunes/tv/VodListSummary;)V

    invoke-static {v2, v3}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->setConsistentLongClickListener(Landroid/view/View;Lkotlin/jvm/functions/Function1;)V

    .line 1512
    iget-object v1, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->itemView:Landroid/view/View;

    new-instance v2, Lcom/gunes/tv/VodGridAdapter$GridViewHolder$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0}, Lcom/gunes/tv/VodGridAdapter$GridViewHolder$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/VodGridAdapter$GridViewHolder;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 1515
    iget-object v1, v0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->itemView:Landroid/view/View;

    new-instance v2, Lcom/gunes/tv/VodGridAdapter$GridViewHolder$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lcom/gunes/tv/VodGridAdapter$GridViewHolder$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    return-void
.end method

.method public final bindProgress(Lcom/gunes/tv/VodListSummary;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodListSummary;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "progressMap"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1525
    invoke-virtual {p1}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/gunes/tv/VodProgressLookupKt;->resolveProgressForStream(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x0

    const/16 v0, 0x8

    if-eqz p1, :cond_1

    .line 1526
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x62

    if-lt v1, v2, :cond_1

    .line 1527
    iget-object p1, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->progressBar:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_0

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1528
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->watchedBadge:Landroid/widget/TextView;

    if-eqz p1, :cond_7

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    :cond_1
    if-eqz p1, :cond_5

    .line 1529
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-lez v1, :cond_5

    .line 1530
    iget-object v1, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->progressBar:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_2

    const/16 v2, 0x64

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 1531
    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->progressBar:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_3

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1532
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->progressBar:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_4

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1533
    :cond_4
    iget-object p1, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->watchedBadge:Landroid/widget/TextView;

    if-eqz p1, :cond_7

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 1535
    :cond_5
    iget-object p1, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->progressBar:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_6

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1536
    :cond_6
    iget-object p1, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->watchedBadge:Landroid/widget/TextView;

    if-eqz p1, :cond_7

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_7
    return-void
.end method

.method public final getRemoteLongPressHandler$app_release()Lcom/gunes/tv/RemoteLongPressHandler;
    .locals 1

    .line 1400
    iget-object v0, p0, Lcom/gunes/tv/VodGridAdapter$GridViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-object v0
.end method
