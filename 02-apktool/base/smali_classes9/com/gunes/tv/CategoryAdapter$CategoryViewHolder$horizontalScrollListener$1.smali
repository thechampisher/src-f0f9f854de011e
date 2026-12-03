.class public final Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder$horizontalScrollListener$1;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "CategoryAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;-><init>(Lcom/gunes/tv/CategoryAdapter;Lcom/gunes/tv/databinding/ItemCategoryBinding;)V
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
        "com/gunes/tv/CategoryAdapter$CategoryViewHolder$horizontalScrollListener$1",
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
.field final synthetic this$0:Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;


# direct methods
.method constructor <init>(Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder$horizontalScrollListener$1;->this$0:Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    .line 272
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 1

    const-string/jumbo v0, "recyclerView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 274
    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V

    if-eqz p2, :cond_0

    .line 277
    iget-object p3, p0, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder$horizontalScrollListener$1;->this$0:Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    invoke-virtual {p3}, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->persistScrollState()V

    :cond_0
    if-gtz p2, :cond_1

    goto :goto_2

    .line 282
    :cond_1
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    instance-of p2, p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz p2, :cond_2

    check-cast p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_3

    goto :goto_2

    .line 283
    :cond_3
    invoke-virtual {p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    move-result p1

    .line 284
    iget-object p2, p0, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder$horizontalScrollListener$1;->this$0:Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    invoke-static {p2}, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->access$getChannelAdapter$p(Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;)Lcom/gunes/tv/ChannelAdapter;

    move-result-object p2

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Lcom/gunes/tv/ChannelAdapter;->getItemCount()I

    move-result p2

    goto :goto_1

    :cond_4
    const/4 p2, 0x0

    .line 285
    :goto_1
    iget-object p3, p0, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder$horizontalScrollListener$1;->this$0:Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    invoke-static {p3}, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->access$isLoading$p(Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;)Z

    move-result p3

    if-nez p3, :cond_5

    if-lez p2, :cond_5

    add-int/lit8 p3, p2, -0x5

    if-lt p1, p3, :cond_5

    iget-object p1, p0, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder$horizontalScrollListener$1;->this$0:Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    invoke-static {p1}, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->access$getAllChannelsInCategory$p(Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge p2, p1, :cond_5

    .line 286
    iget-object p1, p0, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder$horizontalScrollListener$1;->this$0:Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    invoke-static {p1}, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->access$loadNextPage(Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;)Z

    :cond_5
    :goto_2
    return-void
.end method
