.class public final Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "SeasonAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/SeasonAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "SeasonViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0010\u0010\u0008\u001a\u0004\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "binding",
        "Lcom/gunes/tv/databinding/ItemCategoryBinding;",
        "<init>",
        "(Lcom/gunes/tv/SeasonAdapter;Lcom/gunes/tv/databinding/ItemCategoryBinding;)V",
        "getBinding",
        "()Lcom/gunes/tv/databinding/ItemCategoryBinding;",
        "innerEpisodeAdapter",
        "Lcom/gunes/tv/EpisodeAdapter;",
        "bind",
        "",
        "season",
        "Lcom/gunes/tv/Season;",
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
.field private final binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

.field private innerEpisodeAdapter:Lcom/gunes/tv/EpisodeAdapter;

.field final synthetic this$0:Lcom/gunes/tv/SeasonAdapter;


# direct methods
.method public static synthetic $r8$lambda$5hS7gN7YgTg1sJD-2dGM_iiuOAE(Lcom/gunes/tv/SeasonAdapter;Lcom/gunes/tv/Episode;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->bind$lambda$0(Lcom/gunes/tv/SeasonAdapter;Lcom/gunes/tv/Episode;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Ym2gdHKz3sZRq3ElJxiLHV7G6Dk(Lcom/gunes/tv/SeasonAdapter;Lcom/gunes/tv/Episode;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->bind$lambda$2(Lcom/gunes/tv/SeasonAdapter;Lcom/gunes/tv/Episode;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rxmwlvmiSQ3NZlus7jx0R_2BINw(Lcom/gunes/tv/SeasonAdapter;Lcom/gunes/tv/Episode;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->bind$lambda$1(Lcom/gunes/tv/SeasonAdapter;Lcom/gunes/tv/Episode;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$wMAN09wz0DYydNy6r7gK5aMDKgY(ZLcom/gunes/tv/SeasonAdapter$SeasonViewHolder;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->bind$lambda$4(ZLcom/gunes/tv/SeasonAdapter$SeasonViewHolder;)V

    return-void
.end method

.method public constructor <init>(Lcom/gunes/tv/SeasonAdapter;Lcom/gunes/tv/databinding/ItemCategoryBinding;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/databinding/ItemCategoryBinding;",
            ")V"
        }
    .end annotation

    const-string v0, "binding"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    iput-object p1, p0, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->this$0:Lcom/gunes/tv/SeasonAdapter;

    .line 48
    invoke-virtual {p2}, Lcom/gunes/tv/databinding/ItemCategoryBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 47
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    return-void
.end method

.method private static final bind$lambda$0(Lcom/gunes/tv/SeasonAdapter;Lcom/gunes/tv/Episode;)Lkotlin/Unit;
    .locals 1

    const-string v0, "episode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    invoke-static {p0}, Lcom/gunes/tv/SeasonAdapter;->access$getOnEpisodeClick$p(Lcom/gunes/tv/SeasonAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final bind$lambda$1(Lcom/gunes/tv/SeasonAdapter;Lcom/gunes/tv/Episode;)Lkotlin/Unit;
    .locals 1

    const-string v0, "episode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    invoke-static {p0}, Lcom/gunes/tv/SeasonAdapter;->access$getOnEpisodeDownloadClick$p(Lcom/gunes/tv/SeasonAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final bind$lambda$2(Lcom/gunes/tv/SeasonAdapter;Lcom/gunes/tv/Episode;)Lkotlin/Unit;
    .locals 1

    const-string v0, "episode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    invoke-static {p0}, Lcom/gunes/tv/SeasonAdapter;->access$getOnEpisodeLongClick$p(Lcom/gunes/tv/SeasonAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 65
    invoke-static {p0}, Lcom/gunes/tv/SeasonAdapter;->access$getOnEpisodeLongClick$p(Lcom/gunes/tv/SeasonAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 67
    :cond_0
    invoke-static {p0}, Lcom/gunes/tv/SeasonAdapter;->access$getOnEpisodeDownloadClick$p(Lcom/gunes/tv/SeasonAdapter;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    :cond_1
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final bind$lambda$4(ZLcom/gunes/tv/SeasonAdapter$SeasonViewHolder;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 102
    iget-object p0, p1, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object p0, p0, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final bind(Lcom/gunes/tv/Season;)V
    .locals 6

    const-string/jumbo v0, "season"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    iget-object v0, p0, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemCategoryBinding;->tvCategoryName:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/gunes/tv/Season;->getName()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 55
    iget-object v0, p0, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->innerEpisodeAdapter:Lcom/gunes/tv/EpisodeAdapter;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 56
    new-instance v0, Lcom/gunes/tv/EpisodeAdapter;

    iget-object v2, p0, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->this$0:Lcom/gunes/tv/SeasonAdapter;

    new-instance v3, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2}, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/SeasonAdapter;)V

    iget-object v2, p0, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->this$0:Lcom/gunes/tv/SeasonAdapter;

    new-instance v4, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder$$ExternalSyntheticLambda1;

    invoke-direct {v4, v2}, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/SeasonAdapter;)V

    iget-object v2, p0, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->this$0:Lcom/gunes/tv/SeasonAdapter;

    new-instance v5, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder$$ExternalSyntheticLambda2;

    invoke-direct {v5, v2}, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/SeasonAdapter;)V

    invoke-direct {v0, v3, v4, v5}, Lcom/gunes/tv/EpisodeAdapter;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    .line 71
    iput-object v0, p0, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->innerEpisodeAdapter:Lcom/gunes/tv/EpisodeAdapter;

    .line 72
    iget-object v2, p0, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->this$0:Lcom/gunes/tv/SeasonAdapter;

    invoke-static {v2}, Lcom/gunes/tv/SeasonAdapter;->access$getActiveEpisodeAdapters$p(Lcom/gunes/tv/SeasonAdapter;)Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 74
    iget-object v0, p0, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    iget-object v0, v0, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v2, p0, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->this$0:Lcom/gunes/tv/SeasonAdapter;

    .line 76
    new-instance v3, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 77
    iget-object v4, p0, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 76
    invoke-direct {v3, v4, v1, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 81
    iget-object v3, p0, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->innerEpisodeAdapter:Lcom/gunes/tv/EpisodeAdapter;

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 82
    invoke-static {v2}, Lcom/gunes/tv/SeasonAdapter;->access$getViewPool$p(Lcom/gunes/tv/SeasonAdapter;)Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setRecycledViewPool(Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;)V

    .line 83
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 84
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setClipChildren(Z)V

    .line 85
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setClipToPadding(Z)V

    .line 89
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setFocusable(Z)V

    .line 90
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setFocusableInTouchMode(Z)V

    const/high16 v2, 0x40000

    .line 91
    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setDescendantFocusability(I)V

    .line 96
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->innerEpisodeAdapter:Lcom/gunes/tv/EpisodeAdapter;

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->this$0:Lcom/gunes/tv/SeasonAdapter;

    invoke-static {v2}, Lcom/gunes/tv/SeasonAdapter;->access$getAllEpisodeProgressMap$p(Lcom/gunes/tv/SeasonAdapter;)Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/gunes/tv/EpisodeAdapter;->updateProgress(Ljava/util/Map;)V

    .line 97
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->innerEpisodeAdapter:Lcom/gunes/tv/EpisodeAdapter;

    if-eqz v0, :cond_2

    iget-object v2, p0, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->this$0:Lcom/gunes/tv/SeasonAdapter;

    invoke-static {v2}, Lcom/gunes/tv/SeasonAdapter;->access$getAllEpisodeDownloadMap$p(Lcom/gunes/tv/SeasonAdapter;)Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/gunes/tv/EpisodeAdapter;->updateDownloadStates(Ljava/util/Map;)V

    .line 99
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->innerEpisodeAdapter:Lcom/gunes/tv/EpisodeAdapter;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/gunes/tv/EpisodeAdapter;->getCurrentList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_3

    move v1, v2

    .line 100
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->innerEpisodeAdapter:Lcom/gunes/tv/EpisodeAdapter;

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lcom/gunes/tv/Season;->getEpisodes()Ljava/util/List;

    move-result-object p1

    new-instance v2, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder$$ExternalSyntheticLambda3;

    invoke-direct {v2, v1, p0}, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder$$ExternalSyntheticLambda3;-><init>(ZLcom/gunes/tv/SeasonAdapter$SeasonViewHolder;)V

    invoke-virtual {v0, p1, v2}, Lcom/gunes/tv/EpisodeAdapter;->submitList(Ljava/util/List;Ljava/lang/Runnable;)V

    :cond_4
    return-void
.end method

.method public final getBinding()Lcom/gunes/tv/databinding/ItemCategoryBinding;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/gunes/tv/SeasonAdapter$SeasonViewHolder;->binding:Lcom/gunes/tv/databinding/ItemCategoryBinding;

    return-object v0
.end method
