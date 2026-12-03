.class public final Lcom/gunes/tv/RadioListFragment$setupScrollListener$1;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "RadioListFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/RadioListFragment;->setupScrollListener()V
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
        "com/gunes/tv/RadioListFragment$setupScrollListener$1",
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
.field final synthetic this$0:Lcom/gunes/tv/RadioListFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/RadioListFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/RadioListFragment$setupScrollListener$1;->this$0:Lcom/gunes/tv/RadioListFragment;

    .line 311
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 1

    const-string/jumbo v0, "recyclerView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 313
    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V

    .line 314
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p2

    instance-of v0, p2, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz v0, :cond_0

    check-cast p2, Landroidx/recyclerview/widget/LinearLayoutManager;

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-eqz p2, :cond_1

    .line 315
    invoke-virtual {p2}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result p2

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    .line 316
    :goto_1
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollOffset()I

    move-result p1

    if-eqz p2, :cond_2

    const/16 v0, -0xa

    if-lt p3, v0, :cond_2

    if-nez p1, :cond_3

    .line 318
    :cond_2
    iget-object p1, p0, Lcom/gunes/tv/RadioListFragment$setupScrollListener$1;->this$0:Lcom/gunes/tv/RadioListFragment;

    invoke-static {p1}, Lcom/gunes/tv/RadioListFragment;->access$isMenuVisible$p(Lcom/gunes/tv/RadioListFragment;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 319
    iget-object p1, p0, Lcom/gunes/tv/RadioListFragment$setupScrollListener$1;->this$0:Lcom/gunes/tv/RadioListFragment;

    invoke-static {p1}, Lcom/gunes/tv/RadioListFragment;->access$showMenu(Lcom/gunes/tv/RadioListFragment;)V

    return-void

    :cond_3
    if-gtz p2, :cond_4

    const/16 p1, 0xa

    if-le p3, p1, :cond_5

    .line 320
    :cond_4
    iget-object p1, p0, Lcom/gunes/tv/RadioListFragment$setupScrollListener$1;->this$0:Lcom/gunes/tv/RadioListFragment;

    invoke-static {p1}, Lcom/gunes/tv/RadioListFragment;->access$isMenuVisible$p(Lcom/gunes/tv/RadioListFragment;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 321
    iget-object p1, p0, Lcom/gunes/tv/RadioListFragment$setupScrollListener$1;->this$0:Lcom/gunes/tv/RadioListFragment;

    invoke-static {p1}, Lcom/gunes/tv/RadioListFragment;->access$hideMenu(Lcom/gunes/tv/RadioListFragment;)V

    :cond_5
    return-void
.end method
