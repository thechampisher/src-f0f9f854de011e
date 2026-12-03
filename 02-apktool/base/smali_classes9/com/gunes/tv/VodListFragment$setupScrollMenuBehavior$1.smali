.class public final Lcom/gunes/tv/VodListFragment$setupScrollMenuBehavior$1;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "VodListFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodListFragment;->setupScrollMenuBehavior()V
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
        "com/gunes/tv/VodListFragment$setupScrollMenuBehavior$1",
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
.field final synthetic this$0:Lcom/gunes/tv/VodListFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodListFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/VodListFragment$setupScrollMenuBehavior$1;->this$0:Lcom/gunes/tv/VodListFragment;

    .line 319
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 1

    const-string/jumbo v0, "recyclerView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 321
    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V

    const/16 p2, 0xa

    if-le p3, p2, :cond_0

    .line 322
    iget-object p2, p0, Lcom/gunes/tv/VodListFragment$setupScrollMenuBehavior$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {p2}, Lcom/gunes/tv/VodListFragment;->access$isMenuVisible$p(Lcom/gunes/tv/VodListFragment;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 323
    iget-object p2, p0, Lcom/gunes/tv/VodListFragment$setupScrollMenuBehavior$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {p2}, Lcom/gunes/tv/VodListFragment;->access$hideMenu(Lcom/gunes/tv/VodListFragment;)V

    goto :goto_0

    :cond_0
    const/16 p2, -0xa

    if-ge p3, p2, :cond_1

    .line 324
    iget-object p2, p0, Lcom/gunes/tv/VodListFragment$setupScrollMenuBehavior$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {p2}, Lcom/gunes/tv/VodListFragment;->access$isMenuVisible$p(Lcom/gunes/tv/VodListFragment;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 325
    iget-object p2, p0, Lcom/gunes/tv/VodListFragment$setupScrollMenuBehavior$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {p2}, Lcom/gunes/tv/VodListFragment;->access$showMenu(Lcom/gunes/tv/VodListFragment;)V

    :cond_1
    :goto_0
    const/4 p2, -0x1

    .line 327
    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->canScrollVertically(I)Z

    move-result p1

    if-nez p1, :cond_2

    .line 328
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment$setupScrollMenuBehavior$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodListFragment;->access$showMenu(Lcom/gunes/tv/VodListFragment;)V

    :cond_2
    return-void
.end method
