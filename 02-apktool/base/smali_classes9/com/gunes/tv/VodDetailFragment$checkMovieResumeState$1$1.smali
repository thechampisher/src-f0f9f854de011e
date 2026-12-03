.class final Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodDetailFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.VodDetailFragment$checkMovieResumeState$1$1"
    f = "VodDetailFragment.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $state:Lcom/gunes/tv/PlaybackState;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodDetailFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/PlaybackState;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodDetailFragment;",
            "Lcom/gunes/tv/PlaybackState;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iput-object p2, p0, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->$state:Lcom/gunes/tv/PlaybackState;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance v0, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iget-object v2, p0, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->$state:Lcom/gunes/tv/PlaybackState;

    invoke-direct {v0, v1, v2, p2}, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;-><init>(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/PlaybackState;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 999
    iget v0, p0, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->label:I

    if-nez v0, :cond_5

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1000
    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodDetailFragment;->access$get_binding$p(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/VodDetailFragment;->isAdded()Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 1001
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->$state:Lcom/gunes/tv/PlaybackState;

    invoke-static {p1, v0}, Lcom/gunes/tv/VodDetailFragment;->access$setCurrentPlaybackState$p(Lcom/gunes/tv/VodDetailFragment;Lcom/gunes/tv/PlaybackState;)V

    .line 1003
    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodDetailFragment;->access$getBinding(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->btnResume:Landroid/widget/Button;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 1004
    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodDetailFragment;->access$getBinding(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1005
    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodDetailFragment;->access$getBinding(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->btnPlay:Landroid/widget/Button;

    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    sget v1, Lcom/gunes/tv/R$string;->ui_oynat:I

    invoke-virtual {v0, v1}, Lcom/gunes/tv/VodDetailFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1007
    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->$state:Lcom/gunes/tv/PlaybackState;

    if-eqz p1, :cond_3

    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    .line 1008
    invoke-virtual {p1}, Lcom/gunes/tv/PlaybackState;->getLastPositionMs()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_2

    invoke-virtual {p1}, Lcom/gunes/tv/PlaybackState;->getDurationMs()J

    move-result-wide v1

    cmp-long v1, v1, v3

    if-lez v1, :cond_2

    .line 1009
    invoke-virtual {p1}, Lcom/gunes/tv/PlaybackState;->getLastPositionMs()J

    move-result-wide v1

    const/16 v3, 0x64

    int-to-long v3, v3

    mul-long/2addr v1, v3

    invoke-virtual {p1}, Lcom/gunes/tv/PlaybackState;->getDurationMs()J

    move-result-wide v3

    div-long/2addr v1, v3

    const-wide/16 v3, 0x62

    cmp-long v1, v1, v3

    if-gez v1, :cond_1

    .line 1011
    invoke-static {v0}, Lcom/gunes/tv/VodDetailFragment;->access$getBinding(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->btnResume:Landroid/widget/Button;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 1012
    invoke-static {v0}, Lcom/gunes/tv/VodDetailFragment;->access$getBinding(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->btnPlay:Landroid/widget/Button;

    sget v3, Lcom/gunes/tv/R$string;->vod_detail_play_from_start:I

    invoke-virtual {v0, v3}, Lcom/gunes/tv/VodDetailFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1013
    invoke-static {v0}, Lcom/gunes/tv/VodDetailFragment;->access$getBinding(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->btnResume:Landroid/widget/Button;

    .line 1014
    sget v3, Lcom/gunes/tv/R$string;->vod_detail_resume_from_format:I

    .line 1015
    invoke-virtual {p1}, Lcom/gunes/tv/PlaybackState;->getLastPositionMs()J

    move-result-wide v4

    invoke-static {v0, v4, v5}, Lcom/gunes/tv/VodDetailFragment;->access$formatDuration(Lcom/gunes/tv/VodDetailFragment;J)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 1013
    invoke-virtual {v0, v3, v4}, Lcom/gunes/tv/VodDetailFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1017
    invoke-static {v0}, Lcom/gunes/tv/VodDetailFragment;->access$getBinding(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1}, Lcom/gunes/tv/PlaybackState;->getDurationMs()J

    move-result-wide v3

    long-to-int v3, v3

    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 1018
    invoke-static {v0}, Lcom/gunes/tv/VodDetailFragment;->access$getBinding(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1}, Lcom/gunes/tv/PlaybackState;->getLastPositionMs()J

    move-result-wide v3

    long-to-int p1, v3

    invoke-virtual {v1, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1019
    invoke-static {v0}, Lcom/gunes/tv/VodDetailFragment;->access$getBinding(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1022
    invoke-static {v0}, Lcom/gunes/tv/VodDetailFragment;->access$updateFocusNavigation(Lcom/gunes/tv/VodDetailFragment;)V

    .line 1024
    invoke-static {v0}, Lcom/gunes/tv/VodDetailFragment;->access$getBinding(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->btnResume:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/Button;->requestFocus()Z

    move-result p1

    goto :goto_0

    .line 1026
    :cond_1
    invoke-static {v0}, Lcom/gunes/tv/VodDetailFragment;->access$updateFocusNavigation(Lcom/gunes/tv/VodDetailFragment;)V

    .line 1027
    invoke-static {v0}, Lcom/gunes/tv/VodDetailFragment;->access$getBinding(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->btnPlay:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/Button;->requestFocus()Z

    move-result p1

    goto :goto_0

    .line 1030
    :cond_2
    invoke-static {v0}, Lcom/gunes/tv/VodDetailFragment;->access$updateFocusNavigation(Lcom/gunes/tv/VodDetailFragment;)V

    .line 1031
    invoke-static {v0}, Lcom/gunes/tv/VodDetailFragment;->access$getBinding(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->btnPlay:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/Button;->requestFocus()Z

    move-result p1

    .line 1007
    :goto_0
    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    goto :goto_1

    .line 1033
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$checkMovieResumeState$1$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    .line 1034
    invoke-static {p1}, Lcom/gunes/tv/VodDetailFragment;->access$updateFocusNavigation(Lcom/gunes/tv/VodDetailFragment;)V

    .line 1035
    invoke-static {p1}, Lcom/gunes/tv/VodDetailFragment;->access$getBinding(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/databinding/FragmentVodDetailBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentVodDetailBinding;->btnPlay:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/Button;->requestFocus()Z

    .line 1037
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 1000
    :cond_4
    :goto_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 999
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
