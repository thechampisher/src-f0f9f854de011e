.class public interface abstract Lcom/gunes/tv/LiveChannelCacheDao;
.super Ljava/lang/Object;
.source "LiveChannelCacheStore.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/LiveChannelCacheDao$DefaultImpls;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0008\n\u0002\u0010\t\n\u0002\u0008\u0004\u0008a\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u00a7@\u00a2\u0006\u0002\u0010\u0006J\u001c\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u00082\u0006\u0010\u0004\u001a\u00020\u0005H\u00a7@\u00a2\u0006\u0002\u0010\u0006J\"\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\t0\u00082\u000c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0008H\u00a7@\u00a2\u0006\u0002\u0010\u000cJ\u0016\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0003H\u00a7@\u00a2\u0006\u0002\u0010\u0010J\u001c\u0010\u0011\u001a\u00020\u000e2\u000c\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008H\u00a7@\u00a2\u0006\u0002\u0010\u000cJ\u0016\u0010\u0013\u001a\u00020\u000e2\u0006\u0010\u0004\u001a\u00020\u0005H\u00a7@\u00a2\u0006\u0002\u0010\u0006J\u0016\u0010\u0014\u001a\u00020\u000e2\u0006\u0010\u0004\u001a\u00020\u0005H\u00a7@\u00a2\u0006\u0002\u0010\u0006J6\u0010\u0015\u001a\u00020\u000e2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0016\u001a\u00020\u00172\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u00052\u000c\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008H\u0097@\u00a2\u0006\u0002\u0010\u0019J\u0016\u0010\u001a\u001a\u00020\u000e2\u0006\u0010\u0004\u001a\u00020\u0005H\u0097@\u00a2\u0006\u0002\u0010\u0006\u00a8\u0006\u001b\u00c0\u0006\u0003"
    }
    d2 = {
        "Lcom/gunes/tv/LiveChannelCacheDao;",
        "",
        "getMeta",
        "Lcom/gunes/tv/LiveChannelCacheMetaEntity;",
        "providerId",
        "",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "getItems",
        "",
        "Lcom/gunes/tv/LiveChannelCacheItemEntity;",
        "getItemsForProviders",
        "providerIds",
        "(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "upsertMeta",
        "",
        "meta",
        "(Lcom/gunes/tv/LiveChannelCacheMetaEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "insertItems",
        "items",
        "deleteItems",
        "deleteMeta",
        "replaceCache",
        "updatedAt",
        "",
        "headersJson",
        "(Ljava/lang/String;JLjava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "deleteCache",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static synthetic access$deleteCache$jd(Lcom/gunes/tv/LiveChannelCacheDao;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 81
    invoke-super {p0, p1, p2}, Lcom/gunes/tv/LiveChannelCacheDao;->deleteCache(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$replaceCache$jd(Lcom/gunes/tv/LiveChannelCacheDao;Ljava/lang/String;JLjava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 81
    invoke-super/range {p0 .. p6}, Lcom/gunes/tv/LiveChannelCacheDao;->replaceCache(Ljava/lang/String;JLjava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic deleteCache$suspendImpl(Lcom/gunes/tv/LiveChannelCacheDao;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/LiveChannelCacheDao;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/gunes/tv/LiveChannelCacheDao$deleteCache$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/gunes/tv/LiveChannelCacheDao$deleteCache$1;

    iget v1, v0, Lcom/gunes/tv/LiveChannelCacheDao$deleteCache$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p2, v0, Lcom/gunes/tv/LiveChannelCacheDao$deleteCache$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lcom/gunes/tv/LiveChannelCacheDao$deleteCache$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/gunes/tv/LiveChannelCacheDao$deleteCache$1;

    invoke-direct {v0, p0, p2}, Lcom/gunes/tv/LiveChannelCacheDao$deleteCache$1;-><init>(Lcom/gunes/tv/LiveChannelCacheDao;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lcom/gunes/tv/LiveChannelCacheDao$deleteCache$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 127
    iget v2, v0, Lcom/gunes/tv/LiveChannelCacheDao$deleteCache$1;->label:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$deleteCache$1;->L$1:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    iget-object p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$deleteCache$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/gunes/tv/LiveChannelCacheDao;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$deleteCache$1;->L$1:Ljava/lang/Object;

    move-object p1, p0

    check-cast p1, Ljava/lang/String;

    iget-object p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$deleteCache$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/gunes/tv/LiveChannelCacheDao;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 128
    iput-object p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$deleteCache$1;->L$0:Ljava/lang/Object;

    iput-object p1, v0, Lcom/gunes/tv/LiveChannelCacheDao$deleteCache$1;->L$1:Ljava/lang/Object;

    iput v4, v0, Lcom/gunes/tv/LiveChannelCacheDao$deleteCache$1;->label:I

    invoke-interface {p0, p1, v0}, Lcom/gunes/tv/LiveChannelCacheDao;->deleteItems(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_4

    goto :goto_2

    .line 129
    :cond_4
    :goto_1
    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    iput-object p2, v0, Lcom/gunes/tv/LiveChannelCacheDao$deleteCache$1;->L$0:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    iput-object p2, v0, Lcom/gunes/tv/LiveChannelCacheDao$deleteCache$1;->L$1:Ljava/lang/Object;

    iput v3, v0, Lcom/gunes/tv/LiveChannelCacheDao$deleteCache$1;->label:I

    invoke-interface {p0, p1, v0}, Lcom/gunes/tv/LiveChannelCacheDao;->deleteMeta(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_5

    :goto_2
    return-object v1

    .line 130
    :cond_5
    :goto_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static synthetic replaceCache$suspendImpl(Lcom/gunes/tv/LiveChannelCacheDao;Ljava/lang/String;JLjava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/LiveChannelCacheDao;",
            "Ljava/lang/String;",
            "J",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/LiveChannelCacheItemEntity;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p6, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;

    if-eqz v0, :cond_0

    move-object v0, p6

    check-cast v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;

    iget v1, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p6, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->label:I

    sub-int/2addr p6, v2

    iput p6, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;

    invoke-direct {v0, p0, p6}, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;-><init>(Lcom/gunes/tv/LiveChannelCacheDao;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p6, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 105
    iget v2, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->label:I

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v2, :cond_5

    if-eq v2, v6, :cond_4

    if-eq v2, v5, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    iget-wide p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->J$0:J

    iget-object p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$3:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    iget-object p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$2:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    iget-object p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$1:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    iget-object p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/gunes/tv/LiveChannelCacheDao;

    invoke-static {p6}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-wide p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->J$0:J

    iget-object p2, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$3:Ljava/lang/Object;

    check-cast p2, Ljava/util/List;

    iget-object p3, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$2:Ljava/lang/Object;

    check-cast p3, Ljava/lang/String;

    iget-object p4, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$1:Ljava/lang/Object;

    check-cast p4, Ljava/lang/String;

    iget-object p5, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$0:Ljava/lang/Object;

    check-cast p5, Lcom/gunes/tv/LiveChannelCacheDao;

    invoke-static {p6}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_3
    iget-wide p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->J$0:J

    iget-object p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$3:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    iget-object p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$2:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    iget-object p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$1:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    iget-object p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/gunes/tv/LiveChannelCacheDao;

    invoke-static {p6}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :cond_4
    iget-wide p2, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->J$0:J

    iget-object p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$3:Ljava/lang/Object;

    move-object p5, p0

    check-cast p5, Ljava/util/List;

    iget-object p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$2:Ljava/lang/Object;

    move-object p4, p0

    check-cast p4, Ljava/lang/String;

    iget-object p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$1:Ljava/lang/Object;

    move-object p1, p0

    check-cast p1, Ljava/lang/String;

    iget-object p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/gunes/tv/LiveChannelCacheDao;

    invoke-static {p6}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_5
    invoke-static {p6}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 111
    iput-object p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$0:Ljava/lang/Object;

    iput-object p1, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$1:Ljava/lang/Object;

    iput-object p4, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$2:Ljava/lang/Object;

    iput-object p5, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$3:Ljava/lang/Object;

    iput-wide p2, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->J$0:J

    iput v6, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->label:I

    invoke-interface {p0, p1, v0}, Lcom/gunes/tv/LiveChannelCacheDao;->deleteItems(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p6

    if-ne p6, v1, :cond_6

    goto/16 :goto_4

    .line 112
    :cond_6
    :goto_1
    invoke-interface {p5}, Ljava/util/List;->isEmpty()Z

    move-result p6

    if-eqz p6, :cond_8

    .line 113
    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p6

    iput-object p6, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$0:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p6

    iput-object p6, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$1:Ljava/lang/Object;

    invoke-static {p4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    iput-object p4, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$2:Ljava/lang/Object;

    invoke-static {p5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    iput-object p4, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$3:Ljava/lang/Object;

    iput-wide p2, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->J$0:J

    iput v5, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->label:I

    invoke-interface {p0, p1, v0}, Lcom/gunes/tv/LiveChannelCacheDao;->deleteMeta(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_7

    goto :goto_4

    .line 114
    :cond_7
    :goto_2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 117
    :cond_8
    new-instance p6, Lcom/gunes/tv/LiveChannelCacheMetaEntity;

    invoke-direct {p6, p1, p4, p2, p3}, Lcom/gunes/tv/LiveChannelCacheMetaEntity;-><init>(Ljava/lang/String;Ljava/lang/String;J)V

    .line 116
    iput-object p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$0:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$1:Ljava/lang/Object;

    invoke-static {p4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$2:Ljava/lang/Object;

    iput-object p5, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$3:Ljava/lang/Object;

    iput-wide p2, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->J$0:J

    iput v4, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->label:I

    invoke-interface {p0, p6, v0}, Lcom/gunes/tv/LiveChannelCacheDao;->upsertMeta(Lcom/gunes/tv/LiveChannelCacheMetaEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p6

    if-ne p6, v1, :cond_9

    goto :goto_4

    :cond_9
    move-object v7, p5

    move-object p5, p0

    move-object v8, p4

    move-object p4, p1

    move-wide p0, p2

    move-object p3, v8

    move-object p2, v7

    .line 123
    :goto_3
    invoke-static {p5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p6

    iput-object p6, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$0:Ljava/lang/Object;

    invoke-static {p4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    iput-object p4, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$1:Ljava/lang/Object;

    invoke-static {p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    iput-object p3, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$2:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    iput-object p3, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->L$3:Ljava/lang/Object;

    iput-wide p0, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->J$0:J

    iput v3, v0, Lcom/gunes/tv/LiveChannelCacheDao$replaceCache$1;->label:I

    invoke-interface {p5, p2, v0}, Lcom/gunes/tv/LiveChannelCacheDao;->insertItems(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_a

    :goto_4
    return-object v1

    .line 124
    :cond_a
    :goto_5
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public deleteCache(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-static {p0, p1, p2}, Lcom/gunes/tv/LiveChannelCacheDao;->deleteCache$suspendImpl(Lcom/gunes/tv/LiveChannelCacheDao;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public abstract deleteItems(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method

.method public abstract deleteMeta(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method

.method public abstract getItems(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/LiveChannelCacheItemEntity;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method

.method public abstract getItemsForProviders(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/LiveChannelCacheItemEntity;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method

.method public abstract getMeta(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/LiveChannelCacheMetaEntity;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method

.method public abstract insertItems(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gunes/tv/LiveChannelCacheItemEntity;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method

.method public replaceCache(Ljava/lang/String;JLjava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/LiveChannelCacheItemEntity;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-static/range {p0 .. p6}, Lcom/gunes/tv/LiveChannelCacheDao;->replaceCache$suspendImpl(Lcom/gunes/tv/LiveChannelCacheDao;Ljava/lang/String;JLjava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public abstract upsertMeta(Lcom/gunes/tv/LiveChannelCacheMetaEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/LiveChannelCacheMetaEntity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method
