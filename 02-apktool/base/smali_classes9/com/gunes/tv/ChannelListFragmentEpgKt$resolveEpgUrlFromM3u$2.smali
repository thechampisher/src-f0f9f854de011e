.class final Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelListFragmentEpg.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelListFragmentEpgKt;->resolveEpgUrlFromM3u(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Provider$M3u8;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/lang/String;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nChannelListFragmentEpg.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChannelListFragmentEpg.kt\ncom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,488:1\n1#2:489\n183#3,2:490\n295#4,2:492\n295#4,2:494\n295#4,2:496\n*S KotlinDebug\n*F\n+ 1 ChannelListFragmentEpg.kt\ncom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2\n*L\n210#1:490,2\n227#1:492,2\n228#1:494,2\n229#1:496,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"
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
    c = "com.gunes.tv.ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2"
    f = "ChannelListFragmentEpg.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0
    }
    l = {
        0xcb
    }
    m = "invokeSuspend"
    n = {
        "source",
        "mainActivity",
        "headers",
        "isFile"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "Z$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $provider:Lcom/gunes/tv/Provider$M3u8;

.field final synthetic $this_resolveEpgUrlFromM3u:Lcom/gunes/tv/ChannelListFragment;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field Z$0:Z

.field label:I


# direct methods
.method public static synthetic $r8$lambda$UeCpwqXxkzR5AacEA56e4wzKn8A(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->invokeSuspend$lambda$4(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/gunes/tv/Provider$M3u8;Lcom/gunes/tv/ChannelListFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/Provider$M3u8;",
            "Lcom/gunes/tv/ChannelListFragment;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->$provider:Lcom/gunes/tv/Provider$M3u8;

    iput-object p2, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->$this_resolveEpgUrlFromM3u:Lcom/gunes/tv/ChannelListFragment;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$4(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 209
    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance p1, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->$provider:Lcom/gunes/tv/Provider$M3u8;

    iget-object v1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->$this_resolveEpgUrlFromM3u:Lcom/gunes/tv/ChannelListFragment;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;-><init>(Lcom/gunes/tv/Provider$M3u8;Lcom/gunes/tv/ChannelListFragment;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 185
    iget v1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->label:I

    const-string v2, "EPG"

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_1

    if-ne v1, v4, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->L$2:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/MainActivity;

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 187
    :try_start_1
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->$provider:Lcom/gunes/tv/Provider$M3u8;

    invoke-virtual {p1}, Lcom/gunes/tv/Provider$M3u8;->getM3u8Provider()Lcom/gunes/tv/M3u8Provider;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gunes/tv/M3u8Provider;->getSource()Ljava/lang/String;

    move-result-object p1

    .line 188
    iget-object v1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->$provider:Lcom/gunes/tv/Provider$M3u8;

    invoke-virtual {v1}, Lcom/gunes/tv/Provider$M3u8;->getM3u8Provider()Lcom/gunes/tv/M3u8Provider;

    move-result-object v1

    invoke-virtual {v1}, Lcom/gunes/tv/M3u8Provider;->isFile()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 191
    const-string v0, "content://"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, v3, v5}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 192
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 193
    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->$this_resolveEpgUrlFromM3u:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    if-eqz p1, :cond_3

    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, p1, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v1, Ljava/io/Reader;

    instance-of p1, v1, Ljava/io/BufferedReader;

    if-eqz p1, :cond_2

    check-cast v1, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_2
    new-instance p1, Ljava/io/BufferedReader;

    const/16 v0, 0x2000

    invoke-direct {p1, v1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v1, p1

    :goto_0
    check-cast v1, Ljava/io/Closeable;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    move-object p1, v1

    check-cast p1, Ljava/io/BufferedReader;

    check-cast p1, Ljava/io/Reader;

    invoke-static {p1}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-static {v1, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto/16 :goto_3

    :catchall_0
    move-exception p1

    :try_start_4
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-static {v1, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_3
    move-object p1, v5

    goto/16 :goto_3

    .line 195
    :cond_4
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v5, v4, v5}, Lkotlin/io/FilesKt;->readText$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    .line 198
    :cond_5
    iget-object v6, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->$this_resolveEpgUrlFromM3u:Lcom/gunes/tv/ChannelListFragment;

    invoke-virtual {v6}, Lcom/gunes/tv/ChannelListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v6

    instance-of v7, v6, Lcom/gunes/tv/MainActivity;

    if-eqz v7, :cond_6

    check-cast v6, Lcom/gunes/tv/MainActivity;

    goto :goto_1

    :cond_6
    move-object v6, v5

    :goto_1
    if-nez v6, :cond_7

    return-object v5

    .line 199
    :cond_7
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v7, Ljava/util/Map;

    .line 200
    iget-object v8, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->$provider:Lcom/gunes/tv/Provider$M3u8;

    invoke-virtual {v8}, Lcom/gunes/tv/Provider$M3u8;->getM3u8Provider()Lcom/gunes/tv/M3u8Provider;

    move-result-object v8

    invoke-virtual {v8}, Lcom/gunes/tv/M3u8Provider;->getUserAgent()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_8

    const-string v9, "User-Agent"

    invoke-interface {v7, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    :cond_8
    iget-object v8, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->$provider:Lcom/gunes/tv/Provider$M3u8;

    invoke-virtual {v8}, Lcom/gunes/tv/Provider$M3u8;->getM3u8Provider()Lcom/gunes/tv/M3u8Provider;

    move-result-object v8

    invoke-virtual {v8}, Lcom/gunes/tv/M3u8Provider;->getReferer()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_9

    const-string v9, "Referer"

    invoke-interface {v7, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    :cond_9
    iget-object v8, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->$provider:Lcom/gunes/tv/Provider$M3u8;

    invoke-virtual {v8}, Lcom/gunes/tv/Provider$M3u8;->getM3u8Provider()Lcom/gunes/tv/M3u8Provider;

    move-result-object v8

    invoke-virtual {v8}, Lcom/gunes/tv/M3u8Provider;->getOrigin()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_a

    const-string v9, "Origin"

    invoke-interface {v7, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    :cond_a
    move-object v8, v6

    check-cast v8, Landroid/content/Context;

    move-object v9, p0

    check-cast v9, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->L$0:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->L$1:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->L$2:Ljava/lang/Object;

    iput-boolean v1, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->Z$0:Z

    iput v4, p0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;->label:I

    invoke-static {v8, p1, v7, v9}, Lcom/gunes/tv/MainActivityChannelFetchKt;->executeCronetRequest(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_b

    return-object v0

    .line 190
    :cond_b
    :goto_2
    check-cast p1, Ljava/lang/String;

    .line 206
    :goto_3
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_1f

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c

    goto/16 :goto_d

    .line 208
    :cond_c
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object p1

    new-instance v0, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2$$ExternalSyntheticLambda0;-><init>()V

    .line 209
    invoke-static {p1, v0}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object p1

    .line 490
    invoke-interface {p1}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    .line 210
    const-string v6, "#EXTM3U"

    invoke-static {v1, v6, v4}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_4

    :cond_e
    move-object v0, v5

    :goto_4
    check-cast v0, Ljava/lang/String;

    .line 212
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "m3u firstLine="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    move-object p1, v0

    check-cast p1, Ljava/lang/CharSequence;

    if-eqz p1, :cond_1f

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_f

    goto/16 :goto_d

    .line 216
    :cond_f
    const-string p1, "(x-tvg-url|url-tvg|tvg-url)\\s*=\\s*\"([^\"]+)\""

    .line 215
    invoke-static {p1, v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object p1

    .line 219
    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 220
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 221
    :cond_10
    :goto_5
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 222
    invoke-virtual {p1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_11

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    goto :goto_6

    :cond_11
    move-object v1, v5

    :goto_6
    const-string v6, ""

    if-nez v1, :cond_12

    move-object v1, v6

    .line 223
    :cond_12
    :try_start_6
    invoke-virtual {p1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_13

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_7

    :cond_13
    move-object v7, v5

    :goto_7
    if-nez v7, :cond_14

    goto :goto_8

    :cond_14
    move-object v6, v7

    .line 224
    :goto_8
    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_10

    invoke-static {v1, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 227
    :cond_15
    move-object p1, v0

    check-cast p1, Ljava/lang/Iterable;

    .line 492
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_16
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lkotlin/Pair;

    .line 227
    invoke-virtual {v3}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string/jumbo v6, "x-tvg-url"

    invoke-static {v3, v6, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_16

    goto :goto_9

    :cond_17
    move-object v1, v5

    :goto_9
    check-cast v1, Lkotlin/Pair;

    if-eqz v1, :cond_19

    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_18

    goto :goto_a

    :cond_18
    return-object p1

    .line 228
    :cond_19
    :goto_a
    move-object p1, v0

    check-cast p1, Ljava/lang/Iterable;

    .line 494
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lkotlin/Pair;

    .line 228
    invoke-virtual {v3}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string/jumbo v6, "tvg-url"

    invoke-static {v3, v6, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_1a

    goto :goto_b

    :cond_1b
    move-object v1, v5

    :goto_b
    check-cast v1, Lkotlin/Pair;

    if-eqz v1, :cond_1c

    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    .line 229
    :cond_1c
    check-cast v0, Ljava/lang/Iterable;

    .line 496
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lkotlin/Pair;

    .line 229
    invoke-virtual {v1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string/jumbo v3, "url-tvg"

    invoke-static {v1, v3, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1d

    goto :goto_c

    :cond_1e
    move-object v0, v5

    :goto_c
    check-cast v0, Lkotlin/Pair;

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    return-object p1

    :cond_1f
    :goto_d
    return-object v5

    :catch_0
    move-exception p1

    .line 232
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "EPG URL \u00e7\u00f6zme hatas\u0131: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v5
.end method
