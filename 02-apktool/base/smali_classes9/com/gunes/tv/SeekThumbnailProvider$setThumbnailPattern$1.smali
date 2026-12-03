.class final Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SeekThumbnailProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SeekThumbnailProvider;->setThumbnailPattern(Ljava/lang/String;Ljava/util/Map;)V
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
    c = "com.gunes.tv.SeekThumbnailProvider$setThumbnailPattern$1"
    f = "SeekThumbnailProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $baseUrl:Ljava/lang/String;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/SeekThumbnailProvider;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/gunes/tv/SeekThumbnailProvider;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/gunes/tv/SeekThumbnailProvider;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;->$baseUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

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

    new-instance p1, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;->$baseUrl:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;-><init>(Ljava/lang/String;Lcom/gunes/tv/SeekThumbnailProvider;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 611
    iget v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;->label:I

    if-nez v0, :cond_2

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 612
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;->$baseUrl:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/main/thumbnail-1-v1-a1.jpg"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 613
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    const/4 v1, 0x2

    invoke-static {v0, p1, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$downloadBitmap(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 615
    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getFrameCache$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroid/util/LruCache;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 616
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1, v2, v2}, Lcom/gunes/tv/SeekThumbnailProvider;->access$prefetchPatternIndices(Lcom/gunes/tv/SeekThumbnailProvider;II)V

    goto :goto_0

    .line 618
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;->$baseUrl:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/main/thumbnail-1-a1.jpg"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 619
    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v0, p1, v1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$downloadBitmap(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 621
    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;->$baseUrl:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/main/thumbnail-{INDEX}-a1.jpg"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/gunes/tv/SeekThumbnailProvider;->access$setThumbnailUrlPattern$p(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;)V

    .line 622
    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getFrameCache$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroid/util/LruCache;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 623
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1, v2, v2}, Lcom/gunes/tv/SeekThumbnailProvider;->access$prefetchPatternIndices(Lcom/gunes/tv/SeekThumbnailProvider;II)V

    goto :goto_0

    .line 625
    :cond_1
    const-string p1, "SeekThumbnail"

    const-string/jumbo v0, "\ud83e\uddea Sunucu pattern testi ba\u015far\u0131s\u0131z, di\u011fer katmanlar kullan\u0131lacak"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 626
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$setThumbnailPattern$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/gunes/tv/SeekThumbnailProvider;->access$setThumbnailUrlPattern$p(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;)V

    .line 629
    :goto_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 611
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
