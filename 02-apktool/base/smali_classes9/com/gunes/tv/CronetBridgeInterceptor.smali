.class public final Lcom/gunes/tv/CronetBridgeInterceptor;
.super Ljava/lang/Object;
.source "CronetNetworkEngine.kt"

# interfaces
.implements Lokhttp3/Interceptor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/CronetBridgeInterceptor$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCronetNetworkEngine.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CronetNetworkEngine.kt\ncom/gunes/tv/CronetBridgeInterceptor\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,404:1\n1#2:405\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0007\u0018\u0000 \u00152\u00020\u0001:\u0001\u0015B\u0013\u0012\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016J<\u0010\n\u001a\u00020\u00072\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00102\u0012\u0008\u0002\u0010\u0012\u001a\u000c\u0012\u0006\u0012\u0004\u0018\u00010\u0014\u0018\u00010\u0013H\u0002R\u0010\u0010\u0002\u001a\u0004\u0018\u00010\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/gunes/tv/CronetBridgeInterceptor;",
        "Lokhttp3/Interceptor;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "intercept",
        "Lokhttp3/Response;",
        "chain",
        "Lokhttp3/Interceptor$Chain;",
        "executeWithCronet",
        "engine",
        "Lorg/chromium/net/CronetEngine;",
        "initialRequest",
        "Lokhttp3/Request;",
        "connectTimeoutMs",
        "",
        "readTimeoutMs",
        "activeConnRef",
        "Ljava/util/concurrent/atomic/AtomicReference;",
        "Ljava/net/HttpURLConnection;",
        "Companion",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field public static final Companion:Lcom/gunes/tv/CronetBridgeInterceptor$Companion;

.field private static final MAX_REDIRECTS:I = 0x6

.field private static final TAG:Ljava/lang/String; = "CronetBridge"

