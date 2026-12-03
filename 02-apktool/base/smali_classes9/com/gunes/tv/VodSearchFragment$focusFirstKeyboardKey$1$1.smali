.class public final Lcom/gunes/tv/VodSearchFragment$focusFirstKeyboardKey$1$1;
.super Ljava/lang/Object;
.source "VodSearchFragment.kt"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodSearchFragment;->focusFirstKeyboardKey()V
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
        "com/gunes/tv/VodSearchFragment$focusFirstKeyboardKey$1$1",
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
.field final synthetic this$0:Lcom/gunes/tv/VodSearchFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodSearchFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/VodSearchFragment$focusFirstKeyboardKey$1$1;->this$0:Lcom/gunes/tv/VodSearchFragment;

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 2

    .line 165
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$focusFirstKeyboardKey$1$1;->this$0:Lcom/gunes/tv/VodSearchFragment;

    invoke-static {v0}, Lcom/gunes/tv/VodSearchFragment;->access$getBinding(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 166
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$focusFirstKeyboardKey$1$1;->this$0:Lcom/gunes/tv/VodSearchFragment;

    invoke-static {v0}, Lcom/gunes/tv/VodSearchFragment;->access$getBinding(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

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

    .line 167
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    return-void

    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/VodSearchFragment$focusFirstKeyboardKey$1$1;->this$0:Lcom/gunes/tv/VodSearchFragment;

    invoke-static {v0}, Lcom/gunes/tv/VodSearchFragment;->access$getBinding(Lcom/gunes/tv/VodSearchFragment;)Lcom/gunes/tv/databinding/FragmentVodSearchBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentVodSearchBinding;->btnBack:Landroid/widget/ImageButton;

    invoke-virtual {v0}, Landroid/widget/ImageButton;->requestFocus()Z

    return-void
.end method
