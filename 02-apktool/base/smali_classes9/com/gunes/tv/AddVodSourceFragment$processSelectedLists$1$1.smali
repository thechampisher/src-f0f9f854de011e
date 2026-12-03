.class final Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AddVodSourceFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.AddVodSourceFragment$processSelectedLists$1$1"
    f = "AddVodSourceFragment.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $addedCount:Lkotlin/jvm/internal/Ref$IntRef;

.field final synthetic $updatedCount:Lkotlin/jvm/internal/Ref$IntRef;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/AddVodSourceFragment;


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lcom/gunes/tv/AddVodSourceFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$IntRef;",
            "Lkotlin/jvm/internal/Ref$IntRef;",
            "Lcom/gunes/tv/AddVodSourceFragment;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;->$addedCount:Lkotlin/jvm/internal/Ref$IntRef;

    iput-object p2, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;->$updatedCount:Lkotlin/jvm/internal/Ref$IntRef;

    iput-object p3, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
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

    new-instance p1, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;

    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;->$addedCount:Lkotlin/jvm/internal/Ref$IntRef;

    iget-object v1, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;->$updatedCount:Lkotlin/jvm/internal/Ref$IntRef;

    iget-object v2, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;-><init>(Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lcom/gunes/tv/AddVodSourceFragment;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 956
    iget v0, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;->label:I

    if-nez v0, :cond_2

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 957
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;->$addedCount:Lkotlin/jvm/internal/Ref$IntRef;

    iget p1, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-gtz p1, :cond_1

    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;->$updatedCount:Lkotlin/jvm/internal/Ref$IntRef;

    iget p1, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-lez p1, :cond_0

    goto :goto_0

    .line 965
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/AddVodSourceFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    sget v1, Lcom/gunes/tv/R$string;->toast_no_action_performed:I

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 959
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/AddVodSourceFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 960
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    sget v1, Lcom/gunes/tv/R$string;->toast_added_and_updated_summary_format:I

    iget-object v2, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;->$addedCount:Lkotlin/jvm/internal/Ref$IntRef;

    iget v2, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;->$updatedCount:Lkotlin/jvm/internal/Ref$IntRef;

    iget v3, v3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    .line 958
    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 962
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 963
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/AddVodSourceFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    .line 967
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 956
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