.field private static final cronetExecutor:Ljava/util/concurrent/ExecutorService;


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method public static synthetic $r8$lambda$JSr1ZFyFHzAaoh6GKsE-bhLsUkA(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/CronetBridgeInterceptor;->cronetExecutor$lambda$0(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$p-YhuDRvn11V-tyvgbEUyp2B79w(Lcom/gunes/tv/CronetBridgeInterceptor;Lorg/chromium/net/CronetEngine;Lokhttp3/Request;IILjava/util/concurrent/atomic/AtomicReference;)Lokhttp3/Response;
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/gunes/tv/CronetBridgeInterceptor;->intercept$lambda$0(Lcom/gunes/tv/CronetBridgeInterceptor;Lorg/chromium/net/CronetEngine;Lokhttp3/Request;IILjava/util/concurrent/atomic/AtomicReference;)Lokhttp3/Response;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/CronetBridgeInterceptor$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/CronetBridgeInterceptor$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/CronetBridgeInterceptor;->Companion:Lcom/gunes/tv/CronetBridgeInterceptor$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/CronetBridgeInterceptor;->$stable:I

    .line 138
    new-instance v0, Lcom/gunes/tv/CronetBridgeInterceptor$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/gunes/tv/CronetBridgeInterceptor$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newCachedThreadPool(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/CronetBridgeInterceptor;->cronetExecutor:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/gunes/tv/CronetBridgeInterceptor;-><init>(Landroid/content/Context;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 132
    iput-object p1, p0, Lcom/gunes/tv/CronetBridgeInterceptor;->context:Landroid/content/Context;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 131
    :cond_0
    invoke-direct {p0, p1}, Lcom/gunes/tv/CronetBridgeInterceptor;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private static final cronetExecutor$lambda$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 139
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "CronetBridgeWorker"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method private final executeWithCronet(Lorg/chromium/net/CronetEngine;Lokhttp3/Request;IILjava/util/concurrent/atomic/AtomicReference;)Lokhttp3/Response;
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/chromium/net/CronetEngine;",
            "Lokhttp3/Request;",
            "II",
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Ljava/net/HttpURLConnection;",
            ">;)",
            "Lokhttp3/Response;"
        }
    .end annotation

    move-object/from16 v1, p5

    const/4 v2, 0x0

    move-object/from16 v0, p2

    move v3, v2

    .line 210
    :goto_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v4

    if-nez v4, :cond_2b

    .line 213
    invoke-virtual {v0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v4

    invoke-virtual {v4}, Lokhttp3/HttpUrl;->url()Ljava/net/URL;

    move-result-object v4

    move-object/from16 v5, p1

    invoke-virtual {v5, v4}, Lorg/chromium/net/CronetEngine;->openConnection(Ljava/net/URL;)Ljava/net/URLConnection;

    move-result-object v4

    const-string v6, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/net/HttpURLConnection;

    .line 214
    invoke-virtual {v4, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v6, 0xbb8

    move/from16 v7, p3

    .line 215
    invoke-static {v7, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v6, 0xfa0

    move/from16 v8, p4

    .line 216
    invoke-static {v8, v6}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 217
    invoke-virtual {v0}, Lokhttp3/Request;->method()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 218
    invoke-virtual {v4, v2}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    const/4 v6, 0x1

    .line 219
    invoke-virtual {v4, v6}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    if-eqz v1, :cond_0

    .line 221
    invoke-virtual {v1, v4}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 224
    :cond_0
    invoke-virtual {v0}, Lokhttp3/Request;->headers()Lokhttp3/Headers;

    move-result-object v9

    .line 225
    invoke-virtual {v9}, Lokhttp3/Headers;->size()I

    move-result v10

    move v11, v2

    :goto_1
    const-string v12, "Accept-Encoding"

    if-ge v11, v10, :cond_3

    .line 226
    invoke-virtual {v9, v11}, Lokhttp3/Headers;->name(I)Ljava/lang/String;

    move-result-object v13

    .line 227
    invoke-virtual {v9, v11}, Lokhttp3/Headers;->value(I)Ljava/lang/String;

    move-result-object v14

    .line 228
    const-string v15, "Host"

    invoke-static {v13, v15, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v15

    if-nez v15, :cond_2

    .line 229
    const-string v15, "Connection"

    invoke-static {v13, v15, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v15

    if-nez v15, :cond_2

    .line 230
    invoke-static {v13, v12, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v12

    if-eqz v12, :cond_1

    goto :goto_2

    .line 234
    :cond_1
    invoke-virtual {v4, v13, v14}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_2
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 238
    :cond_3
    invoke-virtual {v0}, Lokhttp3/Request;->body()Lokhttp3/RequestBody;

    move-result-object v9

    .line 239
    const-string v10, "POST"

    const-string v11, "Content-Type"

    const/4 v13, 0x0

    if-eqz v9, :cond_5

    invoke-virtual {v0}, Lokhttp3/Request;->method()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_5

    .line 240
    invoke-virtual {v4, v6}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 241
    invoke-virtual {v9}, Lokhttp3/RequestBody;->contentType()Lokhttp3/MediaType;

    move-result-object v14

    if-eqz v14, :cond_4

    invoke-virtual {v14}, Lokhttp3/MediaType;->toString()Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_4

    .line 242
    invoke-virtual {v0, v11}, Lokhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    if-nez v15, :cond_4

    .line 243
    invoke-virtual {v4, v11, v14}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 246
    :cond_4
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v14

    check-cast v14, Ljava/io/Closeable;

    :try_start_0
    move-object/from16 v16, v14

    check-cast v16, Ljava/io/OutputStream;

    .line 247
    new-instance v15, Lokio/Buffer;

    invoke-direct {v15}, Lokio/Buffer;-><init>()V

    .line 248
    move-object v2, v15

    check-cast v2, Lokio/BufferedSink;

    invoke-virtual {v9, v2}, Lokhttp3/RequestBody;->writeTo(Lokio/BufferedSink;)V

    .line 249
    invoke-static/range {v16 .. v16}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/16 v19, 0x2

    const/16 v20, 0x0

    const-wide/16 v17, 0x0

    invoke-static/range {v15 .. v20}, Lokio/Buffer;->writeTo$default(Lokio/Buffer;Ljava/io/OutputStream;JILjava/lang/Object;)Lokio/Buffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 246
    invoke-static {v14, v13}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object v1, v0

    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v0

    invoke-static {v14, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .line 253
    :cond_5
    :goto_3
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v9, 0x12d

    .line 254
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/16 v15, 0x12e

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/16 v6, 0x12f

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const/16 v18, 0x133

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/16 v18, 0x134

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v14, v13, v15, v9, v6}, [Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_f

    const/4 v6, 0x6

    if-ge v3, v6, :cond_f

    .line 255
    const-string v6, "Location"

    invoke-virtual {v4, v6}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 256
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 257
    move-object v9, v6

    check-cast v9, Ljava/lang/CharSequence;

    if-eqz v9, :cond_f

    invoke-static {v9}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_6

    goto/16 :goto_9

    .line 258
    :cond_6
    invoke-virtual {v0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v9

    invoke-virtual {v9, v6}, Lokhttp3/HttpUrl;->resolve(Ljava/lang/String;)Lokhttp3/HttpUrl;

    move-result-object v6

    if-eqz v6, :cond_f

    .line 261
    invoke-virtual {v6}, Lokhttp3/HttpUrl;->scheme()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v9}, Lcom/gunes/tv/AppHttpSecurityKt;->shouldBypassTlsValidation(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_e

    .line 264
    const-string v4, "GET"

    const/16 v9, 0x12f

    if-eq v2, v9, :cond_9

    const/16 v9, 0x12d

    if-eq v2, v9, :cond_7

    const/16 v9, 0x12e

    if-ne v2, v9, :cond_8

    :cond_7
    invoke-virtual {v0}, Lokhttp3/Request;->method()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_4

    .line 267
    :cond_8
    invoke-virtual {v0}, Lokhttp3/Request;->method()Ljava/lang/String;

    move-result-object v2

    goto :goto_5

    :cond_9
    :goto_4
    move-object v2, v4

    .line 269
    :goto_5
    invoke-virtual {v0}, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;

    move-result-object v9

    .line 270
    invoke-virtual {v9, v6}, Lokhttp3/Request$Builder;->url(Lokhttp3/HttpUrl;)Lokhttp3/Request$Builder;

    move-result-object v9

    .line 271
    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    const/4 v4, 0x0

    goto :goto_6

    :cond_a
    invoke-virtual {v0}, Lokhttp3/Request;->body()Lokhttp3/RequestBody;

    move-result-object v4

    :goto_6
    invoke-virtual {v9, v2, v4}, Lokhttp3/Request$Builder;->method(Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v2

    .line 274
    invoke-virtual {v6}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v0

    const/4 v9, 0x1

    invoke-static {v4, v0, v9}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_d

    .line 275
    const-string v4, "Cookie"

    invoke-virtual {v2, v4}, Lokhttp3/Request$Builder;->removeHeader(Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 276
    :try_start_2
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/gunes/tv/CronetBridgeInterceptor;

    .line 277
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    invoke-virtual {v6}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 276
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_7

    :catchall_2
    move-exception v0

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 278
    :goto_7
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b

    const/4 v0, 0x0

    :cond_b
    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_d

    move-object v6, v0

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_c

    move-object v13, v0

    goto :goto_8

    :cond_c
    const/4 v13, 0x0

    :goto_8
    if-eqz v13, :cond_d

    .line 279
    invoke-virtual {v2, v4, v13}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 283
    :cond_d
    invoke-virtual {v2}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    add-int/lit8 v3, v3, 0x1

    const/4 v2, 0x0

    goto/16 :goto_0

    .line 262
    :cond_e
    new-instance v0, Ljava/io/IOException;

    invoke-virtual {v6}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Redirect target requires TLS bypass: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 290
    :cond_f
    :goto_9
    new-instance v1, Lokhttp3/Headers$Builder;

    invoke-direct {v1}, Lokhttp3/Headers$Builder;-><init>()V

    .line 297
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v3

    .line 298
    const-string v5, "Content-Length"

    const-string v6, "Content-Encoding"

    if-eqz v3, :cond_1a

    .line 299
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, -0x1

    :goto_a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_1b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/util/Map$Entry;

    invoke-interface/range {v17 .. v17}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v7, v18

    check-cast v7, Ljava/lang/String;

    invoke-interface/range {v17 .. v17}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    if-eqz v7, :cond_19

    if-nez v8, :cond_10

    goto/16 :goto_e

    .line 301
    :cond_10
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_b
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_18

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 p1, v3

    move-object/from16 v3, v17

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_16

    .line 303
    invoke-virtual {v1, v7, v3}, Lokhttp3/Headers$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Headers$Builder;

    move-object/from16 p5, v3

    const/4 v3, 0x1

    .line 305
    invoke-static {v7, v11, v3}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v16

    if-eqz v16, :cond_11

    move-object/from16 v3, p1

    move-object/from16 v10, p5

    goto :goto_b

    .line 306
    :cond_11
    invoke-static {v7, v6, v3}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v16

    if-eqz v16, :cond_12

    move-object/from16 v3, p1

    move-object/from16 v13, p5

    goto :goto_b

    :cond_12
    move-object/from16 v17, v8

    .line 307
    const-string v8, "Content-Range"

    invoke-static {v7, v8, v3}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_13

    goto :goto_c

    .line 308
    :cond_13
    const-string v8, "Vary"

    invoke-static {v7, v8, v3}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_14

    .line 309
    move-object/from16 v8, p5

    check-cast v8, Ljava/lang/CharSequence;

    move/from16 v18, v9

    move-object v9, v12

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v8, v9, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-eqz v8, :cond_17

    move v9, v3

    move-object/from16 v8, v17

    move-object/from16 v3, p1

    goto :goto_b

    :cond_14
    move/from16 v18, v9

    .line 313
    invoke-static {v7, v5, v3}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_17

    .line 314
    move-object/from16 v3, p5

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v3

    if-eqz v3, :cond_15

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    move-wide v14, v8

    goto :goto_d

    :cond_15
    const-wide/16 v14, -0x1

    goto :goto_d

    :cond_16
    move-object/from16 v17, v8

    :goto_c
    move/from16 v18, v9

    :cond_17
    :goto_d
    move-object/from16 v3, p1

    move-object/from16 v8, v17

    move/from16 v9, v18

    goto/16 :goto_b

    :cond_18
    move/from16 v18, v9

    goto/16 :goto_a

    :cond_19
    :goto_e
    move-object/from16 p1, v3

    move-object/from16 v3, p1

    goto/16 :goto_a

    :cond_1a
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, -0x1

    :cond_1b
    const/16 v3, 0x190

    if-lt v2, v3, :cond_1c

    .line 323
    :try_start_3
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v3

    if-nez v3, :cond_1d

    new-instance v3, Ljava/io/ByteArrayInputStream;

    const/4 v7, 0x0

    new-array v8, v7, [B

    invoke-direct {v3, v8}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    check-cast v3, Ljava/io/InputStream;

    goto :goto_f

    .line 325
    :cond_1c
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    .line 321
    :cond_1d
    :goto_f
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_10

    .line 328
    :catch_0
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v3

    if-nez v3, :cond_1e

    new-instance v3, Ljava/io/ByteArrayInputStream;

    const/4 v7, 0x0

    new-array v8, v7, [B

    invoke-direct {v3, v8}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    check-cast v3, Ljava/io/InputStream;

    :cond_1e
    :goto_10
    if-eqz v10, :cond_1f

    .line 337
    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-string/jumbo v8, "toLowerCase(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_11

    :cond_1f
    const/4 v7, 0x0

    :goto_11
    const-string v8, ""

    if-nez v7, :cond_20

    move-object v7, v8

    .line 338
    :cond_20
    check-cast v7, Ljava/lang/CharSequence;

    const-string v11, "mpegurl"

    check-cast v11, Ljava/lang/CharSequence;

    const/4 v12, 0x2

    move-object/from16 p1, v8

    move/from16 p2, v9

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static {v7, v11, v9, v12, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_22

    .line 339
    const-string/jumbo v11, "text/"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v7, v11, v9, v12, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_22

    .line 340
    const-string v11, "json"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v7, v11, v9, v12, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_22

    .line 341
    const-string/jumbo v11, "xml"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v7, v11, v9, v12, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_22

    .line 342
    const-string v11, "javascript"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v7, v11, v9, v12, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_22

    .line 343
    const-string v11, "html"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v7, v11, v9, v12, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_22

    .line 344
    const-string/jumbo v11, "vtt"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v7, v11, v9, v12, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_22

    .line 345
    const-string/jumbo v11, "srt"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v7, v11, v9, v12, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_21

    goto :goto_12

    :cond_21
    const/4 v9, 0x0

    goto :goto_13

    :cond_22
    :goto_12
    const/4 v9, 0x1

    .line 347
    :goto_13
    move-object v7, v13

    check-cast v7, Ljava/lang/CharSequence;

    if-eqz v7, :cond_24

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_23

    goto :goto_14

    :cond_23
    const-string v11, "identity"

    const/4 v8, 0x1

    invoke-static {v13, v11, v8}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v11

    if-nez v11, :cond_24

    const/4 v8, 0x1

    goto :goto_15

    :cond_24
    :goto_14
    const/4 v8, 0x0

    :goto_15
    if-eqz v9, :cond_28

    if-nez v8, :cond_25

    if-eqz p2, :cond_28

    .line 351
    :cond_25
    new-instance v8, Ljava/io/PushbackInputStream;

    invoke-direct {v8, v3, v12}, Ljava/io/PushbackInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 352
    new-array v3, v12, [B

    .line 353
    invoke-virtual {v8, v3}, Ljava/io/PushbackInputStream;->read([B)I

    move-result v9

    const/4 v11, 0x0

    if-lez v9, :cond_26

    .line 355
    invoke-virtual {v8, v3, v11, v9}, Ljava/io/PushbackInputStream;->unread([BII)V

    :cond_26
    if-ne v9, v12, :cond_27

    .line 358
    aget-byte v9, v3, v11

    const/16 v11, 0x1f

    if-ne v9, v11, :cond_27

    const/4 v9, 0x1

    .line 359
    aget-byte v3, v3, v9

    const/16 v11, -0x75

    if-ne v3, v11, :cond_27

    if-eqz v13, :cond_27

    .line 361
    const-string v3, "gzip"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v7, v3, v9}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-ne v3, v9, :cond_27

    .line 362
    invoke-virtual {v1, v6}, Lokhttp3/Headers$Builder;->removeAll(Ljava/lang/String;)Lokhttp3/Headers$Builder;

    .line 363
    invoke-virtual {v1, v5}, Lokhttp3/Headers$Builder;->removeAll(Ljava/lang/String;)Lokhttp3/Headers$Builder;

    .line 365
    new-instance v3, Ljava/util/zip/GZIPInputStream;

    check-cast v8, Ljava/io/InputStream;

    invoke-direct {v3, v8}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    check-cast v3, Ljava/io/FilterInputStream;

    goto :goto_16

    .line 367
    :cond_27
    invoke-virtual {v1, v6}, Lokhttp3/Headers$Builder;->removeAll(Ljava/lang/String;)Lokhttp3/Headers$Builder;

    .line 368
    invoke-virtual {v1, v5}, Lokhttp3/Headers$Builder;->removeAll(Ljava/lang/String;)Lokhttp3/Headers$Builder;

    .line 370
    move-object v3, v8

    check-cast v3, Ljava/io/FilterInputStream;

    :goto_16
    check-cast v3, Ljava/io/InputStream;

    const-wide/16 v7, -0x1

    goto :goto_17

    :cond_28
    move-wide v7, v14

    .line 380
    :goto_17
    new-instance v5, Lcom/gunes/tv/CronetBridgeInterceptor$executeWithCronet$disconnectingStream$1;

    invoke-direct {v5, v3, v4}, Lcom/gunes/tv/CronetBridgeInterceptor$executeWithCronet$disconnectingStream$1;-><init>(Ljava/io/InputStream;Ljava/net/HttpURLConnection;)V

    if-eqz v10, :cond_29

    .line 390
    sget-object v3, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;

    invoke-virtual {v3, v10}, Lokhttp3/MediaType$Companion;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v13

    goto :goto_18

    :cond_29
    const/4 v13, 0x0

    .line 391
    :goto_18
    sget-object v3, Lokhttp3/ResponseBody;->Companion:Lokhttp3/ResponseBody$Companion;

    check-cast v5, Ljava/io/InputStream;

    invoke-static {v5}, Lokio/Okio;->source(Ljava/io/InputStream;)Lokio/Source;

    move-result-object v5

    invoke-static {v5}, Lokio/Okio;->buffer(Lokio/Source;)Lokio/BufferedSource;

    move-result-object v5

    invoke-virtual {v3, v5, v13, v7, v8}, Lokhttp3/ResponseBody$Companion;->create(Lokio/BufferedSource;Lokhttp3/MediaType;J)Lokhttp3/ResponseBody;

    move-result-object v3

    .line 393
    new-instance v5, Lokhttp3/Response$Builder;

    invoke-direct {v5}, Lokhttp3/Response$Builder;-><init>()V

    .line 394
    invoke-virtual {v5, v0}, Lokhttp3/Response$Builder;->request(Lokhttp3/Request;)Lokhttp3/Response$Builder;

    move-result-object v0

    .line 395
    sget-object v5, Lokhttp3/Protocol;->HTTP_2:Lokhttp3/Protocol;

    invoke-virtual {v0, v5}, Lokhttp3/Response$Builder;->protocol(Lokhttp3/Protocol;)Lokhttp3/Response$Builder;

    move-result-object v0

    .line 396
    invoke-virtual {v0, v2}, Lokhttp3/Response$Builder;->code(I)Lokhttp3/Response$Builder;

    move-result-object v0

    .line 397
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2a

    move-object/from16 v8, p1

    goto :goto_19

    :cond_2a
    move-object v8, v2

    :goto_19
    invoke-virtual {v0, v8}, Lokhttp3/Response$Builder;->message(Ljava/lang/String;)Lokhttp3/Response$Builder;

    move-result-object v0

    .line 398
    invoke-virtual {v1}, Lokhttp3/Headers$Builder;->build()Lokhttp3/Headers;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/Response$Builder;->headers(Lokhttp3/Headers;)Lokhttp3/Response$Builder;

    move-result-object v0

    .line 399
    invoke-virtual {v0, v3}, Lokhttp3/Response$Builder;->body(Lokhttp3/ResponseBody;)Lokhttp3/Response$Builder;

    move-result-object v0

    .line 400
    invoke-virtual {v0}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    move-result-object v0

    return-object v0

    .line 211
    :cond_2b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cronet execution thread interrupted"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static synthetic executeWithCronet$default(Lcom/gunes/tv/CronetBridgeInterceptor;Lorg/chromium/net/CronetEngine;Lokhttp3/Request;IILjava/util/concurrent/atomic/AtomicReference;ILjava/lang/Object;)Lokhttp3/Response;
    .locals 6

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    .line 199
    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/CronetBridgeInterceptor;->executeWithCronet(Lorg/chromium/net/CronetEngine;Lokhttp3/Request;IILjava/util/concurrent/atomic/AtomicReference;)Lokhttp3/Response;

    move-result-object p0

    return-object p0
.end method

.method private static final intercept$lambda$0(Lcom/gunes/tv/CronetBridgeInterceptor;Lorg/chromium/net/CronetEngine;Lokhttp3/Request;IILjava/util/concurrent/atomic/AtomicReference;)Lokhttp3/Response;
    .locals 0

    .line 170
    invoke-direct/range {p0 .. p5}, Lcom/gunes/tv/CronetBridgeInterceptor;->executeWithCronet(Lorg/chromium/net/CronetEngine;Lokhttp3/Request;IILjava/util/concurrent/atomic/AtomicReference;)Lokhttp3/Response;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public intercept(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
    .locals 21

    move-object/from16 v1, p1

    const-string v2, "<get-cronetBypassHosts>(...)"

    const-string v0, "chain"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 144
    invoke-interface {v1}, Lokhttp3/Interceptor$Chain;->request()Lokhttp3/Request;

    move-result-object v6

    .line 145
    invoke-virtual {v6}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v0

    .line 146
    invoke-virtual {v0}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    const-string/jumbo v3, "toLowerCase(...)"

    invoke-static {v10, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 150
    const-string v3, "127.0.0.1"

    invoke-static {v10, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    .line 151
    const-string v3, "localhost"

    invoke-static {v10, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    .line 152
    sget-object v3, Lcom/gunes/tv/CronetNetworkEngine;->INSTANCE:Lcom/gunes/tv/CronetNetworkEngine;

    invoke-virtual {v3}, Lcom/gunes/tv/CronetNetworkEngine;->getCronetBypassHosts()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/util/concurrent/ConcurrentHashMap$KeySetView;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    .line 153
    invoke-virtual {v0}, Lokhttp3/HttpUrl;->scheme()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Lcom/gunes/tv/AppHttpSecurityKt;->shouldBypassTlsValidation(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 154
    invoke-virtual {v6}, Lokhttp3/Request;->method()Ljava/lang/String;

    move-result-object v0

    const-string v3, "GET"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {v6}, Lokhttp3/Request;->method()Ljava/lang/String;

    move-result-object v0

    const-string v3, "HEAD"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {v6}, Lokhttp3/Request;->method()Ljava/lang/String;

    move-result-object v0

    const-string v3, "POST"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 159
    :cond_0
    sget-object v0, Lcom/gunes/tv/CronetNetworkEngine;->INSTANCE:Lcom/gunes/tv/CronetNetworkEngine;

    move-object/from16 v4, p0

    iget-object v3, v4, Lcom/gunes/tv/CronetBridgeInterceptor;->context:Landroid/content/Context;

    if-nez v3, :cond_1

    sget-object v3, Lcom/gunes/tv/GunesTvApp;->Companion:Lcom/gunes/tv/GunesTvApp$Companion;

    invoke-virtual {v3}, Lcom/gunes/tv/GunesTvApp$Companion;->getAppContext()Landroid/content/Context;

    move-result-object v3

    :cond_1
    invoke-virtual {v0, v3}, Lcom/gunes/tv/CronetNetworkEngine;->getOrCreateEngine(Landroid/content/Context;)Lorg/chromium/net/CronetEngine;

    move-result-object v5

    if-nez v5, :cond_2

    .line 160
    invoke-interface {v1, v6}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object v0

    return-object v0

    .line 162
    :cond_2
    invoke-interface {v1}, Lokhttp3/Interceptor$Chain;->connectTimeoutMillis()I

    move-result v0

    const/16 v3, 0xbb8

    invoke-static {v0, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v7

    .line 163
    invoke-interface {v1}, Lokhttp3/Interceptor$Chain;->readTimeoutMillis()I

    move-result v0

    const/16 v3, 0xfa0

    invoke-static {v0, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v8

    int-to-long v11, v7

    const-wide/16 v13, 0x7d0

    add-long v15, v11, v13

    const-wide/16 v17, 0xfa0

    const-wide/16 v19, 0x2710

    .line 166
    invoke-static/range {v15 .. v20}, Lkotlin/ranges/RangesKt;->coerceIn(JJJ)J

    move-result-wide v11

    .line 168
    new-instance v9, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v9}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    .line 169
    sget-object v0, Lcom/gunes/tv/CronetBridgeInterceptor;->cronetExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/gunes/tv/CronetBridgeInterceptor$$ExternalSyntheticLambda1;

    invoke-direct/range {v3 .. v9}, Lcom/gunes/tv/CronetBridgeInterceptor$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/CronetBridgeInterceptor;Lorg/chromium/net/CronetEngine;Lokhttp3/Request;IILjava/util/concurrent/atomic/AtomicReference;)V

    invoke-interface {v0, v3}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v0

    const/4 v3, 0x0

    .line 174
    :try_start_0
    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v11, v12, v4}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "get(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lokhttp3/Response;
    :try_end_0
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v4

    .line 190
    :catchall_0
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_3
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    :goto_0
    sget-object v0, Lcom/gunes/tv/CronetNetworkEngine;->INSTANCE:Lcom/gunes/tv/CronetNetworkEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/CronetNetworkEngine;->getCronetBypassHosts()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 195
    invoke-interface {v1, v6}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object v0

    return-object v0

    :catch_0
    move-exception v0

    .line 182
    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object v4

    if-nez v4, :cond_4

    check-cast v0, Ljava/lang/Throwable;

    .line 183
    :cond_4
    :try_start_2
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_5
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    :goto_1
    sget-object v0, Lcom/gunes/tv/CronetNetworkEngine;->INSTANCE:Lcom/gunes/tv/CronetNetworkEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/CronetNetworkEngine;->getCronetBypassHosts()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 188
    invoke-interface {v1, v6}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object v0

    return-object v0

    :catch_1
    const/4 v4, 0x1

    .line 176
    invoke-interface {v0, v4}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 177
    :try_start_3
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_6
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    :goto_2
    sget-object v0, Lcom/gunes/tv/CronetNetworkEngine;->INSTANCE:Lcom/gunes/tv/CronetNetworkEngine;

    invoke-virtual {v0}, Lcom/gunes/tv/CronetNetworkEngine;->getCronetBypassHosts()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 179
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u23f1\ufe0f Cronet zaman a\u015f\u0131m\u0131na u\u011frad\u0131 ("

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "ms, host="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "), OkHttp\'ye devrediliyor"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "CronetBridge"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    invoke-interface {v1, v6}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object v0

    return-object v0

    .line 156
    :cond_7
    :goto_3
    invoke-interface {v1, v6}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object v0

    return-object v0
.end method
