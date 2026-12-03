.class final Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "GhostGeckoExtractor.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/GhostGeckoExtractor;->handleExtensionEvent(Lorg/json/JSONObject;)V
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
    value = "SMAP\nGhostGeckoExtractor.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GhostGeckoExtractor.kt\ncom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1211:1\n1#2:1212\n*E\n"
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
    c = "com.gunes.tv.GhostGeckoExtractor$handleExtensionEvent$5"
    f = "GhostGeckoExtractor.kt"
    i = {}
    l = {
        0x3eb
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $detectedFormat:Lcom/gunes/tv/MediaSourceType;

.field final synthetic $headersMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $isPassiveGuess:Z

.field final synthetic $mediaUrl:Ljava/lang/String;

.field final synthetic $source:Ljava/lang/String;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/GhostGeckoExtractor;


# direct methods
.method public static synthetic $r8$lambda$HKQ2v9Qg5yAhgrjdhghZ97YuQQ0(Lcom/gunes/tv/GhostGeckoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/MediaSourceType;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->invokeSuspend$lambda$0$3(Lcom/gunes/tv/GhostGeckoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/MediaSourceType;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Mr1mGtCVlbLqf-WtYceTQLoyNic(Lcom/gunes/tv/GhostGeckoExtractor;Lcom/gunes/tv/StreamProbeValidator$ValidationResult;Ljava/lang/String;Ljava/lang/String;ZLjava/util/Map;Lcom/gunes/tv/MediaSourceType;)V
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->invokeSuspend$lambda$0(Lcom/gunes/tv/GhostGeckoExtractor;Lcom/gunes/tv/StreamProbeValidator$ValidationResult;Ljava/lang/String;Ljava/lang/String;ZLjava/util/Map;Lcom/gunes/tv/MediaSourceType;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zTBZzpEVXDpzqYvM6zUxBICrSpg(Lcom/gunes/tv/GhostGeckoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/MediaSourceType;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->invokeSuspend$lambda$0$4(Lcom/gunes/tv/GhostGeckoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/MediaSourceType;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/GhostGeckoExtractor;Ljava/lang/String;ZLcom/gunes/tv/MediaSourceType;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/gunes/tv/GhostGeckoExtractor;",
            "Ljava/lang/String;",
            "Z",
            "Lcom/gunes/tv/MediaSourceType;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->$mediaUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->$headersMap:Ljava/util/Map;

    iput-object p3, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    iput-object p4, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->$source:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->$isPassiveGuess:Z

    iput-object p6, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->$detectedFormat:Lcom/gunes/tv/MediaSourceType;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$0(Lcom/gunes/tv/GhostGeckoExtractor;Lcom/gunes/tv/StreamProbeValidator$ValidationResult;Ljava/lang/String;Ljava/lang/String;ZLjava/util/Map;Lcom/gunes/tv/MediaSourceType;)V
    .locals 7

    .line 1005
    invoke-static {p0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$isFinished$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 1008
    :cond_0
    instance-of v0, p1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidLive;

    const/16 v1, 0x78

    if-eqz v0, :cond_1

    .line 1009
    const-string p4, "GhostGeckoExtractor"

    check-cast p1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidLive;

    invoke-virtual {p1}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidLive;->getDetails()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v1}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u26a1 [Fast-Track] Canl\u0131 TV do\u011fruland\u0131 ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") -> An\u0131nda ba\u015flat\u0131l\u0131yor: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1010
    invoke-static {p0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getDetectedSubtitles$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/util/List;

    move-result-object p4

    monitor-enter p4

    :try_start_0
    invoke-static {p0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getDetectedSubtitles$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p4

    .line 1011
    invoke-virtual {p1}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidLive;->getDetails()Ljava/lang/String;

    move-result-object p1

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " [FastLive: "

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v1, p0

    move-object v2, p2

    move-object v3, p5

    move-object v4, p6

    invoke-static/range {v1 .. v6}, Lcom/gunes/tv/GhostGeckoExtractor;->access$handleExtensionEvent$finishWithResult(Lcom/gunes/tv/GhostGeckoExtractor;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 1010
    monitor-exit p4

    throw p0

    :cond_1
    move-object v0, p0

    move-object v3, p2

    move-object v2, p5

    move-object v5, p6

    .line 1013
    instance-of p0, p1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidVod;

    if-eqz p0, :cond_2

    .line 1014
    const-string p0, "GhostGeckoExtractor"

    check-cast p1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidVod;

    invoke-virtual {p1}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidVod;->getDetails()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, v1}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p4

    new-instance p5, Ljava/lang/StringBuilder;

    const-string/jumbo p6, "\u26a1 [Fast-Track] Dizi/Film VOD do\u011fruland\u0131 ("

    invoke-direct {p5, p6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ") -> An\u0131nda ba\u015flat\u0131l\u0131yor: "

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1015
    invoke-static {v0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getDetectedSubtitles$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/util/List;

    move-result-object p0

    monitor-enter p0

    :try_start_1
    invoke-static {v0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getDetectedSubtitles$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/util/List;

    move-result-object p2

    check-cast p2, Ljava/lang/Iterable;

    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit p0

    .line 1016
    invoke-virtual {p1}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$ValidVod;->getDetails()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " [FastVod: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    move-object v1, v3

    move-object v3, v5

    move-object v5, p0

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/GhostGeckoExtractor;->access$handleExtensionEvent$finishWithResult(Lcom/gunes/tv/GhostGeckoExtractor;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;Ljava/lang/String;)V

    return-void

    :catchall_1
    move-exception v0

    move-object p1, v0

    .line 1015
    monitor-exit p0

    throw p1

    .line 1018
    :cond_2
    instance-of p0, p1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;

    if-eqz p0, :cond_3

    .line 1019
    const-string p0, "GhostGeckoExtractor"

    check-cast p1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;

    invoke-virtual {p1}, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Invalid;->getReason()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, v1}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string/jumbo p4, "\ud83d\udeab [Probe Reddedildi] "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1022
    :cond_3
    instance-of p0, p1, Lcom/gunes/tv/StreamProbeValidator$ValidationResult$Indeterminate;

    if-eqz p0, :cond_7

    if-nez p4, :cond_5

    .line 1025
    invoke-static {v0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getDetectedSubtitles$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/util/List;

    move-result-object p0

    monitor-enter p0

    :try_start_2
    invoke-static {v0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getDetectedSubtitles$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    monitor-exit p0

    .line 1026
    move-object p0, v4

    check-cast p0, Ljava/util/Collection;

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_4

    .line 1027
    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v1, v3

    move-object v3, v5

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/GhostGeckoExtractor;->access$handleExtensionEvent$finishWithResult(Lcom/gunes/tv/GhostGeckoExtractor;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;Ljava/lang/String;)V

    return-void

    :cond_4
    move-object v4, v2

    move-object v2, p3

    .line 1029
    invoke-static {v0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getMainHandler$p(Lcom/gunes/tv/GhostGeckoExtractor;)Landroid/os/Handler;

    move-result-object p0

    move-object v1, v0

    new-instance v0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5$$ExternalSyntheticLambda0;

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/GhostGeckoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/MediaSourceType;)V

    const-wide/16 p1, 0x15e

    invoke-virtual {p0, v0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :catchall_2
    move-exception v0

    move-object p1, v0

    .line 1025
    monitor-exit p0

    throw p1

    :cond_5
    move-object v4, v2

    move-object v2, p3

    .line 1035
    invoke-static {v0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getPendingPassiveCandidateRunnable$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/lang/Runnable;

    move-result-object p0

    if-nez p0, :cond_6

    invoke-static {v0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$isFinished$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-nez p0, :cond_6

    move-object v1, v0

    .line 1036
    new-instance v0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5$$ExternalSyntheticLambda1;

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5$$ExternalSyntheticLambda1;-><init>(Lcom/gunes/tv/GhostGeckoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/MediaSourceType;)V

    move-object p0, v0

    move-object v0, v1

    .line 1042
    invoke-static {v0, p0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$setPendingPassiveCandidateRunnable$p(Lcom/gunes/tv/GhostGeckoExtractor;Ljava/lang/Runnable;)V

    .line 1043
    invoke-static {v0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getMainHandler$p(Lcom/gunes/tv/GhostGeckoExtractor;)Landroid/os/Handler;

    move-result-object p1

    const-wide/16 p2, 0x4b0

    invoke-virtual {p1, p0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_6
    :goto_0
    return-void

    .line 1007
    :cond_7
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0
.end method

.method private static final invokeSuspend$lambda$0$3(Lcom/gunes/tv/GhostGeckoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/MediaSourceType;)V
    .locals 8

    .line 1030
    invoke-static {p0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getDetectedSubtitles$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/util/List;

    move-result-object v1

    monitor-enter v1

    :try_start_0
    invoke-static {p0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getDetectedSubtitles$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    .line 1031
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v2, p0

    move-object v7, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-static/range {v2 .. v7}, Lcom/gunes/tv/GhostGeckoExtractor;->access$handleExtensionEvent$finishWithResult(Lcom/gunes/tv/GhostGeckoExtractor;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 1030
    monitor-exit v1

    throw p0
.end method

.method private static final invokeSuspend$lambda$0$4(Lcom/gunes/tv/GhostGeckoExtractor;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/MediaSourceType;)V
    .locals 8

    .line 1037
    invoke-static {p0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$isFinished$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1038
    invoke-static {p0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getDetectedSubtitles$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/util/List;

    move-result-object v1

    monitor-enter v1

    :try_start_0
    invoke-static {p0}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getDetectedSubtitles$p(Lcom/gunes/tv/GhostGeckoExtractor;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    .line 1039
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " (fallback)"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object v2, p0

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-static/range {v2 .. v7}, Lcom/gunes/tv/GhostGeckoExtractor;->access$handleExtensionEvent$finishWithResult(Lcom/gunes/tv/GhostGeckoExtractor;Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/MediaSourceType;Ljava/util/List;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 1038
    monitor-exit v1

    throw p0

    :cond_0
    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance v0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;

    iget-object v1, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->$mediaUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->$headersMap:Ljava/util/Map;

    iget-object v3, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    iget-object v4, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->$source:Ljava/lang/String;

    iget-boolean v5, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->$isPassiveGuess:Z

    iget-object v6, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->$detectedFormat:Lcom/gunes/tv/MediaSourceType;

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/gunes/tv/GhostGeckoExtractor;Ljava/lang/String;ZLcom/gunes/tv/MediaSourceType;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1002
    iget v1, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1003
    sget-object p1, Lcom/gunes/tv/StreamProbeValidator;->INSTANCE:Lcom/gunes/tv/StreamProbeValidator;

    iget-object v1, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->$mediaUrl:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->$headersMap:Ljava/util/Map;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->label:I

    invoke-virtual {p1, v1, v3, v4}, Lcom/gunes/tv/StreamProbeValidator;->probeStream(Ljava/lang/String;Ljava/util/Map;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    .line 1002
    :cond_2
    :goto_0
    move-object v2, p1

    check-cast v2, Lcom/gunes/tv/StreamProbeValidator$ValidationResult;

    .line 1004
    iget-object p1, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    invoke-static {p1}, Lcom/gunes/tv/GhostGeckoExtractor;->access$getMainHandler$p(Lcom/gunes/tv/GhostGeckoExtractor;)Landroid/os/Handler;

    move-result-object p1

    iget-object v1, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->this$0:Lcom/gunes/tv/GhostGeckoExtractor;

    iget-object v3, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->$mediaUrl:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->$source:Ljava/lang/String;

    iget-boolean v5, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->$isPassiveGuess:Z

    iget-object v6, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->$headersMap:Ljava/util/Map;

    iget-object v7, p0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5;->$detectedFormat:Lcom/gunes/tv/MediaSourceType;

    new-instance v0, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5$$ExternalSyntheticLambda2;

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/GhostGeckoExtractor$handleExtensionEvent$5$$ExternalSyntheticLambda2;-><init>(Lcom/gunes/tv/GhostGeckoExtractor;Lcom/gunes/tv/StreamProbeValidator$ValidationResult;Ljava/lang/String;Ljava/lang/String;ZLjava/util/Map;Lcom/gunes/tv/MediaSourceType;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1049
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
