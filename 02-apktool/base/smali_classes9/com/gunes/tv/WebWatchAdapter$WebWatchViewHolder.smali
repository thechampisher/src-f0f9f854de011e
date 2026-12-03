.class public final Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "WebWatchAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/WebWatchAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "WebWatchViewHolder"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWebWatchAdapter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WebWatchAdapter.kt\ncom/gunes/tv/WebWatchAdapter$WebWatchViewHolder\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,168:1\n1#2:169\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001dR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u000e\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\rR\u0011\u0010\u0010\u001a\u00020\u0011\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0013\u0010\u0014\u001a\u0004\u0018\u00010\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\rR\u0014\u0010\u0016\u001a\u00020\u0017X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "itemView",
        "Landroid/view/View;",
        "<init>",
        "(Lcom/gunes/tv/WebWatchAdapter;Landroid/view/View;)V",
        "posterImageView",
        "Landroid/widget/ImageView;",
        "getPosterImageView",
        "()Landroid/widget/ImageView;",
        "titleTextView",
        "Landroid/widget/TextView;",
        "getTitleTextView",
        "()Landroid/widget/TextView;",
        "episodeTitleTextView",
        "getEpisodeTitleTextView",
        "progressBar",
        "Landroid/widget/ProgressBar;",
        "getProgressBar",
        "()Landroid/widget/ProgressBar;",
        "watchedBadge",
        "getWatchedBadge",
        "remoteLongPressHandler",
        "Lcom/gunes/tv/RemoteLongPressHandler;",
        "getRemoteLongPressHandler$app_release",
        "()Lcom/gunes/tv/RemoteLongPressHandler;",
        "bind",
        "",
        "item",
        "Lcom/gunes/tv/WebWatchItem;",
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


# instance fields
.field private final episodeTitleTextView:Landroid/widget/TextView;

.field private final posterImageView:Landroid/widget/ImageView;

.field private final progressBar:Landroid/widget/ProgressBar;

.field private final remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

.field final synthetic this$0:Lcom/gunes/tv/WebWatchAdapter;

.field private final titleTextView:Landroid/widget/TextView;

