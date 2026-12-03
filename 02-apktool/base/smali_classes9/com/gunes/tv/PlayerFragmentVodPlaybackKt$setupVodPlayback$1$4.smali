.class final Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentVodPlayback.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4"
    f = "PlayerFragmentVodPlayback.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $directResolution:Lcom/gunes/tv/DirectStreamResolution;

.field final synthetic $requestId:J

.field final synthetic $this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerFragment;JLcom/gunes/tv/DirectStreamResolution;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/PlayerFragment;",
            "J",
            "Lcom/gunes/tv/DirectStreamResolution;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    iput-wide p2, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;->$requestId:J

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;->$directResolution:Lcom/gunes/tv/DirectStreamResolution;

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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    iget-wide v2, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;->$requestId:J

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;->$directResolution:Lcom/gunes/tv/DirectStreamResolution;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;-><init>(Lcom/gunes/tv/PlayerFragment;JLcom/gunes/tv/DirectStreamResolution;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 194
    iget v0, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;->label:I

    if-nez v0, :cond_2

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 195
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    iget-wide v0, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;->$requestId:J

    invoke-virtual {p1, v0, v1}, Lcom/gunes/tv/PlayerFragment;->isPlaybackRequestActive$app_release(J)Z

    move-result p1

    if-nez p1, :cond_0

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 196
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannelName$app_release()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, ""

    :cond_1
    invoke-static {p1, v0}, Lcom/gunes/tv/PlayerFragmentUIKt;->setChannelNameWithEffect(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V

    .line 197
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    .line 198
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;->$directResolution:Lcom/gunes/tv/DirectStreamResolution;

    invoke-virtual {v0}, Lcom/gunes/tv/DirectStreamResolution;->getStreamUrl()Ljava/lang/String;

    move-result-object v0

    .line 199
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;->$directResolution:Lcom/gunes/tv/DirectStreamResolution;

    invoke-virtual {v1}, Lcom/gunes/tv/DirectStreamResolution;->getHeaders()Ljava/util/Map;

    move-result-object v1

    .line 200
    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;->$directResolution:Lcom/gunes/tv/DirectStreamResolution;

    invoke-virtual {v2}, Lcom/gunes/tv/DirectStreamResolution;->getSubtitles()Ljava/util/List;

    move-result-object v2

    .line 201
    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$4;->$directResolution:Lcom/gunes/tv/DirectStreamResolution;

    invoke-virtual {v3}, Lcom/gunes/tv/DirectStreamResolution;->getFormat()Lcom/gunes/tv/MediaSourceType;

    move-result-object v3

    .line 197
    invoke-static {p1, v0, v1, v2, v3}, Lcom/gunes/tv/PlayerFragmentIframeKt;->setupPlayerWithIframeHeaders(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lcom/gunes/tv/MediaSourceType;)V

    .line 203
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 194
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
