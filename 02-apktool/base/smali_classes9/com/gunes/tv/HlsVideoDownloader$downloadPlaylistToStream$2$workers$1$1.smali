.class final Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "HlsVideoDownloader.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1"
    f = "HlsVideoDownloader.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x2ea
    }
    m = "invokeSuspend"
    n = {
        "$this$async",
        "index"
    }
    s = {
        "L$0",
        "I$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $bufferMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field

.field final synthetic $bytesCounter:Ljava/util/concurrent/atomic/AtomicLong;

.field final synthetic $encryptionInfo:Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;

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

.field final synthetic $nextFetchIndex:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic $nextWriteIndex:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic $segments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $title:Ljava/lang/String;

.field final synthetic $total:I

.field I$0:I

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicInteger;ILjava/util/concurrent/atomic/AtomicInteger;Ljava/util/List;Ljava/util/Map;Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/ConcurrentHashMap;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "I",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;",
            "Ljava/util/concurrent/atomic/AtomicLong;",
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "[B>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$title:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$nextFetchIndex:Ljava/util/concurrent/atomic/AtomicInteger;

    iput p3, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$total:I

    iput-object p4, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$nextWriteIndex:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p5, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$segments:Ljava/util/List;

    iput-object p6, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$headers:Ljava/util/Map;

    iput-object p7, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$encryptionInfo:Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;

    iput-object p8, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$bytesCounter:Ljava/util/concurrent/atomic/AtomicLong;

    iput-object p9, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$bufferMap:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p10}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 11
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

    new-instance v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$title:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$nextFetchIndex:Ljava/util/concurrent/atomic/AtomicInteger;

    iget v3, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$total:I

    iget-object v4, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$nextWriteIndex:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v5, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$segments:Ljava/util/List;

    iget-object v6, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$headers:Ljava/util/Map;

    iget-object v7, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$encryptionInfo:Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;

    iget-object v8, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$bytesCounter:Ljava/util/concurrent/atomic/AtomicLong;

    iget-object v9, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$bufferMap:Ljava/util/concurrent/ConcurrentHashMap;

    move-object v10, p2

    invoke-direct/range {v0 .. v10}, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;-><init>(Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicInteger;ILjava/util/concurrent/atomic/AtomicInteger;Ljava/util/List;Ljava/util/Map;Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/ConcurrentHashMap;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 737
    iget v2, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    iget v2, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->I$0:I

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 738
    :goto_0
    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result p1

    if-eqz p1, :cond_a

    invoke-static {}, Lcom/gunes/tv/HlsVideoDownloader;->access$getCancellationFlags$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    iget-object v2, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$title:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    .line 739
    iget-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$nextFetchIndex:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result p1

    .line 740
    iget v2, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$total:I

    if-ge p1, v2, :cond_a

    move v2, p1

    .line 744
    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$nextWriteIndex:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p1

    sub-int p1, v2, p1

    const/16 v4, 0x18

    if-lt p1, v4, :cond_5

    .line 745
    invoke-static {}, Lcom/gunes/tv/HlsVideoDownloader;->access$getCancellationFlags$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    iget-object v4, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$title:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {p1, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_2

    .line 746
    :cond_3
    move-object p1, p0

    check-cast p1, Lkotlin/coroutines/Continuation;

    iput-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->I$0:I

    iput v3, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->label:I

    const-wide/16 v4, 0xf

    invoke-static {v4, v5, p1}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_2

    return-object v1

    .line 745
    :cond_4
    :goto_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 749
    :cond_5
    iget-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$segments:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;

    .line 750
    sget-object v4, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    invoke-virtual {p1}, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->getUrl()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$headers:Ljava/util/Map;

    const/4 v8, 0x4

    const/4 v9, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lcom/gunes/tv/HlsVideoDownloader;->fetchBytes$default(Lcom/gunes/tv/HlsVideoDownloader;Ljava/lang/String;Ljava/util/Map;IILjava/lang/Object;)[B

    move-result-object v4

    .line 751
    iget-object v5, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$encryptionInfo:Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;

    const/4 v6, 0x0

    if-eqz v5, :cond_7

    array-length v5, v4

    if-nez v5, :cond_6

    move v5, v3

    goto :goto_3

    :cond_6
    move v5, v6

    :goto_3
    if-nez v5, :cond_7

    .line 752
    sget-object v5, Lcom/gunes/tv/HlsVideoDownloader;->INSTANCE:Lcom/gunes/tv/HlsVideoDownloader;

    iget-object v7, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$encryptionInfo:Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;

    invoke-virtual {p1}, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->getSequenceNumber()I

    move-result p1

    invoke-static {v5, v4, v7, p1}, Lcom/gunes/tv/HlsVideoDownloader;->access$decryptSegment(Lcom/gunes/tv/HlsVideoDownloader;[BLcom/gunes/tv/HlsVideoDownloader$HlsEncryption;I)[B

    move-result-object v4

    .line 754
    :cond_7
    array-length p1, v4

    if-nez p1, :cond_8

    move v6, v3

    :cond_8
    if-nez v6, :cond_9

    .line 755
    sget-object p1, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->INSTANCE:Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;

    invoke-virtual {p1, v4}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->tryDecryptMediaSegment([B)[B

    move-result-object p1

    if-eqz p1, :cond_9

    move-object v4, p1

    .line 759
    :cond_9
    iget-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$bytesCounter:Ljava/util/concurrent/atomic/AtomicLong;

    array-length v5, v4

    int-to-long v5, v5

    invoke-virtual {p1, v5, v6}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 760
    iget-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;->$bufferMap:Ljava/util/concurrent/ConcurrentHashMap;

    check-cast p1, Ljava/util/Map;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    .line 762
    :cond_a
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
