.class final Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SettingsFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SettingsFragment;->sendEmailFeedback()V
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
    c = "com.gunes.tv.SettingsFragment$sendEmailFeedback$1$1"
    f = "SettingsFragment.kt"
    i = {}
    l = {
        0x6c1
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/SettingsFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/SettingsFragment;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/SettingsFragment;",
            "Landroid/content/Context;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    iput-object p2, p0, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;->$context:Landroid/content/Context;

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

    new-instance p1, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;

    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    iget-object v1, p0, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;->$context:Landroid/content/Context;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;-><init>(Lcom/gunes/tv/SettingsFragment;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1728
    iget v1, p0, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1729
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1$logAttachmentUri$1;

    iget-object v3, p0, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    iget-object v4, p0, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;->$context:Landroid/content/Context;

    const/4 v5, 0x0

    invoke-direct {v1, v3, v4, v5}, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1$logAttachmentUri$1;-><init>(Lcom/gunes/tv/SettingsFragment;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;->label:I

    invoke-static {p1, v1, v3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    .line 1728
    :cond_2
    :goto_0
    check-cast p1, Landroid/net/Uri;

    .line 1732
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/SettingsFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_3

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_3
    if-nez p1, :cond_4

    .line 1735
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    .line 1736
    iget-object v1, p0, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    sget v2, Lcom/gunes/tv/R$string;->settings_feedback_log_unavailable:I

    invoke-virtual {v1, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    .line 1734
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 1738
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1740
    :cond_4
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment$sendEmailFeedback$1$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    invoke-static {v0, p1}, Lcom/gunes/tv/SettingsFragment;->access$openFeedbackEmailComposer(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;)V

    .line 1741
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
