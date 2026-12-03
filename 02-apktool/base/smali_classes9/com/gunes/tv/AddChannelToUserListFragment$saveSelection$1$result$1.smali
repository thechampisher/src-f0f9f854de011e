.class final Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AddChannelToUserListFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/SaveChannelToManagedUserM3uListResult;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/SaveChannelToManagedUserM3uListResult;",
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
    c = "com.gunes.tv.AddChannelToUserListFragment$saveSelection$1$result$1"
    f = "AddChannelToUserListFragment.kt"
    i = {}
    l = {
        0x1a3
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $activity:Lcom/gunes/tv/MainActivity;

.field final synthetic $categoryName:Ljava/lang/String;

.field final synthetic $channelName:Ljava/lang/String;

.field final synthetic $listName:Ljava/lang/String;

.field final synthetic $sourceProviderStableId:Ljava/lang/String;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/AddChannelToUserListFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/AddChannelToUserListFragment;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MainActivity;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/AddChannelToUserListFragment;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->$activity:Lcom/gunes/tv/MainActivity;

    iput-object p2, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->$listName:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->$categoryName:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    iput-object p5, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->$channelName:Ljava/lang/String;

    iput-object p6, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->$sourceProviderStableId:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance v0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;

    iget-object v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->$activity:Lcom/gunes/tv/MainActivity;

    iget-object v2, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->$listName:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->$categoryName:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    iget-object v5, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->$channelName:Ljava/lang/String;

    iget-object v6, p0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->$sourceProviderStableId:Ljava/lang/String;

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;-><init>(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/AddChannelToUserListFragment;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/SaveChannelToManagedUserM3uListResult;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 35

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 418
    iget v2, v0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    return-object p1

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 420
    iget-object v2, v0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->$activity:Lcom/gunes/tv/MainActivity;

    .line 421
    new-instance v4, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;

    .line 422
    iget-object v5, v0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->$listName:Ljava/lang/String;

    .line 423
    iget-object v6, v0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->$categoryName:Ljava/lang/String;

    .line 424
    iget-object v7, v0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    invoke-static {v7}, Lcom/gunes/tv/AddChannelToUserListFragment;->access$getContentType(Lcom/gunes/tv/AddChannelToUserListFragment;)Ljava/lang/String;

    move-result-object v7

    .line 425
    iget-object v8, v0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    invoke-static {v8}, Lcom/gunes/tv/AddChannelToUserListFragment;->access$getChannel(Lcom/gunes/tv/AddChannelToUserListFragment;)Lcom/gunes/tv/Channel;

    move-result-object v9

    iget-object v11, v0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->$channelName:Ljava/lang/String;

    const v33, 0x7ffffd

    const/16 v34, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    invoke-static/range {v9 .. v34}, Lcom/gunes/tv/Channel;->copy$default(Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/lang/Object;)Lcom/gunes/tv/Channel;

    move-result-object v8

    .line 426
    iget-object v9, v0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->$sourceProviderStableId:Ljava/lang/String;

    .line 427
    iget-object v10, v0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    invoke-static {v10}, Lcom/gunes/tv/AddChannelToUserListFragment;->access$getChannel(Lcom/gunes/tv/AddChannelToUserListFragment;)Lcom/gunes/tv/Channel;

    move-result-object v10

    invoke-virtual {v10}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v10

    .line 421
    invoke-direct/range {v4 .. v10}, Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;)V

    .line 429
    iget-object v5, v0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    invoke-static {v5}, Lcom/gunes/tv/AddChannelToUserListFragment;->access$getSelectedList$p(Lcom/gunes/tv/AddChannelToUserListFragment;)Lcom/gunes/tv/ManagedUserM3uListSummary;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Lcom/gunes/tv/ManagedUserM3uListSummary;->getProviderId()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    :cond_2
    const/4 v5, 0x0

    :goto_0
    move-object v6, v0

    check-cast v6, Lkotlin/coroutines/Continuation;

    .line 419
    iput v3, v0, Lcom/gunes/tv/AddChannelToUserListFragment$saveSelection$1$result$1;->label:I

    invoke-static {v2, v4, v5, v6}, Lcom/gunes/tv/UserM3uListManagerKt;->saveChannelToManagedUserM3uList(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/SaveChannelToManagedUserM3uListRequest;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_3

    return-object v1

    :cond_3
    return-object v2
.end method
