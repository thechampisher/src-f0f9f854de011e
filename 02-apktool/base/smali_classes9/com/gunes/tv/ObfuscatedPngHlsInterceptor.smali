.class public final Lcom/gunes/tv/ObfuscatedPngHlsInterceptor;
.super Ljava/lang/Object;
.source "ObfuscatedPngHlsInterceptor.kt"

# interfaces
.implements Lokhttp3/Interceptor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/ObfuscatedPngHlsInterceptor$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0007\u0018\u0000 \u00082\u00020\u0001:\u0001\u0008B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/gunes/tv/ObfuscatedPngHlsInterceptor;",
        "Lokhttp3/Interceptor;",
        "<init>",
        "()V",
        "intercept",
        "Lokhttp3/Response;",
        "chain",
        "Lokhttp3/Interceptor$Chain;",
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
.field public static final $stable:I = 0x0

.field public static final Companion:Lcom/gunes/tv/ObfuscatedPngHlsInterceptor$Companion;

.field private static final MPEG_TS_MEDIA_TYPE:Lokhttp3/MediaType;

.field private static final TAG:Ljava/lang/String; = "ObfuscatedPngHls"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/gunes/tv/ObfuscatedPngHlsInterceptor$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gunes/tv/ObfuscatedPngHlsInterceptor$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/gunes/tv/ObfuscatedPngHlsInterceptor;->Companion:Lcom/gunes/tv/ObfuscatedPngHlsInterceptor$Companion;

    .line 21
    sget-object v0, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;

    const-string/jumbo v1, "video/mp2t"

    invoke-virtual {v0, v1}, Lokhttp3/MediaType$Companion;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/ObfuscatedPngHlsInterceptor;->MPEG_TS_MEDIA_TYPE:Lokhttp3/MediaType;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public intercept(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
    .locals 16

    move-object/from16 v0, p1

    const-string v1, "chain"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    invoke-interface {v0}, Lokhttp3/Interceptor$Chain;->request()Lokhttp3/Request;

    move-result-object v1

    .line 26
    invoke-virtual {v1}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/HttpUrl;->host()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "toLowerCase(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    const-string v4, "127.0.0.1"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_17

    const-string v4, "localhost"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_6

    .line 31
    :cond_0
    invoke-virtual {v1}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v2

    .line 32
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    check-cast v4, Ljava/lang/CharSequence;

    const-string v5, ".image"

    check-cast v5, Ljava/lang/CharSequence;

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static {v4, v5, v6, v7, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    const/4 v9, 0x1

    if-nez v5, :cond_2

    .line 34
    const-string v5, ".png"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v4, v5, v6, v7, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 35
    const-string v5, ".webp"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v4, v5, v6, v7, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 36
    const-string/jumbo v5, "tiktokcdn.com"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v4, v5, v6, v7, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 37
    const-string v5, "ibyteimg.com"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v4, v5, v6, v7, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_1
    move v4, v6

    goto :goto_1

    :cond_2
    :goto_0
    move v4, v9

    .line 41
    :goto_1
    const-string v5, "Content-Length"

    const-string v10, "Range"

    const-string/jumbo v11, "video/mp2t"

    const-string v12, "Content-Type"

    if-eqz v4, :cond_3

    invoke-virtual {v1, v10}, Lokhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_3

    .line 42
    sget-object v13, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    const-wide/16 v14, 0x9c4

    invoke-virtual {v13, v2, v14, v15}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->awaitInFlightOrGet(Ljava/lang/String;J)Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;

    move-result-object v13

    if-eqz v13, :cond_3

    .line 43
    new-instance v0, Lokhttp3/Response$Builder;

    invoke-direct {v0}, Lokhttp3/Response$Builder;-><init>()V

    .line 44
    invoke-virtual {v0, v1}, Lokhttp3/Response$Builder;->request(Lokhttp3/Request;)Lokhttp3/Response$Builder;

    move-result-object v0

    .line 45
    sget-object v1, Lokhttp3/Protocol;->HTTP_1_1:Lokhttp3/Protocol;

    invoke-virtual {v0, v1}, Lokhttp3/Response$Builder;->protocol(Lokhttp3/Protocol;)Lokhttp3/Response$Builder;

    move-result-object v0

    const/16 v1, 0xc8

    .line 46
    invoke-virtual {v0, v1}, Lokhttp3/Response$Builder;->code(I)Lokhttp3/Response$Builder;

    move-result-object v0

    .line 47
    const-string v1, "OK (SharedPlaybackSegmentCache)"

    invoke-virtual {v0, v1}, Lokhttp3/Response$Builder;->message(Ljava/lang/String;)Lokhttp3/Response$Builder;

    move-result-object v0

    .line 48
    sget-object v1, Lokhttp3/ResponseBody;->Companion:Lokhttp3/ResponseBody$Companion;

    invoke-virtual {v13}, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->getData()[B

    move-result-object v2

    sget-object v3, Lcom/gunes/tv/ObfuscatedPngHlsInterceptor;->MPEG_TS_MEDIA_TYPE:Lokhttp3/MediaType;

    invoke-virtual {v1, v2, v3}, Lokhttp3/ResponseBody$Companion;->create([BLokhttp3/MediaType;)Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/Response$Builder;->body(Lokhttp3/ResponseBody;)Lokhttp3/Response$Builder;

    move-result-object v0

    .line 49
    invoke-virtual {v0, v12, v11}, Lokhttp3/Response$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Response$Builder;

    move-result-object v0

    .line 50
    invoke-virtual {v13}, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->getData()[B

    move-result-object v1

    array-length v1, v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v5, v1}, Lokhttp3/Response$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Response$Builder;

    move-result-object v0

    .line 51
    invoke-virtual {v0}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    move-result-object v0

    return-object v0

    :cond_3
    if-eqz v4, :cond_4

    .line 55
    invoke-virtual {v1, v10}, Lokhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_4

    .line 56
    sget-object v13, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v13, v2}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->beginInFlight(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_4

    goto :goto_2

    :cond_4
    move v9, v6

    .line 59
    :goto_2
    :try_start_0
    invoke-interface {v0, v1}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object v0

    .line 61
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v13, :cond_5

    if-eqz v9, :cond_10

    .line 133
    sget-object v1, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->endInFlight(Ljava/lang/String;)V

    return-object v0

    .line 65
    :cond_5
    :try_start_1
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v13, :cond_6

    if-eqz v9, :cond_10

    .line 133
    sget-object v1, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->endInFlight(Ljava/lang/String;)V

    return-object v0

    .line 66
    :cond_6
    :try_start_2
    invoke-static {v0, v12, v8, v7, v8}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_7

    sget-object v15, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v14, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_3

    :cond_7
    move-object v14, v8

    :goto_3
    if-nez v14, :cond_8

    const-string v14, ""

    :cond_8
    if-nez v4, :cond_a

    .line 69
    move-object v3, v14

    check-cast v3, Ljava/lang/CharSequence;

    const-string v4, "image"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v3, v4, v6, v7, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    .line 70
    check-cast v14, Ljava/lang/CharSequence;

    const-string v3, "octet-stream"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v14, v3, v6, v7, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v3, :cond_9

    goto :goto_4

    :cond_9
    if-eqz v9, :cond_10

    .line 133
    sget-object v1, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->endInFlight(Ljava/lang/String;)V

    return-object v0

    .line 76
    :cond_a
    :goto_4
    :try_start_3
    invoke-virtual {v13}, Lokhttp3/ResponseBody;->source()Lokio/BufferedSource;

    move-result-object v3

    const-wide/16 v14, 0xc

    .line 78
    invoke-interface {v3, v14, v15}, Lokio/BufferedSource;->request(J)Z

    move-result v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v4, :cond_b

    if-eqz v9, :cond_10

    .line 133
    sget-object v1, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->endInFlight(Ljava/lang/String;)V

    return-object v0

    .line 82
    :cond_b
    :try_start_4
    invoke-interface {v3}, Lokio/BufferedSource;->getBuffer()Lokio/Buffer;

    move-result-object v4

    const/16 v14, 0xc

    invoke-virtual {v4, v14}, Lokio/Buffer;->snapshot(I)Lokio/ByteString;

    move-result-object v4

    invoke-virtual {v4}, Lokio/ByteString;->toByteArray()[B

    move-result-object v4

    .line 90
    array-length v14, v4

    const/4 v15, 0x4

    if-lt v14, v15, :cond_e

    aget-byte v14, v4, v6

    const/16 v15, 0x47

    if-ne v14, v15, :cond_e

    const-wide/16 v6, 0xbd

    .line 91
    invoke-interface {v3, v6, v7}, Lokio/BufferedSource;->request(J)Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-interface {v3}, Lokio/BufferedSource;->getBuffer()Lokio/Buffer;

    move-result-object v3

    const-wide/16 v6, 0xbc

    invoke-virtual {v3, v6, v7}, Lokio/Buffer;->getByte(J)B

    move-result v3

    if-ne v3, v15, :cond_e

    .line 93
    :cond_c
    invoke-virtual {v0}, Lokhttp3/Response;->newBuilder()Lokhttp3/Response$Builder;

    move-result-object v0

    .line 94
    invoke-virtual {v0, v12, v11}, Lokhttp3/Response$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Response$Builder;

    move-result-object v0

    .line 95
    invoke-virtual {v0}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v9, :cond_d

    .line 133
    sget-object v1, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->endInFlight(Ljava/lang/String;)V

    :cond_d
    return-object v0

    .line 99
    :cond_e
    :try_start_5
    sget-object v3, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->INSTANCE:Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;

    const/4 v6, 0x2

    const/4 v14, 0x0

    invoke-static {v3, v4, v14, v6, v8}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->isPngSignature$default(Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;[BIILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    .line 100
    sget-object v3, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->INSTANCE:Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;

    invoke-virtual {v3, v4}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->isWebpSignature([B)Z

    move-result v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz v3, :cond_f

    goto :goto_5

    :cond_f
    if-eqz v9, :cond_10

    .line 133
    sget-object v1, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->endInFlight(Ljava/lang/String;)V

    :cond_10
    return-object v0

    .line 107
    :cond_11
    :goto_5
    :try_start_6
    invoke-virtual {v13}, Lokhttp3/ResponseBody;->bytes()[B

    move-result-object v3

    .line 108
    sget-object v4, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->INSTANCE:Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;

    invoke-virtual {v4, v3}, Lcom/gunes/tv/ObfuscatedPngHlsDecryptor;->tryDecryptMediaSegment([B)[B

    move-result-object v4

    if-eqz v4, :cond_14

    .line 111
    invoke-virtual {v1, v10}, Lokhttp3/Request;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_12

    .line 112
    sget-object v1, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v1, v2, v4, v11}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->putSegment(Ljava/lang/String;[BLjava/lang/String;)V

    .line 120
    :cond_12
    invoke-virtual {v0}, Lokhttp3/Response;->newBuilder()Lokhttp3/Response$Builder;

    move-result-object v0

    .line 121
    sget-object v1, Lokhttp3/ResponseBody;->Companion:Lokhttp3/ResponseBody$Companion;

    sget-object v3, Lcom/gunes/tv/ObfuscatedPngHlsInterceptor;->MPEG_TS_MEDIA_TYPE:Lokhttp3/MediaType;

    invoke-virtual {v1, v4, v3}, Lokhttp3/ResponseBody$Companion;->create([BLokhttp3/MediaType;)Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/Response$Builder;->body(Lokhttp3/ResponseBody;)Lokhttp3/Response$Builder;

    move-result-object v0

    .line 122
    invoke-virtual {v0, v12, v11}, Lokhttp3/Response$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Response$Builder;

    move-result-object v0

    .line 123
    array-length v1, v4

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v5, v1}, Lokhttp3/Response$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Response$Builder;

    move-result-object v0

    .line 124
    invoke-virtual {v0}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-eqz v9, :cond_13

    .line 133
    sget-object v1, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->endInFlight(Ljava/lang/String;)V

    :cond_13
    return-object v0

    .line 128
    :cond_14
    :try_start_7
    invoke-virtual {v0}, Lokhttp3/Response;->newBuilder()Lokhttp3/Response$Builder;

    move-result-object v0

    .line 129
    sget-object v1, Lokhttp3/ResponseBody;->Companion:Lokhttp3/ResponseBody$Companion;

    invoke-virtual {v13}, Lokhttp3/ResponseBody;->contentType()Lokhttp3/MediaType;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lokhttp3/ResponseBody$Companion;->create([BLokhttp3/MediaType;)Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/Response$Builder;->body(Lokhttp3/ResponseBody;)Lokhttp3/Response$Builder;

    move-result-object v0

    .line 130
    invoke-virtual {v0}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    if-eqz v9, :cond_15

    .line 133
    sget-object v1, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->endInFlight(Ljava/lang/String;)V

    :cond_15
    return-object v0

    :catchall_0
    move-exception v0

    if-eqz v9, :cond_16

    sget-object v1, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v1, v2}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->endInFlight(Ljava/lang/String;)V

    :cond_16
    throw v0

    .line 28
    :cond_17
    :goto_6
    invoke-interface {v0, v1}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object v0

    return-object v0
.end method
