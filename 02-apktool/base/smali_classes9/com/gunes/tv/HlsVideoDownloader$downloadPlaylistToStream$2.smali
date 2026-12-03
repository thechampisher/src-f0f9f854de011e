.class final Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "HlsVideoDownloader.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/HlsVideoDownloader;->downloadPlaylistToStream(Ljava/lang/String;Ljava/util/Map;Ljava/io/OutputStream;Ljava/lang/String;ILjava/util/concurrent/atomic/AtomicLong;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nHlsVideoDownloader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HlsVideoDownloader.kt\ncom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1798:1\n1563#2:1799\n1634#2,3:1800\n*S KotlinDebug\n*F\n+ 1 HlsVideoDownloader.kt\ncom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2\n*L\n736#1:1799\n736#1:1800,3\n*E\n"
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
    c = "com.gunes.tv.HlsVideoDownloader$downloadPlaylistToStream$2"
    f = "HlsVideoDownloader.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x1,
        0x1
    }
    l = {
        0x316,
        0x31a
    }
    m = "invokeSuspend"
    n = {
        "$this$coroutineScope",
        "workers",
        "segBytes",
        "currentIdx",
        "$this$coroutineScope",
        "workers"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "I$0",
        "L$0",
        "L$1"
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

.field final synthetic $currentOffset:Lkotlin/jvm/internal/Ref$LongRef;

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

.field final synthetic $onProgress:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $outStream:Ljava/io/OutputStream;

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

.field final synthetic $workerCount:I

.field final synthetic $writtenRecords:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;",
            ">;"
        }
    .end annotation
.end field

