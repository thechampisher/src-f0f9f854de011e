.class final Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentVodPlayback.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1"
    f = "PlayerFragmentVodPlayback.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $extractedList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $requestId:J

.field final synthetic $this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerFragment;JLjava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/PlayerFragment;",
            "J",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    iput-wide p2, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;->$requestId:J

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;->$extractedList:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    iget-wide v2, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;->$requestId:J

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;->$extractedList:Ljava/util/List;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;-><init>(Lcom/gunes/tv/PlayerFragment;JLjava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 244
    iget v0, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;->label:I

    if-nez v0, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 245
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    iget-wide v0, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;->$requestId:J

    invoke-virtual {p1, v0, v1}, Lcom/gunes/tv/PlayerFragment;->isPlaybackRequestActive$app_release(J)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isPlayerInitialized$app_release()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 246
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;->$extractedList:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/gunes/tv/PlayerFragment;->setDirectSubtitles$app_release(Ljava/util/List;)V

    .line 247
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;->$extractedList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " adet mHub altyaz\u0131s\u0131 oynat\u0131c\u0131ya y\u00fcklendi."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MediaHubVod"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 244
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
