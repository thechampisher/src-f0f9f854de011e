.class public final Lcom/gunes/tv/MainActivityM3u8VodKt;
.super Ljava/lang/Object;
.source "MainActivityM3u8Vod.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivityM3u8Vod.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityM3u8Vod.kt\ncom/gunes/tv/MainActivityM3u8VodKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,313:1\n1#2:314\n1869#3,2:315\n*S KotlinDebug\n*F\n+ 1 MainActivityM3u8Vod.kt\ncom/gunes/tv/MainActivityM3u8VodKt\n*L\n157#1:315,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\\\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u001a\u0016\u0010\u0002\u001a\u0004\u0018\u00010\u0003*\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003H\u0002\u001a(\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00012\u0006\u0010\u0008\u001a\u00020\u00032\u0006\u0010\t\u001a\u00020\u00032\u0006\u0010\n\u001a\u00020\u000bH\u0002\u001a.\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0007\u001a\u00020\u00012\u0006\u0010\u0010\u001a\u00020\u00112\u000c\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0013H\u0002\u001a\u0010\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0017H\u0002\u001a\u0018\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u00032\u0006\u0010\u001b\u001a\u00020\u001cH\u0002\u001a\"\u0010\u001d\u001a\u00020\u001e*\u00020\u001f2\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0010\u001a\u00020\u0011H\u0081@\u00a2\u0006\u0002\u0010 \u001a\u0019\u0010!\u001a\u0004\u0018\u00010\u000b2\u0008\u0010\"\u001a\u0004\u0018\u00010\u0003H\u0000\u00a2\u0006\u0002\u0010#\u001a\u0019\u0010$\u001a\u0004\u0018\u00010\u000b2\u0008\u0010\"\u001a\u0004\u0018\u00010\u0003H\u0000\u00a2\u0006\u0002\u0010#\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006%"
    }
    d2 = {
        "M3U8_VOD_BATCH_SIZE",
        "",
        "extractM3u8Value",
        "",
        "key",
        "buildM3u8VodItem",
        "Lcom/gunes/tv/VodItem;",
        "sourceId",
        "extinfLine",
        "urlLine",
        "addedTimestamp",
        "",
        "parseAndInsertM3u8VodStreaming",
        "Lcom/gunes/tv/M3u8VodStreamParseResult;",
        "reader",
        "Ljava/io/BufferedReader;",
        "dao",
        "Lcom/gunes/tv/VodDao;",
        "existingStreamIds",
        "",
        "buildM3u8VodRequest",
        "Lokhttp3/Request;",
        "source",
        "Lcom/gunes/tv/VodSource;",
        "logM3u8VodResponse",
        "",
        "url",
        "response",
        "Lokhttp3/Response;",
        "fetchM3u8Vod",
        "",
        "Lcom/gunes/tv/MainActivity;",
        "(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "parseTurkishDate",
        "dateStr",
        "(Ljava/lang/String;)Ljava/lang/Long;",
        "parseAddedDate",
        "app_release"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final M3U8_VOD_BATCH_SIZE:I = 0x1f4


# direct methods
.method public static final synthetic access$buildM3u8VodRequest(Lcom/gunes/tv/VodSource;)Lokhttp3/Request;
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/gunes/tv/MainActivityM3u8VodKt;->buildM3u8VodRequest(Lcom/gunes/tv/VodSource;)Lokhttp3/Request;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$logM3u8VodResponse(Ljava/lang/String;Lokhttp3/Response;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/gunes/tv/MainActivityM3u8VodKt;->logM3u8VodResponse(Ljava/lang/String;Lokhttp3/Response;)V

    return-void
.end method

.method public static final synthetic access$parseAndInsertM3u8VodStreaming(Ljava/io/BufferedReader;ILcom/gunes/tv/VodDao;Ljava/util/Set;)Lcom/gunes/tv/M3u8VodStreamParseResult;
    .locals 0

    .line 1
    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/MainActivityM3u8VodKt;->parseAndInsertM3u8VodStreaming(Ljava/io/BufferedReader;ILcom/gunes/tv/VodDao;Ljava/util/Set;)Lcom/gunes/tv/M3u8VodStreamParseResult;

    move-result-object p0

    return-object p0
.end method

.method private static final buildM3u8VodItem(ILjava/lang/String;Ljava/lang/String;J)Lcom/gunes/tv/VodItem;
    .locals 23

    move-object/from16 v0, p1

    move-object/from16 v10, p2

    .line 37
    const-string/jumbo v1, "tvg-name"

    invoke-static {v0, v1}, Lcom/gunes/tv/MainActivityM3u8VodKt;->extractM3u8Value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 38
    const-string/jumbo v2, "tvg-logo"

    invoke-static {v0, v2}, Lcom/gunes/tv/MainActivityM3u8VodKt;->extractM3u8Value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 39
    const-string/jumbo v2, "tvg-imdb"

    invoke-static {v0, v2}, Lcom/gunes/tv/MainActivityM3u8VodKt;->extractM3u8Value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    const-string v2, "imdb-id"

    invoke-static {v0, v2}, Lcom/gunes/tv/MainActivityM3u8VodKt;->extractM3u8Value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 40
    :cond_0
    const-string/jumbo v3, "tvg-tmdb"

    invoke-static {v0, v3}, Lcom/gunes/tv/MainActivityM3u8VodKt;->extractM3u8Value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1

    .line 41
    const-string/jumbo v3, "tmdb-id"

    invoke-static {v0, v3}, Lcom/gunes/tv/MainActivityM3u8VodKt;->extractM3u8Value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1

    .line 42
    const-string/jumbo v3, "tmdb"

    invoke-static {v0, v3}, Lcom/gunes/tv/MainActivityM3u8VodKt;->extractM3u8Value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_1
    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v2, :cond_5

    .line 43
    move-object v2, v3

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_3

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    move v2, v4

    :goto_1
    if-nez v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v7, "tmdb_"

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_4
    move-object v2, v5

    :cond_5
    :goto_2
    move-object/from16 v19, v2

    .line 44
    const-string v2, "group-title"

    invoke-static {v0, v2}, Lcom/gunes/tv/MainActivityM3u8VodKt;->extractM3u8Value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_6

    const-string v2, "Di\u011fer"

    .line 45
    :cond_6
    move-object v11, v0

    check-cast v11, Ljava/lang/CharSequence;

    const/4 v15, 0x6

    const/16 v16, 0x0

    const/16 v12, 0x2c

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v11 .. v16}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v3

    const/4 v7, -0x1

    if-eq v3, v7, :cond_7

    .line 46
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v3, v4

    if-le v7, v3, :cond_7

    .line 47
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v3, "substring(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_7
    move-object v0, v5

    :goto_3
    if-eqz v0, :cond_9

    .line 51
    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_8

    goto :goto_4

    :cond_8
    move-object v0, v5

    :goto_4
    if-nez v0, :cond_c

    :cond_9
    if-eqz v1, :cond_b

    .line 52
    move-object v0, v1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_a

    goto :goto_5

    :cond_a
    move-object v1, v5

    :goto_5
    move-object v0, v1

    goto :goto_6

    :cond_b
    move-object v0, v5

    :goto_6
    if-nez v0, :cond_c

    .line 53
    const-string v0, "Isimsiz Kanal"

    .line 54
    :cond_c
    invoke-static {v2}, Lcom/gunes/tv/VodStreamIdsKt;->normalizeVodCategory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 55
    invoke-static {v10, v8}, Lcom/gunes/tv/VodStreamIdsKt;->buildM3u8VodStreamId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 60
    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/16 v1, 0x2e

    const/4 v2, 0x2

    .line 67
    invoke-static {v10, v1, v5, v2, v5}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v7, 0x4

    if-gt v2, v7, :cond_d

    move-object v11, v1

    goto :goto_7

    :cond_d
    move-object v11, v5

    :goto_7
    move-object v5, v0

    .line 57
    new-instance v0, Lcom/gunes/tv/VodItem;

    const v21, 0x5f001

    const/16 v22, 0x0

    const/4 v1, 0x0

    const-string v7, "movie"

    const-string v9, "M3U8 kaynagindan eklendi."

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x0

    move/from16 v2, p0

    move-wide/from16 v12, p3

    invoke-direct/range {v0 .. v22}, Lcom/gunes/tv/VodItem;-><init>(IILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method private static final buildM3u8VodRequest(Lcom/gunes/tv/VodSource;)Lokhttp3/Request;
    .locals 4

    .line 139
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {p0}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 141
    invoke-virtual {p0}, Lcom/gunes/tv/VodSource;->getUserAgent()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    if-eqz v1, :cond_1

    const-string v3, "User-Agent"

    invoke-virtual {v0, v3, v1}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 142
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/VodSource;->getReferer()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    move-object v1, v2

    :goto_1
    if-eqz v1, :cond_3

    const-string v3, "Referer"

    invoke-virtual {v0, v3, v1}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 143
    :cond_3
    invoke-virtual {p0}, Lcom/gunes/tv/VodSource;->getOrigin()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5

    move-object v1, p0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    move-object v2, p0

    :cond_4
    if-eqz v2, :cond_5

    const-string p0, "Origin"

    invoke-virtual {v0, p0, v2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 145
    :cond_5
    const-string p0, "Accept"

    const-string v1, "*/*"

    invoke-virtual {v0, p0, v1}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 146
    const-string p0, "Accept-Language"

    const-string v1, "en-US,en;q=0.5"

    invoke-virtual {v0, p0, v1}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 147
    const-string p0, "Cache-Control"

    const-string v1, "no-cache"

    invoke-virtual {v0, p0, v1}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 148
    const-string p0, "Pragma"

    invoke-virtual {v0, p0, v1}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 150
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p0

    return-object p0
.end method

.method private static final extractM3u8Value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 27
    new-instance v0, Lkotlin/text/Regex;

    sget-object v1, Lkotlin/text/Regex;->Companion:Lkotlin/text/Regex$Companion;

    invoke-virtual {v1, p1}, Lkotlin/text/Regex$Companion;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\\s*=\\s*\"([^\"]*)\""

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    .line 28
    check-cast p0, Ljava/lang/CharSequence;

    const/4 p1, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {v0, p0, p1, v1, v2}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v2
.end method

.method public static final fetchM3u8Vod(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MainActivity;",
            "Lcom/gunes/tv/VodSource;",
            "Lcom/gunes/tv/VodDao;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    instance-of v3, v2, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;

    iget v4, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_0

    iget v2, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;

    invoke-direct {v3, v2}, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;-><init>(Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 163
    iget v5, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->label:I

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eqz v5, :cond_4

    if-eq v5, v8, :cond_3

    if-eq v5, v7, :cond_2

    if-ne v5, v6, :cond_1

    iget v0, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->I$0:I

    :goto_1
    iget-object v0, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->L$2:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodDao;

    iget-object v0, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodSource;

    iget-object v0, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/MainActivity;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    return-object v2

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v0, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->I$0:I

    iget-object v0, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->L$3:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodSource;

    goto :goto_1

    :cond_3
    iget v0, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->I$0:I

    iget-object v1, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->L$3:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/VodSource;

    iget-object v5, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->L$2:Ljava/lang/Object;

    check-cast v5, Lcom/gunes/tv/VodDao;

    iget-object v6, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->L$1:Ljava/lang/Object;

    check-cast v6, Lcom/gunes/tv/VodSource;

    iget-object v8, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->L$0:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/MainActivity;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, v5

    move-object v5, v1

    move-object v1, v2

    move v2, v0

    move-object v0, v8

    goto/16 :goto_4

    :cond_4
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 164
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v2

    const-string v5, ".json"

    invoke-static {v2, v5, v8}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_6

    .line 165
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    const-string v5, ".json?"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v2, v5, v8}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_2

    :cond_5
    const/4 v2, 0x0

    goto :goto_3

    :cond_6
    :goto_2
    move v2, v8

    :goto_3
    if-eqz v2, :cond_9

    .line 167
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v9, "URL uzant\u0131s\u0131 JSON tespit edildi, DIZIPAL olarak g\u00fcncelleniyor (sourceId="

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "M3u8Vod"

    invoke-static {v6, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    sget-object v12, Lcom/gunes/tv/VodSource$SourceType;->DIZIPAL:Lcom/gunes/tv/VodSource$SourceType;

    const/16 v22, 0xffb

    const/16 v23, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v9, p1

    invoke-static/range {v9 .. v23}, Lcom/gunes/tv/VodSource;->copy$default(Lcom/gunes/tv/VodSource;ILjava/lang/String;Lcom/gunes/tv/VodSource$SourceType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/VodSource;

    move-result-object v5

    .line 169
    iput-object v0, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->L$0:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->L$1:Ljava/lang/Object;

    iput-object v1, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->L$2:Ljava/lang/Object;

    iput-object v5, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->L$3:Ljava/lang/Object;

    iput v2, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->I$0:I

    iput v8, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->label:I

    invoke-interface {v1, v5, v3}, Lcom/gunes/tv/VodDao;->updateVodSource(Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v4, :cond_7

    goto :goto_5

    :cond_7
    move-object/from16 v6, p1

    .line 170
    :goto_4
    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->L$0:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->L$1:Ljava/lang/Object;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->L$2:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->L$3:Ljava/lang/Object;

    iput v2, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->I$0:I

    iput v7, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->label:I

    invoke-static {v0, v5, v1, v3}, Lcom/gunes/tv/MainActivityDizipalVodKt;->fetchDizipalVod(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_8

    goto :goto_5

    :cond_8
    return-object v0

    .line 173
    :cond_9
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v5

    check-cast v5, Lkotlin/coroutines/CoroutineContext;

    new-instance v7, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;

    const/4 v8, 0x0

    move-object/from16 v9, p1

    invoke-direct {v7, v1, v9, v0, v8}, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$2;-><init>(Lcom/gunes/tv/VodDao;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/jvm/functions/Function2;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->L$0:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->L$1:Ljava/lang/Object;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->L$2:Ljava/lang/Object;

    iput v2, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->I$0:I

    iput v6, v3, Lcom/gunes/tv/MainActivityM3u8VodKt$fetchM3u8Vod$1;->label:I

    invoke-static {v5, v7, v3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_a

    :goto_5
    return-object v4

    :cond_a
    return-object v0
.end method

.method private static final logM3u8VodResponse(Ljava/lang/String;Lokhttp3/Response;)V
    .locals 4

    .line 154
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ISTEK YAPILDI: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "API_HEADERS"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    invoke-virtual {p1}, Lokhttp3/Response;->code()I

    move-result p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "   Durum Kodu: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    const-string p0, "   Gelen Basliklar (Sunucudan):"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    invoke-virtual {p1}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 315
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkotlin/Pair;

    invoke-virtual {p1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 158
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "      - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static final parseAddedDate(Ljava/lang/String;)Ljava/lang/Long;
    .locals 7

    .line 295
    const-string v0, "UTC"

    move-object v1, p0

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 296
    :cond_0
    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_1

    const-wide/16 v0, 0x3e8

    mul-long/2addr v3, v0

    .line 297
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    .line 300
    :cond_1
    :try_start_0
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string/jumbo v3, "yyyy-MM-dd HH:mm:ss"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 301
    invoke-static {v0}, Lj$/util/DesugarTimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 302
    move-object v3, p0

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 306
    :catch_0
    :cond_2
    :try_start_1
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string/jumbo v3, "yyyy-MM-dd"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 307
    invoke-static {v0}, Lj$/util/DesugarTimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 308
    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object p0

    :catch_1
    :cond_3
    :goto_0
    return-object v2
.end method

.method private static final parseAndInsertM3u8VodStreaming(Ljava/io/BufferedReader;ILcom/gunes/tv/VodDao;Ljava/util/Set;)Lcom/gunes/tv/M3u8VodStreamParseResult;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/BufferedReader;",
            "I",
            "Lcom/gunes/tv/VodDao;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gunes/tv/M3u8VodStreamParseResult;"
        }
    .end annotation

    move-object/from16 v1, p2

    .line 79
    const-string v2, "M3u8Vod"

    new-instance v3, Ljava/util/ArrayList;

    const/16 v0, 0x1f4

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 80
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 81
    new-instance v6, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v6}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    :cond_0
    :goto_0
    move-object v10, v9

    .line 94
    :goto_1
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_1

    .line 129
    invoke-static {v3, v1, v6}, Lcom/gunes/tv/MainActivityM3u8VodKt;->parseAndInsertM3u8VodStreaming$flushBatch(Ljava/util/ArrayList;Lcom/gunes/tv/VodDao;Lkotlin/jvm/internal/Ref$IntRef;)V

    .line 130
    new-instance v12, Lcom/gunes/tv/M3u8VodStreamParseResult;

    iget v13, v6, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/16 v16, 0x4

    const/16 v17, 0x0

    const/4 v14, 0x1

    const/4 v15, 0x0

    invoke-direct/range {v12 .. v17}, Lcom/gunes/tv/M3u8VodStreamParseResult;-><init>(IZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v12

    .line 95
    :cond_1
    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    .line 96
    move-object v12, v11

    check-cast v12, Ljava/lang/CharSequence;

    invoke-interface {v12}, Ljava/lang/CharSequence;->length()I

    move-result v12

    if-nez v12, :cond_3

    :cond_2
    move/from16 v14, p1

    move-object/from16 v12, p3

    goto :goto_1

    .line 98
    :cond_3
    iget v12, v6, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v13, 0x2

    const/4 v14, 0x0

    if-nez v12, :cond_5

    if-nez v10, :cond_5

    .line 99
    const-string v12, "["

    invoke-static {v11, v12, v14, v13, v9}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_4

    const-string/jumbo v12, "{"

    invoke-static {v11, v12, v14, v13, v9}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_5

    :cond_4
    const/16 v0, 0x28

    .line 100
    invoke-static {v11, v0}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "M3U8 ayr\u0131\u015ft\u0131r\u0131c\u0131 ak\u0131\u015f\u0131n ba\u015f\u0131nda JSON format\u0131 tespit etti: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    new-instance v0, Lcom/gunes/tv/M3u8VodStreamParseResult;

    const/4 v4, 0x1

    invoke-direct {v0, v14, v14, v4}, Lcom/gunes/tv/M3u8VodStreamParseResult;-><init>(IZZ)V

    return-object v0

    .line 106
    :cond_5
    const-string v12, "#EXTINF"

    invoke-static {v11, v12, v14, v13, v9}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    move-object v10, v11

    goto :goto_1

    :cond_6
    if-eqz v10, :cond_2

    .line 110
    const-string v12, "#"

    invoke-static {v11, v12, v14, v13, v9}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_2

    add-long v12, v4, v7

    move/from16 v14, p1

    .line 111
    invoke-static {v14, v10, v11, v12, v13}, Lcom/gunes/tv/MainActivityM3u8VodKt;->buildM3u8VodItem(ILjava/lang/String;Ljava/lang/String;J)Lcom/gunes/tv/VodItem;

    move-result-object v10

    const-wide/16 v11, 0x1

    add-long/2addr v7, v11

    .line 118
    invoke-virtual {v10}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v11

    move-object/from16 v12, p3

    invoke-interface {v12, v11}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 119
    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 122
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-lt v10, v0, :cond_0

    .line 123
    invoke-static {v3, v1, v6}, Lcom/gunes/tv/MainActivityM3u8VodKt;->parseAndInsertM3u8VodStreaming$flushBatch(Ljava/util/ArrayList;Lcom/gunes/tv/VodDao;Lkotlin/jvm/internal/Ref$IntRef;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    move-object v4, v0

    .line 132
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v3, v1, v6}, Lcom/gunes/tv/MainActivityM3u8VodKt;->parseAndInsertM3u8VodStreaming$flushBatch(Ljava/util/ArrayList;Lcom/gunes/tv/VodDao;Lkotlin/jvm/internal/Ref$IntRef;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    :goto_2
    invoke-virtual {v4}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Streaming parse hatasi: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v4, Ljava/lang/Throwable;

    invoke-static {v2, v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 134
    new-instance v7, Lcom/gunes/tv/M3u8VodStreamParseResult;

    iget v8, v6, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v7 .. v12}, Lcom/gunes/tv/M3u8VodStreamParseResult;-><init>(IZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v7
.end method

.method private static final parseAndInsertM3u8VodStreaming$flushBatch(Ljava/util/ArrayList;Lcom/gunes/tv/VodDao;Lkotlin/jvm/internal/Ref$IntRef;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/gunes/tv/VodItem;",
            ">;",
            "Lcom/gunes/tv/VodDao;",
            "Lkotlin/jvm/internal/Ref$IntRef;",
            ")V"
        }
    .end annotation

    .line 86
    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 87
    :cond_0
    move-object v0, p0

    check-cast v0, Ljava/util/List;

    invoke-interface {p1, v0}, Lcom/gunes/tv/VodDao;->insertAllItemsSync(Ljava/util/List;)V

    .line 88
    iget p1, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/2addr p1, v0

    iput p1, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 89
    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public static final parseTurkishDate(Ljava/lang/String;)Ljava/lang/Long;
    .locals 27

    .line 249
    move-object/from16 v0, p0

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v7, 0x0

    if-eqz v0, :cond_2

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    :cond_0
    const/16 v0, 0xc

    .line 252
    :try_start_0
    new-array v1, v0, [Lkotlin/Pair;

    const-string v2, "ocak"

    const/4 v8, 0x1

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v9, 0x0

    aput-object v2, v1, v9

    .line 253
    const-string/jumbo v2, "subat"

    const/4 v10, 0x2

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v8

    .line 254
    const-string v2, "mart"

    const/4 v11, 0x3

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v10

    .line 255
    const-string v2, "nisan"

    const/4 v3, 0x4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v11

    .line 256
    const-string v2, "mayis"

    const/4 v4, 0x5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v3

    .line 257
    const-string v2, "haziran"

    const/4 v3, 0x6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v4

    .line 258
    const-string/jumbo v2, "temmuz"

    const/4 v4, 0x7

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v3

    .line 259
    const-string v2, "agustos"

    const/16 v3, 0x8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v4

    .line 260
    const-string v2, "eylul"

    const/16 v4, 0x9

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v3

    .line 261
    const-string v2, "ekim"

    const/16 v3, 0xa

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v4

    .line 262
    const-string v2, "kasim"

    const/16 v4, 0xb

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v3

    .line 263
    const-string v2, "aralik"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v2, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v1, v4

    .line 251
    invoke-static {v1}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    .line 265
    const-string v2, ","

    const-string v3, ""
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, p0

    :try_start_1
    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 266
    check-cast v2, Ljava/lang/CharSequence;

    new-instance v3, Lkotlin/text/Regex;

    const-string v4, "\\s+"

    invoke-direct {v3, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2, v9}, Lkotlin/text/Regex;->split(Ljava/lang/CharSequence;I)Ljava/util/List;

    move-result-object v2

    .line 267
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lt v3, v11, :cond_2

    .line 268
    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v14

    .line 269
    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v15

    const-string/jumbo v3, "toLowerCase(...)"

    invoke-static {v15, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 271
    const-string/jumbo v16, "\u015f"

    const-string/jumbo v17, "s"

    const/16 v19, 0x4

    const/16 v20, 0x0

    const/16 v18, 0x0

    invoke-static/range {v15 .. v20}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v21

    .line 272
    const-string/jumbo v22, "\u0131"

    const-string v23, "i"

    const/16 v25, 0x4

    const/16 v26, 0x0

    const/16 v24, 0x0

    invoke-static/range {v21 .. v26}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    .line 273
    const-string/jumbo v16, "\u011f"

    const-string v17, "g"

    const/16 v19, 0x4

    const/16 v20, 0x0

    const/16 v18, 0x0

    invoke-static/range {v15 .. v20}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v21

    .line 274
    const-string/jumbo v22, "\u00fc"

    const-string/jumbo v23, "u"

    const/16 v25, 0x4

    const/16 v26, 0x0

    const/16 v24, 0x0

    invoke-static/range {v21 .. v26}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    .line 275
    const-string/jumbo v16, "\u00f6"

    const-string v17, "o"

    const/16 v19, 0x4

    const/16 v20, 0x0

    const/16 v18, 0x0

    invoke-static/range {v15 .. v20}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v21

    .line 276
    const-string/jumbo v22, "\u00e7"

    const-string v23, "c"

    const/16 v25, 0x4

    const/16 v26, 0x0

    const/16 v24, 0x0

    invoke-static/range {v21 .. v26}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 277
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 278
    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v12

    .line 279
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v11

    add-int/lit8 v13, v0, -0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v15, 0x0

    .line 280
    invoke-virtual/range {v11 .. v17}, Ljava/util/Calendar;->set(IIIIII)V

    const/16 v0, 0xe

    .line 281
    invoke-virtual {v11, v0, v9}, Ljava/util/Calendar;->set(II)V

    .line 282
    invoke-virtual {v11}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :cond_1
    return-object v7

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    move-object/from16 v1, p0

    .line 285
    :goto_0
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Tarih parse hatasi: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " - "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "M3u8Vod"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_1
    return-object v7
.end method
