.class final Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentSetup.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlayerFragmentSetup.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlayerFragmentSetup.kt\ncom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,2184:1\n1#2:2185\n*E\n"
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
    c = "com.gunes.tv.PlayerFragmentSetupKt$setupPlayer$1$5"
    f = "PlayerFragmentSetup.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $externalSubtitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $headersMap:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $preparedUrl:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $requestId:J

.field final synthetic $subtitleUri:Landroid/net/Uri;

.field final synthetic $this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerFragment;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/net/Uri;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/PlayerFragment;",
            "J",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;",
            "Landroid/net/Uri;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    iput-wide p2, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$requestId:J

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$preparedUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p5, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$headersMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p6, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$subtitleUri:Landroid/net/Uri;

    iput-object p7, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$externalSubtitles:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9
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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    iget-wide v2, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$requestId:J

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$preparedUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$headersMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v6, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$subtitleUri:Landroid/net/Uri;

    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$externalSubtitles:Ljava/util/List;

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;-><init>(Lcom/gunes/tv/PlayerFragment;JLkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Landroid/net/Uri;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 506
    iget v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->label:I

    if-nez v0, :cond_4

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 507
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    iget-wide v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$requestId:J

    invoke-virtual {p1, v0, v1}, Lcom/gunes/tv/PlayerFragment;->isPlaybackRequestActive$app_release(J)Z

    move-result p1

    if-nez p1, :cond_0

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 508
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "vod"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getPlaybackMode$app_release()Ljava/lang/String;

    move-result-object p1

    const-string v0, "direct"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->isRadioMode$app_release()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    goto :goto_1

    :cond_2
    :goto_0
    sget-object p1, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    :goto_1
    move-object v2, p1

    .line 509
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u00c3\u00a2\u00c5\u00a1\u00c2\u00a0\u00c3\u00af\u00c2\u00b8\u00c2  Fallback format: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 510
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    .line 511
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$preparedUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object p1, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    .line 513
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$headersMap:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object p1, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p1, Ljava/util/Map;

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$this_setupPlayer:Lcom/gunes/tv/PlayerFragment;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-static {v3}, Lcom/gunes/tv/PlayerFragmentChannelsKt;->getHeadersForCurrentChannel(Lcom/gunes/tv/PlayerFragment;)Ljava/util/Map;

    move-result-object p1

    :cond_3
    move-object v3, p1

    .line 514
    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$subtitleUri:Landroid/net/Uri;

    .line 515
    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentSetupKt$setupPlayer$1$5;->$externalSubtitles:Ljava/util/List;

    .line 510
    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/PlayerFragmentSetupKt;->setupPlayerWithFormat(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;Landroid/net/Uri;Ljava/util/List;)V

    .line 517
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 506
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
