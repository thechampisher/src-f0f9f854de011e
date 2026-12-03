.class final Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SeekThumbnailProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1"
    f = "SeekThumbnailProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $bmp:Landroid/graphics/Bitmap;

.field final synthetic $bucketMs:J

.field final synthetic $cacheKey:Ljava/lang/String;

.field final synthetic $callback:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Landroid/graphics/Bitmap;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $direction:I

.field final synthetic $url:Ljava/lang/String;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/SeekThumbnailProvider;


# direct methods
.method constructor <init>(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;Landroid/graphics/Bitmap;Ljava/lang/String;JILkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/SeekThumbnailProvider;",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            "Ljava/lang/String;",
            "JI",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/graphics/Bitmap;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iput-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$cacheKey:Ljava/lang/String;

    iput-object p3, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$bmp:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$url:Ljava/lang/String;

    iput-wide p5, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$bucketMs:J

    iput p7, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$direction:I

    iput-object p8, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$callback:Lkotlin/jvm/functions/Function1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p9}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10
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

    new-instance v0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;

    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$cacheKey:Ljava/lang/String;

    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$bmp:Landroid/graphics/Bitmap;

    iget-object v4, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$url:Ljava/lang/String;

    iget-wide v5, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$bucketMs:J

    iget v7, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$direction:I

    iget-object v8, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$callback:Lkotlin/jvm/functions/Function1;

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;Landroid/graphics/Bitmap;Ljava/lang/String;JILkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 980
    iget v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->label:I

    if-nez v0, :cond_2

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 981
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getActiveDownloads$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$cacheKey:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 982
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$bmp:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_1

    .line 983
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getFrameCache$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroid/util/LruCache;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$cacheKey:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0, v1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 984
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getLatestExtractorCallback$p(Lcom/gunes/tv/SeekThumbnailProvider;)Lkotlin/jvm/functions/Function1;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$bmp:Landroid/graphics/Bitmap;

    invoke-interface {p1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 985
    :cond_0
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$url:Ljava/lang/String;

    iget-wide v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$bucketMs:J

    iget v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$direction:I

    invoke-static {p1, v0, v1, v2, v3}, Lcom/gunes/tv/SeekThumbnailProvider;->access$prefetchLocalRetrieverBuckets(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;JI)V

    goto :goto_0

    .line 989
    :cond_1
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$url:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\ud83d\udd04 Yerel dosya i\u00e7in ExoPlayer Keyframe Extractor\'a ge\u00e7iliyor: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SeekThumbnail"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 990
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/gunes/tv/SeekThumbnailProvider;->access$setLocalRetrieverFailed$p(Lcom/gunes/tv/SeekThumbnailProvider;Z)V

    .line 991
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$releaseLocalRetriever(Lcom/gunes/tv/SeekThumbnailProvider;)V

    .line 992
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iget-wide v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$bucketMs:J

    iget v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$direction:I

    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;->$callback:Lkotlin/jvm/functions/Function1;

    invoke-static {p1, v0, v1, v2, v3}, Lcom/gunes/tv/SeekThumbnailProvider;->access$requestThumbnailByLocalExtractor(Lcom/gunes/tv/SeekThumbnailProvider;JILkotlin/jvm/functions/Function1;)V

    .line 994
    :goto_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 980
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
