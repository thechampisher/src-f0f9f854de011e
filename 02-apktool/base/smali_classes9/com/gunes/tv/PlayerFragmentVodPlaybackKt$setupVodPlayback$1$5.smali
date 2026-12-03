.class final Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;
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
    c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5"
    f = "PlayerFragmentVodPlayback.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $migratedUrl:Ljava/lang/String;

.field final synthetic $requestId:J

.field final synthetic $resolvedIframeEntryUrl:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerFragment;JLkotlin/jvm/internal/Ref$ObjectRef;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/PlayerFragment;",
            "J",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    iput-wide p2, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;->$requestId:J

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;->$resolvedIframeEntryUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p5, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;->$migratedUrl:Ljava/lang/String;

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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    iget-wide v2, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;->$requestId:J

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;->$resolvedIframeEntryUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;->$migratedUrl:Ljava/lang/String;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;-><init>(Lcom/gunes/tv/PlayerFragment;JLkotlin/jvm/internal/Ref$ObjectRef;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 208
    iget v0, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;->label:I

    if-nez v0, :cond_2

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 209
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    iget-wide v0, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;->$requestId:J

    invoke-virtual {p1, v0, v1}, Lcom/gunes/tv/PlayerFragment;->isPlaybackRequestActive$app_release(J)Z

    move-result p1

    if-nez p1, :cond_0

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 210
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;->$resolvedIframeEntryUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object p1, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;->$migratedUrl:Ljava/lang/String;

    .line 211
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\ud83d\udd04 [Web Fallback] WebBrowserFragment Otomatik Devir Modu ba\u015flat\u0131l\u0131yor: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$5;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, p1, v3, v1, v2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt;->startAutoDispatchSniffer$default(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;ZILjava/lang/Object;)V

    .line 213
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 208
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
