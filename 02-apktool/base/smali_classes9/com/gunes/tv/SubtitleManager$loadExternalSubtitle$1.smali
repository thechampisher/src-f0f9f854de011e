.class final Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SubtitleManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SubtitleManager;->loadExternalSubtitle(Landroid/net/Uri;ZLjava/lang/String;Ljava/lang/String;ZLjava/lang/Long;)V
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
    c = "com.gunes.tv.SubtitleManager$loadExternalSubtitle$1"
    f = "SubtitleManager.kt"
    i = {
        0x0
    }
    l = {
        0x231
    }
    m = "invokeSuspend"
    n = {
        "parsedCues"
    }
    s = {
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $isDelayAdjustment:Z

.field final synthetic $languageCode:Ljava/lang/String;

.field final synthetic $languageName:Ljava/lang/String;

.field final synthetic $myGen:J

.field final synthetic $showToast:Z

.field final synthetic $uri:Landroid/net/Uri;

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/SubtitleManager;


# direct methods
.method constructor <init>(Landroid/net/Uri;Lcom/gunes/tv/SubtitleManager;JZZLjava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Lcom/gunes/tv/SubtitleManager;",
            "JZZ",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$uri:Landroid/net/Uri;

    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iput-wide p3, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$myGen:J

    iput-boolean p5, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$isDelayAdjustment:Z

    iput-boolean p6, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$showToast:Z

    iput-object p7, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$languageName:Ljava/lang/String;

    iput-object p8, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$languageCode:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p9}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10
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

    new-instance v0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$uri:Landroid/net/Uri;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-wide v3, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$myGen:J

    iget-boolean v5, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$isDelayAdjustment:Z

    iget-boolean v6, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$showToast:Z

    iget-object v7, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$languageName:Ljava/lang/String;

    iget-object v8, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$languageCode:Ljava/lang/String;

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;-><init>(Landroid/net/Uri;Lcom/gunes/tv/SubtitleManager;JZZLjava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 546
    iget v0, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->label:I

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 548
    :try_start_0
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$uri:Landroid/net/Uri;

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object p1

    const-string v0, "file"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 549
    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$uri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    const-string v0, ""

    :cond_2
    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 550
    sget-object v0, Lcom/gunes/tv/SubtitleParserHelper;->INSTANCE:Lcom/gunes/tv/SubtitleParserHelper;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/SubtitleParserHelper;->parseFile(Ljava/io/File;)Ljava/util/List;

    move-result-object p1

    goto :goto_1

    .line 552
    :cond_3
    iget-object p1, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {p1}, Lcom/gunes/tv/SubtitleManager;->access$getContext$p(Lcom/gunes/tv/SubtitleManager;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$uri:Landroid/net/Uri;

    invoke-virtual {p1, v0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    if-eqz p1, :cond_5

    check-cast p1, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object v0, p1

    check-cast v0, Ljava/io/InputStream;

    .line 553
    sget-object v3, Lcom/gunes/tv/SubtitleParserHelper;->INSTANCE:Lcom/gunes/tv/SubtitleParserHelper;

    invoke-virtual {v3, v0}, Lcom/gunes/tv/SubtitleParserHelper;->parseInputStream(Ljava/io/InputStream;)Ljava/util/List;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v3, 0x0

    .line 552
    :try_start_2
    invoke-static {p1, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    move-object p1, v0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v3, v0

    :try_start_3
    throw v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-static {p1, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .line 554
    :cond_5
    :goto_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 557
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Altyaz\u0131 ayr\u0131\u015ft\u0131rma hatas\u0131: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast p1, Ljava/lang/Throwable;

    const-string v3, "SubtitleManager"

    invoke-static {v3, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 558
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    :goto_1
    move-object v7, p1

    .line 561
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;

    iget-object v4, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-wide v5, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$myGen:J

    iget-boolean v8, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$isDelayAdjustment:Z

    iget-boolean v9, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$showToast:Z

    iget-object v10, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$languageName:Ljava/lang/String;

    iget-object v11, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$languageCode:Ljava/lang/String;

    iget-object v12, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->$uri:Landroid/net/Uri;

    const/4 v13, 0x0

    invoke-direct/range {v3 .. v13}, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1$1;-><init>(Lcom/gunes/tv/SubtitleManager;JLjava/util/List;ZZLjava/lang/String;Ljava/lang/String;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v0, p0

    check-cast v0, Lkotlin/coroutines/Continuation;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/gunes/tv/SubtitleManager$loadExternalSubtitle$1;->label:I

    invoke-static {p1, v3, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_6

    return-object v1

    .line 612
    :cond_6
    :goto_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
