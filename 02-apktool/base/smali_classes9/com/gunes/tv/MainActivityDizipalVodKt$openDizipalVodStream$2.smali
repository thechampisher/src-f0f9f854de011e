.class final Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityDizipalVod.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityDizipalVodKt;->openDizipalVodStream(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/DizipalVodStreamHandle;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivityDizipalVod.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityDizipalVod.kt\ncom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,813:1\n1#2:814\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/DizipalVodStreamHandle;",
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
    c = "com.gunes.tv.MainActivityDizipalVodKt$openDizipalVodStream$2"
    f = "MainActivityDizipalVod.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field final synthetic $this_openDizipalVodStream:Lcom/gunes/tv/MainActivity;

.field final synthetic $url:Ljava/lang/String;

.field label:I


# direct methods
.method public static synthetic $r8$lambda$AEByPKxviyj2mlG4MlTk_1poeZc(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Landroid/content/Context;Lcom/gunes/tv/VodSource;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->invokeSuspend$lambda$8(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Landroid/content/Context;Lcom/gunes/tv/VodSource;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$MG7sKKQZslMWjH3DZ3lr-umdiaY(Lokhttp3/Response;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->invokeSuspend$lambda$7(Lokhttp3/Response;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$f9VkI3MVO6qwntFQ47b6G46T-M0(Ljava/io/File;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->invokeSuspend$lambda$9(Ljava/io/File;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MainActivity;",
            "Lcom/gunes/tv/VodSource;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->$this_openDizipalVodStream:Lcom/gunes/tv/MainActivity;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->$source:Lcom/gunes/tv/VodSource;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->$url:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$7(Lokhttp3/Response;)Lkotlin/Unit;
    .locals 0

    .line 211
    invoke-virtual {p0}, Lokhttp3/Response;->close()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final invokeSuspend$lambda$8(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Landroid/content/Context;Lcom/gunes/tv/VodSource;)Lkotlin/Unit;
    .locals 0

    .line 217
    invoke-static {p0, p1}, Lcom/gunes/tv/MainActivityDizipalVodKt;->access$commitDizipalTempCache(Ljava/io/File;Ljava/io/File;)V

    if-eqz p2, :cond_0

    .line 218
    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p4}, Lcom/gunes/tv/VodSource;->getId()I

    move-result p0

    invoke-static {p3, p0, p2}, Lcom/gunes/tv/MainActivityDizipalVodKt;->access$saveDizipalEtag(Landroid/content/Context;ILjava/lang/String;)V

    .line 219
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Streaming cache kaydedildi: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "DizipalVod"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final invokeSuspend$lambda$9(Ljava/io/File;)Lkotlin/Unit;
    .locals 1

    .line 222
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 223
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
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

    new-instance p1, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->$this_openDizipalVodStream:Lcom/gunes/tv/MainActivity;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->$source:Lcom/gunes/tv/VodSource;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->$url:Ljava/lang/String;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;-><init>(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/DizipalVodStreamHandle;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 174
    iget v0, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->label:I

    if-nez v0, :cond_d

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 175
    iget-object p1, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->$this_openDizipalVodStream:Lcom/gunes/tv/MainActivity;

    invoke-virtual {p1}, Lcom/gunes/tv/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    .line 176
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {p1}, Lcom/gunes/tv/VodSource;->getId()I

    move-result p1

    invoke-static {v4, p1}, Lcom/gunes/tv/MainActivityDizipalVodKt;->access$dizipalCacheFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v2

    .line 177
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    .line 178
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {p1}, Lcom/gunes/tv/VodSource;->getId()I

    move-result p1

    invoke-static {v4, p1}, Lcom/gunes/tv/MainActivityDizipalVodKt;->access$dizipalSavedEtag(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 179
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    move-object p1, v0

    .line 181
    :goto_0
    new-instance v1, Lokhttp3/Request$Builder;

    invoke-direct {v1}, Lokhttp3/Request$Builder;-><init>()V

    .line 182
    iget-object v3, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->$url:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 183
    const-string v3, "Accept"

    const-string v5, "application/json, text/plain, */*"

    invoke-virtual {v1, v3, v5}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 184
    const-string v3, "Cache-Control"

    const-string v5, "no-cache, no-store"

    invoke-virtual {v1, v3, v5}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 185
    const-string v3, "Pragma"

    const-string v5, "no-cache"

    invoke-virtual {v1, v3, v5}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 186
    iget-object v3, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v3}, Lcom/gunes/tv/VodSource;->getUserAgent()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    move-object v5, v3

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_1

    :cond_2
    move-object v3, v0

    :goto_1
    if-eqz v3, :cond_3

    const-string v5, "User-Agent"

    invoke-virtual {v1, v5, v3}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 187
    :cond_3
    iget-object v3, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v3}, Lcom/gunes/tv/VodSource;->getReferer()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_5

    move-object v5, v3

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_4

    goto :goto_2

    :cond_4
    move-object v3, v0

    :goto_2
    if-eqz v3, :cond_5

    const-string v5, "Referer"

    invoke-virtual {v1, v5, v3}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 188
    :cond_5
    iget-object v3, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v3}, Lcom/gunes/tv/VodSource;->getOrigin()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_7

    move-object v5, v3

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_6

    goto :goto_3

    :cond_6
    move-object v3, v0

    :goto_3
    if-eqz v3, :cond_7

    const-string v5, "Origin"

    invoke-virtual {v1, v5, v3}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    :cond_7
    if-eqz p1, :cond_8

    .line 189
    const-string v3, "If-None-Match"

    invoke-virtual {v1, v3, p1}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 191
    :cond_8
    sget-object p1, Lcom/gunes/tv/ConfiguredDataSourceFactory;->Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    invoke-virtual {p1}, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object p1

    invoke-virtual {v1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v1

    invoke-virtual {p1, v1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1

    .line 192
    invoke-virtual {p1}, Lokhttp3/Response;->code()I

    move-result v1

    iget-object v3, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->$url:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "HTTP "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u2190 "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "DizipalVod"

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    invoke-virtual {p1}, Lokhttp3/Response;->code()I

    move-result v1

    const/16 v5, 0x130

    if-ne v1, v5, :cond_a

    .line 196
    invoke-virtual {p1}, Lokhttp3/Response;->close()V

    .line 197
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 200
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "304 \u2192 cache kullaniliyor: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    new-instance v4, Lcom/gunes/tv/DizipalVodStreamHandle;

    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    move-object v5, p1

    check-cast v5, Ljava/io/InputStream;

    const/4 v8, 0x6

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v9}, Lcom/gunes/tv/DizipalVodStreamHandle;-><init>(Ljava/io/InputStream;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v4

    .line 198
    :cond_9
    new-instance p1, Ljava/io/IOException;

    const-string v0, "304 dondu ama cache dosyasi yok"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_a
    const/16 v3, 0xc8

    if-gt v3, v1, :cond_c

    const/16 v3, 0x12c

    if-ge v1, v3, :cond_c

    .line 205
    const-string v1, "ETag"

    const/4 v3, 0x2

    invoke-static {p1, v1, v0, v3, v0}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 206
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 207
    new-instance v1, Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ".part"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 208
    new-instance v5, Lcom/gunes/tv/TeeInputStream;

    .line 209
    invoke-virtual {v0}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v0

    .line 210
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 208
    new-instance v7, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2$$ExternalSyntheticLambda0;

    invoke-direct {v7, p1}, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2$$ExternalSyntheticLambda0;-><init>(Lokhttp3/Response;)V

    invoke-direct {v5, v0, v6, v7}, Lcom/gunes/tv/TeeInputStream;-><init>(Ljava/io/InputStream;Ljava/io/FileOutputStream;Lkotlin/jvm/functions/Function0;)V

    .line 214
    new-instance p1, Lcom/gunes/tv/DizipalVodStreamHandle;

    .line 215
    move-object v6, v5

    check-cast v6, Ljava/io/InputStream;

    .line 216
    iget-object v5, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->$source:Lcom/gunes/tv/VodSource;

    new-instance v0, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2$$ExternalSyntheticLambda1;

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2$$ExternalSyntheticLambda1;-><init>(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Landroid/content/Context;Lcom/gunes/tv/VodSource;)V

    .line 221
    new-instance v2, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2$$ExternalSyntheticLambda2;

    invoke-direct {v2, v1}, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2$$ExternalSyntheticLambda2;-><init>(Ljava/io/File;)V

    .line 214
    invoke-direct {p1, v6, v0, v2}, Lcom/gunes/tv/DizipalVodStreamHandle;-><init>(Ljava/io/InputStream;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    return-object p1

    .line 206
    :cond_b
    new-instance p1, Ljava/io/IOException;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->$url:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Empty body for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 228
    :cond_c
    invoke-virtual {p1}, Lokhttp3/Response;->close()V

    .line 229
    new-instance v0, Ljava/io/IOException;

    invoke-virtual {p1}, Lokhttp3/Response;->code()I

    move-result p1

    iget-object v1, p0, Lcom/gunes/tv/MainActivityDizipalVodKt$openDizipalVodStream$2;->$url:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " for "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 174
    :cond_d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
