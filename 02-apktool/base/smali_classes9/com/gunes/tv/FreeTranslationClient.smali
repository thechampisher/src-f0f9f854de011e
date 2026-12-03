.class public final Lcom/gunes/tv/FreeTranslationClient;
.super Ljava/lang/Object;
.source "AiSubtitleProviderClients.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAiSubtitleProviderClients.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AiSubtitleProviderClients.kt\ncom/gunes/tv/FreeTranslationClient\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 CancellableContinuation.kt\nkotlinx/coroutines/CancellableContinuationKt\n*L\n1#1,1168:1\n1#2:1169\n1563#3:1170\n1634#3,3:1171\n426#4,11:1174\n*S KotlinDebug\n*F\n+ 1 AiSubtitleProviderClients.kt\ncom/gunes/tv/FreeTranslationClient\n*L\n557#1:1170\n557#1:1171,3\n604#1:1174,11\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010 \n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003JJ\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00050\n2\u000c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u00050\n2\u0006\u0010\u000c\u001a\u00020\u00052\u0006\u0010\r\u001a\u00020\u00052\u0016\u0008\u0002\u0010\u000e\u001a\u0010\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000fH\u0086@\u00a2\u0006\u0002\u0010\u0011J \u0010\u0012\u001a\u00020\u00052\u0006\u0010\u0013\u001a\u00020\u00052\u0006\u0010\u0014\u001a\u00020\u00052\u0006\u0010\u0015\u001a\u00020\u0005H\u0002J\"\u0010\u0016\u001a\u0002H\u0017\"\u0004\u0008\u0000\u0010\u00172\u000c\u0010\u0018\u001a\u0008\u0012\u0004\u0012\u0002H\u00170\u0019H\u0082@\u00a2\u0006\u0002\u0010\u001aR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/gunes/tv/FreeTranslationClient;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "readyTranslators",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "",
        "translateBatch",
        "",
        "texts",
        "sourceLangCode",
        "targetLangCode",
        "onModelStatus",
        "Lkotlin/Function1;",
        "",
        "(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "translateViaMyMemoryFallback",
        "text",
        "src",
        "tgt",
        "awaitTask",
        "T",
        "task",
        "Lcom/google/android/gms/tasks/Task;",
        "(Lcom/google/android/gms/tasks/Task;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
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

.field public static final INSTANCE:Lcom/gunes/tv/FreeTranslationClient;

.field private static final TAG:Ljava/lang/String; = "FreeTranslationClient"

