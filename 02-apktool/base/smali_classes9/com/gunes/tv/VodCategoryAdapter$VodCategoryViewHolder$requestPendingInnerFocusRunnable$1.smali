.class public final Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1;
.super Ljava/lang/Object;
.source "VodCategoryAdapter.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;-><init>(Lcom/gunes/tv/VodCategoryAdapter;Lcom/gunes/tv/databinding/ItemCategoryBinding;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "com/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1",
        "Ljava/lang/Runnable;",
        "run",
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
.field final synthetic this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1;->this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 51
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1;->this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    invoke-static {v0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->access$getPendingInnerFocusPosition$p(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)I

    move-result v0

    .line 52
    iget-object v1, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1;->this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    invoke-virtual {v1}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->getBinding()Lcom/gunes/tv/databinding/ItemCategoryBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const-string v2, "channelRecyclerView"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const/4 v3, -0x1

    if-eq v0, v3, :cond_4

    if-ltz v0, :cond_4

    if-ge v0, v2, :cond_4

    .line 61
    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 62
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    move-result v0

    if-ne v0, v2, :cond_2

    .line 63
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1;->this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    invoke-virtual {v0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->clearPendingInnerFocus()V

    return-void

    .line 67
    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1;->this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    invoke-static {v0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->access$getPendingInnerFocusRetryCount$p(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)I

    move-result v0

    const/4 v3, 0x6

    if-lt v0, v3, :cond_3

    .line 68
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1;->this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    invoke-virtual {v0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->clearPendingInnerFocus()V

    return-void

    .line 72
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1;->this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    invoke-static {v0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->access$getPendingInnerFocusRetryCount$p(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;)I

    move-result v0

    iget-object v3, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1;->this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    add-int/2addr v0, v2

    invoke-static {v3, v0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->access$setPendingInnerFocusRetryCount$p(Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;I)V

    .line 73
    move-object v0, p0

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 56
    :cond_4
    iget-object v0, p0, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder$requestPendingInnerFocusRunnable$1;->this$0:Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;

    invoke-virtual {v0}, Lcom/gunes/tv/VodCategoryAdapter$VodCategoryViewHolder;->clearPendingInnerFocus()V

    return-void
.end method
