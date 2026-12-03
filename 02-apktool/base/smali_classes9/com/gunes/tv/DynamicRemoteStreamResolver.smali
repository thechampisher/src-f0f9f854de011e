.class public final Lcom/gunes/tv/DynamicRemoteStreamResolver;
.super Ljava/lang/Object;
.source "IframeResolverPipeline.kt"

# interfaces
.implements Lcom/gunes/tv/NativeStreamResolver;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nIframeResolverPipeline.kt\nKotlin\n*S Kotlin\n*F\n+ 1 IframeResolverPipeline.kt\ncom/gunes/tv/DynamicRemoteStreamResolver\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n*L\n1#1,928:1\n1761#2,3:929\n295#2,2:932\n295#2,2:934\n295#2,2:937\n295#2,2:939\n1#3:936\n216#4,2:941\n*S KotlinDebug\n*F\n+ 1 IframeResolverPipeline.kt\ncom/gunes/tv/DynamicRemoteStreamResolver\n*L\n195#1:929,3\n199#1:932,2\n201#1:934,2\n209#1:937,2\n211#1:939,2\n214#1:941,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0000\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0005H\u0016J&\u0010\u000b\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\n\u001a\u00020\u00052\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050\u000eH\u0016R\u0014\u0010\u0004\u001a\u00020\u0005X\u0096D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/gunes/tv/DynamicRemoteStreamResolver;",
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

.field public static final INSTANCE:Lcom/gunes/tv/DynamicRemoteStreamResolver;

.field private static final id:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/DynamicRemoteStreamResolver;

    invoke-direct {v0}, Lcom/gunes/tv/DynamicRemoteStreamResolver;-><init>()V

    sput-object v0, Lcom/gunes/tv/DynamicRemoteStreamResolver;->INSTANCE:Lcom/gunes/tv/DynamicRemoteStreamResolver;

    .line 192
    const-string v0, "NATIVE_DYNAMIC_REMOTE"

    sput-object v0, Lcom/gunes/tv/DynamicRemoteStreamResolver;->id:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 191
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public canHandle(Ljava/lang/String;)Z
    .locals 3

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 195
    sget-object v0, Lcom/gunes/tv/RemoteResolverManager;->INSTANCE:Lcom/gunes/tv/RemoteResolverManager;

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteResolverManager;->getDynamicSites()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 929
    instance-of v1, v0, Ljava/util/Collection;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return v2

    .line 930
    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;

    .line 195
    invoke-virtual {v1, p1}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_2
    return v2
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 192
    sget-object v0, Lcom/gunes/tv/DynamicRemoteStreamResolver;->id:Ljava/lang/String;

    return-object v0
.end method

