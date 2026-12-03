.class final Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentChannels.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentChannelsKt;->saveToRecentlyWatched(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/Channel;)V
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
    c = "com.gunes.tv.PlayerFragmentChannelsKt$saveToRecentlyWatched$1"
    f = "PlayerFragmentChannels.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $appContext:Landroid/content/Context;

.field final synthetic $categoryName:Ljava/lang/String;

.field final synthetic $channel:Lcom/gunes/tv/Channel;

.field final synthetic $pid:Ljava/lang/String;

.field final synthetic $radio:Z

.field label:I


# direct methods
.method public static synthetic $r8$lambda$4KUls9FCvBqzxPuAMfzESw3GN44(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->invokeSuspend$lambda$0(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z

    move-result p0

    return p0
.end method

.method constructor <init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;ZLcom/gunes/tv/Channel;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Z",
            "Lcom/gunes/tv/Channel;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->$pid:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->$appContext:Landroid/content/Context;

    iput-object p3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->$categoryName:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->$radio:Z

    iput-object p5, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->$channel:Lcom/gunes/tv/Channel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0(Lcom/gunes/tv/Channel;Lcom/gunes/tv/Channel;)Z
    .locals 0

    .line 1248
    invoke-virtual {p1}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->$pid:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->$appContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->$categoryName:Ljava/lang/String;

    iget-boolean v4, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->$radio:Z

    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->$channel:Lcom/gunes/tv/Channel;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;-><init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;ZLcom/gunes/tv/Channel;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1232
    iget v0, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->label:I

    if-nez v0, :cond_4

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1233
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->$pid:Ljava/lang/String;

    check-cast p1, Ljava/lang/CharSequence;

    if-eqz p1, :cond_1

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 1234
    :cond_0
    new-instance p1, Lcom/gunes/tv/CategoryPreferenceManager;

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->$appContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/gunes/tv/CategoryPreferenceManager;-><init>(Landroid/content/Context;)V

    .line 1235
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->$categoryName:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->$pid:Ljava/lang/String;

    const-string v2, "live_channel"

    invoke-virtual {p1, v0, v1, v2}, Lcom/gunes/tv/CategoryPreferenceManager;->isHidden(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 1237
    :cond_1
    :goto_0
    iget-boolean p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->$radio:Z

    if-eqz p1, :cond_2

    .line 1238
    new-instance p1, Lkotlin/Pair;

    const-string/jumbo v0, "recently_watched_radios"

    invoke-direct {p1, v0, v0}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1

    .line 1240
    :cond_2
    new-instance p1, Lkotlin/Pair;

    const-string/jumbo v0, "recently_watched"

    const-string/jumbo v1, "recently_watched_channels"

    invoke-direct {p1, v0, v1}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1237
    :goto_1
    invoke-virtual {p1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 1241
    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->$appContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1243
    :try_start_0
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    const/4 v3, 0x0

    .line 1244
    invoke-interface {v0, p1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1245
    new-instance v4, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1$currentChannels$1;

    invoke-direct {v4}, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1$currentChannels$1;-><init>()V

    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1$currentChannels$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v4

    .line 1243
    invoke-virtual {v1, v3, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_3

    .line 1246
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 1247
    :catch_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 1248
    :cond_3
    :goto_2
    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->$channel:Lcom/gunes/tv/Channel;

    new-instance v4, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3}, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/Channel;)V

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 1249
    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$saveToRecentlyWatched$1;->$channel:Lcom/gunes/tv/Channel;

    invoke-interface {v1, v2, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1250
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    check-cast v1, Ljava/lang/Iterable;

    const/16 v3, 0x14

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1251
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 1232
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
