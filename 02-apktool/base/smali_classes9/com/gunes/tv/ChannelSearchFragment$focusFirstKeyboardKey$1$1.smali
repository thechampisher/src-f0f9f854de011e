.class public final Lcom/gunes/tv/ChannelSearchFragment$focusFirstKeyboardKey$1$1;
.super Ljava/lang/Object;
.source "ChannelSearchFragment.kt"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelSearchFragment;->focusFirstKeyboardKey()V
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
        "com/gunes/tv/ChannelSearchFragment$focusFirstKeyboardKey$1$1",
        "Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;",
        "onGlobalLayout",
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
.field final synthetic this$0:Lcom/gunes/tv/ChannelSearchFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/ChannelSearchFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment$focusFirstKeyboardKey$1$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    .line 191
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 2

    .line 193
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment$focusFirstKeyboardKey$1$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v0}, Lcom/gunes/tv/ChannelSearchFragment;->access$getBinding(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 194
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment$focusFirstKeyboardKey$1$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v0}, Lcom/gunes/tv/ChannelSearchFragment;->access$getBinding(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 195
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    return-void

    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment$focusFirstKeyboardKey$1$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v0}, Lcom/gunes/tv/ChannelSearchFragment;->access$getBinding(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->btnBack:Landroid/widget/ImageButton;

    invoke-virtual {v0}, Landroid/widget/ImageButton;->requestFocus()Z

    return-void
.end method
