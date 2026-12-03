.class public final Lcom/gunes/tv/RadioListFragment$switchToGridMode$callback$1;
.super Landroidx/recyclerview/widget/ItemTouchHelper$Callback;
.source "RadioListFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/RadioListFragment;->switchToGridMode(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000-\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0007*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u001a\u0010\u0008\u001a\u00020\t2\u0008\u0010\n\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u000b\u001a\u00020\u0003H\u0016J \u0010\u000c\u001a\u00020\r2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u000e\u001a\u00020\u0007H\u0016J\u0018\u0010\u000f\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u00072\u0006\u0010\u0010\u001a\u00020\u0003H\u0016J\u0008\u0010\u0011\u001a\u00020\rH\u0016J\u0018\u0010\u0012\u001a\u00020\t2\u0006\u0010\u0013\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u0007H\u0016\u00a8\u0006\u0014"
    }
    d2 = {
        "com/gunes/tv/RadioListFragment$switchToGridMode$callback$1",
        "Landroidx/recyclerview/widget/ItemTouchHelper$Callback;",
        "getMovementFlags",
        "",
        "rv",
        "Landroidx/recyclerview/widget/RecyclerView;",
        "vh",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "onSelectedChanged",
        "",
        "viewHolder",
        "actionState",
        "onMove",
        "",
        "target",
        "onSwiped",
        "direction",
        "isLongPressDragEnabled",
        "clearView",
        "recyclerView",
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

    iput-object p1, p0, Lcom/gunes/tv/RadioListFragment$switchToGridMode$callback$1;->this$0:Lcom/gunes/tv/RadioListFragment;

    .line 708
    invoke-direct {p0}, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public clearView(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 3

    const-string/jumbo v0, "recyclerView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "viewHolder"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 734
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->clearView(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    .line 735
    iget-object p1, p0, Lcom/gunes/tv/RadioListFragment$switchToGridMode$callback$1;->this$0:Lcom/gunes/tv/RadioListFragment;

    invoke-static {p1}, Lcom/gunes/tv/RadioListFragment;->access$getGridChannelAdapter$p(Lcom/gunes/tv/RadioListFragment;)Lcom/gunes/tv/ChannelAdapter;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/gunes/tv/ChannelAdapter;->getDragPosition()I

    .line 736
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/RadioListFragment$switchToGridMode$callback$1;->this$0:Lcom/gunes/tv/RadioListFragment;

    invoke-static {p1}, Lcom/gunes/tv/RadioListFragment;->access$getGridChannelAdapter$p(Lcom/gunes/tv/RadioListFragment;)Lcom/gunes/tv/ChannelAdapter;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lcom/gunes/tv/ChannelAdapter;->setDragPosition(I)V

    .line 738
    :cond_1
    iget-object p1, p2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v1, 0x64

    invoke-virtual {p1, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 739
    iget-object p1, p2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 741
    iget-object p1, p0, Lcom/gunes/tv/RadioListFragment$switchToGridMode$callback$1;->this$0:Lcom/gunes/tv/RadioListFragment;

    invoke-static {p1}, Lcom/gunes/tv/RadioListFragment;->access$isEditMode$p(Lcom/gunes/tv/RadioListFragment;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/gunes/tv/RadioListFragment$switchToGridMode$callback$1;->this$0:Lcom/gunes/tv/RadioListFragment;

    invoke-static {p1}, Lcom/gunes/tv/RadioListFragment;->access$saveCurrentSortOrder(Lcom/gunes/tv/RadioListFragment;)V

    :cond_2
    return-void
.end method

.method public getMovementFlags(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I
    .locals 1

    const-string/jumbo v0, "rv"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo p1, "vh"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 p1, 0xf

    const/4 p2, 0x0

    .line 711
    invoke-static {p1, p2}, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->makeMovementFlags(II)I

    move-result p1

    return p1
.end method

.method public isLongPressDragEnabled()Z
    .locals 1

    .line 731
    iget-object v0, p0, Lcom/gunes/tv/RadioListFragment$switchToGridMode$callback$1;->this$0:Lcom/gunes/tv/RadioListFragment;

    invoke-static {v0}, Lcom/gunes/tv/RadioListFragment;->access$isEditMode$p(Lcom/gunes/tv/RadioListFragment;)Z

    move-result v0

    return v0
.end method

.method public onMove(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
    .locals 1

    const-string/jumbo v0, "rv"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo p1, "vh"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo p1, "target"

    invoke-static {p3, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 724
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I

    move-result p1

    .line 725
    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I

    move-result p2

    .line 726
    iget-object p3, p0, Lcom/gunes/tv/RadioListFragment$switchToGridMode$callback$1;->this$0:Lcom/gunes/tv/RadioListFragment;

    invoke-static {p3}, Lcom/gunes/tv/RadioListFragment;->access$getGridChannelAdapter$p(Lcom/gunes/tv/RadioListFragment;)Lcom/gunes/tv/ChannelAdapter;

    move-result-object p3

    if-eqz p3, :cond_0

    invoke-virtual {p3, p1, p2}, Lcom/gunes/tv/ChannelAdapter;->moveItem(II)V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onSelectedChanged(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 2

    .line 715
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->onSelectedChanged(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V

    const/4 v0, 0x2

    if-ne p2, v0, :cond_1

    if-eqz p1, :cond_1

    .line 717
    iget-object p2, p0, Lcom/gunes/tv/RadioListFragment$switchToGridMode$callback$1;->this$0:Lcom/gunes/tv/RadioListFragment;

    invoke-static {p2}, Lcom/gunes/tv/RadioListFragment;->access$getGridChannelAdapter$p(Lcom/gunes/tv/RadioListFragment;)Lcom/gunes/tv/ChannelAdapter;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/gunes/tv/ChannelAdapter;->setDragPosition(I)V

    .line 718
    :cond_0
    iget-object p2, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const v0, 0x3f933333    # 1.15f

    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const-wide/16 v0, 0x64

    invoke-virtual {p2, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 719
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    const p2, 0x3f666666    # 0.9f

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    :cond_1
    return-void
.end method

.method public onSwiped(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    const-string/jumbo p2, "viewHolder"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
