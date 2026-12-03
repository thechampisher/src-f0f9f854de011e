.class final Lcom/gunes/tv/DlnaController$discoverDevices$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "DlnaController.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/DlnaController;->discoverDevices(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/DlnaDevice;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDlnaController.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DlnaController.kt\ncom/gunes/tv/DlnaController$discoverDevices$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,424:1\n1869#2,2:425\n1617#2,9:427\n1869#2:436\n1870#2:438\n1626#2:439\n1669#2,8:440\n1056#2:448\n1#3:437\n1#3:449\n*S KotlinDebug\n*F\n+ 1 DlnaController.kt\ncom/gunes/tv/DlnaController$discoverDevices$2\n*L\n68#1:425,2\n96#1:427,9\n96#1:436\n96#1:438\n96#1:439\n97#1:440,8\n98#1:448\n96#1:437\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/gunes/tv/DlnaDevice;",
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
    c = "com.gunes.tv.DlnaController$discoverDevices$2"
    f = "DlnaController.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $timeoutMs:I

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/DlnaController;


# direct methods
.method constructor <init>(Lcom/gunes/tv/DlnaController;ILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/DlnaController;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/DlnaController$discoverDevices$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/DlnaController$discoverDevices$2;->this$0:Lcom/gunes/tv/DlnaController;

    iput p2, p0, Lcom/gunes/tv/DlnaController$discoverDevices$2;->$timeoutMs:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance v0, Lcom/gunes/tv/DlnaController$discoverDevices$2;

    iget-object v1, p0, Lcom/gunes/tv/DlnaController$discoverDevices$2;->this$0:Lcom/gunes/tv/DlnaController;

    iget v2, p0, Lcom/gunes/tv/DlnaController$discoverDevices$2;->$timeoutMs:I

    invoke-direct {v0, v1, v2, p2}, Lcom/gunes/tv/DlnaController$discoverDevices$2;-><init>(Lcom/gunes/tv/DlnaController;ILkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/DlnaController$discoverDevices$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/DlnaController$discoverDevices$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/DlnaDevice;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/DlnaController$discoverDevices$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/DlnaController$discoverDevices$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/DlnaController$discoverDevices$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    iget-object v0, p0, Lcom/gunes/tv/DlnaController$discoverDevices$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 51
    iget v0, p0, Lcom/gunes/tv/DlnaController$discoverDevices$2;->label:I

    if-nez v0, :cond_b

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 52
    iget-object p1, p0, Lcom/gunes/tv/DlnaController$discoverDevices$2;->this$0:Lcom/gunes/tv/DlnaController;

    invoke-static {p1}, Lcom/gunes/tv/DlnaController;->access$acquireMulticastLock(Lcom/gunes/tv/DlnaController;)Landroid/net/wifi/WifiManager$MulticastLock;

    move-result-object p1

    const/4 v0, 0x0

    .line 54
    :try_start_0
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 55
    const-string v2, "239.255.255.250"

    invoke-static {v2}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    .line 57
    new-instance v3, Ljava/net/DatagramSocket;

    invoke-direct {v3}, Ljava/net/DatagramSocket;-><init>()V

    check-cast v3, Ljava/io/Closeable;

    iget v4, p0, Lcom/gunes/tv/DlnaController$discoverDevices$2;->$timeoutMs:I

    iget-object v5, p0, Lcom/gunes/tv/DlnaController$discoverDevices$2;->this$0:Lcom/gunes/tv/DlnaController;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    move-object v6, v3

    check-cast v6, Ljava/net/DatagramSocket;

    const/4 v7, 0x1

    .line 58
    invoke-virtual {v6, v7}, Ljava/net/DatagramSocket;->setReuseAddress(Z)V

    .line 59
    invoke-virtual {v6, v7}, Ljava/net/DatagramSocket;->setBroadcast(Z)V

    const/16 v7, 0x320

    .line 60
    invoke-virtual {v6, v7}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    .line 63
    const-string/jumbo v7, "urn:schemas-upnp-org:device:MediaRenderer:1"

    .line 64
    const-string/jumbo v8, "urn:schemas-upnp-org:service:AVTransport:1"

    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v7

    .line 62
    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    const/4 v8, 0x0

    :goto_0
    const/4 v9, 0x2

    if-ge v8, v9, :cond_1

    .line 68
    move-object v9, v7

    check-cast v9, Ljava/lang/Iterable;

    .line 425
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_0

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 69
    invoke-static {v5, v10}, Lcom/gunes/tv/DlnaController;->access$createSearchRequest(Lcom/gunes/tv/DlnaController;Ljava/lang/String;)[B

    move-result-object v10

    .line 70
    new-instance v11, Ljava/net/DatagramPacket;

    array-length v12, v10

    const/16 v13, 0x76c

    invoke-direct {v11, v10, v12, v2, v13}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    .line 71
    invoke-virtual {v6, v11}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    goto :goto_1

    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 75
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    int-to-long v9, v4

    add-long/2addr v7, v9

    const/16 v2, 0x2000

    .line 76
    new-array v4, v2, [B

    .line 78
    :catch_0
    :cond_2
    :goto_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    cmp-long v9, v9, v7

    if-gez v9, :cond_4

    .line 79
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sub-long v9, v7, v9

    long-to-int v9, v9

    const/16 v10, 0xfa

    const/16 v11, 0x384

    .line 80
    invoke-static {v9, v10, v11}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v9

    invoke-virtual {v6, v9}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    .line 81
    new-instance v9, Ljava/net/DatagramPacket;

    invoke-direct {v9, v4, v2}, Ljava/net/DatagramPacket;-><init>([BI)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 83
    :try_start_2
    invoke-virtual {v6, v9}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    .line 84
    invoke-virtual {v9}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v10

    const-string v11, "getData(...)"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/net/DatagramPacket;->getOffset()I

    move-result v11

    invoke-virtual {v9}, Ljava/net/DatagramPacket;->getLength()I

    move-result v9

    sget-object v12, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v13, Ljava/lang/String;

    invoke-direct {v13, v10, v11, v9, v12}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 85
    invoke-static {v5, v13}, Lcom/gunes/tv/DlnaController;->access$parseSsdpResponse(Lcom/gunes/tv/DlnaController;Ljava/lang/String;)Lcom/gunes/tv/DlnaController$SsdpResponse;

    move-result-object v9

    if-nez v9, :cond_3

    goto :goto_2

    .line 86
    :cond_3
    invoke-virtual {v9}, Lcom/gunes/tv/DlnaController$SsdpResponse;->getLocation()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_2

    .line 87
    move-object v10, v1

    check-cast v10, Ljava/util/Map;

    invoke-virtual {v9}, Lcom/gunes/tv/DlnaController$SsdpResponse;->getLocation()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v11, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    .line 93
    :cond_4
    :try_start_3
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 57
    :try_start_4
    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 95
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    const-string v2, "<get-values>(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Iterable;

    .line 96
    iget-object v2, p0, Lcom/gunes/tv/DlnaController$discoverDevices$2;->this$0:Lcom/gunes/tv/DlnaController;

    .line 427
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 436
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 435
    check-cast v4, Lcom/gunes/tv/DlnaController$SsdpResponse;

    .line 96
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v2, v4}, Lcom/gunes/tv/DlnaController;->access$fetchDlnaDevice(Lcom/gunes/tv/DlnaController;Lcom/gunes/tv/DlnaController$SsdpResponse;)Lcom/gunes/tv/DlnaDevice;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 435
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 439
    :cond_6
    check-cast v3, Ljava/util/List;

    .line 427
    check-cast v3, Ljava/lang/Iterable;

    .line 440
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 441
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 442
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_7
    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 443
    move-object v5, v4

    check-cast v5, Lcom/gunes/tv/DlnaDevice;

    .line 97
    invoke-virtual {v5}, Lcom/gunes/tv/DlnaDevice;->getUsn()Ljava/lang/String;

    move-result-object v5

    .line 444
    invoke-virtual {v1, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 445
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 447
    :cond_8
    check-cast v2, Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .line 448
    new-instance v1, Lcom/gunes/tv/DlnaController$discoverDevices$2$invokeSuspend$$inlined$sortedBy$1;

    invoke-direct {v1}, Lcom/gunes/tv/DlnaController$discoverDevices$2$invokeSuspend$$inlined$sortedBy$1;-><init>()V

    check-cast v1, Ljava/util/Comparator;

    invoke-static {v2, v1}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 100
    :try_start_5
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager$MulticastLock;->release()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_9
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_5
    return-object v1

    :catchall_1
    move-exception v1

    .line 57
    :try_start_6
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v2

    :try_start_7
    invoke-static {v3, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catchall_3
    move-exception v1

    .line 100
    :try_start_8
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager$MulticastLock;->release()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_a
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_6

    :catchall_4
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_6
    throw v1

    .line 51
    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
