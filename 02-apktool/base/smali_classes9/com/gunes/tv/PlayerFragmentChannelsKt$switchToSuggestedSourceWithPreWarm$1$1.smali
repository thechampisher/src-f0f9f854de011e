.class final Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentChannels.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Ljava/lang/Boolean;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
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
    c = "com.gunes.tv.PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1"
    f = "PlayerFragmentChannels.kt"
    i = {}
    l = {
        0x3a3
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $channel:Lcom/gunes/tv/Channel;

.field final synthetic $providerId:Ljava/lang/String;

.field final synthetic $targetSource:Lcom/gunes/tv/ChannelStreamSource;

.field final synthetic $this_switchToSuggestedSourceWithPreWarm:Lcom/gunes/tv/PlayerFragment;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelStreamSource;",
            "Lcom/gunes/tv/Channel;",
            "Lcom/gunes/tv/PlayerFragment;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;->$targetSource:Lcom/gunes/tv/ChannelStreamSource;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;->$channel:Lcom/gunes/tv/Channel;

    iput-object p3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;->$this_switchToSuggestedSourceWithPreWarm:Lcom/gunes/tv/PlayerFragment;

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;->$providerId:Ljava/lang/String;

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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;->$targetSource:Lcom/gunes/tv/ChannelStreamSource;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;->$channel:Lcom/gunes/tv/Channel;

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;->$this_switchToSuggestedSourceWithPreWarm:Lcom/gunes/tv/PlayerFragment;

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;->$providerId:Ljava/lang/String;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;-><init>(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 930
    iget v1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;->label:I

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

    .line 931
    sget-object v1, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    move p1, v2

    .line 932
    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;->$targetSource:Lcom/gunes/tv/ChannelStreamSource;

    .line 933
    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;->$channel:Lcom/gunes/tv/Channel;

    .line 934
    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;->$this_switchToSuggestedSourceWithPreWarm:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->getProviderLevelHeaders$app_release()Ljava/util/Map;

    move-result-object v4

    .line 936
    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;->$providerId:Ljava/lang/String;

    move-object v8, p0

    check-cast v8, Lkotlin/coroutines/Continuation;

    .line 931
    iput p1, p0, Lcom/gunes/tv/PlayerFragmentChannelsKt$switchToSuggestedSourceWithPreWarm$1$1;->label:I

    const-wide/16 v5, 0x5dc

    invoke-virtual/range {v1 .. v8}, Lcom/gunes/tv/ChannelStreamHealthManager;->preWarmSourceForSeamlessSwitch(Lcom/gunes/tv/ChannelStreamSource;Lcom/gunes/tv/Channel;Ljava/util/Map;JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    return-object p1
.end method
