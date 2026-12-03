.class final Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentVodPlayback.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    value = "SMAP\nPlayerFragmentVodPlayback.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlayerFragmentVodPlayback.kt\ncom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1038:1\n1563#2:1039\n1634#2,3:1040\n*S KotlinDebug\n*F\n+ 1 PlayerFragmentVodPlayback.kt\ncom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1\n*L\n237#1:1039\n237#1:1040,3\n*E\n"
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
    c = "com.gunes.tv.PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1"
    f = "PlayerFragmentVodPlayback.kt"
    i = {
        0x1,
        0x1
    }
    l = {
        0xeb,
        0xf4
    }
    m = "invokeSuspend"
    n = {
        "mhubSubs",
        "extractedList"
    }
    s = {
        "L$0",
        "L$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $formattedItemId:Ljava/lang/String;

.field final synthetic $requestId:J

.field final synthetic $this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

.field final synthetic $vodItem:Lcom/gunes/tv/VodItem;

.field final synthetic $vodSource:Lcom/gunes/tv/VodSource;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodItem;Ljava/lang/String;Lcom/gunes/tv/PlayerFragment;JLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodSource;",
            "Lcom/gunes/tv/VodItem;",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/PlayerFragment;",
            "J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->$vodSource:Lcom/gunes/tv/VodSource;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->$vodItem:Lcom/gunes/tv/VodItem;

    iput-object p3, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->$formattedItemId:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    iput-wide p5, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->$requestId:J

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->$vodSource:Lcom/gunes/tv/VodSource;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->$vodItem:Lcom/gunes/tv/VodItem;

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->$formattedItemId:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    iget-wide v5, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->$requestId:J

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;-><init>(Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodItem;Ljava/lang/String;Lcom/gunes/tv/PlayerFragment;JLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 234
    iget v1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 235
    sget-object p1, Lcom/gunes/tv/MHubEngine;->INSTANCE:Lcom/gunes/tv/MHubEngine;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->$vodSource:Lcom/gunes/tv/VodSource;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->$vodItem:Lcom/gunes/tv/VodItem;

    invoke-virtual {v4}, Lcom/gunes/tv/VodItem;->getType()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->$formattedItemId:Ljava/lang/String;

    move-object v6, p0

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput v3, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->label:I

    invoke-virtual {p1, v1, v4, v5, v6}, Lcom/gunes/tv/MHubEngine;->fetchVodSubtitles(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    goto/16 :goto_2

    .line 234
    :cond_3
    :goto_0
    check-cast p1, Ljava/util/List;

    .line 236
    move-object v1, p1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    .line 237
    move-object v1, p1

    check-cast v1, Ljava/lang/Iterable;

    .line 1039
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 1040
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1041
    check-cast v4, Lcom/gunes/tv/MHubEngine$MHubSubtitleItem;

    .line 238
    new-instance v5, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    .line 239
    invoke-virtual {v4}, Lcom/gunes/tv/MHubEngine$MHubSubtitleItem;->getUrl()Ljava/lang/String;

    move-result-object v6

    .line 240
    invoke-virtual {v4}, Lcom/gunes/tv/MHubEngine$MHubSubtitleItem;->getLabel()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_4

    invoke-virtual {v4}, Lcom/gunes/tv/MHubEngine$MHubSubtitleItem;->getLanguage()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-string/jumbo v8, "toUpperCase(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 241
    :cond_4
    invoke-virtual {v4}, Lcom/gunes/tv/MHubEngine$MHubSubtitleItem;->getLanguage()Ljava/lang/String;

    move-result-object v4

    .line 238
    invoke-direct {v5, v6, v7, v4}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1041
    invoke-interface {v3, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1042
    :cond_5
    move-object v12, v3

    check-cast v12, Ljava/util/List;

    .line 244
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance v8, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;

    iget-object v9, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->$this_setupVodPlayback:Lcom/gunes/tv/PlayerFragment;

    iget-wide v10, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->$requestId:J

    const/4 v13, 0x0

    invoke-direct/range {v8 .. v13}, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1$1;-><init>(Lcom/gunes/tv/PlayerFragment;JLjava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/jvm/functions/Function2;

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->L$0:Ljava/lang/Object;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->L$1:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/PlayerFragmentVodPlaybackKt$setupVodPlayback$1$6$1;->label:I

    invoke-static {v1, v8, v3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6

    :goto_2
    return-object v0

    .line 251
    :cond_6
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
