.class public final Lcom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1;
.super Ljava/lang/Object;
.source "ChannelSearchFragment.kt"

# interfaces
.implements Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelSearchFragment;->setupResultsRecyclerView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nChannelSearchFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChannelSearchFragment.kt\ncom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1656:1\n360#2,7:1657\n1#3:1664\n*S KotlinDebug\n*F\n+ 1 ChannelSearchFragment.kt\ncom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1\n*L\n795#1:1657,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0007"
    }
    d2 = {
        "com/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1",
        "Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;",
        "onChildViewAttachedToWindow",
        "",
        "view",
        "Landroid/view/View;",
        "onChildViewDetachedFromWindow",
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
.field final synthetic $spanCount:I

.field final synthetic $this_apply:Landroidx/recyclerview/widget/RecyclerView;

.field final synthetic this$0:Lcom/gunes/tv/ChannelSearchFragment;


# direct methods
.method public static synthetic $r8$lambda$iMhJmkaYTzSkLbinTLlxb6ct_iw(Landroidx/recyclerview/widget/RecyclerView;ILcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1;->onChildViewAttachedToWindow$lambda$0(Landroidx/recyclerview/widget/RecyclerView;ILcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method constructor <init>(Landroidx/recyclerview/widget/RecyclerView;ILcom/gunes/tv/ChannelSearchFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1;->$this_apply:Landroidx/recyclerview/widget/RecyclerView;

    iput p2, p0, Lcom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1;->$spanCount:I

    iput-object p3, p0, Lcom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    .line 785
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onChildViewAttachedToWindow$lambda$0(Landroidx/recyclerview/widget/RecyclerView;ILcom/gunes/tv/ChannelSearchFragment;Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 788
    invoke-virtual {p5}, Landroid/view/KeyEvent;->getAction()I

    move-result p5

    const/4 v0, 0x0

    if-nez p5, :cond_9

    const/16 p5, 0x13

    if-ne p4, p5, :cond_9

    .line 789
    invoke-virtual {p0, p3}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p0

    if-ltz p0, :cond_9

    if-ge p0, p1, :cond_9

    .line 791
    invoke-static {p2}, Lcom/gunes/tv/ChannelSearchFragment;->access$getBinding(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->layoutHistory:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p0

    const/4 p1, 0x1

    if-nez p0, :cond_1

    invoke-static {p2}, Lcom/gunes/tv/ChannelSearchFragment;->access$getBinding(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipGroupHistory:Lcom/google/android/material/chip/ChipGroup;

    invoke-virtual {p0}, Lcom/google/android/material/chip/ChipGroup;->getChildCount()I

    move-result p0

    if-lez p0, :cond_1

    .line 792
    invoke-static {p2}, Lcom/gunes/tv/ChannelSearchFragment;->access$getBinding(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->chipGroupHistory:Lcom/google/android/material/chip/ChipGroup;

    invoke-virtual {p0, v0}, Lcom/google/android/material/chip/ChipGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return p1

    .line 794
    :cond_1
    invoke-static {p2}, Lcom/gunes/tv/ChannelSearchFragment;->access$getBinding(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getVisibility()I

    move-result p0

    if-nez p0, :cond_8

    .line 795
    invoke-static {p2}, Lcom/gunes/tv/ChannelSearchFragment;->access$getKeyboardKeys$p(Lcom/gunes/tv/ChannelSearchFragment;)Ljava/util/ArrayList;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 1658
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    .line 1659
    check-cast p3, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;

    .line 795
    invoke-virtual {p3}, Lcom/gunes/tv/ChannelSearchFragment$KeyModel;->getType()Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    move-result-object p3

    sget-object p4, Lcom/gunes/tv/ChannelSearchFragment$KeyType;->SPACE:Lcom/gunes/tv/ChannelSearchFragment$KeyType;

    if-ne p3, p4, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, -0x1

    :goto_1
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    move-object p3, p0

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    const/4 p4, 0x0

    if-ltz p3, :cond_4

    goto :goto_2

    :cond_4
    move-object p0, p4

    :goto_2
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_3

    .line 796
    :cond_5
    invoke-static {p2}, Lcom/gunes/tv/ChannelSearchFragment;->access$getKeyboardKeys$p(Lcom/gunes/tv/ChannelSearchFragment;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    sub-int/2addr p0, p1

    .line 797
    :goto_3
    invoke-static {p2}, Lcom/gunes/tv/ChannelSearchFragment;->access$getBinding(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p3

    iget-object p3, p3, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->keyboardRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p3

    if-eqz p3, :cond_6

    invoke-virtual {p3, p0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p4

    :cond_6
    if-eqz p4, :cond_7

    .line 798
    invoke-virtual {p4}, Landroid/view/View;->requestFocus()Z

    goto :goto_4

    :cond_7
    invoke-static {p2}, Lcom/gunes/tv/ChannelSearchFragment;->access$focusFirstKeyboardKey(Lcom/gunes/tv/ChannelSearchFragment;)V

    :goto_4
    return p1

    .line 801
    :cond_8
    invoke-static {p2}, Lcom/gunes/tv/ChannelSearchFragment;->access$getBinding(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->requestFocus()Z

    return p1

    :cond_9
    return v0
.end method


# virtual methods
.method public onChildViewAttachedToWindow(Landroid/view/View;)V
    .locals 4

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 787
    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1;->$this_apply:Landroidx/recyclerview/widget/RecyclerView;

    iget v1, p0, Lcom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1;->$spanCount:I

    iget-object v2, p0, Lcom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    new-instance v3, Lcom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0, v1, v2}, Lcom/gunes/tv/ChannelSearchFragment$setupResultsRecyclerView$4$1$$ExternalSyntheticLambda0;-><init>(Landroidx/recyclerview/widget/RecyclerView;ILcom/gunes/tv/ChannelSearchFragment;)V

    invoke-virtual {p1, v3}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method public onChildViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 811
    invoke-virtual {p1, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method
