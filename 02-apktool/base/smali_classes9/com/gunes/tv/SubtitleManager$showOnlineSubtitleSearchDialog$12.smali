.class final Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SubtitleManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SubtitleManager;->showOnlineSubtitleSearchDialog(Ljava/lang/String;Lcom/gunes/tv/SubtitleManager$MediaSubtitleMetadata;)V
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSubtitleManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SubtitleManager.kt\ncom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,4385:1\n1#2:4386\n*E\n"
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
    c = "com.gunes.tv.SubtitleManager$showOnlineSubtitleSearchDialog$12"
    f = "SubtitleManager.kt"
    i = {
        0x1,
        0x1
    }
    l = {
        0xad2,
        0xad5
    }
    m = "invokeSuspend"
    n = {
        "tmdbResult",
        "discoveredId"
    }
    s = {
        "L$0",
        "L$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $initialName:Ljava/lang/String;

.field final synthetic $isSeries:Z

.field final synthetic $searchIdBox:Landroid/widget/EditText;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;ZLandroid/widget/EditText;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Landroid/widget/EditText;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;->$initialName:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;->$isSeries:Z

    iput-object p3, p0, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;->$searchIdBox:Landroid/widget/EditText;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance p1, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;->$initialName:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;->$isSeries:Z

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;->$searchIdBox:Landroid/widget/EditText;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;-><init>(Ljava/lang/String;ZLandroid/widget/EditText;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    const-string/jumbo v0, "tmdb_"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 2768
    iget v2, p0, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;->label:I

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_2

    if-eq v2, v5, :cond_1

    if-ne v2, v3, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, p0, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_3

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :try_start_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2770
    :try_start_2
    sget-object p1, Lcom/gunes/tv/TmdbMetadataFetcher;->INSTANCE:Lcom/gunes/tv/TmdbMetadataFetcher;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;->$initialName:Ljava/lang/String;

    iget-boolean v6, p0, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;->$isSeries:Z

    xor-int/2addr v6, v5

    move-object v7, p0

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput v5, p0, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;->label:I

    invoke-virtual {p1, v2, v4, v6, v7}, Lcom/gunes/tv/TmdbMetadataFetcher;->fetchMetadataBySearch(Ljava/lang/String;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    goto :goto_2

    .line 2768
    :cond_3
    :goto_0
    check-cast p1, Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;

    if-eqz p1, :cond_4

    .line 2771
    invoke-virtual {p1}, Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;->getImdbId()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_6

    :cond_4
    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lcom/gunes/tv/TmdbMetadataFetcher$TmdbResult;->getTmdbId()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_5

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_5
    move-object v2, v4

    .line 2772
    :cond_6
    :goto_1
    move-object v0, v2

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_8

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_3

    .line 2773
    :cond_7
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12$1;

    iget-object v6, p0, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;->$searchIdBox:Landroid/widget/EditText;

    invoke-direct {v5, v6, v2, v4}, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12$1;-><init>(Landroid/widget/EditText;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;->L$0:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;->L$1:Ljava/lang/Object;

    iput v3, p0, Lcom/gunes/tv/SubtitleManager$showOnlineSubtitleSearchDialog$12;->label:I

    invoke-static {v0, v5, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    if-ne p1, v1, :cond_8

    :goto_2
    return-object v1

    .line 2780
    :catch_0
    :cond_8
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
