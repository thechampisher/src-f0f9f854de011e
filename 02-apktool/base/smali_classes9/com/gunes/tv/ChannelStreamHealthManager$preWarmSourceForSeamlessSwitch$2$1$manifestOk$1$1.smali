.class final Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelStreamHealthManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lokhttp3/Response;",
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
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "varResp",
        "Lokhttp3/Response;"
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
    c = "com.gunes.tv.ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1"
    f = "ChannelStreamHealthManager.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $segmentTargetUrl:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $variantBytesToRefresh:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "[B>;"
        }
    .end annotation
.end field

.field final synthetic $variantCtToRefresh:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $variantUrlToRefresh:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "[B>;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;->$variantUrlToRefresh:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;->$variantBytesToRefresh:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;->$variantCtToRefresh:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;->$segmentTargetUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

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

    new-instance v0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;

    iget-object v1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;->$variantUrlToRefresh:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;->$variantBytesToRefresh:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v3, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;->$variantCtToRefresh:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v4, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;->$segmentTargetUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lokhttp3/Response;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;->invoke(Lokhttp3/Response;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lokhttp3/Response;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lokhttp3/Response;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iget-object v0, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lokhttp3/Response;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 978
    iget v1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;->label:I

    if-nez v1, :cond_2

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 979
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 980
    sget-object p1, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    const/high16 v3, 0x80000

    invoke-static {p1, v1, v3}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$readBoundedBytes(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/io/InputStream;I)[B

    move-result-object p1

    new-instance v1, Ljava/lang/String;

    .line 981
    sget-object v3, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 982
    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    const-string v4, "#EXTM3U"

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x1

    invoke-static {v3, v4, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 983
    invoke-virtual {v0}, Lokhttp3/Response;->request()Lokhttp3/Request;

    move-result-object v3

    invoke-virtual {v3}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v3

    invoke-virtual {v3}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v3

    .line 984
    const-string v4, "Content-Type"

    const/4 v5, 0x2

    invoke-static {v0, v4, v2, v5, v2}, Lokhttp3/Response;->header$default(Lokhttp3/Response;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 985
    sget-object v2, Lcom/gunes/tv/SharedPlaybackSegmentCache;->INSTANCE:Lcom/gunes/tv/SharedPlaybackSegmentCache;

    invoke-virtual {v2, v3, p1, v0}, Lcom/gunes/tv/SharedPlaybackSegmentCache;->putManifestOrResource(Ljava/lang/String;[BLjava/lang/String;)V

    .line 986
    iget-object v2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;->$variantUrlToRefresh:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object v3, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 987
    iget-object v2, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;->$variantBytesToRefresh:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p1, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 988
    iget-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;->$variantCtToRefresh:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object v0, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 989
    iget-object p1, p0, Lcom/gunes/tv/ChannelStreamHealthManager$preWarmSourceForSeamlessSwitch$2$1$manifestOk$1$1;->$segmentTargetUrl:Lkotlin/jvm/internal/Ref$ObjectRef;

    sget-object v0, Lcom/gunes/tv/ChannelStreamHealthManager;->INSTANCE:Lcom/gunes/tv/ChannelStreamHealthManager;

    invoke-static {v0, v1, v3}, Lcom/gunes/tv/ChannelStreamHealthManager;->access$extractLastMediaSegmentUrl(Lcom/gunes/tv/ChannelStreamHealthManager;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 992
    :cond_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 978
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
