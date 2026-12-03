.class final Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodListFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodListFragment$loadGridContent$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Ljava/util/List<",
        "+",
        "Lcom/gunes/tv/VodListSummary;",
        ">;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "items",
        "",
        "Lcom/gunes/tv/VodListSummary;"
    }
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.gunes.tv.VodListFragment$loadGridContent$1$1"
    f = "VodListFragment.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodListFragment;


# direct methods
.method public static synthetic $r8$lambda$cBzn9KmtVycTqP_oAE265KrHWjs(Lcom/gunes/tv/VodListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;->invokeSuspend$lambda$0(Lcom/gunes/tv/VodListFragment;)V

    return-void
.end method

.method constructor <init>(Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodListFragment;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;->this$0:Lcom/gunes/tv/VodListFragment;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0(Lcom/gunes/tv/VodListFragment;)V
    .locals 1

    .line 890
    const-string v0, "loadGridContent"

    invoke-static {p0, v0}, Lcom/gunes/tv/VodListFragment;->access$forceRefreshProgress(Lcom/gunes/tv/VodListFragment;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;

    iget-object v1, p0, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-direct {v0, v1, p2}, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;-><init>(Lcom/gunes/tv/VodListFragment;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/util/List;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;->invoke(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodListSummary;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 883
    iget v1, p0, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;->label:I

    if-nez v1, :cond_5

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 884
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodListFragment;->access$get_binding$p(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    if-nez p1, :cond_0

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 885
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;->this$0:Lcom/gunes/tv/VodListFragment;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/gunes/tv/VodListFragment;->access$showLoading(Lcom/gunes/tv/VodListFragment;Z)V

    .line 886
    move-object p1, v0

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    .line 887
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {p1, v1}, Lcom/gunes/tv/VodListFragment;->access$showError(Lcom/gunes/tv/VodListFragment;Z)V

    .line 888
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodListFragment;->access$getVodGridAdapter$p(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/VodGridAdapter;

    move-result-object p1

    const/4 v1, 0x0

    const-string/jumbo v2, "vodGridAdapter"

    if-nez p1, :cond_1

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_1
    iget-object v3, p0, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {v3}, Lcom/gunes/tv/VodListFragment;->access$getProgressMap$p(Lcom/gunes/tv/VodListFragment;)Ljava/util/Map;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/gunes/tv/VodGridAdapter;->setProgressMap(Ljava/util/Map;)V

    .line 889
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodListFragment;->access$getVodGridAdapter$p(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/VodGridAdapter;

    move-result-object p1

    if-nez p1, :cond_2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v1, p1

    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;->this$0:Lcom/gunes/tv/VodListFragment;

    new-instance v2, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1}, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/VodListFragment;)V

    invoke-virtual {v1, v0, v2}, Lcom/gunes/tv/VodGridAdapter;->submitList(Ljava/util/List;Ljava/lang/Runnable;)V

    goto :goto_1

    .line 892
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodListFragment;->access$isBackgroundRefreshing$p(Lcom/gunes/tv/VodListFragment;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 893
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;->this$0:Lcom/gunes/tv/VodListFragment;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/gunes/tv/VodListFragment;->access$showError(Lcom/gunes/tv/VodListFragment;Z)V

    .line 894
    iget-object p1, p0, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;->this$0:Lcom/gunes/tv/VodListFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodListFragment;->access$getBinding(Lcom/gunes/tv/VodListFragment;)Lcom/gunes/tv/databinding/FragmentVodListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodListBinding;->errorTextView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/gunes/tv/VodListFragment$loadGridContent$1$1;->this$0:Lcom/gunes/tv/VodListFragment;

    sget v1, Lcom/gunes/tv/R$string;->vod_list_empty_category:I

    invoke-virtual {v0, v1}, Lcom/gunes/tv/VodListFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 896
    :cond_4
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 883
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
