.class final Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AddChannelToUserListFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/AddChannelToUserListFragment;->loadCategoriesForSelectedList(Ljava/lang/String;)V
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
    c = "com.gunes.tv.AddChannelToUserListFragment$loadCategoriesForSelectedList$1"
    f = "AddChannelToUserListFragment.kt"
    i = {}
    l = {
        0x90
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $filePath:Ljava/lang/String;

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/AddChannelToUserListFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/AddChannelToUserListFragment;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/AddChannelToUserListFragment;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    iput-object p2, p0, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;->$filePath:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance p1, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;

    iget-object v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    iget-object v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;->$filePath:Ljava/lang/String;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;-><init>(Lcom/gunes/tv/AddChannelToUserListFragment;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 143
    iget v1, p0, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/AddChannelToUserListFragment;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 144
    iget-object p1, p0, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1$1;

    iget-object v5, p0, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;->$filePath:Ljava/lang/String;

    invoke-direct {v4, v5, v2}, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1$1;-><init>(Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput-object p1, p0, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;->L$0:Ljava/lang/Object;

    iput v3, p0, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;->label:I

    invoke-static {v1, v4, v5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_2

    return-object v0

    :cond_2
    move-object v0, p1

    move-object p1, v1

    :goto_0
    check-cast p1, Ljava/util/List;

    invoke-static {v0, p1}, Lcom/gunes/tv/AddChannelToUserListFragment;->access$setAvailableCategories$p(Lcom/gunes/tv/AddChannelToUserListFragment;Ljava/util/List;)V

    .line 147
    iget-object p1, p0, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddChannelToUserListFragment;->access$getAvailableCategories$p(Lcom/gunes/tv/AddChannelToUserListFragment;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 148
    iget-object p1, p0, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0, v3, v2}, Lcom/gunes/tv/AddChannelToUserListFragment;->switchToNewCategoryMode$default(Lcom/gunes/tv/AddChannelToUserListFragment;ZILjava/lang/Object;)V

    .line 149
    iget-object p1, p0, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddChannelToUserListFragment;->access$getBinding(Lcom/gunes/tv/AddChannelToUserListFragment;)Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {p1}, Lcom/google/android/material/textfield/TextInputEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    if-eqz p1, :cond_3

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 150
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddChannelToUserListFragment;->access$getBinding(Lcom/gunes/tv/AddChannelToUserListFragment;)Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddChannelToUserListBinding;->etCategoryName:Lcom/google/android/material/textfield/TextInputEditText;

    iget-object v0, p0, Lcom/gunes/tv/AddChannelToUserListFragment$loadCategoriesForSelectedList$1;->this$0:Lcom/gunes/tv/AddChannelToUserListFragment;

    invoke-static {v0}, Lcom/gunes/tv/AddChannelToUserListFragment;->access$getChannel(Lcom/gunes/tv/AddChannelToUserListFragment;)Lcom/gunes/tv/Channel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/Channel;->getCategory()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 153
    :cond_4
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
