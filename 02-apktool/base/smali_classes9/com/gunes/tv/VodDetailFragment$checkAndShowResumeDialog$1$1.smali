.class final Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodDetailFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.VodDetailFragment$checkAndShowResumeDialog$1$1"
    f = "VodDetailFragment.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $canResume:Z

.field final synthetic $episode:Lcom/gunes/tv/Episode;

.field final synthetic $startPositionMs:J

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodDetailFragment;


# direct methods
.method public static synthetic $r8$lambda$LXr9N7z2yW9L-b0ZnUg0QQAjVPg(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->invokeSuspend$lambda$2(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$RkEdOdLkrnLHdoVAbyGEy4UY610(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->invokeSuspend$lambda$1(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$oa0M4pkk7V34lJ0aS7MoxRUwZEY(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;JLandroid/content/DialogInterface;I)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->invokeSuspend$lambda$0(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;JLandroid/content/DialogInterface;I)V

    return-void
.end method

.method constructor <init>(Lcom/gunes/tv/VodDetailFragment;ZJLcom/gunes/tv/Episode;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodDetailFragment;",
            "ZJ",
            "Lcom/gunes/tv/Episode;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iput-boolean p2, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->$canResume:Z

    iput-wide p3, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->$startPositionMs:J

    iput-object p5, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->$episode:Lcom/gunes/tv/Episode;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;JLandroid/content/DialogInterface;I)V
    .locals 0

    .line 1818
    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/VodDetailFragment;->access$playEpisode(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;J)V

    return-void
.end method

.method private static final invokeSuspend$lambda$1(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;Landroid/content/DialogInterface;I)V
    .locals 0

    const-wide/16 p2, 0x0

    .line 1821
    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/VodDetailFragment;->access$playEpisode(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;J)V

    return-void
.end method

.method private static final invokeSuspend$lambda$2(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1824
    invoke-static {p0, p1}, Lcom/gunes/tv/VodDetailFragment;->access$downloadEpisode(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;)V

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

    new-instance v0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iget-boolean v2, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->$canResume:Z

    iget-wide v3, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->$startPositionMs:J

    iget-object v5, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->$episode:Lcom/gunes/tv/Episode;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;-><init>(Lcom/gunes/tv/VodDetailFragment;ZJLcom/gunes/tv/Episode;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1809
    iget v0, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->label:I

    if-nez v0, :cond_3

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1810
    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodDetailFragment;->access$get_binding$p(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/VodDetailFragment;->isAdded()Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 1812
    :cond_0
    iget-boolean p1, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->$canResume:Z

    if-eqz p1, :cond_1

    .line 1813
    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iget-wide v0, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->$startPositionMs:J

    invoke-static {p1, v0, v1}, Lcom/gunes/tv/VodDetailFragment;->access$formatDuration(Lcom/gunes/tv/VodDetailFragment;J)Ljava/lang/String;

    move-result-object p1

    .line 1814
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/VodDetailFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1815
    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    sget v2, Lcom/gunes/tv/R$string;->dialog_episode_title_format:I

    iget-object v3, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->$episode:Lcom/gunes/tv/Episode;

    invoke-virtual {v3}, Lcom/gunes/tv/Episode;->getEpisodeNumber()I

    move-result v3

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->$episode:Lcom/gunes/tv/Episode;

    invoke-virtual {v4}, Lcom/gunes/tv/Episode;->getTitle()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/gunes/tv/VodDetailFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1816
    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    sget v2, Lcom/gunes/tv/R$string;->dialog_resume_from_position_message:I

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/gunes/tv/VodDetailFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1817
    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    sget v2, Lcom/gunes/tv/R$string;->dialog_resume_continue_format:I

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Lcom/gunes/tv/VodDetailFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iget-object v2, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->$episode:Lcom/gunes/tv/Episode;

    iget-wide v3, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->$startPositionMs:J

    new-instance v5, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda0;

    invoke-direct {v5, v1, v2, v3, v4}, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;J)V

    invoke-virtual {v0, p1, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 1820
    sget v0, Lcom/gunes/tv/R$string;->common_start_over:I

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iget-object v2, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->$episode:Lcom/gunes/tv/Episode;

    new-instance v3, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda1;

    invoke-direct {v3, v1, v2}, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;)V

    invoke-virtual {p1, v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 1823
    const-string/jumbo v0, "\u2b07 \u0130ndir"

    check-cast v0, Ljava/lang/CharSequence;

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iget-object v2, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->$episode:Lcom/gunes/tv/Episode;

    new-instance v3, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda2;

    invoke-direct {v3, v1, v2}, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;)V

    invoke-virtual {p1, v0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 1826
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    goto :goto_0

    .line 1828
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$checkAndShowResumeDialog$1$1;->$episode:Lcom/gunes/tv/Episode;

    const-wide/16 v1, 0x0

    invoke-static {p1, v0, v1, v2}, Lcom/gunes/tv/VodDetailFragment;->access$playEpisode(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/Episode;J)V

    .line 1830
    :goto_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 1810
    :cond_2
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 1809
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
