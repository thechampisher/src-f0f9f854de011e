.class final Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SeekThumbnailProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SeekThumbnailProvider;->requestThumbnailByPattern(JILkotlin/jvm/functions/Function1;)V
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
    value = "SMAP\nSeekThumbnailProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SeekThumbnailProvider.kt\ncom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1890:1\n1#2:1891\n*E\n"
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
    c = "com.gunes.tv.SeekThumbnailProvider$requestThumbnailByPattern$1"
    f = "SeekThumbnailProvider.kt"
    i = {
        0x0,
        0x0,
        0x0
    }
    l = {
        0x303
    }
    m = "invokeSuspend"
    n = {
        "$this$launch",
        "bitmap",
        "finalBitmap"
    }
    s = {
        "L$0",
        "L$1",
        "L$2"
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

.field final synthetic $index:I

.field final synthetic $url:Ljava/lang/String;

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/SeekThumbnailProvider;


# direct methods
.method constructor <init>(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;ILkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/SeekThumbnailProvider;",
            "Ljava/lang/String;",
            "I",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/graphics/Bitmap;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iput-object p2, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->$url:Ljava/lang/String;

    iput p3, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->$index:I

    iput-object p4, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->$callback:Lkotlin/jvm/functions/Function1;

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

    new-instance v0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;

    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->$url:Ljava/lang/String;

    iget v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->$index:I

    iget-object v4, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->$callback:Lkotlin/jvm/functions/Function1;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;ILkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 764
    iget v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->L$2:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->L$1:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 765
    iget-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->$url:Ljava/lang/String;

    const/4 v4, 0x2

    invoke-static {p1, v2, v4}, Lcom/gunes/tv/SeekThumbnailProvider;->access$downloadBitmap(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p1

    if-nez p1, :cond_4

    .line 766
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iget v5, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->$index:I

    .line 767
    invoke-static {v2}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getThumbnailBaseUrl$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    if-eqz v6, :cond_2

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "/main/thumbnail-"

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "-a1.jpg"

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    :cond_2
    move-object v5, v7

    :goto_0
    if-eqz v5, :cond_3

    .line 768
    invoke-static {v2, v5, v4}, Lcom/gunes/tv/SeekThumbnailProvider;->access$downloadBitmap(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v7

    :cond_3
    move-object v11, v7

    goto :goto_1

    :cond_4
    move-object v11, p1

    .line 771
    :goto_1
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v8, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1$1;

    iget-object v9, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iget-object v10, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->$url:Ljava/lang/String;

    iget-object v12, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->$callback:Lkotlin/jvm/functions/Function1;

    const/4 v13, 0x0

    invoke-direct/range {v8 .. v13}, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1$1;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;Landroid/graphics/Bitmap;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/jvm/functions/Function2;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->L$0:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->L$1:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->L$2:Ljava/lang/Object;

    iput v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$requestThumbnailByPattern$1;->label:I

    invoke-static {v2, v8, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_5

    return-object v1

    .line 776
    :cond_5
    :goto_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
