.class final Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentIframe.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1"
    f = "PlayerFragmentIframe.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $effectiveUrl:Ljava/lang/String;

.field final synthetic $headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $requestId:J

.field final synthetic $resolvedFormat:Lcom/gunes/tv/MediaSourceType;

.field final synthetic $subtitles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $this_setupPlayerWithIframeHeaders:Lcom/gunes/tv/PlayerFragment;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/PlayerFragment;JLjava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/PlayerFragment;",
            "J",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/MediaSourceType;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->$this_setupPlayerWithIframeHeaders:Lcom/gunes/tv/PlayerFragment;

    iput-wide p2, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->$requestId:J

    iput-object p4, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->$effectiveUrl:Ljava/lang/String;

    iput-object p5, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->$resolvedFormat:Lcom/gunes/tv/MediaSourceType;

    iput-object p6, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->$headers:Ljava/util/Map;

    iput-object p7, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->$subtitles:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9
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

    new-instance v0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->$this_setupPlayerWithIframeHeaders:Lcom/gunes/tv/PlayerFragment;

    iget-wide v2, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->$requestId:J

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->$effectiveUrl:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->$resolvedFormat:Lcom/gunes/tv/MediaSourceType;

    iget-object v6, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->$headers:Ljava/util/Map;

    iget-object v7, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->$subtitles:Ljava/util/List;

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;-><init>(Lcom/gunes/tv/PlayerFragment;JLjava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 95
    iget v0, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->label:I

    if-nez v0, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 96
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->$this_setupPlayerWithIframeHeaders:Lcom/gunes/tv/PlayerFragment;

    iget-wide v0, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->$requestId:J

    invoke-virtual {p1, v0, v1}, Lcom/gunes/tv/PlayerFragment;->isPlaybackRequestActive$app_release(J)Z

    move-result p1

    if-nez p1, :cond_0

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 97
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->$this_setupPlayerWithIframeHeaders:Lcom/gunes/tv/PlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->$effectiveUrl:Ljava/lang/String;

    iget-object v2, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->$resolvedFormat:Lcom/gunes/tv/MediaSourceType;

    iget-object v3, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->$headers:Ljava/util/Map;

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/gunes/tv/PlayerFragmentIframeKt$setupPlayerWithIframeHeaders$3$1;->$subtitles:Ljava/util/List;

    invoke-static/range {v0 .. v5}, Lcom/gunes/tv/PlayerFragmentSetupKt;->setupPlayerWithFormat(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;Lcom/gunes/tv/MediaSourceType;Ljava/util/Map;Landroid/net/Uri;Ljava/util/List;)V

    .line 98
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 95
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
