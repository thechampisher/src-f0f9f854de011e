.class public final Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "EpisodeAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/EpisodeAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "EpisodeViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "binding",
        "Lcom/gunes/tv/databinding/ItemEpisodeBinding;",
        "<init>",
        "(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/databinding/ItemEpisodeBinding;)V",
        "bind",
        "",
        "item",
        "Lcom/gunes/tv/Episode;",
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
.field private final binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

.field final synthetic this$0:Lcom/gunes/tv/EpisodeAdapter;


# direct methods
.method public static synthetic $r8$lambda$CPxqqx-3Gq4C2seWccgqPzShgmI(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->bind$lambda$2(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$MzY-Nvb35DMBC-HDbPZAy0acp-I(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->bind$lambda$5(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$S_5uMjL8wuKbi2MbeIk14EF9G2U(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->bind$lambda$3(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ZsF0jI80mj3EProUR5iPeJXK7kA(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->bind$lambda$4(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$_Ima80yOXHc-Y0zCATyuWdfTiJI(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->bind$lambda$1(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fWFo6YBjhgbSRr0-9pyStp36GEs(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->bind$lambda$0(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/databinding/ItemEpisodeBinding;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/databinding/ItemEpisodeBinding;",
            ")V"
        }
    .end annotation

    const-string v0, "binding"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    iput-object p1, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->this$0:Lcom/gunes/tv/EpisodeAdapter;

    .line 59
    invoke-virtual {p2}, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 58
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    return-void
.end method

.method private static final bind$lambda$0(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;Landroid/view/View;)V
    .locals 0

    .line 146
    invoke-static {p0}, Lcom/gunes/tv/EpisodeAdapter;->access$getOnItemClick$p(Lcom/gunes/tv/EpisodeAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final bind$lambda$1(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;Landroid/view/View;)V
    .locals 0

    .line 150
    invoke-static {p0}, Lcom/gunes/tv/EpisodeAdapter;->access$getOnDownloadClick$p(Lcom/gunes/tv/EpisodeAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private static final bind$lambda$2(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;Landroid/view/View;)V
    .locals 0

    .line 154
    invoke-static {p0}, Lcom/gunes/tv/EpisodeAdapter;->access$getOnDownloadClick$p(Lcom/gunes/tv/EpisodeAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private static final bind$lambda$3(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;Landroid/view/View;)Z
    .locals 0

    .line 158
    invoke-static {p0}, Lcom/gunes/tv/EpisodeAdapter;->access$getOnLongClick$p(Lcom/gunes/tv/EpisodeAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 159
    invoke-static {p0}, Lcom/gunes/tv/EpisodeAdapter;->access$getOnLongClick$p(Lcom/gunes/tv/EpisodeAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 161
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/EpisodeAdapter;->access$getOnDownloadClick$p(Lcom/gunes/tv/EpisodeAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static final bind$lambda$4(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;Landroid/view/View;)Z
    .locals 0

    .line 167
    invoke-static {p0}, Lcom/gunes/tv/EpisodeAdapter;->access$getOnLongClick$p(Lcom/gunes/tv/EpisodeAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 168
    invoke-static {p0}, Lcom/gunes/tv/EpisodeAdapter;->access$getOnLongClick$p(Lcom/gunes/tv/EpisodeAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 170
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/EpisodeAdapter;->access$getOnDownloadClick$p(Lcom/gunes/tv/EpisodeAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static final bind$lambda$5(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;Landroid/view/View;)Z
    .locals 0

    .line 176
    invoke-static {p0}, Lcom/gunes/tv/EpisodeAdapter;->access$getOnLongClick$p(Lcom/gunes/tv/EpisodeAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 177
    invoke-static {p0}, Lcom/gunes/tv/EpisodeAdapter;->access$getOnLongClick$p(Lcom/gunes/tv/EpisodeAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 179
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/EpisodeAdapter;->access$getOnDownloadClick$p(Lcom/gunes/tv/EpisodeAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final bind(Lcom/gunes/tv/Episode;)V
    .locals 6

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    invoke-virtual {p1}, Lcom/gunes/tv/Episode;->getEpisodeNumber()I

    move-result v0

    invoke-virtual {p1}, Lcom/gunes/tv/Episode;->getTitle()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ". B\u00f6l\u00fcm ("

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 63
    iget-object v1, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->tvEpisodeTitle:Landroid/widget/TextView;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    invoke-virtual {p1}, Lcom/gunes/tv/Episode;->getPlot()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 66
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->tvEpisodePlot:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/gunes/tv/Episode;->getPlot()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 67
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->tvEpisodePlot:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 69
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->tvEpisodePlot:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 72
    :goto_1
    invoke-virtual {p1}, Lcom/gunes/tv/Episode;->getIcon()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    move v0, v1

    goto :goto_3

    :cond_3
    :goto_2
    const/4 v0, 0x1

    :goto_3
    if-nez v0, :cond_4

    .line 74
    iget-object v3, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->flEpisodeImageContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 75
    iget-object v3, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->ivEpisodeIcon:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v3

    .line 76
    invoke-virtual {p1}, Lcom/gunes/tv/Episode;->getIcon()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v3

    .line 77
    sget v4, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v3, v4}, Lcom/bumptech/glide/RequestBuilder;->placeholder(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v3

    check-cast v3, Lcom/bumptech/glide/RequestBuilder;

    .line 78
    sget v4, Lcom/gunes/tv/R$drawable;->ic_default_logo:I

    invoke-virtual {v3, v4}, Lcom/bumptech/glide/RequestBuilder;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;

    move-result-object v3

    check-cast v3, Lcom/bumptech/glide/RequestBuilder;

    .line 79
    iget-object v4, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v4, v4, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->ivEpisodeIcon:Landroid/widget/ImageView;

    invoke-virtual {v3, v4}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    move-result-object v3

    .line 76
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    goto :goto_4

    .line 81
    :cond_4
    iget-object v3, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->flEpisodeImageContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 85
    :goto_4
    iget-object v3, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->this$0:Lcom/gunes/tv/EpisodeAdapter;

    invoke-static {v3}, Lcom/gunes/tv/EpisodeAdapter;->access$getProgressMap$p(Lcom/gunes/tv/EpisodeAdapter;)Ljava/util/Map;

    move-result-object v3

    invoke-virtual {p1}, Lcom/gunes/tv/Episode;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-nez v3, :cond_5

    iget-object v3, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->this$0:Lcom/gunes/tv/EpisodeAdapter;

    invoke-static {v3}, Lcom/gunes/tv/EpisodeAdapter;->access$getProgressMap$p(Lcom/gunes/tv/EpisodeAdapter;)Ljava/util/Map;

    move-result-object v3

    invoke-virtual {p1}, Lcom/gunes/tv/Episode;->getStreamIdInternal()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    :cond_5
    if-eqz v3, :cond_7

    .line 86
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/16 v5, 0x62

    if-lt v4, v5, :cond_7

    .line 87
    iget-object v3, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->episodeProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v3, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    if-nez v0, :cond_6

    .line 89
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->tvEpisodeWatchedBadge:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 90
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->tvEpisodeWatchedBadgeNoImage:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_5

    .line 92
    :cond_6
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->tvEpisodeWatchedBadge:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 93
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->tvEpisodeWatchedBadgeNoImage:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_5

    :cond_7
    if-eqz v3, :cond_8

    .line 95
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_8

    .line 96
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->episodeProgressBar:Landroid/widget/ProgressBar;

    const/16 v4, 0x64

    invoke-virtual {v0, v4}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 97
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->episodeProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 98
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->episodeProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 99
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->tvEpisodeWatchedBadge:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 100
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->tvEpisodeWatchedBadgeNoImage:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_5

    .line 102
    :cond_8
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->episodeProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 103
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->tvEpisodeWatchedBadge:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 104
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->tvEpisodeWatchedBadgeNoImage:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 108
    :goto_5
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->this$0:Lcom/gunes/tv/EpisodeAdapter;

    invoke-static {v0}, Lcom/gunes/tv/EpisodeAdapter;->access$getDownloadStatusMap$p(Lcom/gunes/tv/EpisodeAdapter;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1}, Lcom/gunes/tv/Episode;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;

    if-nez v0, :cond_9

    sget-object v0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Idle;->INSTANCE:Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Idle;

    check-cast v0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus;

    .line 110
    :cond_9
    instance-of v1, v0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Completed;

    const/4 v2, -0x1

    if-eqz v1, :cond_a

    .line 111
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownloadAction:Landroid/widget/TextView;

    const-string/jumbo v1, "\u25b6 \u0130ndirilmi\u015f \u0130\u00e7eri\u011fi Ba\u015flat"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 112
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownloadAction:Landroid/widget/TextView;

    sget v1, Lcom/gunes/tv/R$drawable;->bg_btn_download_completed:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 113
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownloadAction:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 115
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownload:Landroid/widget/ImageButton;

    sget v1, Lcom/gunes/tv/R$drawable;->bg_btn_download_completed:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    .line 116
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownload:Landroid/widget/ImageButton;

    sget v1, Lcom/gunes/tv/R$drawable;->ic_play_arrow_24:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto/16 :goto_7

    .line 118
    :cond_a
    instance-of v1, v0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;

    if-eqz v1, :cond_b

    .line 119
    iget-object v1, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownloadAction:Landroid/widget/TextView;

    check-cast v0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;

    invoke-virtual {v0}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->getPercent()I

    move-result v2

    invoke-virtual {v0}, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Downloading;->getSpeedText()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u23f3 %"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") \u2022 \u0130ptal"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 120
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownloadAction:Landroid/widget/TextView;

    sget v1, Lcom/gunes/tv/R$drawable;->bg_osd_btn_glass:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 121
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownloadAction:Landroid/widget/TextView;

    const-string v1, "#38BDF8"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 123
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownload:Landroid/widget/ImageButton;

    sget v1, Lcom/gunes/tv/R$drawable;->bg_osd_btn_glass:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    .line 124
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownload:Landroid/widget/ImageButton;

    sget v1, Lcom/gunes/tv/R$drawable;->ic_close:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_7

    .line 126
    :cond_b
    instance-of v1, v0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Connecting;

    if-eqz v1, :cond_c

    .line 127
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownloadAction:Landroid/widget/TextView;

    const-string/jumbo v1, "\u23f3 Ba\u011flan\u0131yor..."

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 128
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownloadAction:Landroid/widget/TextView;

    sget v1, Lcom/gunes/tv/R$drawable;->bg_osd_btn_glass:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 129
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownloadAction:Landroid/widget/TextView;

    const-string v1, "#FACC15"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 131
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownload:Landroid/widget/ImageButton;

    sget v1, Lcom/gunes/tv/R$drawable;->bg_osd_btn_glass:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    .line 132
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownload:Landroid/widget/ImageButton;

    sget v1, Lcom/gunes/tv/R$drawable;->ic_close:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_7

    .line 134
    :cond_c
    instance-of v1, v0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Idle;

    if-nez v1, :cond_e

    .line 135
    instance-of v0, v0, Lcom/gunes/tv/VideoDownloadManager$DownloadStatus$Failed;

    if-eqz v0, :cond_d

    goto :goto_6

    .line 109
    :cond_d
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 136
    :cond_e
    :goto_6
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownloadAction:Landroid/widget/TextView;

    const-string/jumbo v1, "\u2b07 B\u00f6l\u00fcm\u00fc \u0130ndir"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 137
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownloadAction:Landroid/widget/TextView;

    sget v1, Lcom/gunes/tv/R$drawable;->bg_osd_btn_glass:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 138
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownloadAction:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 140
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownload:Landroid/widget/ImageButton;

    sget v1, Lcom/gunes/tv/R$drawable;->bg_osd_btn_glass:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    .line 141
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownload:Landroid/widget/ImageButton;

    sget v1, Lcom/gunes/tv/R$drawable;->ic_file_download:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 145
    :goto_7
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->this$0:Lcom/gunes/tv/EpisodeAdapter;

    new-instance v2, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p1}, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;)V

    invoke-virtual {v0, v2}, Landroidx/cardview/widget/CardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 149
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownload:Landroid/widget/ImageButton;

    iget-object v1, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->this$0:Lcom/gunes/tv/EpisodeAdapter;

    new-instance v2, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, p1}, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 153
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownloadAction:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->this$0:Lcom/gunes/tv/EpisodeAdapter;

    new-instance v2, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder$$ExternalSyntheticLambda2;

    invoke-direct {v2, v1, p1}, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 157
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    invoke-virtual {v0}, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->getRoot()Landroidx/cardview/widget/CardView;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->this$0:Lcom/gunes/tv/EpisodeAdapter;

    new-instance v2, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder$$ExternalSyntheticLambda3;

    invoke-direct {v2, v1, p1}, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder$$ExternalSyntheticLambda3;-><init>(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;)V

    invoke-virtual {v0, v2}, Landroidx/cardview/widget/CardView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 166
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownload:Landroid/widget/ImageButton;

    iget-object v1, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->this$0:Lcom/gunes/tv/EpisodeAdapter;

    new-instance v2, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder$$ExternalSyntheticLambda4;

    invoke-direct {v2, v1, p1}, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder$$ExternalSyntheticLambda4;-><init>(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 175
    iget-object v0, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->binding:Lcom/gunes/tv/databinding/ItemEpisodeBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemEpisodeBinding;->btnEpisodeDownloadAction:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder;->this$0:Lcom/gunes/tv/EpisodeAdapter;

    new-instance v2, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder$$ExternalSyntheticLambda5;

    invoke-direct {v2, v1, p1}, Lcom/gunes/tv/EpisodeAdapter$EpisodeViewHolder$$ExternalSyntheticLambda5;-><init>(Lcom/gunes/tv/EpisodeAdapter;Lcom/gunes/tv/Episode;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method