.method public resolveSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;
    .locals 30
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

    move-object/from16 v2, p1

    move-object/from16 v9, p2

    const-string v10, "IframeResolverPipeline"

    const-string/jumbo v0, "url"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "initialHeaders"

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 199
    sget-object v0, Lcom/gunes/tv/RemoteResolverManager;->INSTANCE:Lcom/gunes/tv/RemoteResolverManager;

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteResolverManager;->getDynamicSites()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 932
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v11, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;

    .line 199
    invoke-virtual {v3, v2}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_1
    move-object v1, v11

    :goto_0
    move-object v12, v1

    check-cast v12, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;

    if-nez v12, :cond_2

    return-object v11

    .line 200
    :cond_2
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/gunes/tv/DynamicRemoteStreamResolver;

    .line 201
    invoke-interface {v9}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 934
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    const-string v13, "User-Agent"

    const/4 v14, 0x1

    if-eqz v1, :cond_4

    :try_start_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljava/util/Map$Entry;

    .line 201
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3, v13, v14}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    :cond_4
    move-object v1, v11

    :goto_1
    check-cast v1, Ljava/util/Map$Entry;

    if-eqz v1, :cond_6

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_6

    .line 202
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_2

    :cond_5
    move-object v0, v11

    :goto_2
    if-eqz v0, :cond_6

    goto :goto_3

    :cond_6
    sget-object v0, Lcom/gunes/tv/BrowserIdentityProfile;->INSTANCE:Lcom/gunes/tv/BrowserIdentityProfile;

    invoke-virtual {v0}, Lcom/gunes/tv/BrowserIdentityProfile;->firefoxMobileUserAgent()Ljava/lang/String;

    move-result-object v0

    :goto_3
    move-object v15, v0

    .line 203
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    .line 204
    invoke-virtual {v0, v2}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 205
    invoke-virtual {v0, v13, v15}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 206
    const-string v1, "Accept"

    const-string/jumbo v3, "text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8"

    invoke-virtual {v0, v1, v3}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 207
    const-string v1, "Accept-Language"

    const-string/jumbo v3, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7"

    invoke-virtual {v0, v1, v3}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v6

    .line 209
    invoke-interface {v9}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 937
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    const-string v7, "Referer"

    if-eqz v1, :cond_8

    :try_start_2
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljava/util/Map$Entry;

    .line 209
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3, v7, v14}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_7

    goto :goto_4

    :cond_8
    move-object v1, v11

    :goto_4
    check-cast v1, Ljava/util/Map$Entry;

    if-eqz v1, :cond_a

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_a

    .line 210
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    goto :goto_5

    :cond_9
    move-object v0, v11

    :goto_5
    if-eqz v0, :cond_a

    invoke-virtual {v6, v7, v0}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 211
    :cond_a
    invoke-interface {v9}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 939
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    const-string v3, "Cookie"

    if-eqz v1, :cond_c

    :try_start_3
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Ljava/util/Map$Entry;

    .line 211
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4, v3, v14}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_b

    goto :goto_6

    :cond_c
    move-object v1, v11

    :goto_6
    check-cast v1, Ljava/util/Map$Entry;

    if-eqz v1, :cond_e

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_e

    .line 212
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_d

    goto :goto_7

    :cond_d
    move-object v0, v11

    :goto_7
    if-eqz v0, :cond_e

    invoke-virtual {v6, v3, v0}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 214
    :cond_e
    invoke-virtual {v12}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->getHeaders()Ljava/util/Map;

    move-result-object v0

    .line 941
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_8
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    move-object v3, v1

    .line 215
    const-string/jumbo v1, "{page_url}"

    const/4 v4, 0x4

    const/4 v5, 0x0

    move-object/from16 v16, v3

    const/4 v3, 0x0

    move-object/from16 v14, v16

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 216
    invoke-virtual {v6, v14, v0}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    const/4 v14, 0x1

    goto :goto_8

    .line 219
    :cond_f
    sget-object v0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    invoke-virtual {v0}, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    invoke-virtual {v6}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/io/Closeable;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_7

    :try_start_4
    move-object v0, v1

    check-cast v0, Lokhttp3/Response;

    .line 220
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v3

    if-nez v3, :cond_11

    :cond_10
    move-object v3, v11

    goto :goto_9

    .line 221
    :cond_11
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    if-eqz v0, :cond_10

    :try_start_5
    invoke-virtual {v0}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object v3, v0

    goto :goto_9

    :catchall_0
    move-exception v0

    move-object v2, v0

    move-object v13, v11

    move-object/from16 v17, v12

    goto/16 :goto_1b

    .line 219
    :goto_9
    :try_start_6
    invoke-static {v1, v11}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    if-nez v3, :cond_12

    :goto_a
    move-object v4, v11

    move-object v13, v4

    move-object/from16 v17, v12

    goto/16 :goto_19

    .line 223
    :cond_12
    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_a

    .line 226
    :cond_13
    invoke-virtual {v12}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->getSteps()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    const-string v16, ""

    const-string v1, "): "

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-nez v0, :cond_21

    .line 227
    :try_start_7
    sget-object v0, Lcom/gunes/tv/DeanEdwardsUnpacker;->INSTANCE:Lcom/gunes/tv/DeanEdwardsUnpacker;

    invoke-static {v0, v3, v5, v4, v11}, Lcom/gunes/tv/DeanEdwardsUnpacker;->unpackAll$default(Lcom/gunes/tv/DeanEdwardsUnpacker;Ljava/lang/String;IILjava/lang/Object;)Ljava/util/List;

    move-result-object v6

    move-object v8, v1

    .line 228
    new-instance v1, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;

    .line 229
    invoke-virtual {v12}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->getId()Ljava/lang/String;

    move-result-object v0

    .line 230
    invoke-virtual {v12}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->getSteps()Ljava/util/List;

    move-result-object v4

    .line 231
    invoke-virtual {v12}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->getResultVar()Ljava/lang/String;

    move-result-object v5

    .line 232
    invoke-virtual {v12}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->getRefererVar()Ljava/lang/String;

    move-result-object v14

    .line 228
    invoke-direct {v1, v0, v4, v5, v14}, Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    .line 234
    sget-object v0, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-virtual {v0, v2, v9}, Lcom/gunes/tv/CloseLoadResolver;->buildRecipeHttpExecutor$app_release(Ljava/lang/String;Ljava/util/Map;)Lkotlin/jvm/functions/Function1;

    move-result-object v0

    move-object v4, v6

    move-object v6, v0

    .line 235
    sget-object v0, Lcom/gunes/tv/DeclarativeRecipeEngine;->INSTANCE:Lcom/gunes/tv/DeclarativeRecipeEngine;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    move-object v5, v7

    const/16 v7, 0x10

    move-object v14, v8

    const/4 v8, 0x0

    move-object/from16 v19, v5

    const/4 v5, 0x0

    move-object/from16 v17, v12

    move-object/from16 v11, v19

    const/4 v9, 0x2

    const/4 v12, 0x0

    :try_start_8
    invoke-static/range {v0 .. v8}, Lcom/gunes/tv/DeclarativeRecipeEngine;->execute$default(Lcom/gunes/tv/DeclarativeRecipeEngine;Lcom/gunes/tv/DeclarativeRecipeEngine$RecipePipeline;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/Map;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/gunes/tv/DeclarativeRecipeEngine$ExecutionResult;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 242
    invoke-virtual {v0}, Lcom/gunes/tv/DeclarativeRecipeEngine$ExecutionResult;->getStreamUrl()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_14

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_b

    :cond_14
    const/4 v1, 0x0

    :goto_b
    if-nez v1, :cond_15

    move-object/from16 v1, v16

    .line 243
    :cond_15
    move-object v5, v1

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_22

    sget-object v5, Lcom/gunes/tv/UnifiedNetworkInterceptor;->INSTANCE:Lcom/gunes/tv/UnifiedNetworkInterceptor;

    invoke-virtual {v5, v1}, Lcom/gunes/tv/UnifiedNetworkInterceptor;->isAdOrPreviewMediaUrl(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_22

    if-eqz v0, :cond_17

    .line 244
    invoke-virtual {v0}, Lcom/gunes/tv/DeclarativeRecipeEngine$ExecutionResult;->getReferer()Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    if-nez v0, :cond_16

    goto :goto_c

    :cond_16
    move-object v5, v0

    goto :goto_d

    :cond_17
    :goto_c
    move-object v5, v2

    .line 245
    :goto_d
    :try_start_9
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 246
    new-instance v0, Ljava/net/URI;

    invoke-direct {v0, v5}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 247
    invoke-virtual {v0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    if-eqz v6, :cond_1a

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_18

    goto :goto_e

    :cond_18
    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    if-eqz v6, :cond_1a

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_19

    goto :goto_e

    :cond_19
    invoke-virtual {v0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v0

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "://"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_f

    :cond_1a
    :goto_e
    const/4 v0, 0x0

    .line 245
    :goto_f
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_10

    :catchall_1
    move-exception v0

    :try_start_a
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 248
    :goto_10
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1b

    const/4 v0, 0x0

    :cond_1b
    check-cast v0, Ljava/lang/String;

    .line 249
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    .line 250
    invoke-virtual {v6, v13, v15}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    invoke-virtual {v6, v11, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 252
    move-object v7, v0

    check-cast v7, Ljava/lang/CharSequence;

    if-eqz v7, :cond_1d

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_1c

    goto :goto_11

    :cond_1c
    const-string v7, "Origin"

    invoke-virtual {v6, v7, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 254
    :cond_1d
    :goto_11
    sget-object v0, Lcom/gunes/tv/StreamProbeValidator;->INSTANCE:Lcom/gunes/tv/StreamProbeValidator;

    move-object v7, v6

    check-cast v7, Ljava/util/Map;

    invoke-virtual {v0, v1, v7}, Lcom/gunes/tv/StreamProbeValidator;->probeStreamSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    move-result-object v0

    .line 255
    instance-of v7, v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;

    if-nez v7, :cond_20

    .line 256
    sget-object v0, Lcom/gunes/tv/CloseLoadResolver;->INSTANCE:Lcom/gunes/tv/CloseLoadResolver;

    invoke-virtual {v0, v3, v2, v4}, Lcom/gunes/tv/CloseLoadResolver;->extractSubtitlesFromHtml(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v24

    .line 257
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "toLowerCase(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 259
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    const-string v3, ".mpd"

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v4, 0x0

    invoke-static {v2, v3, v12, v9, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->DASH:Lcom/gunes/tv/MediaSourceType;

    :goto_12
    move-object/from16 v23, v0

    goto :goto_13

    .line 260
    :cond_1e
    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, ".mp4"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v4, 0x0

    invoke-static {v0, v2, v12, v9, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    sget-object v0, Lcom/gunes/tv/MediaSourceType;->PROGRESSIVE:Lcom/gunes/tv/MediaSourceType;

    goto :goto_12

    .line 261
    :cond_1f
    sget-object v0, Lcom/gunes/tv/MediaSourceType;->HLS:Lcom/gunes/tv/MediaSourceType;

    goto :goto_12

    .line 263
    :goto_13
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->getId()Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x78

    invoke-static {v1, v2}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-interface/range {v24 .. v24}, Ljava/util/List;->size()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "\u26a1 [DynamicPipeline] Ak\u0131\u015f \u00e7\u00f6z\u00fcld\u00fc ("

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " (altyaz\u0131="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    new-instance v19, Lcom/gunes/tv/ResolvedStreamCandidate;

    .line 266
    move-object/from16 v21, v6

    check-cast v21, Ljava/util/Map;

    .line 270
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->getId()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "DYNAMIC_PIPELINE_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v25

    const/16 v27, 0x40

    const/16 v28, 0x0

    const/16 v26, 0x0

    move-object/from16 v20, v1

    move-object/from16 v22, v5

    .line 264
    invoke-direct/range {v19 .. v28}, Lcom/gunes/tv/ResolvedStreamCandidate;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v4, v19

    goto/16 :goto_16

    .line 273
    :cond_20
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->getId()Ljava/lang/String;

    move-result-object v4

    check-cast v0, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;

    invoke-virtual {v0}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;->getReason()Ljava/lang/String;

    move-result-object v0

    const/16 v5, 0x8c

    invoke-static {v1, v5}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "\u26a0\ufe0f [DynamicPipeline] Aday elendi ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_14

    :catchall_2
    move-exception v0

    move-object/from16 v17, v12

    goto/16 :goto_1a

    :cond_21
    move-object v14, v1

    move v9, v4

    move-object v11, v7

    move-object/from16 v17, v12

    move v12, v5

    .line 279
    :cond_22
    :goto_14
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->getStreamRegexObj()Lkotlin/text/Regex;

    move-result-object v0

    if-eqz v0, :cond_23

    move-object v1, v3

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v4, 0x0

    invoke-static {v0, v1, v12, v9, v4}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto :goto_15

    :cond_23
    const/4 v0, 0x0

    .line 280
    :goto_15
    const-string v1, "DYNAMIC_"

    const-string v4, "https:"

    const-string v5, "//"

    if-eqz v0, :cond_26

    .line 281
    :try_start_b
    invoke-interface {v0}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v0

    const/4 v6, 0x1

    invoke-static {v0, v6}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_24

    move-object/from16 v0, v16

    :cond_24
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v19

    const-string v20, "\\/"

    const-string v21, "/"

    const/16 v23, 0x4

    const/16 v24, 0x0

    const/16 v22, 0x0

    invoke-static/range {v19 .. v24}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x0

    .line 282
    invoke-static {v0, v5, v12, v9, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_25

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 283
    :cond_25
    move-object v6, v0

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_26

    .line 284
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v3, Ljava/util/Map;

    .line 285
    invoke-interface {v3, v13, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 286
    invoke-interface {v3, v11, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->getId()Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x78

    invoke-static {v0, v5}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "\u26a1 [DynamicResolver] Ak\u0131\u015f ba\u015far\u0131yla \u00e7\u00f6z\u00fcld\u00fc ("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v10, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-object v4, v0

    .line 288
    new-instance v0, Lcom/gunes/tv/ResolvedStreamCandidate;

    .line 292
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->getId()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/16 v8, 0x58

    const/4 v9, 0x0

    move-object v1, v4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object/from16 v29, v3

    move-object v3, v2

    move-object/from16 v2, v29

    .line 288
    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/ResolvedStreamCandidate;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v4, v0

    :goto_16
    const/4 v13, 0x0

    goto/16 :goto_19

    .line 298
    :cond_26
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->getIframeRegexObj()Lkotlin/text/Regex;

    move-result-object v0

    if-eqz v0, :cond_27

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v6, 0x0

    invoke-static {v0, v3, v12, v9, v6}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v0

    goto :goto_17

    :cond_27
    const/4 v0, 0x0

    :goto_17
    if-eqz v0, :cond_2a

    .line 300
    invoke-interface {v0}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v0

    const/4 v6, 0x1

    invoke-static {v0, v6}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_28

    goto :goto_18

    :cond_28
    move-object/from16 v16, v0

    :goto_18
    check-cast v16, Ljava/lang/CharSequence;

    invoke-static/range {v16 .. v16}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v18

    const-string v19, "\\/"

    const-string v20, "/"

    const/16 v22, 0x4

    const/16 v23, 0x0

    const/16 v21, 0x0

    invoke-static/range {v18 .. v23}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    const/4 v13, 0x0

    .line 301
    :try_start_c
    invoke-static {v0, v5, v12, v9, v13}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_29

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_29
    move-object v7, v0

    .line 302
    move-object v0, v7

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2b

    .line 303
    invoke-static/range {p2 .. p2}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 304
    invoke-interface {v0, v11, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 305
    sget-object v3, Lcom/gunes/tv/IframeResolverPipeline;->INSTANCE:Lcom/gunes/tv/IframeResolverPipeline;

    invoke-virtual {v3, v7, v0}, Lcom/gunes/tv/IframeResolverPipeline;->tryResolveNativeSync(Ljava/lang/String;Ljava/util/Map;)Lcom/gunes/tv/ResolvedStreamCandidate;

    move-result-object v4

    if-nez v4, :cond_2c

    .line 308
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->getId()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "\u26a1 [DynamicResolver] Iframe ba\u015far\u0131yla \u00e7\u00f6z\u00fcld\u00fc ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v10, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-object v2, v0

    .line 309
    new-instance v0, Lcom/gunes/tv/ResolvedStreamCandidate;

    .line 310
    const-string v3, ""

    .line 313
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->getId()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_IFRAME"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/16 v8, 0x18

    const/4 v9, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, v3

    move-object/from16 v3, p1

    .line 309
    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/ResolvedStreamCandidate;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v4, v0

    goto :goto_19

    :cond_2a
    const/4 v13, 0x0

    :cond_2b
    move-object v4, v13

    .line 200
    :cond_2c
    :goto_19
    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    goto :goto_1d

    :catchall_3
    move-exception v0

    :goto_1a
    const/4 v13, 0x0

    goto :goto_1c

    :catchall_4
    move-exception v0

    move-object v13, v11

    move-object/from16 v17, v12

    move-object v2, v0

    .line 219
    :goto_1b
    :try_start_d
    throw v2
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    :catchall_5
    move-exception v0

    :try_start_e
    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    :catchall_6
    move-exception v0

    goto :goto_1c

    :catchall_7
    move-exception v0

    move-object v13, v11

    move-object/from16 v17, v12

    .line 200
    :goto_1c
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 319
    :goto_1d
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_2d

    .line 320
    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/RemoteResolverManager$DynamicSiteRecipe;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "DynamicRemoteStreamResolver ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") hatas\u0131: "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    :cond_2d
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2e

    move-object v11, v13

    goto :goto_1e

    :cond_2e
    move-object v11, v0

    :goto_1e
    check-cast v11, Lcom/gunes/tv/ResolvedStreamCandidate;

    return-object v11
.end method
