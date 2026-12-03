.class final Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SeekThumbnailProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SeekThumbnailProvider;->requestThumbnailByLocalMetadataRetriever(Ljava/lang/String;JILkotlin/jvm/functions/Function1;)V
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
    c = "com.gunes.tv.SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1"
    f = "SeekThumbnailProvider.kt"
    i = {
        0x0
    }
    l = {
        0x3d4
    }
    m = "invokeSuspend"
    n = {
        "bmp"
    }
    s = {
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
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

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/SeekThumbnailProvider;


# direct methods
.method constructor <init>(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;JLjava/lang/String;ILkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/SeekThumbnailProvider;",
            "Ljava/lang/String;",
            "J",
            "Ljava/lang/String;",
            "I",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/graphics/Bitmap;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iput-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->$url:Ljava/lang/String;

    iput-wide p3, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->$bucketMs:J

    iput-object p5, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->$cacheKey:Ljava/lang/String;

    iput p6, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->$direction:I

    iput-object p7, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->$callback:Lkotlin/jvm/functions/Function1;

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

    new-instance v0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;

    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->$url:Ljava/lang/String;

    iget-wide v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->$bucketMs:J

    iget-object v5, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->$cacheKey:Ljava/lang/String;

    iget v6, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->$direction:I

    iget-object v7, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->$callback:Lkotlin/jvm/functions/Function1;

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;JLjava/lang/String;ILkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 978
    iget v2, v0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    iget-object v1, v0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->L$0:Ljava/lang/Object;

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 979
    iget-object v2, v0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iget-object v4, v0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->$url:Ljava/lang/String;

    iget-wide v5, v0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->$bucketMs:J

    invoke-static {v2, v4, v5, v6}, Lcom/gunes/tv/SeekThumbnailProvider;->access$extractFrameWithMetadataRetriever(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;J)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 980
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v7, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;

    iget-object v8, v0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iget-object v9, v0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->$cacheKey:Ljava/lang/String;

    iget-object v11, v0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->$url:Ljava/lang/String;

    iget-wide v12, v0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->$bucketMs:J

    iget v14, v0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->$direction:I

    iget-object v15, v0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->$callback:Lkotlin/jvm/functions/Function1;

    const/16 v16, 0x0

    invoke-direct/range {v7 .. v16}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1$1;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;Landroid/graphics/Bitmap;Ljava/lang/String;JILkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/jvm/functions/Function2;

    move-object v4, v0

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->L$0:Ljava/lang/Object;

    iput v3, v0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByLocalMetadataRetriever$1;->label:I

    invoke-static {v2, v7, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_2

    return-object v1

    .line 995
    :cond_2
    :goto_0
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
