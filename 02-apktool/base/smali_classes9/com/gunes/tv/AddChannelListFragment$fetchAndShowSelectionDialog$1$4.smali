.class final Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$4;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AddChannelListFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Ljava/lang/Integer;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0008\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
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
    c = "com.gunes.tv.AddChannelListFragment$fetchAndShowSelectionDialog$1$4"
    f = "AddChannelListFragment.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $e:Ljava/lang/Exception;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/AddChannelListFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/AddChannelListFragment;Ljava/lang/Exception;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/AddChannelListFragment;",
            "Ljava/lang/Exception;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$4;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$4;->this$0:Lcom/gunes/tv/AddChannelListFragment;

    iput-object p2, p0, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$4;->$e:Ljava/lang/Exception;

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

    new-instance p1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$4;

    iget-object v0, p0, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$4;->this$0:Lcom/gunes/tv/AddChannelListFragment;

    iget-object v1, p0, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$4;->$e:Ljava/lang/Exception;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$4;-><init>(Lcom/gunes/tv/AddChannelListFragment;Ljava/lang/Exception;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$4;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$4;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$4;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$4;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1055
    iget v0, p0, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$4;->label:I

    if-nez v0, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1057
    iget-object p1, p0, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$4;->this$0:Lcom/gunes/tv/AddChannelListFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/AddChannelListFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 1058
    iget-object v0, p0, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$4;->this$0:Lcom/gunes/tv/AddChannelListFragment;

    sget v1, Lcom/gunes/tv/R$string;->toast_generic_error_with_message:I

    iget-object v2, p0, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$4;->$e:Ljava/lang/Exception;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$4;->this$0:Lcom/gunes/tv/AddChannelListFragment;

    sget v3, Lcom/gunes/tv/R$string;->common_unknown:I

    invoke-virtual {v2, v3}, Lcom/gunes/tv/AddChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "getString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_0
    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/gunes/tv/AddChannelListFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    .line 1056
    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 1060
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1061
    iget-object p1, p0, Lcom/gunes/tv/AddChannelListFragment$fetchAndShowSelectionDialog$1$4;->$e:Ljava/lang/Exception;

    check-cast p1, Ljava/lang/Throwable;

    const-string v0, "AddChannelList"

    const-string v1, "Hata"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 1055
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
