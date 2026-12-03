.class final Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelStreamHealthManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lokhttp3/Response;",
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
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "segResp",
        "Lokhttp3/Response;"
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
    c = "com.gunes.tv.ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1"
    f = "ChannelStreamHealthManager.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $remaining:J

.field final synthetic $segUrl:Ljava/lang/String;

.field synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(JLjava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput-wide p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1;->$remaining:J

    iput-object p3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1;->$segUrl:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 4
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

    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1;

    iget-wide v1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1;->$remaining:J

    iget-object v3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1;->$segUrl:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1;-><init>(JLjava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lokhttp3/Response;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1;->invoke(Lokhttp3/Response;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lokhttp3/Response;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lokhttp3/Response;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iget-object v0, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lokhttp3/Response;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1008
    iget v1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1;->label:I

    if-nez v1, :cond_5

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1009
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 1010
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->contentLength()J

    move-result-wide v1

    goto :goto_0

    :cond_0
    const-wide/16 v1, -0x1

    :goto_0
    const-wide/32 v3, 0xe00000

    cmp-long p1, v1, v3

    if-gtz p1, :cond_4

    .line 1012
    sget-object p1, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    .line 1013
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    .line 1015
    :goto_1
    iget-wide v3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1;->$remaining:J

    const-wide/16 v5, 0xfa

    invoke-static {v3, v4, v5, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v3

    const/high16 v5, 0xe00000

    .line 1012
    invoke-static {p1, v1, v5, v3, v4}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$readBoundedBytesWithTimeBudget(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/io/InputStream;IJ)[B

    move-result-object p1

    if-eqz p1, :cond_4

    .line 1017
    array-length v1, p1

    if-nez v1, :cond_2

    const/4 v1, 0x1

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    if-nez v1, :cond_4

    .line 1018
    sget-object v1, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    .line 1019
    iget-object v3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$1$1;->$segUrl:Ljava/lang/String;

    .line 1021
    const-string v4, "Content-Type"

    const/4 v5, 0x2

    invoke-static {v0, v4, v2, v5, v2}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    const-string/jumbo v0, "video/mp2t"

    .line 1018
    :cond_3
    invoke-virtual {v1, v3, p1, v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->putSegment(Ljava/lang/String;[BLjava/lang/String;)V

    .line 1026
    :cond_4
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 1008
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
