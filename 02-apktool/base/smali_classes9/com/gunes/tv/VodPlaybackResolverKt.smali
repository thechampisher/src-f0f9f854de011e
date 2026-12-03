.class public final Lcom/gunes/tv/VodPlaybackResolverKt;
.super Ljava/lang/Object;
.source "VodPlaybackResolver.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nVodPlaybackResolver.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VodPlaybackResolver.kt\ncom/gunes/tv/VodPlaybackResolverKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,77:1\n1#2:78\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\u001a\u001c\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\u0080@\u00a2\u0006\u0002\u0010\u0005\u001a$\u0010\u0006\u001a\u0004\u0018\u00010\u0001*\u00020\u00022\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u0004H\u0080@\u00a2\u0006\u0002\u0010\n\u001a$\u0010\u000b\u001a\u0004\u0018\u00010\u000c*\u00020\u00022\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u0004H\u0080@\u00a2\u0006\u0002\u0010\n\u001a\"\u0010\r\u001a\u00020\u000e*\u00020\u00022\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u0004H\u0080@\u00a2\u0006\u0002\u0010\n\u001a\u001c\u0010\u000f\u001a\u0004\u0018\u00010\u0010*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\u0080@\u00a2\u0006\u0002\u0010\u0005\u00a8\u0006\u0011"
    }
    d2 = {
        "resolveVodItemForPlaybackStream",
        "Lcom/gunes/tv/VodItem;",
        "Lcom/gunes/tv/VodDao;",
        "playbackStreamId",
        "",
        "(Lcom/gunes/tv/VodDao;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "resolveVodItemForSourceStream",
        "sourceId",
        "",
        "streamId",
        "(Lcom/gunes/tv/VodDao;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "resolveWatchlistItemForStream",
        "Lcom/gunes/tv/WatchlistItem;",
        "isInWatchlistForStream",
        "",
        "resolvePlaybackStateForStream",
        "Lcom/gunes/tv/PlaybackState;",
        "app_release"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final isInWatchlistForStream(Lcom/gunes/tv/VodDao;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodDao;",
            "I",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Lcom/gunes/tv/VodPlaybackResolverKt$isInWatchlistForStream$1;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lcom/gunes/tv/VodPlaybackResolverKt$isInWatchlistForStream$1;

    iget v1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$isInWatchlistForStream$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p3, v0, Lcom/gunes/tv/VodPlaybackResolverKt$isInWatchlistForStream$1;->label:I

    sub-int/2addr p3, v2

    iput p3, v0, Lcom/gunes/tv/VodPlaybackResolverKt$isInWatchlistForStream$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/gunes/tv/VodPlaybackResolverKt$isInWatchlistForStream$1;

    invoke-direct {v0, p3}, Lcom/gunes/tv/VodPlaybackResolverKt$isInWatchlistForStream$1;-><init>(Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lcom/gunes/tv/VodPlaybackResolverKt$isInWatchlistForStream$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 57
    iget v2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$isInWatchlistForStream$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$isInWatchlistForStream$1;->I$0:I

    iget-object p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$isInWatchlistForStream$1;->L$1:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    iget-object p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$isInWatchlistForStream$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/gunes/tv/VodDao;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 58
    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    iput-object p3, v0, Lcom/gunes/tv/VodPlaybackResolverKt$isInWatchlistForStream$1;->L$0:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    iput-object p3, v0, Lcom/gunes/tv/VodPlaybackResolverKt$isInWatchlistForStream$1;->L$1:Ljava/lang/Object;

    iput p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$isInWatchlistForStream$1;->I$0:I

    iput v3, v0, Lcom/gunes/tv/VodPlaybackResolverKt$isInWatchlistForStream$1;->label:I

    invoke-static {p0, p1, p2, v0}, Lcom/gunes/tv/VodPlaybackResolverKt;->resolveWatchlistItemForStream(Lcom/gunes/tv/VodDao;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    if-eqz p3, :cond_4

    goto :goto_2

    :cond_4
    const/4 v3, 0x0

    :goto_2
    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static final resolvePlaybackStateForStream(Lcom/gunes/tv/VodDao;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodDao;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlaybackState;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;

    iget v1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;

    invoke-direct {v0, p2}, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;-><init>(Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 60
    iget v2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v2, :cond_4

    if-eq v2, v6, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$4:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    iget-object p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$3:Ljava/lang/Object;

    check-cast p0, Ljava/util/Iterator;

    iget-object p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$2:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    iget-object v2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v6, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lcom/gunes/tv/VodDao;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, v0

    move-object v0, p1

    move-object p1, v6

    move-object v6, v10

    goto/16 :goto_6

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$4:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    iget-object p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$3:Ljava/lang/Object;

    check-cast p1, Ljava/util/Iterator;

    iget-object v2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$2:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-object v6, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$1:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v7, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lcom/gunes/tv/VodDao;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, v7

    move-object v7, p2

    move-object p2, v2

    move-object v2, v6

    move-object v6, v10

    goto/16 :goto_4

    :cond_3
    iget-object p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$4:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    iget-object p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$3:Ljava/lang/Object;

    check-cast p0, Ljava/util/Iterator;

    iget-object p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$2:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    iget-object v2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v7, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lcom/gunes/tv/VodDao;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, v0

    move-object v0, p1

    move-object p1, v7

    move-object v7, v10

    goto :goto_2

    :cond_4
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 61
    invoke-static {p1}, Lcom/gunes/tv/VodStreamIdsKt;->buildPlaybackStateLookupCandidates(Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    .line 62
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    return-object v3

    .line 65
    :cond_5
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object v10, p1

    move-object p1, p0

    move-object p0, v2

    move-object v2, v0

    move-object v0, v10

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 66
    iput-object p1, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$0:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$1:Ljava/lang/Object;

    iput-object p2, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$2:Ljava/lang/Object;

    iput-object p0, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$3:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$4:Ljava/lang/Object;

    iput v6, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->label:I

    invoke-interface {p1, v7, v2}, Lcom/gunes/tv/VodDao;->getPlaybackState(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_6

    goto/16 :goto_5

    :cond_6
    move-object v10, v0

    move-object v0, p2

    move-object p2, v7

    move-object v7, v2

    move-object v2, v10

    :goto_2
    check-cast p2, Lcom/gunes/tv/PlaybackState;

    if-eqz p2, :cond_7

    return-object p2

    :cond_7
    move-object p2, v0

    move-object v0, v2

    move-object v2, v7

    goto :goto_1

    .line 70
    :cond_8
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 71
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v8, "|"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v9, "|\uffff"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object p1, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$0:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$1:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$2:Ljava/lang/Object;

    iput-object p0, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$3:Ljava/lang/Object;

    iput-object v6, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$4:Ljava/lang/Object;

    iput v5, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->label:I

    invoke-interface {p1, v7, v8, v2}, Lcom/gunes/tv/VodDao;->getPlaybackStateByStreamIdRange(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_9

    goto :goto_5

    :cond_9
    move-object v10, p1

    move-object p1, p0

    move-object p0, v6

    move-object v6, v10

    move-object v10, v2

    move-object v2, v0

    move-object v0, v10

    :goto_4
    check-cast v7, Lcom/gunes/tv/PlaybackState;

    if-eqz v7, :cond_a

    return-object v7

    .line 72
    :cond_a
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "_\uffff"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v6, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$0:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$1:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$2:Ljava/lang/Object;

    iput-object p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$3:Ljava/lang/Object;

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->L$4:Ljava/lang/Object;

    iput v4, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolvePlaybackStateForStream$1;->label:I

    invoke-interface {v6, v7, v8, v0}, Lcom/gunes/tv/VodDao;->getPlaybackStateByStreamIdRange(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_b

    :goto_5
    return-object v1

    :cond_b
    move-object v10, p2

    move-object p2, p0

    move-object p0, p1

    move-object p1, v6

    move-object v6, v0

    move-object v0, v10

    :goto_6
    check-cast p2, Lcom/gunes/tv/PlaybackState;

    if-eqz p2, :cond_c

    return-object p2

    :cond_c
    move-object p2, v0

    move-object v0, v2

    move-object v2, v6

    goto/16 :goto_3

    :cond_d
    return-object v3
.end method

.method public static final resolveVodItemForPlaybackStream(Lcom/gunes/tv/VodDao;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodDao;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodItem;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;

    iget v1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;

    invoke-direct {v0, p2}, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;-><init>(Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 3
    iget v2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v2, :cond_4

    if-eq v2, v6, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$4:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    iget-object p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$3:Ljava/lang/Object;

    check-cast p0, Ljava/util/Iterator;

    iget-object p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$2:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    iget-object v2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v6, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lcom/gunes/tv/VodDao;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, v0

    move-object v0, p1

    move-object p1, v6

    move-object v6, v10

    goto/16 :goto_6

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$4:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    iget-object p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$3:Ljava/lang/Object;

    check-cast p1, Ljava/util/Iterator;

    iget-object v2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$2:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-object v6, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$1:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v7, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lcom/gunes/tv/VodDao;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, v7

    move-object v7, p2

    move-object p2, v2

    move-object v2, v6

    move-object v6, v10

    goto/16 :goto_4

    :cond_3
    iget-object p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$4:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    iget-object p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$3:Ljava/lang/Object;

    check-cast p0, Ljava/util/Iterator;

    iget-object p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$2:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    iget-object v2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v7, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lcom/gunes/tv/VodDao;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, v0

    move-object v0, p1

    move-object p1, v7

    move-object v7, v10

    goto :goto_2

    :cond_4
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 4
    invoke-static {p1}, Lcom/gunes/tv/VodStreamIdsKt;->extractScopedVodItemStreamId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/gunes/tv/VodStreamIdsKt;->buildVodStreamLookupPrefixes(Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    .line 5
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    return-object v3

    .line 8
    :cond_5
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object v10, p1

    move-object p1, p0

    move-object p0, v2

    move-object v2, v0

    move-object v0, v10

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 9
    iput-object p1, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$0:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$1:Ljava/lang/Object;

    iput-object p2, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$2:Ljava/lang/Object;

    iput-object p0, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$3:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$4:Ljava/lang/Object;

    iput v6, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->label:I

    invoke-interface {p1, v7, v2}, Lcom/gunes/tv/VodDao;->getVodItemByStreamId(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_6

    goto/16 :goto_5

    :cond_6
    move-object v10, v0

    move-object v0, p2

    move-object p2, v7

    move-object v7, v2

    move-object v2, v10

    :goto_2
    check-cast p2, Lcom/gunes/tv/VodItem;

    if-eqz p2, :cond_7

    return-object p2

    :cond_7
    move-object p2, v0

    move-object v0, v2

    move-object v2, v7

    goto :goto_1

    .line 13
    :cond_8
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 14
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v8, "|"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v9, "|\uffff"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object p1, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$0:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$1:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$2:Ljava/lang/Object;

    iput-object p0, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$3:Ljava/lang/Object;

    iput-object v6, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$4:Ljava/lang/Object;

    iput v5, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->label:I

    invoke-interface {p1, v7, v8, v2}, Lcom/gunes/tv/VodDao;->getVodItemByStreamIdRange(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_9

    goto :goto_5

    :cond_9
    move-object v10, p1

    move-object p1, p0

    move-object p0, v6

    move-object v6, v10

    move-object v10, v2

    move-object v2, v0

    move-object v0, v10

    :goto_4
    check-cast v7, Lcom/gunes/tv/VodItem;

    if-eqz v7, :cond_a

    return-object v7

    .line 15
    :cond_a
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "_\uffff"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v6, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$0:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$1:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$2:Ljava/lang/Object;

    iput-object p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$3:Ljava/lang/Object;

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->L$4:Ljava/lang/Object;

    iput v4, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForPlaybackStream$1;->label:I

    invoke-interface {v6, v7, v8, v0}, Lcom/gunes/tv/VodDao;->getVodItemByStreamIdRange(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_b

    :goto_5
    return-object v1

    :cond_b
    move-object v10, p2

    move-object p2, p0

    move-object p0, p1

    move-object p1, v6

    move-object v6, v0

    move-object v0, v10

    :goto_6
    check-cast p2, Lcom/gunes/tv/VodItem;

    if-eqz p2, :cond_c

    return-object p2

    :cond_c
    move-object p2, v0

    move-object v0, v2

    move-object v2, v6

    goto/16 :goto_3

    :cond_d
    return-object v3
.end method

.method public static final resolveVodItemForSourceStream(Lcom/gunes/tv/VodDao;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodDao;",
            "I",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodItem;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;

    iget v1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p3, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->label:I

    sub-int/2addr p3, v2

    iput p3, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;

    invoke-direct {v0, p3}, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;-><init>(Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 21
    iget v2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v2, :cond_4

    if-eq v2, v6, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v4, :cond_1

    iget p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->I$0:I

    iget-object p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$4:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$3:Ljava/lang/Object;

    check-cast p1, Ljava/util/Iterator;

    iget-object p2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$2:Ljava/lang/Object;

    check-cast p2, Ljava/util/List;

    iget-object v2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v6, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lcom/gunes/tv/VodDao;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, p2

    move p2, p0

    move-object p0, v6

    move-object v6, v0

    move-object v0, v10

    goto/16 :goto_6

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->I$0:I

    iget-object p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$4:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$3:Ljava/lang/Object;

    check-cast p2, Ljava/util/Iterator;

    iget-object v2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$2:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-object v6, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$1:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v7, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lcom/gunes/tv/VodDao;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, v7

    move-object v7, p3

    move-object p3, v2

    move-object v2, v6

    move-object v6, v10

    goto/16 :goto_4

    :cond_3
    iget p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->I$0:I

    iget-object p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$4:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$3:Ljava/lang/Object;

    check-cast p1, Ljava/util/Iterator;

    iget-object p2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$2:Ljava/lang/Object;

    check-cast p2, Ljava/util/List;

    iget-object v2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v7, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lcom/gunes/tv/VodDao;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, p2

    move p2, p0

    move-object p0, v7

    move-object v7, v0

    move-object v0, v10

    goto :goto_2

    :cond_4
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 22
    invoke-static {p2}, Lcom/gunes/tv/VodStreamIdsKt;->buildVodStreamLookupPrefixes(Ljava/lang/String;)Ljava/util/List;

    move-result-object p3

    .line 23
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    return-object v3

    .line 26
    :cond_5
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object v10, p2

    move p2, p1

    move-object p1, v2

    move-object v2, v0

    move-object v0, v10

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 27
    iput-object p0, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$0:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$1:Ljava/lang/Object;

    iput-object p3, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$2:Ljava/lang/Object;

    iput-object p1, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$3:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$4:Ljava/lang/Object;

    iput p2, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->I$0:I

    iput v6, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->label:I

    invoke-interface {p0, p2, v7, v2}, Lcom/gunes/tv/VodDao;->getVodItemBySourceAndStreamId(ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_6

    goto/16 :goto_5

    :cond_6
    move-object v10, v0

    move-object v0, p3

    move-object p3, v7

    move-object v7, v2

    move-object v2, v10

    :goto_2
    check-cast p3, Lcom/gunes/tv/VodItem;

    if-eqz p3, :cond_7

    return-object p3

    :cond_7
    move-object p3, v0

    move-object v0, v2

    move-object v2, v7

    goto :goto_1

    .line 31
    :cond_8
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 32
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v8, "|"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v9, "|\uffff"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object p0, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$0:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$1:Ljava/lang/Object;

    invoke-static {p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$2:Ljava/lang/Object;

    iput-object p1, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$3:Ljava/lang/Object;

    iput-object v6, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$4:Ljava/lang/Object;

    iput p2, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->I$0:I

    iput v5, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->label:I

    invoke-interface {p0, p2, v7, v8, v2}, Lcom/gunes/tv/VodDao;->getVodItemBySourceAndStreamIdRange(ILjava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_9

    goto :goto_5

    :cond_9
    move-object v10, v6

    move-object v6, p0

    move p0, p2

    move-object p2, p1

    move-object p1, v10

    move-object v10, v2

    move-object v2, v0

    move-object v0, v10

    :goto_4
    check-cast v7, Lcom/gunes/tv/VodItem;

    if-eqz v7, :cond_a

    return-object v7

    .line 33
    :cond_a
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "_\uffff"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v6, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$0:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$1:Ljava/lang/Object;

    invoke-static {p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$2:Ljava/lang/Object;

    iput-object p2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$3:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->L$4:Ljava/lang/Object;

    iput p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->I$0:I

    iput v4, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveVodItemForSourceStream$1;->label:I

    invoke-interface {v6, p0, v7, v8, v0}, Lcom/gunes/tv/VodDao;->getVodItemBySourceAndStreamIdRange(ILjava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_b

    :goto_5
    return-object v1

    :cond_b
    move-object v10, p2

    move p2, p0

    move-object p0, v6

    move-object v6, v0

    move-object v0, p3

    move-object p3, p1

    move-object p1, v10

    :goto_6
    check-cast p3, Lcom/gunes/tv/VodItem;

    if-eqz p3, :cond_c

    return-object p3

    :cond_c
    move-object p3, v0

    move-object v0, v2

    move-object v2, v6

    goto/16 :goto_3

    :cond_d
    return-object v3
.end method

.method public static final resolveWatchlistItemForStream(Lcom/gunes/tv/VodDao;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodDao;",
            "I",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/WatchlistItem;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;

    iget v1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p3, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->label:I

    sub-int/2addr p3, v2

    iput p3, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;

    invoke-direct {v0, p3}, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;-><init>(Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 39
    iget v2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v2, :cond_4

    if-eq v2, v6, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v4, :cond_1

    iget p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->I$0:I

    iget-object p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$4:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$3:Ljava/lang/Object;

    check-cast p1, Ljava/util/Iterator;

    iget-object p2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$2:Ljava/lang/Object;

    check-cast p2, Ljava/util/List;

    iget-object v2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v6, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lcom/gunes/tv/VodDao;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, p2

    move p2, p0

    move-object p0, v6

    move-object v6, v0

    move-object v0, v10

    goto/16 :goto_6

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->I$0:I

    iget-object p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$4:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$3:Ljava/lang/Object;

    check-cast p2, Ljava/util/Iterator;

    iget-object v2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$2:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-object v6, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$1:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v7, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lcom/gunes/tv/VodDao;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, v7

    move-object v7, p3

    move-object p3, v2

    move-object v2, v6

    move-object v6, v10

    goto/16 :goto_4

    :cond_3
    iget p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->I$0:I

    iget-object p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$4:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$3:Ljava/lang/Object;

    check-cast p1, Ljava/util/Iterator;

    iget-object p2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$2:Ljava/lang/Object;

    check-cast p2, Ljava/util/List;

    iget-object v2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$1:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v7, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lcom/gunes/tv/VodDao;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v10, p2

    move p2, p0

    move-object p0, v7

    move-object v7, v0

    move-object v0, v10

    goto :goto_2

    :cond_4
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 40
    invoke-static {p2}, Lcom/gunes/tv/VodStreamIdsKt;->buildVodStreamLookupPrefixes(Ljava/lang/String;)Ljava/util/List;

    move-result-object p3

    .line 41
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    return-object v3

    .line 44
    :cond_5
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object v10, p2

    move p2, p1

    move-object p1, v2

    move-object v2, v0

    move-object v0, v10

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 45
    iput-object p0, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$0:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$1:Ljava/lang/Object;

    iput-object p3, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$2:Ljava/lang/Object;

    iput-object p1, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$3:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$4:Ljava/lang/Object;

    iput p2, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->I$0:I

    iput v6, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->label:I

    invoke-interface {p0, p2, v7, v2}, Lcom/gunes/tv/VodDao;->getWatchlistItemBySourceAndStreamId(ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_6

    goto/16 :goto_5

    :cond_6
    move-object v10, v0

    move-object v0, p3

    move-object p3, v7

    move-object v7, v2

    move-object v2, v10

    :goto_2
    check-cast p3, Lcom/gunes/tv/WatchlistItem;

    if-eqz p3, :cond_7

    return-object p3

    :cond_7
    move-object p3, v0

    move-object v0, v2

    move-object v2, v7

    goto :goto_1

    .line 49
    :cond_8
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 50
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v8, "|"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v9, "|\uffff"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object p0, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$0:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$1:Ljava/lang/Object;

    invoke-static {p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$2:Ljava/lang/Object;

    iput-object p1, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$3:Ljava/lang/Object;

    iput-object v6, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$4:Ljava/lang/Object;

    iput p2, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->I$0:I

    iput v5, v2, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->label:I

    invoke-interface {p0, p2, v7, v8, v2}, Lcom/gunes/tv/VodDao;->getWatchlistItemBySourceAndStreamIdRange(ILjava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_9

    goto :goto_5

    :cond_9
    move-object v10, v6

    move-object v6, p0

    move p0, p2

    move-object p2, p1

    move-object p1, v10

    move-object v10, v2

    move-object v2, v0

    move-object v0, v10

    :goto_4
    check-cast v7, Lcom/gunes/tv/WatchlistItem;

    if-eqz v7, :cond_a

    return-object v7

    .line 51
    :cond_a
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "_\uffff"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v6, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$0:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$1:Ljava/lang/Object;

    invoke-static {p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$2:Ljava/lang/Object;

    iput-object p2, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$3:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->L$4:Ljava/lang/Object;

    iput p0, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->I$0:I

    iput v4, v0, Lcom/gunes/tv/VodPlaybackResolverKt$resolveWatchlistItemForStream$1;->label:I

    invoke-interface {v6, p0, v7, v8, v0}, Lcom/gunes/tv/VodDao;->getWatchlistItemBySourceAndStreamIdRange(ILjava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_b

    :goto_5
    return-object v1

    :cond_b
    move-object v10, p2

    move p2, p0

    move-object p0, v6

    move-object v6, v0

    move-object v0, p3

    move-object p3, p1

    move-object p1, v10

    :goto_6
    check-cast p3, Lcom/gunes/tv/WatchlistItem;

    if-eqz p3, :cond_c

    return-object p3

    :cond_c
    move-object p3, v0

    move-object v0, v2

    move-object v2, v6

    goto/16 :goto_3

    :cond_d
    return-object v3
.end method
