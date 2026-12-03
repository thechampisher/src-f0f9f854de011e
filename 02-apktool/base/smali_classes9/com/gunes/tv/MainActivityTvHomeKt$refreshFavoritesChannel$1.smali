.class final Lcom/gunes/tv/MainActivityTvHomeKt$refreshFavoritesChannel$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityTvHome.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityTvHomeKt;->refreshFavoritesChannel(Lcom/gunes/tv/MainActivity;)V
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
    c = "com.gunes.tv.MainActivityTvHomeKt$refreshFavoritesChannel$1"
    f = "MainActivityTvHome.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $this_refreshFavoritesChannel:Lcom/gunes/tv/MainActivity;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MainActivity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityTvHomeKt$refreshFavoritesChannel$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshFavoritesChannel$1;->$this_refreshFavoritesChannel:Lcom/gunes/tv/MainActivity;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1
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

    new-instance p1, Lcom/gunes/tv/MainActivityTvHomeKt$refreshFavoritesChannel$1;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshFavoritesChannel$1;->$this_refreshFavoritesChannel:Lcom/gunes/tv/MainActivity;

    invoke-direct {p1, v0, p2}, Lcom/gunes/tv/MainActivityTvHomeKt$refreshFavoritesChannel$1;-><init>(Lcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityTvHomeKt$refreshFavoritesChannel$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityTvHomeKt$refreshFavoritesChannel$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityTvHomeKt$refreshFavoritesChannel$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityTvHomeKt$refreshFavoritesChannel$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 72
    iget v0, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshFavoritesChannel$1;->label:I

    if-nez v0, :cond_2

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 74
    :try_start_0
    iget-object p1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshFavoritesChannel$1;->$this_refreshFavoritesChannel:Lcom/gunes/tv/MainActivity;

    const-string v0, "favorites"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/gunes/tv/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 76
    :try_start_1
    const-string v0, "global_tv_favorites"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 77
    new-instance v0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshFavoritesChannel$1$channels$type$1;

    invoke-direct {v0}, Lcom/gunes/tv/MainActivityTvHomeKt$refreshFavoritesChannel$1$channels$type$1;-><init>()V

    invoke-virtual {v0}, Lcom/gunes/tv/MainActivityTvHomeKt$refreshFavoritesChannel$1$channels$type$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 78
    iget-object v1, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshFavoritesChannel$1;->$this_refreshFavoritesChannel:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v1}, Lcom/gunes/tv/MainActivity;->getGson$app_release()Lcom/google/gson/Gson;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-nez p1, :cond_1

    :cond_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 80
    :catch_0
    :try_start_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    .line 82
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/gunes/tv/MainActivityTvHomeKt$refreshFavoritesChannel$1;->$this_refreshFavoritesChannel:Lcom/gunes/tv/MainActivity;

    invoke-static {v0}, Lcom/gunes/tv/MainActivityTvHomeKt;->getTvHomeScreenManager(Lcom/gunes/tv/MainActivity;)Lcom/gunes/tv/TvHomeScreenManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/gunes/tv/TvHomeScreenManager;->updateFavoritesChannel(Ljava/util/List;)J
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 84
    const-string v0, "Favori Kanallar channel guncellenemedi"

    check-cast p1, Ljava/lang/Throwable;

    const-string v1, "TvHome"

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 86
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 72
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
