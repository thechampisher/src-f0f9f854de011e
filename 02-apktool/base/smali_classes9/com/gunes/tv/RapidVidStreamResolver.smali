.class public final Lcom/gunes/tv/RapidVidStreamResolver;
.super Ljava/lang/Object;
.source "IframeResolverPipeline.kt"

# interfaces
.implements Lcom/gunes/tv/NativeStreamResolver;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0000\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0005H\u0016J&\u0010\u000b\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\n\u001a\u00020\u00052\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u000eH\u0016R\u0014\u0010\u0004\u001a\u00020\u0005X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/gunes/tv/RapidVidStreamResolver;",
        "Lcom/gunes/tv/NativeStreamResolver;",
        "<init>",
        "()V",
        "id",
        "",
        "getId",
        "()Ljava/lang/String;",
        "canHandle",
        "",
        "url",
        "resolveSync",
        "Lcom/gunes/tv/ResolvedStreamCandidate;",
        "initialHeaders",
        "",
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

.field public static final INSTANCE:Lcom/gunes/tv/RapidVidStreamResolver;

.field private static final id:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/RapidVidStreamResolver;

    invoke-direct {v0}, Lcom/gunes/tv/RapidVidStreamResolver;-><init>()V

    sput-object v0, Lcom/gunes/tv/RapidVidStreamResolver;->INSTANCE:Lcom/gunes/tv/RapidVidStreamResolver;

    .line 43
    const-string v0, "NATIVE_RAPIDVID"

    sput-object v0, Lcom/gunes/tv/RapidVidStreamResolver;->id:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public canHandle(Ljava/lang/String;)Z
    .locals 1

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    sget-object v0, Lcom/gunes/tv/RapidVidResolver;->INSTANCE:Lcom/gunes/tv/RapidVidResolver;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/RapidVidResolver;->isRapidVidUrl(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/gunes/tv/RapidVidResolver;->INSTANCE:Lcom/gunes/tv/RapidVidResolver;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/RapidVidResolver;->isFullHdFilmIzleseneUrl(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 43
    sget-object v0, Lcom/gunes/tv/RapidVidStreamResolver;->id:Ljava/lang/String;

    return-object v0
.end method

.method public resolveSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gunes/tv/ResolvedStreamCandidate;"
        }
    .end annotation

    move-object/from16 v3, p1

    move-object/from16 v2, p2

    const-string v0, "User-Agent"

    const-string/jumbo v1, "url"

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "initialHeaders"

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    sget-object v1, Lcom/gunes/tv/RapidVidResolver;->INSTANCE:Lcom/gunes/tv/RapidVidResolver;

    invoke-virtual {v1, v3}, Lcom/gunes/tv/RapidVidResolver;->isFullHdFilmIzleseneUrl(Ljava/lang/String;)Z

    move-result v1

    const-string v4, "://"

    const-string v5, "https://rapidvid.org"

    const-string v6, "/"

    const/4 v7, 0x0

    if-eqz v1, :cond_a

    .line 50
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v1, p0

    check-cast v1, Lcom/gunes/tv/RapidVidStreamResolver;

    .line 51
    new-instance v1, Lokhttp3/Request$Builder;

    invoke-direct {v1}, Lokhttp3/Request$Builder;-><init>()V

    .line 52
    invoke-virtual {v1, v3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 53
    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-nez v8, :cond_0

    const-string v8, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"

    :cond_0
    invoke-virtual {v1, v0, v8}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 54
    const-string v1, "Accept"

    const-string/jumbo v8, "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8"

    invoke-virtual {v0, v1, v8}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 55
    const-string v1, "Accept-Language"

    const-string/jumbo v8, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7"

    invoke-virtual {v0, v1, v8}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 56
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 57
    sget-object v1, Lcom/gunes/tv/ConfiguredDataSourceFactory;->Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    invoke-virtual {v1}, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v1

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v0, v1

    check-cast v0, Lokhttp3/Response;

    .line 58
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v8

    if-nez v8, :cond_1

    move-object v0, v7

    goto :goto_1

    .line 59
    :cond_1
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    move-object v0, v7

    :goto_0
    if-nez v0, :cond_3

    const-string v0, ""

    .line 60
    :cond_3
    sget-object v8, Lcom/gunes/tv/RapidVidResolver;->INSTANCE:Lcom/gunes/tv/RapidVidResolver;

    invoke-virtual {v8, v0}, Lcom/gunes/tv/RapidVidResolver;->extractScxIframeUrlFromHtml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 57
    :goto_1
    :try_start_2
    invoke-static {v1, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 50
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v8, v0

    .line 57
    :try_start_3
    throw v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-static {v1, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    .line 50
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 62
    :goto_2
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    move-object v0, v7

    :cond_4
    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_5

    return-object v7

    .line 64
    :cond_5
    sget-object v1, Lcom/gunes/tv/RapidVidResolver;->INSTANCE:Lcom/gunes/tv/RapidVidResolver;

    invoke-virtual {v1, v0}, Lcom/gunes/tv/RapidVidResolver;->isRapidVidUrl(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 65
    sget-object v1, Lcom/gunes/tv/RapidVidResolver;->INSTANCE:Lcom/gunes/tv/RapidVidResolver;

    invoke-virtual {v1, v0, v3}, Lcom/gunes/tv/RapidVidResolver;->resolveSync(Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/RapidVidResolver$ResolvedMedia;

    move-result-object v1

    if-nez v1, :cond_6

    return-object v7

    .line 66
    :cond_6
    :try_start_5
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v2, p0

    check-cast v2, Lcom/gunes/tv/RapidVidStreamResolver;

    .line 67
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 68
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 66
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 69
    :goto_3
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    goto :goto_4

    :cond_7
    move-object v7, v0

    :goto_4
    check-cast v7, Ljava/lang/String;

    if-nez v7, :cond_8

    goto :goto_5

    :cond_8
    move-object v5, v7

    .line 70
    :goto_5
    new-instance v7, Lcom/gunes/tv/ResolvedStreamCandidate;

    .line 71
    invoke-virtual {v1}, Lcom/gunes/tv/RapidVidResolver$ResolvedMedia;->getStreamUrl()Ljava/lang/String;

    move-result-object v8

    .line 72
    invoke-virtual {v1}, Lcom/gunes/tv/RapidVidResolver$ResolvedMedia;->getHeaders()Ljava/util/Map;

    move-result-object v9

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 74
    sget-object v11, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    .line 75
    invoke-virtual {v1}, Lcom/gunes/tv/RapidVidResolver$ResolvedMedia;->getSubtitles()Ljava/util/List;

    move-result-object v12

    .line 76
    invoke-virtual/range {p0 .. p0}, Lcom/gunes/tv/RapidVidStreamResolver;->getId()Ljava/lang/String;

    move-result-object v13

    const/16 v15, 0x40

    const/16 v16, 0x0

    const/4 v14, 0x0

    .line 70
    invoke-direct/range {v7 .. v16}, Lcom/gunes/tv/ResolvedStreamCandidate;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v7

    :cond_9
    move-object v7, v0

    .line 79
    new-instance v0, Lcom/gunes/tv/ResolvedStreamCandidate;

    .line 83
    invoke-virtual/range {p0 .. p0}, Lcom/gunes/tv/RapidVidStreamResolver;->getId()Ljava/lang/String;

    move-result-object v6

    const/16 v8, 0x18

    const/4 v9, 0x0

    .line 79
    const-string v1, ""

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/ResolvedStreamCandidate;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    .line 88
    :cond_a
    const-string v0, "Referer"

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_b

    const-string v0, "https://www.fullhdfilmizlesene.now/"

    .line 89
    :cond_b
    sget-object v1, Lcom/gunes/tv/RapidVidResolver;->INSTANCE:Lcom/gunes/tv/RapidVidResolver;

    invoke-virtual {v1, v3, v0}, Lcom/gunes/tv/RapidVidResolver;->resolveSync(Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/RapidVidResolver$ResolvedMedia;

    move-result-object v1

    if-nez v1, :cond_c

    return-object v7

    .line 90
    :cond_c
    :try_start_6
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/gunes/tv/RapidVidStreamResolver;

    .line 91
    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 92
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 90
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_6

    :catchall_4
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 93
    :goto_6
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    goto :goto_7

    :cond_d
    move-object v7, v0

    :goto_7
    check-cast v7, Ljava/lang/String;

    if-nez v7, :cond_e

    goto :goto_8

    :cond_e
    move-object v5, v7

    .line 94
    :goto_8
    new-instance v7, Lcom/gunes/tv/ResolvedStreamCandidate;

    .line 95
    invoke-virtual {v1}, Lcom/gunes/tv/RapidVidResolver$ResolvedMedia;->getStreamUrl()Ljava/lang/String;

    move-result-object v8

    .line 96
    invoke-virtual {v1}, Lcom/gunes/tv/RapidVidResolver$ResolvedMedia;->getHeaders()Ljava/util/Map;

    move-result-object v9

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 98
    sget-object v11, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    .line 99
    invoke-virtual {v1}, Lcom/gunes/tv/RapidVidResolver$ResolvedMedia;->getSubtitles()Ljava/util/List;

    move-result-object v12

    .line 100
    invoke-virtual/range {p0 .. p0}, Lcom/gunes/tv/RapidVidStreamResolver;->getId()Ljava/lang/String;

    move-result-object v13

    const/16 v15, 0x40

    const/16 v16, 0x0

    const/4 v14, 0x0

    .line 94
    invoke-direct/range {v7 .. v16}, Lcom/gunes/tv/ResolvedStreamCandidate;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v7
.end method
