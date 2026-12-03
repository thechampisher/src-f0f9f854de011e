.class public final Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "HomeFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/VodItemAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "VodItemViewHolder"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHomeFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HomeFragment.kt\ncom/gunes/tv/VodItemAdapter$VodItemViewHolder\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,2331:1\n1#2:2332\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001dR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u000e\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\rR\u0011\u0010\u0010\u001a\u00020\u0011\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0013\u0010\u0014\u001a\u0004\u0018\u00010\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\rR\u0014\u0010\u0016\u001a\u00020\u0017X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "itemView",
        "Landroid/view/View;",
        "<init>",
        "(Lcom/gunes/tv/VodItemAdapter;Landroid/view/View;)V",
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
        "vodItemWithProgress",
        "Lcom/gunes/tv/VodItemWithProgress;",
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

.field final synthetic this$0:Lcom/gunes/tv/VodItemAdapter;

.field private final titleTextView:Landroid/widget/TextView;

.field private final watchedBadge:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$-sP-uwzCFFXSjNwlTa0H5hDIELo(Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->bind$lambda$5(Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$XS_JfUnOWAQ_XSvgGSdOgYbAwjo(Lcom/gunes/tv/VodItemAdapter;Lcom/gunes/tv/VodItemWithProgress;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->bind$lambda$3(Lcom/gunes/tv/VodItemAdapter;Lcom/gunes/tv/VodItemWithProgress;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xlkQ8lIJSc8O0fzvM1lji69zOGM(Lcom/gunes/tv/VodItemAdapter;Lcom/gunes/tv/VodItemWithProgress;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->bind$lambda$4(Lcom/gunes/tv/VodItemAdapter;Lcom/gunes/tv/VodItemWithProgress;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Lcom/gunes/tv/VodItemAdapter;Landroid/view/View;)V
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

    .line 2184
    iput-object p1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->this$0:Lcom/gunes/tv/VodItemAdapter;

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 2185
    sget p1, Lcom/gunes/tv/R$id;->vod_poster:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "findViewById(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->posterImageView:Landroid/widget/ImageView;

    .line 2186
    sget p1, Lcom/gunes/tv/R$id;->vod_title:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->titleTextView:Landroid/widget/TextView;

    .line 2187
    sget p1, Lcom/gunes/tv/R$id;->vod_episode_title:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->episodeTitleTextView:Landroid/widget/TextView;

    .line 2188
    sget p1, Lcom/gunes/tv/R$id;->vod_progress_bar:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->progressBar:Landroid/widget/ProgressBar;

    .line 2189
    sget p1, Lcom/gunes/tv/R$id;->vod_watched_badge:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->watchedBadge:Landroid/widget/TextView;

    const/4 p1, 0x0

    const/4 v0, 0x3

    .line 2190
    invoke-static {p2, p1, p1, v0, p1}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->createRemoteLongPressHandler$default(Landroid/view/View;Ljava/util/Set;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/gunes/tv/RemoteLongPressHandler;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-void
.end method

.method private static final bind$lambda$3(Lcom/gunes/tv/VodItemAdapter;Lcom/gunes/tv/VodItemWithProgress;Landroid/view/View;)V
    .locals 0

    .line 2277
    invoke-static {p0}, Lcom/gunes/tv/VodItemAdapter;->access$getOnVodItemClick$p(Lcom/gunes/tv/VodItemAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final bind$lambda$4(Lcom/gunes/tv/VodItemAdapter;Lcom/gunes/tv/VodItemWithProgress;Landroid/view/View;)Z
    .locals 1

    const-string v0, "it"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2279
    invoke-static {p0}, Lcom/gunes/tv/VodItemAdapter;->access$getOnVodItemLongClick$p(Lcom/gunes/tv/VodItemAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method private static final bind$lambda$5(Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 2283
    iget-object p0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0, p2, p3}, Lcom/gunes/tv/RemoteLongPressHandler;->handle(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final bind(Lcom/gunes/tv/VodItemWithProgress;)V
    .locals 12

    const-string/jumbo v0, "vodItemWithProgress"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2193
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteLongPressHandler;->cancel()V

    .line 2194
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 2196
    sget-object v0, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v1, "list_card_bg"

    invoke-virtual {v0, v2, v1}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    const/4 v9, 0x0

    if-nez v0, :cond_3

    .line 2197
    sget-object v0, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    const-string v1, "list_card_border"

    invoke-virtual {v0, v2, v1}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 2198
    sget-object v0, Lcom/gunes/tv/AppColorCustomizationPrefs;->INSTANCE:Lcom/gunes/tv/AppColorCustomizationPrefs;

    const-string v1, "list_card_text"

    invoke-virtual {v0, v2, v1}, Lcom/gunes/tv/AppColorCustomizationPrefs;->hasColor(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 2221
    :cond_0
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    sget v1, Lcom/gunes/tv/R$attr;->backgroundColor:I

    sget-object v3, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v3, v2}, Lcom/gunes/tv/AppColors;->background(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v0, v2, v1, v3}, Lcom/gunes/tv/AppColors;->resolve(Landroid/content/Context;II)I

    move-result v0

    .line 2223
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    sget v3, Lcom/gunes/tv/R$attr;->textColor:I

    sget-object v4, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v4, v2}, Lcom/gunes/tv/AppColors;->text(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/gunes/tv/AppColors;->resolve(Landroid/content/Context;II)I

    move-result v1

    .line 2224
    iget-object v3, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->itemView:Landroid/view/View;

    instance-of v4, v3, Landroidx/cardview/widget/CardView;

    if-eqz v4, :cond_1

    check-cast v3, Landroidx/cardview/widget/CardView;

    goto :goto_0

    :cond_1
    move-object v3, v9

    :goto_0
    if-eqz v3, :cond_2

    .line 2225
    sget v4, Lcom/gunes/tv/R$drawable;->vod_card_selector:I

    invoke-virtual {v2, v4}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroidx/cardview/widget/CardView;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 2227
    :cond_2
    iget-object v3, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 2228
    iget-object v3, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2229
    iget-object v3, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->episodeTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 2230
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->episodeTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2231
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->progressBar:Landroid/widget/ProgressBar;

    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/AppColors;->accent(Landroid/content/Context;)I

    move-result v1

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    goto :goto_3

    .line 2201
    :cond_3
    :goto_1
    sget-object v0, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v0, v2}, Lcom/gunes/tv/AppColors;->listCardBackground(Landroid/content/Context;)I

    move-result v0

    .line 2202
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/AppColors;->listCardBorder(Landroid/content/Context;)I

    move-result v3

    .line 2203
    sget-object v1, Lcom/gunes/tv/AppColors;->INSTANCE:Lcom/gunes/tv/AppColors;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/AppColors;->listCardText(Landroid/content/Context;)I

    move-result v10

    .line 2205
    iget-object v1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->itemView:Landroid/view/View;

    instance-of v4, v1, Landroidx/cardview/widget/CardView;

    if-eqz v4, :cond_4

    check-cast v1, Landroidx/cardview/widget/CardView;

    move-object v11, v1

    goto :goto_2

    :cond_4
    move-object v11, v9

    :goto_2
    if-eqz v11, :cond_5

    .line 2206
    invoke-virtual {v11, v0}, Landroidx/cardview/widget/CardView;->setCardBackgroundColor(I)V

    .line 2207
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

    .line 2214
    :cond_5
    iget-object v1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 2215
    iget-object v1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2216
    iget-object v1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->episodeTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 2217
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->episodeTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2218
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->progressBar:Landroid/widget/ProgressBar;

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 2234
    :goto_3
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getVodItem()Lcom/gunes/tv/VodItem;

    move-result-object v0

    .line 2235
    iget-object v1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->titleTextView:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2237
    invoke-virtual {v0}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "series"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-eqz v1, :cond_9

    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getPlaybackStreamId()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    const-string v4, "_e_"

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x2

    invoke-static {v1, v4, v2, v5, v9}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 2238
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getEpisodeTitle()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_7

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_6

    goto :goto_4

    .line 2239
    :cond_6
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getEpisodeTitle()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    .line 2240
    :cond_7
    :goto_4
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getEpisodeNumber()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 2241
    iget-object v1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v4, Lcom/gunes/tv/R$string;->home_episode_number_format:I

    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getEpisodeNumber()Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    goto :goto_5

    .line 2243
    :cond_8
    iget-object v1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v4, Lcom/gunes/tv/R$string;->home_unknown_episode:I

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 2242
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 2245
    :goto_5
    iget-object v4, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->episodeTitleTextView:Landroid/widget/TextView;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2246
    iget-object v1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->episodeTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_6

    .line 2248
    :cond_9
    iget-object v1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->episodeTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2251
    :goto_6
    invoke-virtual {v0}, Lcom/gunes/tv/VodItem;->getPosterUrl()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_a

    move-object v9, v0

    .line 2252
    :cond_a
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    .line 2253
    invoke-virtual {v0, v9}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    .line 2254
    sget v1, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->placeholder(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/RequestBuilder;

    .line 2255
    sget v1, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v0

    check-cast v0, Lcom/bumptech/glide/RequestBuilder;

    .line 2256
    iget-object v1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->posterImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 2258
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getDurationMs()J

    move-result-wide v0

    const-wide/16 v4, 0x0

    cmp-long v0, v0, v4

    if-lez v0, :cond_d

    .line 2259
    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithProgress;->getProgressPercentage()I

    move-result v0

    const/16 v1, 0x62

    if-lt v0, v1, :cond_b

    .line 2261
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 2262
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->watchedBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_e

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_7

    :cond_b
    if-lez v0, :cond_c

    .line 2264
    iget-object v1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->progressBar:Landroid/widget/ProgressBar;

    const/16 v4, 0x64

    invoke-virtual {v1, v4}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 2265
    iget-object v1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 2266
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 2267
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->watchedBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_e

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_7

    .line 2269
    :cond_c
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 2270
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->watchedBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_e

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_7

    .line 2273
    :cond_d
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 2274
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->watchedBadge:Landroid/widget/TextView;

    if-eqz v0, :cond_e

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2277
    :cond_e
    :goto_7
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->itemView:Landroid/view/View;

    iget-object v1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->this$0:Lcom/gunes/tv/VodItemAdapter;

    new-instance v2, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p1}, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/VodItemAdapter;Lcom/gunes/tv/VodItemWithProgress;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2278
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->itemView:Landroid/view/View;

    const-string v1, "itemView"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->this$0:Lcom/gunes/tv/VodItemAdapter;

    new-instance v2, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, p1}, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/VodItemAdapter;Lcom/gunes/tv/VodItemWithProgress;)V

    invoke-static {v0, v2}, Lcom/gunes/tv/RemoteLongPressHandlerKt;->setConsistentLongClickListener(Landroid/view/View;Lkotlin/jvm/functions/Function1;)V

    .line 2282
    iget-object p1, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->itemView:Landroid/view/View;

    new-instance v0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method public final getEpisodeTitleTextView()Landroid/widget/TextView;
    .locals 1

    .line 2187
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->episodeTitleTextView:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getPosterImageView()Landroid/widget/ImageView;
    .locals 1

    .line 2185
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->posterImageView:Landroid/widget/ImageView;

    return-object v0
.end method

.method public final getProgressBar()Landroid/widget/ProgressBar;
    .locals 1

    .line 2188
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->progressBar:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method public final getRemoteLongPressHandler$app_release()Lcom/gunes/tv/RemoteLongPressHandler;
    .locals 1

    .line 2190
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->remoteLongPressHandler:Lcom/gunes/tv/RemoteLongPressHandler;

    return-object v0
.end method

.method public final getTitleTextView()Landroid/widget/TextView;
    .locals 1

    .line 2186
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->titleTextView:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getWatchedBadge()Landroid/widget/TextView;
    .locals 1

    .line 2189
    iget-object v0, p0, Lcom/gunes/tv/VodItemAdapter$VodItemViewHolder;->watchedBadge:Landroid/widget/TextView;

    return-object v0
.end method
