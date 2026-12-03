.class final Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentChannels.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Lcom/gunes/tv/ChannelStreamSource;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/ChannelStreamSource;",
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
    c = "com.gunes.tv.PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1"
    f = "PlayerFragmentChannels.kt"
    i = {}
    l = {
        0x2f2
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $activeUrl:Ljava/lang/String;

.field final synthetic $channel:Lcom/gunes/tv/Channel;

.field final synthetic $providerId:Ljava/lang/String;

.field final synthetic $this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/Channel;Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/Channel;",
            "Lcom/gunes/tv/PlayerFragment;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;->$channel:Lcom/gunes/tv/Channel;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    iput-object p3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;->$activeUrl:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;->$providerId:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;->$channel:Lcom/gunes/tv/Channel;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;->$activeUrl:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;->$providerId:Ljava/lang/String;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;-><init>(Lcom/gunes/tv/Channel;Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/ChannelStreamSource;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 753
    iget v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 754
    sget-object v1, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    move p1, v2

    .line 755
    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;->$channel:Lcom/gunes/tv/Channel;

    .line 756
    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/PlayerFragment;->getTriedBackupUrlsInCycle$app_release()Ljava/util/LinkedHashSet;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    .line 757
    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;->$this_handleSevereLiveStreamIssue:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->getProviderLevelHeaders$app_release()Ljava/util/Map;

    move-result-object v4

    .line 758
    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;->$activeUrl:Ljava/lang/String;

    .line 761
    iget-object v9, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;->$providerId:Ljava/lang/String;

    .line 754
    move-object v11, p0

    check-cast v11, Lkotlin/coroutines/Continuation;

    iput p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$handleSevereLiveStreamIssue$2$healthySource$1;->label:I

    const/4 v6, 0x1

    const-wide/16 v7, 0xaf0

    const/4 v10, 0x0

    const/16 v12, 0x80

    const/4 v13, 0x0

    invoke-static/range {v1 .. v13}, Lcom/gunes/tv/ChannelStreamHealthManager;->findFirstHealthyBackupSource$default(Lcom/gunes/tv/ChannelStreamHealthManager;Lcom/gunes/tv/Channel;Ljava/util/Set;Ljava/util/Map;Ljava/lang/String;ZJLjava/lang/String;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    return-object p1
.end method
