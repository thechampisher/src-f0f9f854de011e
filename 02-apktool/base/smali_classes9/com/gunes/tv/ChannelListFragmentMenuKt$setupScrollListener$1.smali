.class public final Lcom/gunes/tv/ChannelListFragmentMenuKt$setupScrollListener$1;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "ChannelListFragmentMenu.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelListFragmentMenuKt;->setupScrollListener(Lcom/gunes/tv/ChannelListFragment;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J \u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\u0007H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "com/gunes/tv/ChannelListFragmentMenuKt$setupScrollListener$1",
        "Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;",
        "onScrolled",
        "",
        "recyclerView",
        "Landroidx/recyclerview/widget/RecyclerView;",
        "dx",
        "",
        "dy",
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
.field final synthetic $this_setupScrollListener:Lcom/gunes/tv/ChannelListFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragmentMenuKt$setupScrollListener$1;->$this_setupScrollListener:Lcom/gunes/tv/ChannelListFragment;

    .line 141
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 3

    const-string/jumbo v0, "recyclerView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 143
    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V

    .line 144
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p2

    instance-of v0, p2, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz v0, :cond_0

    check-cast p2, Landroidx/recyclerview/widget/LinearLayoutManager;

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    const/4 v0, 0x0

    if-eqz p2, :cond_1

    .line 145
    invoke-virtual {p2}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result v1

    goto :goto_1

    :cond_1
    move v1, v0

    .line 146
    :goto_1
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollOffset()I

    move-result p1

    if-eqz p2, :cond_2

    .line 147
    invoke-virtual {p2}, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    move-result v0

    .line 148
    :cond_2
    iget-object p2, p0, Lcom/gunes/tv/ChannelListFragmentMenuKt$setupScrollListener$1;->$this_setupScrollListener:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/ChannelListFragment;->getCategoryAdapter$app_release()Lcom/gunes/tv/CategoryAdapter;

    move-result-object p2

    invoke-virtual {p2}, Lcom/gunes/tv/CategoryAdapter;->getItemCount()I

    move-result p2

    .line 150
    iget-object v2, p0, Lcom/gunes/tv/ChannelListFragmentMenuKt$setupScrollListener$1;->$this_setupScrollListener:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v2}, Lcom/gunes/tv/ChannelListFragment;->isGridMode$app_release()Z

    move-result v2

    if-nez v2, :cond_3

    if-lez p2, :cond_3

    add-int/lit8 p2, p2, -0x3

    if-lt v0, p2, :cond_3

    .line 151
    iget-object p2, p0, Lcom/gunes/tv/ChannelListFragmentMenuKt$setupScrollListener$1;->$this_setupScrollListener:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/ChannelListFragment;->getCategoryAdapter$app_release()Lcom/gunes/tv/CategoryAdapter;

    move-result-object p2

    invoke-virtual {p2}, Lcom/gunes/tv/CategoryAdapter;->hasMoreCategoryPages()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 152
    iget-object p2, p0, Lcom/gunes/tv/ChannelListFragmentMenuKt$setupScrollListener$1;->$this_setupScrollListener:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p2}, Lcom/gunes/tv/ChannelListFragment;->getCategoryAdapter$app_release()Lcom/gunes/tv/CategoryAdapter;

    move-result-object p2

    invoke-virtual {p2}, Lcom/gunes/tv/CategoryAdapter;->loadNextCategoryPage()Z

    :cond_3
    if-eqz v1, :cond_4

    const/16 p2, -0xa

    if-lt p3, p2, :cond_4

    if-nez p1, :cond_5

    .line 156
    :cond_4
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentMenuKt$setupScrollListener$1;->$this_setupScrollListener:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->isMenuVisible$app_release()Z

    move-result p1

    if-nez p1, :cond_5

    .line 157
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentMenuKt$setupScrollListener$1;->$this_setupScrollListener:Lcom/gunes/tv/ChannelListFragment;

    invoke-static {p1}, Lcom/gunes/tv/ChannelListFragmentMenuKt;->showMenu(Lcom/gunes/tv/ChannelListFragment;)V

    return-void

    :cond_5
    if-gtz v1, :cond_6

    const/16 p1, 0xa

    if-le p3, p1, :cond_7

    .line 158
    :cond_6
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentMenuKt$setupScrollListener$1;->$this_setupScrollListener:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelListFragment;->isMenuVisible$app_release()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 159
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentMenuKt$setupScrollListener$1;->$this_setupScrollListener:Lcom/gunes/tv/ChannelListFragment;

    invoke-static {p1}, Lcom/gunes/tv/ChannelListFragmentMenuKt;->hideMenu(Lcom/gunes/tv/ChannelListFragment;)V

    :cond_7
    return-void
.end method
