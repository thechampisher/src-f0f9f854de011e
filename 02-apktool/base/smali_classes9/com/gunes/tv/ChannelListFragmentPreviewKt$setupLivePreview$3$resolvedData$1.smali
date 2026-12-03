.class final Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelListFragmentPreview.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Lkotlin/Pair<",
        "+",
        "Ljava/lang/String;",
        "+",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "+",
        "Ljava/lang/String;",
        ">;>;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0010$\n\u0002\u0018\u0002\u0010\u0000\u001a\u001a\u0012\u0004\u0012\u00020\u0002\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00020\u00030\u0001*\u00020\u0004H\n"
    }
    d2 = {
        "<anonymous>",
        "Lkotlin/Pair;",
        "",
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
    c = "com.gunes.tv.ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1"
    f = "ChannelListFragmentPreview.kt"
    i = {}
    l = {
        0x72
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $channel:Lcom/gunes/tv/Channel;

.field final synthetic $this_setupLivePreview:Lcom/gunes/tv/ChannelListFragment;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelListFragment;",
            "Lcom/gunes/tv/Channel;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1;->$this_setupLivePreview:Lcom/gunes/tv/ChannelListFragment;

    iput-object p2, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1;->$channel:Lcom/gunes/tv/Channel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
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

    new-instance p1, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1;

    iget-object v0, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1;->$this_setupLivePreview:Lcom/gunes/tv/ChannelListFragment;

    iget-object v1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1;->$channel:Lcom/gunes/tv/Channel;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1;-><init>(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "+",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 113
    iget v1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1;->label:I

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

    .line 114
    iget-object p1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1;->$this_setupLivePreview:Lcom/gunes/tv/ChannelListFragment;

    iget-object v1, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1;->$channel:Lcom/gunes/tv/Channel;

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lcom/gunes/tv/ChannelListFragmentPreviewKt$setupLivePreview$3$resolvedData$1;->label:I

    invoke-static {p1, v1, v3}, Lcom/gunes/tv/ChannelListFragmentPreviewKt;->access$resolvePreviewStream(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    return-object p1
.end method
