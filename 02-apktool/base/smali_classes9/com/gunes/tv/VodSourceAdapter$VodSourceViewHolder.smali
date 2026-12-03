.class public final Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "VodSourceAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/VodSourceAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "VodSourceViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tJ\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0008\u001a\u00020\tH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "binding",
        "Lcom/gunes/tv/databinding/ItemVodProviderBinding;",
        "<init>",
        "(Lcom/gunes/tv/VodSourceAdapter;Lcom/gunes/tv/databinding/ItemVodProviderBinding;)V",
        "bind",
        "",
        "item",
        "Lcom/gunes/tv/VodSourceCardUiModel;",
        "buildMetaLine",
        "",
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
.field private final binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

.field final synthetic this$0:Lcom/gunes/tv/VodSourceAdapter;


# direct methods
.method public static synthetic $r8$lambda$BDGXiKz_hXTpONxK5ZuMdHddiqQ(Lcom/gunes/tv/VodSourceAdapter;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodSourceCardUiModel;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->bind$lambda$0(Lcom/gunes/tv/VodSourceAdapter;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodSourceCardUiModel;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xU8zwuaZU9L5s5EKrSvhqQ_YEvs(Lcom/gunes/tv/VodSourceAdapter;Lcom/gunes/tv/VodSource;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->bind$lambda$1(Lcom/gunes/tv/VodSourceAdapter;Lcom/gunes/tv/VodSource;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/gunes/tv/VodSourceAdapter;Lcom/gunes/tv/databinding/ItemVodProviderBinding;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/databinding/ItemVodProviderBinding;",
            ")V"
        }
    .end annotation

    const-string v0, "binding"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    iput-object p1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->this$0:Lcom/gunes/tv/VodSourceAdapter;

    .line 72
    invoke-virtual {p2}, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 71
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    return-void
.end method

.method private static final bind$lambda$0(Lcom/gunes/tv/VodSourceAdapter;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodSourceCardUiModel;Landroid/view/View;)V
    .locals 0

    .line 120
    invoke-virtual {p0}, Lcom/gunes/tv/VodSourceAdapter;->isRemoveMode()Z

    move-result p3

    if-eqz p3, :cond_0

    invoke-static {p0}, Lcom/gunes/tv/VodSourceAdapter;->access$getOnRemoveClickListener$p(Lcom/gunes/tv/VodSourceAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 121
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/VodSourceAdapter;->isEditMode()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-static {p0}, Lcom/gunes/tv/VodSourceAdapter;->access$getOnEditClickListener$p(Lcom/gunes/tv/VodSourceAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 122
    :cond_1
    invoke-static {p0}, Lcom/gunes/tv/VodSourceAdapter;->access$getOnClickListener$p(Lcom/gunes/tv/VodSourceAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final bind$lambda$1(Lcom/gunes/tv/VodSourceAdapter;Lcom/gunes/tv/VodSource;Landroid/view/View;)V
    .locals 0

    .line 127
    invoke-static {p0}, Lcom/gunes/tv/VodSourceAdapter;->access$getOnRemoveClickListener$p(Lcom/gunes/tv/VodSourceAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final buildMetaLine(Lcom/gunes/tv/VodSourceCardUiModel;)Ljava/lang/String;
    .locals 3

    .line 141
    iget-object v0, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/cardview/widget/CardView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 142
    invoke-virtual {p1}, Lcom/gunes/tv/VodSourceCardUiModel;->getMovieCount()I

    move-result v1

    .line 143
    invoke-virtual {p1}, Lcom/gunes/tv/VodSourceCardUiModel;->getSeriesCount()I

    move-result p1

    if-lez v1, :cond_0

    if-lez p1, :cond_0

    .line 146
    sget v2, Lcom/gunes/tv/R$string;->ui_vod_source_counts_both:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 145
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object p1

    :cond_0
    if-lez v1, :cond_1

    .line 149
    sget p1, Lcom/gunes/tv/R$string;->ui_vod_source_count_movies:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 148
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object p1

    :cond_1
    if-lez p1, :cond_2

    .line 152
    sget v1, Lcom/gunes/tv/R$string;->ui_vod_source_count_series:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 151
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object p1

    .line 155
    :cond_2
    sget p1, Lcom/gunes/tv/R$string;->ui_vod_source_count_pending:I

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 154
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object p1
.end method


# virtual methods
.method public final bind(Lcom/gunes/tv/VodSourceCardUiModel;)V
    .locals 12

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    invoke-virtual {p1}, Lcom/gunes/tv/VodSourceCardUiModel;->getSource()Lcom/gunes/tv/VodSource;

    move-result-object v0

    .line 76
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    invoke-virtual {v1}, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/cardview/widget/CardView;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 77
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->tvProviderName:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/gunes/tv/VodSource;->getName()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 79
    invoke-virtual {v0}, Lcom/gunes/tv/VodSource;->getPosterUrl()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_1

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    .line 80
    :goto_1
    invoke-direct {p0, p1}, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->buildMetaLine(Lcom/gunes/tv/VodSourceCardUiModel;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x4

    const/16 v6, 0x11

    const/16 v7, 0x8

    if-nez v1, :cond_3

    .line 83
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->cvProviderPoster:Landroidx/cardview/widget/CardView;

    invoke-virtual {v1, v2}, Landroidx/cardview/widget/CardView;->setVisibility(I)V

    .line 84
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->tvProviderName:Landroid/widget/TextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 85
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->tvProviderMeta:Landroid/widget/TextView;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->tvProviderMeta:Landroid/widget/TextView;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    move v3, v7

    goto :goto_2

    :cond_2
    move v3, v2

    :goto_2
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 87
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->tvProviderMeta:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 88
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->tvProviderMeta:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 89
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v1

    .line 90
    invoke-virtual {v0}, Lcom/gunes/tv/VodSource;->getPosterUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v1

    .line 91
    invoke-virtual {v1}, Lcom/bumptech/glide/RequestBuilder;->fitCenter()Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v1

    check-cast v1, Lcom/bumptech/glide/RequestBuilder;

    .line 92
    iget-object v3, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->ivProviderPoster:Landroid/widget/ImageView;

    invoke-virtual {v1, v3}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    move-result-object v1

    .line 90
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    goto :goto_4

    .line 94
    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->cvProviderPoster:Landroidx/cardview/widget/CardView;

    invoke-virtual {v1, v7}, Landroidx/cardview/widget/CardView;->setVisibility(I)V

    .line 95
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->tvProviderName:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 96
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->tvProviderName:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 97
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->tvProviderName:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 98
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->tvProviderName:Landroid/widget/TextView;

    const/4 v8, 0x2

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 99
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->tvProviderName:Landroid/widget/TextView;

    const/high16 v8, 0x41700000    # 15.0f

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 100
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->tvProviderMeta:Landroid/widget/TextView;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 101
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->tvProviderMeta:Landroid/widget/TextView;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    move v3, v7

    goto :goto_3

    :cond_4
    move v3, v2

    :goto_3
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 102
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->tvProviderMeta:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 103
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->tvProviderMeta:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 104
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v1

    iget-object v3, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->ivProviderPoster:Landroid/widget/ImageView;

    check-cast v3, Landroid/view/View;

    invoke-virtual {v1, v3}, Lcom/bumptech/glide/RequestManager;->clear(Landroid/view/View;)V

    .line 107
    :goto_4
    invoke-virtual {p1}, Lcom/gunes/tv/VodSourceCardUiModel;->getBadgeText()Ljava/lang/String;

    move-result-object v1

    .line 108
    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_6

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_5

    .line 112
    :cond_5
    iget-object v3, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->tvProviderBadge:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 113
    iget-object v3, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->tvProviderBadge:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6

    .line 109
    :cond_6
    :goto_5
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->tvProviderBadge:Landroid/widget/TextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 110
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->tvProviderBadge:Landroid/widget/TextView;

    const-string v3, ""

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 116
    :goto_6
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->ivRemoveProvider:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->this$0:Lcom/gunes/tv/VodSourceAdapter;

    invoke-virtual {v3}, Lcom/gunes/tv/VodSourceAdapter;->isRemoveMode()Z

    move-result v3

    if-eqz v3, :cond_7

    goto :goto_7

    :cond_7
    move v2, v7

    :goto_7
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 118
    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->itemView:Landroid/view/View;

    iget-object v2, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->this$0:Lcom/gunes/tv/VodSourceAdapter;

    new-instance v3, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2, v0, p1}, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/VodSourceAdapter;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodSourceCardUiModel;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    iget-object p1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->binding:Lcom/gunes/tv/databinding/ItemVodProviderBinding;

    iget-object p1, p1, Lcom/gunes/tv/databinding/ItemVodProviderBinding;->ivRemoveProvider:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->this$0:Lcom/gunes/tv/VodSourceAdapter;

    new-instance v2, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, v0}, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/VodSourceAdapter;Lcom/gunes/tv/VodSource;)V

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    iget-object p1, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->itemView:Landroid/view/View;

    iget-object v0, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->this$0:Lcom/gunes/tv/VodSourceAdapter;

    invoke-virtual {v0}, Lcom/gunes/tv/VodSourceAdapter;->isEditMode()Z

    move-result v0

    if-eqz v0, :cond_8

    const v0, 0x3f51eb85    # 0.82f

    goto :goto_8

    :cond_8
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_8
    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 131
    iget-object v3, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->itemView:Landroid/view/View;

    const-string p1, "itemView"

    invoke-static {v3, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 132
    iget-object v4, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->itemView:Landroid/view/View;

    invoke-static {v4, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 133
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 134
    iget-object v6, p0, Lcom/gunes/tv/VodSourceAdapter$VodSourceViewHolder;->itemView:Landroid/view/View;

    invoke-static {v6, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v10, 0x20

    const/4 v11, 0x0

    const v7, 0x3f83d70a    # 1.03f

    const/high16 v8, 0x41600000    # 14.0f

    const/4 v9, 0x0

    .line 131
    invoke-static/range {v3 .. v11}, Lcom/gunes/tv/ViewExtensionsKt;->setupCardFocusPulse$default(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;FFLkotlin/jvm/functions/Function1;ILjava/lang/Object;)V

    return-void
.end method
