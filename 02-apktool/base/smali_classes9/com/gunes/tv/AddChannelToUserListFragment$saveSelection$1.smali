.class final Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AddChannelToUserListFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/AddChannelToUserListFragment;->saveSelection()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAddChannelToUserListFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AddChannelToUserListFragment.kt\ncom/gunes/tv/AddChannelToUserListFragment$saveSelection$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,476:1\n295#2,2:477\n*S KotlinDebug\n*F\n+ 1 AddChannelToUserListFragment.kt\ncom/gunes/tv/AddChannelToUserListFragment$saveSelection$1\n*L\n416#1:477,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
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
    c = "com.gunes.tv.AddChannelToUserListFragment$saveSelection$1"
    f = "AddChannelToUserListFragment.kt"
    i = {
        0x0
    }
    l = {
        0x1a2
    }
    m = "invokeSuspend"
    n = {
        "sourceProviderStableId"
    }
    s = {
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $activity:Lcom/gunes/tv/MainActivity;

.field final synthetic $categoryName:Ljava/lang/String;

.field final synthetic $channelName:Ljava/lang/String;

.field final synthetic $listName:Ljava/lang/String;

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/AddChannelToUserListFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/AddChannelToUserListFragment;Ljava/lang/String;Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/AddChannelToUserListFragment;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/MainActivity;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    iput-object p2, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->$channelName:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->$activity:Lcom/gunes/tv/MainActivity;

    iput-object p4, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->$listName:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->$categoryName:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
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

    new-instance v0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;

    iget-object v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    iget-object v2, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->$channelName:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->$activity:Lcom/gunes/tv/MainActivity;

    iget-object v4, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->$listName:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->$categoryName:Ljava/lang/String;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;-><init>(Lcom/gunes/tv/AddChannelToUserListFragment;Ljava/lang/String;Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 414
    iget v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 415
    iget-object p1, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddChannelToUserListFragment;->access$getSourceProviderId(Lcom/gunes/tv/AddChannelToUserListFragment;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    if-eqz p1, :cond_4

    iget-object v3, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->$activity:Lcom/gunes/tv/MainActivity;

    .line 416
    invoke-virtual {v3}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 477
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/gunes/tv/Provider;

    .line 416
    invoke-virtual {v5}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_0

    :cond_3
    move-object v4, v1

    :goto_0
    check-cast v4, Lcom/gunes/tv/Provider;

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Lcom/gunes/tv/Provider;->getStableId()Ljava/lang/String;

    move-result-object p1

    move-object v1, p1

    :cond_4
    move-object v9, v1

    .line 418
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;

    iget-object v4, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->$activity:Lcom/gunes/tv/MainActivity;

    iget-object v5, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->$listName:Ljava/lang/String;

    iget-object v6, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->$categoryName:Ljava/lang/String;

    iget-object v7, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    iget-object v8, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->$channelName:Ljava/lang/String;

    const/4 v10, 0x0

    invoke-direct/range {v3 .. v10}, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;-><init>(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/AddChannelToUserListFragment;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->label:I

    invoke-static {p1, v3, v1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    .line 414
    :cond_5
    :goto_1
    check-cast p1, Lcom/gunes/tv/SaveChannelToManagedUserM3uListResult;

    .line 433
    iget-object v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    invoke-static {v0}, Lcom/gunes/tv/AddChannelToUserListFragment;->access$getBinding(Lcom/gunes/tv/AddChannelToUserListFragment;)Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->btnSave:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 434
    invoke-virtual {p1}, Lcom/gunes/tv/SaveChannelToManagedUserM3uListResult;->getInserted()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 435
    sget v0, Lcom/gunes/tv/R$string;->toast_channel_saved_to_user_list:I

    goto :goto_2

    .line 437
    :cond_6
    sget v0, Lcom/gunes/tv/R$string;->toast_channel_updated_in_user_list:I

    .line 440
    :goto_2
    iget-object v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/AddChannelToUserListFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    .line 441
    iget-object v2, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    iget-object v3, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->$channelName:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/gunes/tv/SaveChannelToManagedUserM3uListResult;->getListName()Ljava/lang/String;

    move-result-object p1

    filled-new-array {v3, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v2, v0, p1}, Lcom/gunes/tv/AddChannelToUserListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    .line 439
    invoke-static {v1, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 443
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 444
    iget-object p1, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/AddChannelToUserListFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    .line 445
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