.field private static final readyTranslators:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/FreeTranslationClient;

    invoke-direct {v0}, Lcom/gunes/tv/FreeTranslationClient;-><init>()V

    sput-object v0, Lcom/gunes/tv/FreeTranslationClient;->INSTANCE:Lcom/gunes/tv/FreeTranslationClient;

    .line 521
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/gunes/tv/FreeTranslationClient;->readyTranslators:Ljava/util/concurrent/ConcurrentHashMap;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/FreeTranslationClient;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 518
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$awaitTask(Lcom/gunes/tv/FreeTranslationClient;Lcom/google/android/gms/tasks/Task;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 518
    invoke-direct {p0, p1, p2}, Lcom/gunes/tv/FreeTranslationClient;->awaitTask(Lcom/google/android/gms/tasks/Task;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$translateViaMyMemoryFallback(Lcom/gunes/tv/FreeTranslationClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 518
    invoke-direct {p0, p1, p2, p3}, Lcom/gunes/tv/FreeTranslationClient;->translateViaMyMemoryFallback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final awaitTask(Lcom/google/android/gms/tasks/Task;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/google/android/gms/tasks/Task<",
            "TT;>;",
            "Lkotlin/coroutines/Continuation<",
            "-TT;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1175
    new-instance v0, Lkotlinx/coroutines/CancellableContinuationImpl;

    invoke-static {p2}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->intercepted(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lkotlinx/coroutines/CancellableContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;I)V

    .line 1181
    invoke-virtual {v0}, Lkotlinx/coroutines/CancellableContinuationImpl;->initCancellability()V

    .line 1182
    move-object v1, v0

    check-cast v1, Lkotlinx/coroutines/CancellableContinuation;

    .line 605
    new-instance v2, Lcom/gunes/tv/FreeTranslationClient$awaitTask$2$1;

    invoke-direct {v2, v1}, Lcom/gunes/tv/FreeTranslationClient$awaitTask$2$1;-><init>(Lkotlinx/coroutines/CancellableContinuation;)V

    check-cast v2, Lkotlin/jvm/functions/Function1;

    new-instance v3, Lcom/gunes/tv/FreeTranslationClient$sam$com_google_android_gms_tasks_OnSuccessListener$0;

    invoke-direct {v3, v2}, Lcom/gunes/tv/FreeTranslationClient$sam$com_google_android_gms_tasks_OnSuccessListener$0;-><init>(Lkotlin/jvm/functions/Function1;)V

    check-cast v3, Lcom/google/android/gms/tasks/OnSuccessListener;

    invoke-virtual {p1, v3}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    .line 608
    new-instance v2, Lcom/gunes/tv/FreeTranslationClient$awaitTask$2$2;

    invoke-direct {v2, v1}, Lcom/gunes/tv/FreeTranslationClient$awaitTask$2$2;-><init>(Lkotlinx/coroutines/CancellableContinuation;)V

    check-cast v2, Lcom/google/android/gms/tasks/OnFailureListener;

    invoke-virtual {p1, v2}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    .line 611
    new-instance v2, Lcom/gunes/tv/FreeTranslationClient$awaitTask$2$3;

    invoke-direct {v2, v1}, Lcom/gunes/tv/FreeTranslationClient$awaitTask$2$3;-><init>(Lkotlinx/coroutines/CancellableContinuation;)V

    check-cast v2, Lcom/google/android/gms/tasks/OnCanceledListener;

    invoke-virtual {p1, v2}, Lcom/google/android/gms/tasks/Task;->addOnCanceledListener(Lcom/google/android/gms/tasks/OnCanceledListener;)Lcom/google/android/gms/tasks/Task;

    .line 1183
    invoke-virtual {v0}, Lkotlinx/coroutines/CancellableContinuationImpl;->getResult()Ljava/lang/Object;

    move-result-object p1

    .line 1174
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    if-ne p1, v0, :cond_0

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/DebugProbesKt;->probeCoroutineSuspended(Lkotlin/coroutines/Continuation;)V

    :cond_0
    return-object p1
.end method

.method public static synthetic translateBatch$default(Lcom/gunes/tv/FreeTranslationClient;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 6

    and-int/lit8 p6, p6, 0x8

    if-eqz p6, :cond_0

    const/4 p4, 0x0

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 523
    invoke-virtual/range {v0 .. v5}, Lcom/gunes/tv/FreeTranslationClient;->translateBatch(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final translateViaMyMemoryFallback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string v0, "https://api.mymemory.translated.net/get?q="

    .line 578
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/FreeTranslationClient;

    .line 579
    const-string v1, "UTF-8"

    invoke-static {p1, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 580
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&langpair="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo p2, "|"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 581
    new-instance p3, Lokhttp3/Request$Builder;

    invoke-direct {p3}, Lokhttp3/Request$Builder;-><init>()V

    .line 582
    invoke-virtual {p3, p2}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p2

    .line 583
    const-string p3, "User-Agent"

    const-string v0, "GunesTV/5.3"

    invoke-virtual {p2, p3, v0}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p2

    .line 584
    invoke-virtual {p2}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object p2

    .line 585
    invoke-virtual {p2}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p2

    .line 586
    sget-object p3, Lcom/gunes/tv/AiSubtitleHttpClient;->INSTANCE:Lcom/gunes/tv/AiSubtitleHttpClient;

    invoke-virtual {p3}, Lcom/gunes/tv/AiSubtitleHttpClient;->getClient()Lokhttp3/OkHttpClient;

    move-result-object p3

    invoke-virtual {p3, p2}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p2

    invoke-interface {p2}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p2

    check-cast p2, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object p3, p2

    check-cast p3, Lokhttp3/Response;

    .line 587
    invoke-virtual {p3}, Lokhttp3/Response;->isSuccessful()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 586
    :try_start_2
    invoke-static {p2, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v0, p1

    goto :goto_4

    .line 588
    :cond_0
    :try_start_3
    invoke-virtual {p3}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p3

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :cond_1
    move-object p3, v1

    :goto_0
    const-string v0, ""

    if-nez p3, :cond_2

    move-object p3, v0

    .line 589
    :cond_2
    :try_start_4
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 590
    const-string/jumbo p3, "responseData"

    invoke-virtual {v2, p3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p3

    if-eqz p3, :cond_3

    .line 591
    const-string/jumbo v2, "translatedText"

    invoke-virtual {p3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_3

    .line 590
    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_1

    :cond_3
    move-object p3, v1

    :goto_1
    if-nez p3, :cond_4

    goto :goto_2

    :cond_4
    move-object v0, p3

    .line 594
    :goto_2
    move-object p3, v0

    check-cast p3, Ljava/lang/CharSequence;

    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result p3

    if-lez p3, :cond_5

    move-object p3, v0

    check-cast p3, Ljava/lang/CharSequence;

    const-string v2, "MYMEMORY WARNING"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x1

    invoke-static {p3, v2, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez p3, :cond_5

    goto :goto_3

    :cond_5
    move-object v0, p1

    .line 586
    :goto_3
    :try_start_5
    invoke-static {p2, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 578
    :goto_4
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_5

    :catchall_0
    move-exception p3

    .line 586
    :try_start_6
    throw p3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_7
    invoke-static {p2, p3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p2

    .line 578
    sget-object p3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 600
    :goto_5
    invoke-static {p2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_6

    goto :goto_6

    :cond_6
    move-object p1, p2

    :goto_6
    check-cast p1, Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public final translateBatch(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p4

    move-object/from16 v0, p5

    const-string/jumbo v4, "\ud83c\udf10 \u00c7evrimd\u0131\u015f\u0131 \u00e7eviri s\u00f6zl\u00fc\u011f\u00fc haz\u0131rlan\u0131yor ("

    instance-of v5, v0, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;

    if-eqz v5, :cond_0

    move-object v5, v0

    check-cast v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;

    iget v6, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->label:I

    const/high16 v7, -0x80000000

    and-int/2addr v6, v7

    if-eqz v6, :cond_0

    iget v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->label:I

    sub-int/2addr v0, v7

    iput v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;

    invoke-direct {v5, v1, v0}, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;-><init>(Lcom/gunes/tv/FreeTranslationClient;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v6

    .line 523
    iget v7, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->label:I

    const/4 v8, 0x3

    const/4 v9, 0x2

    const/4 v12, 0x1

    if-eqz v7, :cond_4

    if-eq v7, v12, :cond_3

    if-eq v7, v9, :cond_2

    if-ne v7, v8, :cond_1

    iget-object v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$7:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$6:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$5:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$4:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$3:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/functions/Function1;

    iget-object v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$2:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$0:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    return-object v0

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->I$3:I

    iget v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->I$2:I

    iget v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->I$1:I

    iget v3, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->I$0:I

    iget-object v4, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$18:Ljava/lang/Object;

    check-cast v4, Ljava/util/Collection;

    iget-object v7, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$17:Ljava/lang/Object;

    check-cast v7, Lcom/gunes/tv/FreeTranslationClient;

    iget-object v7, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$16:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$15:Ljava/lang/Object;

    iget-object v8, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$14:Ljava/lang/Object;

    check-cast v8, Ljava/util/Iterator;

    iget-object v11, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$13:Ljava/lang/Object;

    check-cast v11, Ljava/util/Collection;

    iget-object v12, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$12:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Iterable;

    iget-object v13, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$11:Ljava/lang/Object;

    check-cast v13, Ljava/lang/Iterable;

    iget-object v14, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$10:Ljava/lang/Object;

    check-cast v14, Lcom/google/mlkit/nl/translate/Translator;

    iget-object v15, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$9:Ljava/lang/Object;

    check-cast v15, Lcom/google/mlkit/nl/translate/TranslatorOptions;

    iget-object v9, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$8:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v10, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$7:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    move-object/from16 v17, v0

    iget-object v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$6:Ljava/lang/Object;

    move-object/from16 v18, v0

    check-cast v18, Ljava/lang/String;

    iget-object v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$5:Ljava/lang/Object;

    move-object/from16 v19, v0

    check-cast v19, Ljava/lang/String;

    iget-object v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$4:Ljava/lang/Object;

    move-object/from16 v20, v0

    check-cast v20, Ljava/lang/String;

    iget-object v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$3:Ljava/lang/Object;

    move-object/from16 v21, v0

    check-cast v21, Lkotlin/jvm/functions/Function1;

    iget-object v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$2:Ljava/lang/Object;

    move-object/from16 v22, v0

    check-cast v22, Ljava/lang/String;

    iget-object v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$1:Ljava/lang/Object;

    move-object/from16 v23, v0

    check-cast v23, Ljava/lang/String;

    iget-object v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$0:Ljava/lang/Object;

    move-object/from16 v24, v0

    check-cast v24, Ljava/util/List;

    :try_start_0
    invoke-static/range {v17 .. v17}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, v10

    move-object/from16 v0, v17

    const/4 v10, 0x2

    goto/16 :goto_7

    :catchall_0
    move-exception v0

    move-object v1, v10

    const/4 v10, 0x2

    goto/16 :goto_b

    :cond_3
    move-object/from16 v17, v0

    iget v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->I$0:I

    iget-object v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$11:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/FreeTranslationClient;

    iget-object v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$10:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lcom/google/mlkit/nl/translate/Translator;

    iget-object v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$9:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lcom/google/mlkit/nl/translate/TranslatorOptions;

    iget-object v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$8:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Ljava/lang/String;

    iget-object v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$7:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, Ljava/lang/String;

    iget-object v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$6:Ljava/lang/Object;

    move-object v9, v0

    check-cast v9, Ljava/lang/String;

    iget-object v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$5:Ljava/lang/Object;

    move-object v10, v0

    check-cast v10, Ljava/lang/String;

    iget-object v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$4:Ljava/lang/Object;

    move-object v13, v0

    check-cast v13, Ljava/lang/String;

    iget-object v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$3:Ljava/lang/Object;

    move-object v14, v0

    check-cast v14, Lkotlin/jvm/functions/Function1;

    iget-object v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$2:Ljava/lang/Object;

    move-object v15, v0

    check-cast v15, Ljava/lang/String;

    iget-object v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$1:Ljava/lang/Object;

    move-object/from16 v18, v0

    check-cast v18, Ljava/lang/String;

    iget-object v0, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$0:Ljava/lang/Object;

    move-object/from16 v19, v0

    check-cast v19, Ljava/util/List;

    :try_start_1
    invoke-static/range {v17 .. v17}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v8, v4

    move-object v11, v10

    move v4, v12

    move-object v12, v2

    move-object v10, v9

    move-object/from16 v9, v18

    move-object/from16 v2, v19

    goto/16 :goto_2

    :catchall_1
    move-exception v0

    move-object v12, v2

    move-object v11, v3

    move-object v3, v14

    move-object/from16 v2, v19

    move-object v14, v10

    move-object v10, v9

    move-object/from16 v9, v18

    goto/16 :goto_3

    :cond_4
    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 529
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 530
    :cond_5
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v7, "ROOT"

    invoke-static {v0, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v9, p2

    invoke-virtual {v9, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v10, "toLowerCase(...)"

    invoke-static {v0, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "auto"

    invoke-static {v0, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_6

    move-object v13, v0

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_6

    goto :goto_1

    :cond_6
    const/4 v0, 0x0

    :goto_1
    if-nez v0, :cond_7

    const-string v0, "en"

    :cond_7
    move-object v13, v0

    .line 531
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v0, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v7, p3

    invoke-virtual {v7, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 532
    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    return-object v2

    .line 534
    :cond_8
    invoke-static {v13}, Lcom/google/mlkit/nl/translate/TranslateLanguage;->fromLanguageTag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 535
    invoke-static {v14}, Lcom/google/mlkit/nl/translate/TranslateLanguage;->fromLanguageTag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    if-eqz v10, :cond_13

    if-eqz v15, :cond_13

    .line 538
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "->"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 539
    new-instance v0, Lcom/google/mlkit/nl/translate/TranslatorOptions$Builder;

    invoke-direct {v0}, Lcom/google/mlkit/nl/translate/TranslatorOptions$Builder;-><init>()V

    .line 540
    invoke-virtual {v0, v10}, Lcom/google/mlkit/nl/translate/TranslatorOptions$Builder;->setSourceLanguage(Ljava/lang/String;)Lcom/google/mlkit/nl/translate/TranslatorOptions$Builder;

    move-result-object v0

    .line 541
    invoke-virtual {v0, v15}, Lcom/google/mlkit/nl/translate/TranslatorOptions$Builder;->setTargetLanguage(Ljava/lang/String;)Lcom/google/mlkit/nl/translate/TranslatorOptions$Builder;

    move-result-object v0

    .line 542
    invoke-virtual {v0}, Lcom/google/mlkit/nl/translate/TranslatorOptions$Builder;->build()Lcom/google/mlkit/nl/translate/TranslatorOptions;

    move-result-object v11

    .line 541
    const-string v0, "build(...)"

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move/from16 v19, v12

    .line 543
    invoke-static {v11}, Lcom/google/mlkit/nl/translate/Translation;->getClient(Lcom/google/mlkit/nl/translate/TranslatorOptions;)Lcom/google/mlkit/nl/translate/Translator;

    move-result-object v12

    const-string v0, "getClient(...)"

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 545
    :try_start_2
    sget-object v0, Lcom/gunes/tv/FreeTranslationClient;->readyTranslators:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v8}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {v0, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    if-eqz v3, :cond_9

    .line 546
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u2794 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ")..."

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 547
    :cond_9
    :try_start_3
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/gunes/tv/FreeTranslationClient;

    .line 548
    new-instance v0, Lcom/google/mlkit/common/model/DownloadConditions$Builder;

    invoke-direct {v0}, Lcom/google/mlkit/common/model/DownloadConditions$Builder;-><init>()V

    invoke-virtual {v0}, Lcom/google/mlkit/common/model/DownloadConditions$Builder;->build()Lcom/google/mlkit/common/model/DownloadConditions;

    move-result-object v0

    invoke-interface {v12, v0}, Lcom/google/mlkit/nl/translate/Translator;->downloadModelIfNeeded(Lcom/google/mlkit/common/model/DownloadConditions;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    const-string v4, "downloadModelIfNeeded(...)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$0:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$1:Ljava/lang/Object;

    invoke-static/range {p3 .. p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$2:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$3:Ljava/lang/Object;

    iput-object v13, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$4:Ljava/lang/Object;

    iput-object v14, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$5:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$6:Ljava/lang/Object;

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$7:Ljava/lang/Object;

    iput-object v8, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$8:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$9:Ljava/lang/Object;

    iput-object v12, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$10:Ljava/lang/Object;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$11:Ljava/lang/Object;

    const/4 v4, 0x0

    iput v4, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->I$0:I

    move/from16 v4, v19

    iput v4, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->label:I

    invoke-direct {v1, v0, v5}, Lcom/gunes/tv/FreeTranslationClient;->awaitTask(Lcom/google/android/gms/tasks/Task;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    if-ne v0, v6, :cond_a

    goto/16 :goto_13

    :cond_a
    move-object v7, v14

    move-object v14, v3

    move-object v3, v11

    move-object v11, v7

    move-object v7, v15

    move-object/from16 v15, p3

    .line 549
    :goto_2
    :try_start_4
    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 547
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_4

    :catchall_2
    move-exception v0

    move-object v4, v11

    move-object v11, v3

    move-object v3, v14

    move-object v14, v4

    move-object v4, v8

    goto :goto_3

    :catchall_3
    move-exception v0

    move-object v4, v8

    move-object v7, v15

    move-object/from16 v15, p3

    :goto_3
    :try_start_5
    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v14

    move-object v14, v3

    move-object v3, v11

    move-object v11, v8

    move-object v8, v4

    :goto_4
    const/16 v16, 0x0

    .line 550
    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v20

    if-eqz v20, :cond_b

    move-object v0, v4

    :cond_b
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 552
    sget-object v0, Lcom/gunes/tv/FreeTranslationClient;->readyTranslators:Ljava/util/concurrent/ConcurrentHashMap;

    check-cast v0, Ljava/util/Map;

    const/16 v19, 0x1

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v0, v8, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c
    move-object/from16 v25, v11

    move-object v11, v3

    move-object/from16 v3, v25

    goto :goto_5

    :catchall_4
    move-exception v0

    move-object v1, v0

    goto/16 :goto_10

    :cond_d
    move-object v7, v14

    move-object v14, v3

    move-object v3, v7

    move-object v7, v15

    move-object/from16 v15, p3

    .line 556
    :goto_5
    sget-object v0, Lcom/gunes/tv/FreeTranslationClient;->readyTranslators:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v8}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/16 v19, 0x1

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 557
    move-object v0, v2

    check-cast v0, Ljava/lang/Iterable;

    .line 1170
    new-instance v4, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v4, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 1171
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    move-object/from16 v24, v2

    move-object/from16 v23, v9

    move-object/from16 v18, v10

    move-object/from16 v21, v14

    move-object/from16 v22, v15

    const/4 v2, 0x0

    move-object v10, v7

    move-object v9, v8

    move-object v15, v11

    move-object v14, v12

    move-object v7, v13

    move-object v12, v0

    move-object v13, v12

    move-object v8, v1

    move-object v1, v3

    const/4 v3, 0x0

    :goto_6
    :try_start_6
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 1172
    move-object v11, v0

    check-cast v11, Ljava/lang/String;

    .line 558
    move-object/from16 v17, v11

    check-cast v17, Ljava/lang/CharSequence;

    invoke-static/range {v17 .. v17}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v17

    if-eqz v17, :cond_e

    const-string v0, ""

    move-object v11, v4

    move-object/from16 v17, v13

    move-object v13, v10

    const/4 v10, 0x2

    goto/16 :goto_e

    :cond_e
    move-object/from16 p1, v0

    .line 559
    sget-object v0, Lcom/gunes/tv/FreeTranslationClient;->INSTANCE:Lcom/gunes/tv/FreeTranslationClient;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_a

    :try_start_7
    sget-object v17, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_9

    move-object/from16 p2, v9

    :try_start_8
    invoke-interface {v14, v11}, Lcom/google/mlkit/nl/translate/Translator;->translate(Ljava/lang/String;)Lcom/google/android/gms/tasks/Task;

    move-result-object v9
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    move-object/from16 p3, v10

    :try_start_9
    const-string/jumbo v10, "translate(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static/range {v24 .. v24}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$0:Ljava/lang/Object;

    invoke-static/range {v23 .. v23}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$1:Ljava/lang/Object;

    invoke-static/range {v22 .. v22}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$2:Ljava/lang/Object;

    invoke-static/range {v21 .. v21}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$3:Ljava/lang/Object;

    iput-object v7, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$4:Ljava/lang/Object;

    iput-object v1, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$5:Ljava/lang/Object;

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$6:Ljava/lang/Object;

    invoke-static/range {p3 .. p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$7:Ljava/lang/Object;

    invoke-static/range {p2 .. p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$8:Ljava/lang/Object;

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$9:Ljava/lang/Object;

    iput-object v14, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$10:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$11:Ljava/lang/Object;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$12:Ljava/lang/Object;

    iput-object v4, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$13:Ljava/lang/Object;

    iput-object v8, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$14:Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$15:Ljava/lang/Object;

    iput-object v11, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$16:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$17:Ljava/lang/Object;

    iput-object v4, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$18:Ljava/lang/Object;

    iput v3, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->I$0:I

    iput v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->I$1:I

    const/4 v10, 0x0

    iput v10, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->I$2:I

    iput v10, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->I$3:I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    const/4 v10, 0x2

    :try_start_a
    iput v10, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->label:I

    invoke-direct {v0, v9, v5}, Lcom/gunes/tv/FreeTranslationClient;->awaitTask(Lcom/google/android/gms/tasks/Task;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    if-ne v0, v6, :cond_f

    goto/16 :goto_13

    :cond_f
    move-object/from16 v9, p2

    move-object/from16 v19, v1

    move-object/from16 v20, v7

    move-object v7, v11

    move-object/from16 v1, p3

    move-object v11, v4

    :goto_7
    :try_start_b
    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_c

    :catchall_5
    move-exception v0

    goto :goto_b

    :catchall_6
    move-exception v0

    goto :goto_9

    :catchall_7
    move-exception v0

    goto :goto_8

    :catchall_8
    move-exception v0

    move-object/from16 p3, v10

    :goto_8
    const/4 v10, 0x2

    :goto_9
    move-object/from16 v9, p2

    goto :goto_a

    :catchall_9
    move-exception v0

    move-object/from16 p2, v9

    move-object/from16 p3, v10

    const/4 v10, 0x2

    :goto_a
    move-object/from16 v19, v1

    move-object/from16 v20, v7

    move-object v7, v11

    move-object/from16 v1, p3

    move-object v11, v4

    :goto_b
    :try_start_c
    sget-object v17, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_c
    move-object/from16 v17, v13

    move-object v13, v1

    move-object/from16 v1, v19

    move-object/from16 v19, v18

    move-object/from16 v18, v15

    move-object v15, v12

    move-object v12, v9

    move-object v9, v8

    move-object/from16 v8, v20

    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v20

    if-nez v20, :cond_10

    goto :goto_d

    .line 560
    :cond_10
    sget-object v0, Lcom/gunes/tv/FreeTranslationClient;->INSTANCE:Lcom/gunes/tv/FreeTranslationClient;

    invoke-direct {v0, v7, v8, v1}, Lcom/gunes/tv/FreeTranslationClient;->translateViaMyMemoryFallback(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 559
    :goto_d
    check-cast v0, Ljava/lang/String;

    move-object v7, v8

    move-object v8, v9

    move-object v9, v12

    move-object v12, v15

    move-object/from16 v15, v18

    move-object/from16 v18, v19

    .line 1172
    :goto_e
    invoke-interface {v4, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object v4, v11

    move-object v10, v13

    move-object/from16 v13, v17

    goto/16 :goto_6

    :catchall_a
    move-exception v0

    move-object v1, v0

    move-object v12, v14

    goto :goto_10

    .line 1173
    :cond_11
    check-cast v4, Ljava/util/List;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_a

    .line 565
    :try_start_d
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/gunes/tv/FreeTranslationClient;

    invoke-interface {v14}, Lcom/google/mlkit/nl/translate/Translator;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_b

    goto :goto_f

    :catchall_b
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_f
    return-object v4

    :cond_12
    :try_start_e
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/gunes/tv/FreeTranslationClient;

    invoke-interface {v12}, Lcom/google/mlkit/nl/translate/Translator;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_c

    goto :goto_12

    :catchall_c
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_12

    :goto_10
    :try_start_f
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-interface {v12}, Lcom/google/mlkit/nl/translate/Translator;->close()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_d

    goto :goto_11

    :catchall_d
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_11
    throw v1

    :cond_13
    move-object v7, v14

    move-object v14, v3

    move-object v3, v7

    move-object v7, v15

    move-object/from16 v15, p3

    .line 570
    :goto_12
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/FreeTranslationClient$translateBatch$4;

    const/4 v4, 0x0

    invoke-direct {v1, v2, v13, v3, v4}, Lcom/gunes/tv/FreeTranslationClient$translateBatch$4;-><init>(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$0:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$1:Ljava/lang/Object;

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$2:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$3:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$4:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$5:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$6:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$7:Ljava/lang/Object;

    const/4 v4, 0x0

    iput-object v4, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$8:Ljava/lang/Object;

    iput-object v4, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$9:Ljava/lang/Object;

    iput-object v4, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$10:Ljava/lang/Object;

    iput-object v4, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->L$11:Ljava/lang/Object;

    const/4 v2, 0x3

    iput v2, v5, Lcom/gunes/tv/FreeTranslationClient$translateBatch$1;->label:I

    invoke-static {v0, v1, v5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v6, :cond_14

    :goto_13
    return-object v6

    :cond_14
    return-object v0
.end method
