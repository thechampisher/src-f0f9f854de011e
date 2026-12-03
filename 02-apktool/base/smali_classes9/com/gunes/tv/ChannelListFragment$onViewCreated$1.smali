.class public final Lcom/gunes/tv/ChannelListFragment$onViewCreated$1;
.super Landroidx/activity/OnBackPressedCallback;
.source "ChannelListFragment.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelListFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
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
        "com/gunes/tv/ChannelListFragment$onViewCreated$1",
        "Landroidx/activity/OnBackPressedCallback;",
        "handleOnBackPressed",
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
.field final synthetic this$0:Lcom/gunes/tv/ChannelListFragment;


# direct methods
.method public static synthetic $r8$lambda$1Jjtwl183TPYegL231tw65vE0V4(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragment$onViewCreated$1;->handleOnBackPressed$lambda$0(Lcom/gunes/tv/ChannelListFragment;)V

    return-void
.end method

.method constructor <init>(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragment$onViewCreated$1;->this$0:Lcom/gunes/tv/ChannelListFragment;

    const/4 p1, 0x1

    .line 168
    invoke-direct {p0, p1}, Landroidx/activity/OnBackPressedCallback;-><init>(Z)V

    return-void
.end method

.method private static final handleOnBackPressed$lambda$0(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 2

    .line 177
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->scrollToPosition(I)V

    .line 178
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    if-eqz p0, :cond_1

    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_2

    .line 179
    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_2
    return-void
.end method


# virtual methods
.method public handleOnBackPressed()V
    .locals 3

    .line 170
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment$onViewCreated$1;->this$0:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->isReordering$app_release()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment$onViewCreated$1;->this$0:Lcom/gunes/tv/ChannelListFragment;

    invoke-static {v0}, Lcom/gunes/tv/ChannelListFragmentChannelsKt;->stopReordering(Lcom/gunes/tv/ChannelListFragment;)V

    return-void

    .line 171
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment$onViewCreated$1;->this$0:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->isEditMode$app_release()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment$onViewCreated$1;->this$0:Lcom/gunes/tv/ChannelListFragment;

    invoke-static {v0}, Lcom/gunes/tv/ChannelListFragmentMenuKt;->toggleEditMode(Lcom/gunes/tv/ChannelListFragment;)V

    return-void

    .line 172
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment$onViewCreated$1;->this$0:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->isGridMode$app_release()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 173
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment$onViewCreated$1;->this$0:Lcom/gunes/tv/ChannelListFragment;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/gunes/tv/ChannelListFragment;->setSelectedCategory$app_release(Ljava/lang/String;)V

    .line 174
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment$onViewCreated$1;->this$0:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->btnCategoryFilter:Lcom/google/android/material/button/MaterialButton;

    iget-object v1, p0, Lcom/gunes/tv/ChannelListFragment$onViewCreated$1;->this$0:Lcom/gunes/tv/ChannelListFragment;

    sget v2, Lcom/gunes/tv/R$string;->ui_categories:I

    invoke-virtual {v1, v2}, Lcom/gunes/tv/ChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Lcom/google/android/material/button/MaterialButton;->setText(Ljava/lang/CharSequence;)V

    .line 175
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment$onViewCreated$1;->this$0:Lcom/gunes/tv/ChannelListFragment;

    invoke-static {v0}, Lcom/gunes/tv/ChannelListFragmentMenuKt;->filterChannels(Lcom/gunes/tv/ChannelListFragment;)V

    .line 176
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment$onViewCreated$1;->this$0:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/gunes/tv/ChannelListFragment$onViewCreated$1;->this$0:Lcom/gunes/tv/ChannelListFragment;

    new-instance v2, Lcom/gunes/tv/ChannelListFragment$onViewCreated$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/gunes/tv/ChannelListFragment$onViewCreated$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/ChannelListFragment;)V

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_2
    const/4 v0, 0x0

    .line 182
    invoke-virtual {p0, v0}, Lcom/gunes/tv/ChannelListFragment$onViewCreated$1;->setEnabled(Z)V

    .line 183
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragment$onViewCreated$1;->this$0:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->onBackPressed()V

    return-void
.end method