.field I$0:I

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(IILjava/util/concurrent/atomic/AtomicInteger;Ljava/lang/String;Ljava/util/concurrent/ConcurrentHashMap;Ljava/util/List;Ljava/io/OutputStream;Ljava/util/ArrayList;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/functions/Function2;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/Map;Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;Ljava/util/concurrent/atomic/AtomicLong;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "[B>;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;",
            ">;",
            "Ljava/io/OutputStream;",
            "Ljava/util/ArrayList<",
            "Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;",
            ">;",
            "Lkotlin/jvm/internal/Ref$LongRef;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;",
            "Ljava/util/concurrent/atomic/AtomicLong;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$workerCount:I

    iput p2, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$total:I

    iput-object p3, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$nextWriteIndex:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p4, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$title:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$bufferMap:Ljava/util/concurrent/ConcurrentHashMap;

    iput-object p6, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$segments:Ljava/util/List;

    iput-object p7, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$outStream:Ljava/io/OutputStream;

    iput-object p8, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$writtenRecords:Ljava/util/ArrayList;

    iput-object p9, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$currentOffset:Lkotlin/jvm/internal/Ref$LongRef;

    iput-object p10, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$onProgress:Lkotlin/jvm/functions/Function2;

    iput-object p11, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$nextFetchIndex:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p12, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$headers:Ljava/util/Map;

    iput-object p13, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$encryptionInfo:Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;

    iput-object p14, p0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$bytesCounter:Ljava/util/concurrent/atomic/AtomicLong;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p15}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 17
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

    move-object/from16 v0, p0

    new-instance v1, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;

    iget v2, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$workerCount:I

    iget v3, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$total:I

    iget-object v4, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$nextWriteIndex:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v5, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$title:Ljava/lang/String;

    iget-object v6, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$bufferMap:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v7, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$segments:Ljava/util/List;

    iget-object v8, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$outStream:Ljava/io/OutputStream;

    iget-object v9, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$writtenRecords:Ljava/util/ArrayList;

    iget-object v10, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$currentOffset:Lkotlin/jvm/internal/Ref$LongRef;

    iget-object v11, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$onProgress:Lkotlin/jvm/functions/Function2;

    iget-object v12, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$nextFetchIndex:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v13, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$headers:Ljava/util/Map;

    iget-object v14, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$encryptionInfo:Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;

    iget-object v15, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$bytesCounter:Ljava/util/concurrent/atomic/AtomicLong;

    move-object/from16 v16, p2

    invoke-direct/range {v1 .. v16}, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;-><init>(IILjava/util/concurrent/atomic/AtomicInteger;Ljava/lang/String;Ljava/util/concurrent/ConcurrentHashMap;Ljava/util/List;Ljava/io/OutputStream;Ljava/util/ArrayList;Lkotlin/jvm/internal/Ref$LongRef;Lkotlin/jvm/functions/Function2;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/Map;Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;Ljava/util/concurrent/atomic/AtomicLong;Lkotlin/coroutines/Continuation;)V

    move-object v2, v1

    move-object/from16 v1, p1

    iput-object v1, v2, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->L$0:Ljava/lang/Object;

    move-object v1, v2

    check-cast v1, Lkotlin/coroutines/Continuation;

    return-object v1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->L$0:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 735
    iget v3, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->label:I

    const/4 v8, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x1

    if-eqz v3, :cond_2

    if-eq v3, v10, :cond_1

    if-ne v3, v9, :cond_0

    iget-object v1, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-object v3, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->L$2:Ljava/lang/Object;

    check-cast v3, [B

    iget-object v3, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->L$1:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 736
    iget v3, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$workerCount:I

    iget v4, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$total:I

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v3

    invoke-static {v8, v3}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    iget-object v12, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$title:Ljava/lang/String;

    iget-object v13, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$nextFetchIndex:Ljava/util/concurrent/atomic/AtomicInteger;

    iget v14, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$total:I

    iget-object v15, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$nextWriteIndex:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v4, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$segments:Ljava/util/List;

    iget-object v5, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$headers:Ljava/util/Map;

    iget-object v6, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$encryptionInfo:Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;

    iget-object v7, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$bytesCounter:Ljava/util/concurrent/atomic/AtomicLong;

    iget-object v11, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$bufferMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1799
    new-instance v8, Ljava/util/ArrayList;

    const/16 v9, 0xa

    invoke-static {v3, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v8, Ljava/util/Collection;

    .line 1800
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    move-object v3, v9

    check-cast v3, Lkotlin/collections/IntIterator;

    invoke-virtual {v3}, Lkotlin/collections/IntIterator;->nextInt()I

    .line 737
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    check-cast v3, Lkotlin/coroutines/CoroutineContext;

    move-object/from16 v20, v11

    new-instance v11, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;

    const/16 v21, 0x0

    move-object/from16 v16, v4

    move-object/from16 v17, v5

    move-object/from16 v18, v6

    move-object/from16 v19, v7

    invoke-direct/range {v11 .. v21}, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2$workers$1$1;-><init>(Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicInteger;ILjava/util/concurrent/atomic/AtomicInteger;Ljava/util/List;Ljava/util/Map;Lcom/gunes/tv/HlsVideoDownloader$HlsEncryption;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/ConcurrentHashMap;Lkotlin/coroutines/Continuation;)V

    move-object v5, v11

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v3

    .line 1801
    invoke-interface {v8, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v4, v16

    move-object/from16 v5, v17

    move-object/from16 v6, v18

    move-object/from16 v7, v19

    move-object/from16 v11, v20

    goto :goto_0

    .line 1802
    :cond_3
    check-cast v8, Ljava/util/List;

    move-object v3, v8

    .line 765
    :cond_4
    :goto_1
    iget-object v4, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$nextWriteIndex:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    iget v5, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$total:I

    if-ge v4, v5, :cond_9

    .line 766
    invoke-static {}, Lcom/gunes/tv/HlsVideoDownloader;->access$getCancellationFlags$p()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v4

    iget-object v5, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$title:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    invoke-static {v2}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 770
    iget-object v4, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$nextWriteIndex:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    .line 771
    iget-object v5, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$bufferMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    if-eqz v5, :cond_7

    .line 773
    iget-object v6, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$segments:Ljava/util/List;

    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;

    .line 774
    array-length v6, v5

    if-nez v6, :cond_5

    move v6, v10

    goto :goto_2

    :cond_5
    const/4 v6, 0x0

    :goto_2
    if-nez v6, :cond_6

    .line 775
    iget-object v6, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$outStream:Ljava/io/OutputStream;

    invoke-virtual {v6, v5}, Ljava/io/OutputStream;->write([B)V

    .line 776
    array-length v5, v5

    int-to-long v14, v5

    .line 777
    iget-object v5, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$writtenRecords:Ljava/util/ArrayList;

    .line 778
    new-instance v11, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;

    .line 779
    iget-object v6, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$currentOffset:Lkotlin/jvm/internal/Ref$LongRef;

    iget-wide v12, v6, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 781
    invoke-virtual {v4}, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->getDurationSec()D

    move-result-wide v16

    .line 782
    invoke-virtual {v4}, Lcom/gunes/tv/HlsVideoDownloader$HlsSegment;->getHasDiscontinuity()Z

    move-result v18

    .line 778
    invoke-direct/range {v11 .. v18}, Lcom/gunes/tv/HlsVideoDownloader$WrittenSegmentRecord;-><init>(JJDZ)V

    .line 777
    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 785
    iget-object v4, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$currentOffset:Lkotlin/jvm/internal/Ref$LongRef;

    iget-wide v5, v4, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    add-long/2addr v5, v14

    iput-wide v5, v4, Lkotlin/jvm/internal/Ref$LongRef;->element:J

    .line 787
    :cond_6
    iget-object v4, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$nextWriteIndex:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v4

    .line 788
    iget-object v5, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$onProgress:Lkotlin/jvm/functions/Function2;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v4

    iget v6, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$total:I

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v4, v6}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1

    .line 790
    :cond_7
    move-object v6, v0

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput-object v2, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->L$0:Ljava/lang/Object;

    iput-object v3, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->L$1:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->L$2:Ljava/lang/Object;

    iput v4, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->I$0:I

    iput v10, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->label:I

    const-wide/16 v4, 0xf

    invoke-static {v4, v5, v6}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_4

    goto :goto_3

    .line 767
    :cond_8
    new-instance v1, Ljava/util/concurrent/CancellationException;

    const-string v2, "Kullan\u0131c\u0131 taraf\u0131ndan iptal edildi"

    invoke-direct {v1, v2}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 794
    :cond_9
    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    move-object v5, v0

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->L$0:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->L$1:Ljava/lang/Object;

    const/4 v2, 0x0

    iput-object v2, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->L$2:Ljava/lang/Object;

    const/4 v2, 0x2

    iput v2, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->label:I

    invoke-static {v4, v5}, Lkotlinx/coroutines/AwaitKt;->awaitAll(Ljava/util/Collection;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_a

    :goto_3
    return-object v1

    .line 795
    :cond_a
    :goto_4
    iget-object v1, v0, Lcom/gunes/tv/HlsVideoDownloader$downloadPlaylistToStream$2;->$outStream:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    .line 796
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
