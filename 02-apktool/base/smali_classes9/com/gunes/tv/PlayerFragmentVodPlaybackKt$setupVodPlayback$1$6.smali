.class final Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;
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
    c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6"
    f = "PlayerFragmentVodPlayback.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $currentPlaybackStreamId:Ljava/lang/String;

.field final synthetic $migratedUrl:Ljava/lang/String;

.field final synthetic $requestId:J

.field final synthetic $this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

.field final synthetic $vodItem:Lcom/gunes/tv/VodItem;

.field final synthetic $vodSource:Lcom/gunes/tv/VodSource;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerFragment;JLjava/lang/String;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodItem;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/PlayerFragment;",
            "J",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/VodSource;",
            "Lcom/gunes/tv/VodItem;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    iput-wide p2, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$requestId:J

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$migratedUrl:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$vodSource:Lcom/gunes/tv/VodSource;

    iput-object p6, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$vodItem:Lcom/gunes/tv/VodItem;

    iput-object p7, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$currentPlaybackStreamId:Ljava/lang/String;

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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    iget-wide v2, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$requestId:J

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$migratedUrl:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$vodSource:Lcom/gunes/tv/VodSource;

    iget-object v6, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$vodItem:Lcom/gunes/tv/VodItem;

    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$currentPlaybackStreamId:Ljava/lang/String;

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;-><init>(Lcom/gunes/tv/PlayerFragment;JLjava/lang/String;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodItem;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 217
    iget v1, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->label:I

    if-nez v1, :cond_7

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 218
    iget-object v1, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    iget-wide v2, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$requestId:J

    invoke-virtual {v1, v2, v3}, Lcom/gunes/tv/PlayerFragment;->isPlaybackRequestActive$app_release(J)Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 219
    :cond_0
    iget-object v1, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$migratedUrl:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u25b6\ufe0f Direkt video modu ba\u015flat\u0131l\u0131yor: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    iget-object v1, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/PlayerFragment;->getCurrentChannelName$app_release()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    const-string v2, ""

    :cond_1
    invoke-static {v1, v2}, Lcom/gunes/tv/PlayerFragmentUIKt;->setChannelNameWithEffect(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V

    .line 223
    iget-object v1, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$vodSource:Lcom/gunes/tv/VodSource;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getSourceType()Lcom/gunes/tv/VodSource$SourceType;

    move-result-object v1

    sget-object v2, Lcom/gunes/tv/VodSource$SourceType;->MEDIAHUB:Lcom/gunes/tv/VodSource$SourceType;

    if-ne v1, v2, :cond_6

    .line 224
    iget-object v1, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$vodItem:Lcom/gunes/tv/VodItem;

    invoke-virtual {v1}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/gunes/tv/VodStreamIdsKt;->parseMediaHubTmdbId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 226
    iget-object v2, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$vodItem:Lcom/gunes/tv/VodItem;

    invoke-virtual {v2}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "series"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 227
    iget-object v2, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$currentPlaybackStreamId:Ljava/lang/String;

    invoke-static {v2}, Lcom/gunes/tv/VodStreamIdsKt;->extractEpisodeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2

    const-string v2, "1_1"

    .line 228
    :cond_2
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    const-string v2, "_"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x6

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x0

    .line 229
    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/4 v4, 0x1

    if-eqz v3, :cond_3

    invoke-static {v3}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_0

    :cond_3
    move v3, v4

    .line 230
    :goto_0
    invoke-static {v2, v4}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_4

    invoke-static {v2}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 231
    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_5
    move-object v5, v1

    .line 234
    iget-object v1, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    check-cast v1, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v1}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lkotlin/coroutines/CoroutineContext;

    new-instance v2, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;

    iget-object v3, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$vodSource:Lcom/gunes/tv/VodSource;

    iget-object v4, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$vodItem:Lcom/gunes/tv/VodItem;

    iget-object v6, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    iget-wide v7, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$requestId:J

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v9}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;-><init>(Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodItem;Ljava/lang/String;Lcom/gunes/tv/PlayerFragment;JLkotlin/coroutines/Continuation;)V

    move-object v9, v2

    check-cast v9, Lkotlin/jvm/functions/Function2;

    move-object v7, v10

    const/4 v10, 0x2

    const/4 v11, 0x0

    const/4 v8, 0x0

    move-object v6, v1

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 255
    :cond_6
    iget-object v12, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    iget-object v13, v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->$migratedUrl:Ljava/lang/String;

    const/16 v16, 0x6

    const/16 v17, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Lcom/gunes/tv/PlayerFragmentSetupKt;->setupPlayer$default(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Landroid/net/Uri;Ljava/util/List;ILjava/lang/Object;)V

    .line 256
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 217
    :cond_7
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
