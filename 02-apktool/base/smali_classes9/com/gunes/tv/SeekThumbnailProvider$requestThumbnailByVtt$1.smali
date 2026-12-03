.class final Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SeekThumbnailProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SeekThumbnailProvider;->requestThumbnailByVtt(JILkotlin/jvm/functions/Function1;)V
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
    c = "com.gunes.tv.SeekThumbnailProvider$requestThumbnailByVtt$1"
    f = "SeekThumbnailProvider.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1
    }
    l = {
        0x349,
        0x352
    }
    m = "invokeSuspend"
    n = {
        "rawBitmap",
        "finalBitmap",
        "sampleSize",
        "e"
    }
    s = {
        "L$0",
        "L$1",
        "I$0",
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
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

.field final synthetic $cue:Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

.field final synthetic $direction:I

.field final synthetic $tileKey:Ljava/lang/String;

.field I$0:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/SeekThumbnailProvider;


# direct methods
.method constructor <init>(Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;Lkotlin/jvm/functions/Function1;ILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;",
            "Lcom/gunes/tv/SeekThumbnailProvider;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/graphics/Bitmap;",
            "Lkotlin/Unit;",
            ">;I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$cue:Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    iput-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iput-object p3, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$tileKey:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$callback:Lkotlin/jvm/functions/Function1;

    iput p5, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$direction:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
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

    new-instance v0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;

    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$cue:Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$tileKey:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$callback:Lkotlin/jvm/functions/Function1;

    iget v5, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$direction:I

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;-><init>(Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;Lkotlin/jvm/functions/Function1;ILkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 830
    iget v0, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->label:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v4, :cond_1

    if-ne v0, v3, :cond_0

    iget-object v0, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Exception;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v0, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->L$1:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    iget-object v0, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->L$0:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_3

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 832
    :try_start_1
    iget-object v0, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$cue:Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    invoke-virtual {v0}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->isSpriteSheet()Z

    move-result v0

    if-eqz v0, :cond_3

    move v0, v4

    goto :goto_0

    :cond_3
    move v0, v3

    .line 833
    :goto_0
    iget-object v5, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iget-object v6, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$cue:Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    invoke-virtual {v6}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getImageUrl()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6, v0}, Lcom/gunes/tv/SeekThumbnailProvider;->access$downloadBitmap(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v8

    if-eqz v8, :cond_4

    .line 834
    iget-object v5, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$cue:Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    invoke-virtual {v5}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->isSpriteSheet()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 835
    iget-object v5, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v5}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getSpriteSheetCache$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroid/util/LruCache;

    move-result-object v5

    iget-object v6, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$cue:Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    invoke-virtual {v6}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getImageUrl()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6, v8}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 836
    iget-object v7, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iget-object v5, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$cue:Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    invoke-virtual {v5}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCropX()I

    move-result v9

    iget-object v5, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$cue:Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    invoke-virtual {v5}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCropY()I

    move-result v10

    iget-object v5, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$cue:Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    invoke-virtual {v5}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCropW()I

    move-result v11

    iget-object v5, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$cue:Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    invoke-virtual {v5}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCropH()I

    move-result v12

    invoke-static/range {v7 .. v12}, Lcom/gunes/tv/SeekThumbnailProvider;->access$cropSpriteSheet(Lcom/gunes/tv/SeekThumbnailProvider;Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v5

    move-object v12, v5

    goto :goto_1

    :cond_4
    move-object v12, v8

    .line 841
    :goto_1
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v5

    check-cast v5, Lkotlin/coroutines/CoroutineContext;

    new-instance v9, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1$1;

    iget-object v10, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iget-object v11, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$cue:Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    iget-object v13, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$tileKey:Ljava/lang/String;

    iget-object v14, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$callback:Lkotlin/jvm/functions/Function1;

    iget v15, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$direction:I

    const/16 v16, 0x0

    invoke-direct/range {v9 .. v16}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1$1;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;Landroid/graphics/Bitmap;Ljava/lang/String;Lkotlin/jvm/functions/Function1;ILkotlin/coroutines/Continuation;)V

    check-cast v9, Lkotlin/jvm/functions/Function2;

    move-object v6, v1

    check-cast v6, Lkotlin/coroutines/Continuation;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->L$0:Ljava/lang/Object;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->L$1:Ljava/lang/Object;

    iput v0, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->I$0:I

    iput v4, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->label:I

    invoke-static {v5, v9, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-ne v0, v2, :cond_5

    goto :goto_2

    :catch_0
    move-exception v0

    .line 850
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v4

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1$2;

    iget-object v6, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iget-object v7, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$cue:Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    iget-object v8, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->$callback:Lkotlin/jvm/functions/Function1;

    const/4 v9, 0x0

    invoke-direct {v5, v6, v7, v8, v9}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1$2;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v6, v1

    check-cast v6, Lkotlin/coroutines/Continuation;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->L$0:Ljava/lang/Object;

    iput-object v9, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->L$1:Ljava/lang/Object;

    iput v3, v1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByVtt$1;->label:I

    invoke-static {v4, v5, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_5

    :goto_2
    return-object v2

    .line 855
    :cond_5
    :goto_3
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method