.field private final watchedBadge:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$STH-FOEtxwvqAshQOVasDhy_dsw(Lcom/gunes/tv/WebWatchAdapter;Lcom/gunes/tv/WebWatchItem;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->bind$lambda$3(Lcom/gunes/tv/WebWatchAdapter;Lcom/gunes/tv/WebWatchItem;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nZuibsViTvt-CGODye1LIo3Ku0g(Lcom/gunes/tv/WebWatchAdapter;Lcom/gunes/tv/WebWatchItem;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->bind$lambda$4(Lcom/gunes/tv/WebWatchAdapter;Lcom/gunes/tv/WebWatchItem;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$t3DXTn4jCj-9ICDt__0c-ysBG8Q(Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->bind$lambda$5(Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Lcom/gunes/tv/WebWatchAdapter;Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    const-string v0, "itemView"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    iput-object p1, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->this$0:Lcom/gunes/tv/WebWatchAdapter;

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 23
    sget p1, Lcom/gunes/tv/R$id;->vod_poster:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "findViewById(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->posterImageView:Landroid/widget/ImageView;

    .line 24
    sget p1, Lcom/gunes/tv/R$id;->vod_title:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->titleTextView:Landroid/widget/TextView;

    .line 25
    sget p1, Lcom/gunes/tv/R$id;->vod_episode_title:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->episodeTitleTextView:Landroid/widget/TextView;

    .line 26
    sget p1, Lcom/gunes/tv/R$id;->vod_progress_bar:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->progressBar:Landroid/widget/ProgressBar;

    .line 27
    sget p1, Lcom/gunes/tv/R$id;->vod_watched_badge:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->watchedBadge:Landroid/widget/TextView;

    const/4 p1, 0x0

    const/4 v0, 0x3

    .line 28
    invoke-static {p2, p1, p1, v0, p1}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->createRemoteLongPressHandler$default(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-void
.end method

.method private static final bind$lambda$3(Lcom/gunes/tv/WebWatchAdapter;Lcom/gunes/tv/WebWatchItem;Landroid/view/View;)V
    .locals 0

    .line 108
    invoke-static {p0}, Lcom/gunes/tv/WebWatchAdapter;->access$getOnItemClick$p(Lcom/gunes/tv/WebWatchAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final bind$lambda$4(Lcom/gunes/tv/WebWatchAdapter;Lcom/gunes/tv/WebWatchItem;Landroid/view/View;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 110
    invoke-static {p0}, Lcom/gunes/tv/WebWatchAdapter;->access$getOnItemLongClick$p(Lcom/gunes/tv/WebWatchAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method private static final bind$lambda$5(Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 114
    iget-object p0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p2, p3}, Lcom/gunes/tv/RemoteLongPressHandler;->handle(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final bind(Lcom/gunes/tv/WebWatchItem;)V
    .locals 12

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    .line 32
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 34
    sget-object v0, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v1, "list_card_bg"

    invoke-virtual {v0, v2, v1}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    const/4 v9, 0x0

    if-nez v0, :cond_3

    .line 35
    sget-object v0, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    const-string v1, "list_card_border"

    invoke-virtual {v0, v2, v1}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 36
    sget-object v0, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    const-string v1, "list_card_text"

    invoke-virtual {v0, v2, v1}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 59
    :cond_0
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    sget v1, Lcom/gunes/tv/R$attr;->backgroundColor:I

    sget-object v3, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v3, v2}, Lcom/gunes/tv/AppColors;->background(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v0, v2, v1, v3}, Lcom/gunes/tv/AppColors;->resolve(Landroid/content/Context;II)I

    move-result v0

    .line 61
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    sget v3, Lcom/gunes/tv/R$attr;->textColor:I

    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v4, v2}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/gunes/tv/AppColors;->resolve(Landroid/content/Context;II)I

    move-result v1

    .line 62
    iget-object v3, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->itemView:Landroid/view/View;

    instance-of v4, v3, Landroidx/cardview/widget/CardView;

    if-eqz v4, :cond_1

    check-cast v3, Landroidx/cardview/widget/CardView;

    goto :goto_0

    :cond_1
    move-object v3, v9

    :goto_0
    if-eqz v3, :cond_2

    .line 63
    sget v4, Lcom/gunes/tv/R$drawable;->vod_card_selector:I

    invoke-virtual {v2, v4}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroidx/cardview/widget/CardView;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 65
    :cond_2
    iget-object v3, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 66
    iget-object v3, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 67
    iget-object v3, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->episodeTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 68
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->episodeTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 69
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->progressBar:Landroid/widget/ProgressBar;

    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v1

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    goto :goto_3

    .line 39
    :cond_3
    :goto_1
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v0, v2}, Lcom/gunes/tv/AppColors;->listCardBackground(Landroid/content/Context;)I

    move-result v0

    .line 40
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/AppColors;->listCardBorder(Landroid/content/Context;)I

    move-result v3

    .line 41
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/AppColors;->listCardText(Landroid/content/Context;)I

    move-result v10

    .line 43
    iget-object v1, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->itemView:Landroid/view/View;

    instance-of v4, v1, Landroidx/cardview/widget/CardView;

    if-eqz v4, :cond_4

    check-cast v1, Landroidx/cardview/widget/CardView;

    move-object v11, v1

    goto :goto_2

    :cond_4
    move-object v11, v9

    :goto_2
    if-eqz v11, :cond_5

    .line 44
    invoke-virtual {v11, v0}, Landroidx/cardview/widget/CardView;->setCardBackgroundColor(I)V

    .line 45
    sget-object v1, Lcom/gunes/tv/UiColorDrawables;->INSTANCE:Lcom/gunes/tv/UiColorDrawables;

    const/4 v7, 0x4

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x3

    invoke-static/range {v1 .. v8}, Lcom/gunes/tv/UiColorDrawables;->buildCardOverlaySelector$default(Lcom/gunes/tv/UiColorDrawables;Landroid/content/Context;IFIIILjava/lang/Object;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v11, v1}, Landroidx/cardview/widget/CardView;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 52
    :cond_5
    iget-object v1, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 53
    iget-object v1, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 54
    iget-object v1, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->episodeTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 55
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->episodeTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 56
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->progressBar:Landroid/widget/ProgressBar;

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 72
    :goto_3
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/gunes/tv/WebWatchItem;->getTitle()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 74
    invoke-virtual {p1}, Lcom/gunes/tv/WebWatchItem;->getHostDomain()Ljava/lang/String;

    move-result-object v0

    .line 75
    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_7

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_4

    .line 76
    :cond_6
    iget-object v3, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->episodeTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 77
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->episodeTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_5

    .line 79
    :cond_7
    :goto_4
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->episodeTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 82
    :goto_5
    invoke-virtual {p1}, Lcom/gunes/tv/WebWatchItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_8

    move-object v9, v0

    .line 83
    :cond_8
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 84
    invoke-virtual {v0, v9}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    .line 85
    sget v3, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v0, v3}, Lcom/bumptech/glide/RequestBuilder;->placeholder(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/RequestBuilder;

    .line 86
    sget v3, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v0, v3}, Lcom/bumptech/glide/RequestBuilder;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/RequestBuilder;

    .line 87
    iget-object v3, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->posterImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 89
    invoke-virtual {p1}, Lcom/gunes/tv/WebWatchItem;->getDurationMs()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-lez v0, :cond_b

    .line 90
    invoke-virtual {p1}, Lcom/gunes/tv/WebWatchItem;->getProgressPercentage()I

    move-result v0

    const/16 v3, 0x62

    if-lt v0, v3, :cond_9

    .line 92
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 93
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->watchedBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_c

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_6

    :cond_9
    if-lez v0, :cond_a

    .line 95
    iget-object v3, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->progressBar:Landroid/widget/ProgressBar;

    const/16 v4, 0x64

    invoke-virtual {v3, v4}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 96
    iget-object v3, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v3, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 97
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 98
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->watchedBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_c

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_6

    .line 100
    :cond_a
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 101
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->watchedBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_c

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_6

    .line 104
    :cond_b
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 105
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->watchedBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_c

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 108
    :cond_c
    :goto_6
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->itemView:Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->this$0:Lcom/gunes/tv/WebWatchAdapter;

    new-instance v2, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p1}, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/WebWatchAdapter;Lcom/gunes/tv/WebWatchItem;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 109
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->itemView:Landroid/view/View;

    const-string v1, "itemView"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->this$0:Lcom/gunes/tv/WebWatchAdapter;

    new-instance v2, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, p1}, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/WebWatchAdapter;Lcom/gunes/tv/WebWatchItem;)V

    invoke-static {v0, v2}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->setConsistentLongClickListener(Landroid/view/View;Lkotlin/jvm/functions/Function1;)V

    .line 113
    iget-object p1, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->itemView:Landroid/view/View;

    new-instance v0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method public final getEpisodeTitleTextView()Landroid/widget/TextView;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->episodeTitleTextView:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getPosterImageView()Landroid/widget/ImageView;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->posterImageView:Landroid/widget/ImageView;

    return-object v0
.end method

.method public final getProgressBar()Landroid/widget/ProgressBar;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->progressBar:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method public final getRemoteLongPressHandler$app_release()Lcom/gunes/tv/RemoteLongPressHandler;
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-object v0
.end method

.method public final getTitleTextView()Landroid/widget/TextView;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->titleTextView:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getWatchedBadge()Landroid/widget/TextView;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/gunes/tv/WebWatchAdapter$WebWatchViewHolder;->watchedBadge:Landroid/widget/TextView;

    return-object v0
.end method
