.class final Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "EpgParser.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/EpgDataStore;->fetchXtreamChannelSchedule(Lcom/gunes/tv/Channel;Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/util/List<",
        "+",
        "Lcom/gunes/tv/EpgParser$ProgramSlot;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/gunes/tv/EpgParser$ProgramSlot;",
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
    c = "com.gunes.tv.EpgDataStore$fetchXtreamChannelSchedule$2"
    f = "EpgParser.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $channel:Lcom/gunes/tv/Channel;

.field final synthetic $headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $target:Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/Channel;Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/Channel;",
            "Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;->$channel:Lcom/gunes/tv/Channel;

    iput-object p2, p0, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;->$target:Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;

    iput-object p3, p0, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;->$headers:Ljava/util/Map;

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

    new-instance p1, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;

    iget-object v0, p0, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;->$channel:Lcom/gunes/tv/Channel;

    iget-object v1, p0, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;->$target:Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;

    iget-object v2, p0, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;->$headers:Ljava/util/Map;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;-><init>(Lcom/gunes/tv/Channel;Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/util/List<",
            "Lcom/gunes/tv/EpgParser$ProgramSlot;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 580
    iget v0, p0, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;->label:I

    if-nez v0, :cond_3

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 581
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 582
    iget-object p1, p0, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;->$channel:Lcom/gunes/tv/Channel;

    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;->$channel:Lcom/gunes/tv/Channel;

    invoke-virtual {v2}, Lcom/gunes/tv/Channel;->getUrl()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p1, "|"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 583
    invoke-static {}, Lcom/gunes/tv/EpgDataStore;->access$getXtreamFetchedAtByChannelKey$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-static {v0, v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 585
    iget-object p1, p0, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;->$target:Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;

    invoke-virtual {p1}, Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;->getUsername()Ljava/lang/String;

    move-result-object p1

    const-string v0, "UTF-8"

    invoke-static {p1, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 586
    iget-object v1, p0, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;->$target:Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;

    invoke-virtual {v1}, Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;->getPassword()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 587
    iget-object v2, p0, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;->$target:Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;

    invoke-virtual {v2}, Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;->getStreamId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 590
    iget-object v2, p0, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;->$target:Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;

    invoke-virtual {v2}, Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;->getServerUrl()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/player_api.php?username="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "&password="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "&action=get_simple_data_table&stream_id="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 591
    sget-object v5, Lcom/gunes/tv/EpgDataStore;->INSTANCE:Lcom/gunes/tv/EpgDataStore;

    iget-object v6, p0, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;->$headers:Ljava/util/Map;

    invoke-static {v5, v3, v6}, Lcom/gunes/tv/EpgDataStore;->access$fetchAndParseXtreamEpgEndpoint(Lcom/gunes/tv/EpgDataStore;Ljava/lang/String;Ljava/util/Map;)Ljava/util/List;

    move-result-object v3

    .line 594
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x2

    if-le v5, v6, :cond_0

    goto :goto_0

    .line 597
    :cond_0
    iget-object v5, p0, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;->$target:Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;

    invoke-virtual {v5}, Lcom/gunes/tv/EpgDataStore$XtreamEpgTarget;->getServerUrl()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&action=get_short_epg&stream_id="

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&limit=40"

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 598
    sget-object v0, Lcom/gunes/tv/EpgDataStore;->INSTANCE:Lcom/gunes/tv/EpgDataStore;

    iget-object v1, p0, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;->$headers:Ljava/util/Map;

    invoke-static {v0, p1, v1}, Lcom/gunes/tv/EpgDataStore;->access$fetchAndParseXtreamEpgEndpoint(Lcom/gunes/tv/EpgDataStore;Ljava/lang/String;Ljava/util/Map;)Ljava/util/List;

    move-result-object p1

    .line 599
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v1

    if-le v0, v1, :cond_1

    move-object v3, p1

    .line 602
    :cond_1
    :goto_0
    move-object p1, v3

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 603
    sget-object p1, Lcom/gunes/tv/EpgDataStore;->INSTANCE:Lcom/gunes/tv/EpgDataStore;

    iget-object v0, p0, Lcom/gunes/tv/EpgDataStore$fetchXtreamChannelSchedule$2;->$channel:Lcom/gunes/tv/Channel;

    invoke-virtual {p1, v0, v3}, Lcom/gunes/tv/EpgDataStore;->putChannelEpg(Lcom/gunes/tv/Channel;Ljava/util/List;)V

    :cond_2
    return-object v3

    .line 580
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
