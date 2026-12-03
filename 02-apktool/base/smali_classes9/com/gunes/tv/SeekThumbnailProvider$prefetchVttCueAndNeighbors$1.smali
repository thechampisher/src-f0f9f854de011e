.class final Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SeekThumbnailProvider.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SeekThumbnailProvider;->prefetchVttCueAndNeighbors(Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;I)V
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
    c = "com.gunes.tv.SeekThumbnailProvider$prefetchVttCueAndNeighbors$1"
    f = "SeekThumbnailProvider.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $dir:I

.field final synthetic $idx:I

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/SeekThumbnailProvider;


# direct methods
.method constructor <init>(Lcom/gunes/tv/SeekThumbnailProvider;IILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/SeekThumbnailProvider;",
            "II",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iput p2, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->$idx:I

    iput p3, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->$dir:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 4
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

    new-instance v0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;

    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    iget v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->$idx:I

    iget v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->$dir:I

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;-><init>(Lcom/gunes/tv/SeekThumbnailProvider;IILkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    iget-object v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 863
    iget v0, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->label:I

    if-nez v0, :cond_7

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    const/4 p1, 0x1

    move v0, p1

    :goto_0
    const/4 v1, 0x5

    if-ge v0, v1, :cond_6

    .line 865
    iget-object v1, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getThumbnailCues$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/util/List;

    move-result-object v1

    iget v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->$idx:I

    iget v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->$dir:I

    mul-int/2addr v3, v0

    add-int/2addr v2, v3

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 866
    :cond_0
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v2}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getFrameCache$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroid/util/LruCache;

    move-result-object v2

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCacheKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_5

    .line 868
    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->isSpriteSheet()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 869
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v2}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getSpriteSheetCache$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroid/util/LruCache;

    move-result-object v2

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getImageUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    if-nez v2, :cond_3

    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    .line 870
    invoke-static {v2}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getActiveDownloads$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getImageUrl()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v2, 0x0

    goto :goto_1

    .line 872
    :cond_1
    invoke-static {v2}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getActiveDownloads$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getImageUrl()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 873
    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getImageUrl()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, p1}, Lcom/gunes/tv/SeekThumbnailProvider;->access$downloadBitmap(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 874
    invoke-static {v2}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getActiveDownloads$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/util/Set;

    move-result-object v4

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getImageUrl()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    if-eqz v3, :cond_2

    .line 875
    invoke-static {v2}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getSpriteSheetCache$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroid/util/LruCache;

    move-result-object v2

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getImageUrl()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4, v3}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    move-object v2, v3

    :cond_3
    :goto_1
    move-object v4, v2

    if-eqz v4, :cond_5

    .line 879
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_5

    .line 880
    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCropX()I

    move-result v5

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCropY()I

    move-result v6

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCropW()I

    move-result v7

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCropH()I

    move-result v8

    invoke-static/range {v3 .. v8}, Lcom/gunes/tv/SeekThumbnailProvider;->access$cropSpriteSheet(Lcom/gunes/tv/SeekThumbnailProvider;Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_5

    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    .line 881
    invoke-static {v3}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getFrameCache$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroid/util/LruCache;

    move-result-object v3

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCacheKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1, v2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    goto :goto_2

    .line 884
    :cond_4
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v2}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getActiveDownloads$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getImageUrl()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 885
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v2}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getActiveDownloads$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getImageUrl()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 886
    iget-object v2, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getImageUrl()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    invoke-static {v2, v3, v4}, Lcom/gunes/tv/SeekThumbnailProvider;->access$downloadBitmap(Lcom/gunes/tv/SeekThumbnailProvider;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 887
    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v3}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getActiveDownloads$p(Lcom/gunes/tv/SeekThumbnailProvider;)Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getImageUrl()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    if-eqz v2, :cond_5

    .line 889
    iget-object v3, p0, Lcom/gunes/tv/SeekThumbnailProvider$prefetchVttCueAndNeighbors$1;->this$0:Lcom/gunes/tv/SeekThumbnailProvider;

    invoke-static {v3}, Lcom/gunes/tv/SeekThumbnailProvider;->access$getFrameCache$p(Lcom/gunes/tv/SeekThumbnailProvider;)Landroid/util/LruCache;

    move-result-object v3

    invoke-virtual {v1}, Lcom/gunes/tv/SeekThumbnailProvider$ThumbnailCue;->getCacheKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1, v2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 893
    :cond_6
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 863
    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
