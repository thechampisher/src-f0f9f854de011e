.class public final Lcom/gunes/tv/UserChannelListsDatabaseKt;
.super Ljava/lang/Object;
.source "UserChannelListsDatabase.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nUserChannelListsDatabase.kt\nKotlin\n*S Kotlin\n*F\n+ 1 UserChannelListsDatabase.kt\ncom/gunes/tv/UserChannelListsDatabaseKt\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,369:1\n1617#2,9:370\n1869#2:379\n1870#2:381\n1626#2:382\n1#3:380\n1#3:383\n*S KotlinDebug\n*F\n+ 1 UserChannelListsDatabase.kt\ncom/gunes/tv/UserChannelListsDatabaseKt\n*L\n267#1:370,9\n267#1:379\n267#1:381\n267#1:382\n267#1:380\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a\u0012\u0010\u0000\u001a\u00020\u00012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0001H\u0000\u001a$\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u00042\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0002\u001a\u00020\u0001H\u0080@\u00a2\u0006\u0002\u0010\u0008\u001a$\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00010\u00042\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\n\u001a\u00020\u000bH\u0080@\u00a2\u0006\u0002\u0010\u000c\u001a$\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u00042\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\n\u001a\u00020\u000bH\u0080@\u00a2\u0006\u0002\u0010\u000c\u001a\u001e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\n\u001a\u00020\u000bH\u0080@\u00a2\u0006\u0002\u0010\u000c\u001a\u001e\u0010\u0011\u001a\u00020\u00102\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0012\u001a\u00020\u0013H\u0081@\u00a2\u0006\u0002\u0010\u0014\u00a8\u0006\u0015"
    }
    d2 = {
        "normalizeLiveContentType",
        "",
        "contentType",
        "loadUserChannelLists",
        "",
        "Lcom/gunes/tv/UserChannelListSummary;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "loadUserChannelCategories",
        "listId",
        "",
        "(Landroid/content/Context;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "loadUserChannelListEntries",
        "Lcom/gunes/tv/UserChannelListChannelEntry;",
        "deleteUserChannelList",
        "",
        "saveChannelToUserList",
        "request",
        "Lcom/gunes/tv/SaveChannelToUserListRequest;",
        "(Landroid/content/Context;Lcom/gunes/tv/SaveChannelToUserListRequest;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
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
.method public static final deleteUserChannelList(Landroid/content/Context;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Lcom/gunes/tv/UserChannelListsDatabaseKt$deleteUserChannelList$1;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lcom/gunes/tv/UserChannelListsDatabaseKt$deleteUserChannelList$1;

    iget v1, v0, Lcom/gunes/tv/UserChannelListsDatabaseKt$deleteUserChannelList$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p3, v0, Lcom/gunes/tv/UserChannelListsDatabaseKt$deleteUserChannelList$1;->label:I

    sub-int/2addr p3, v2

    iput p3, v0, Lcom/gunes/tv/UserChannelListsDatabaseKt$deleteUserChannelList$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/gunes/tv/UserChannelListsDatabaseKt$deleteUserChannelList$1;

    invoke-direct {v0, p3}, Lcom/gunes/tv/UserChannelListsDatabaseKt$deleteUserChannelList$1;-><init>(Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lcom/gunes/tv/UserChannelListsDatabaseKt$deleteUserChannelList$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 285
    iget v2, v0, Lcom/gunes/tv/UserChannelListsDatabaseKt$deleteUserChannelList$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-wide p0, v0, Lcom/gunes/tv/UserChannelListsDatabaseKt$deleteUserChannelList$1;->J$0:J

    iget-object p0, v0, Lcom/gunes/tv/UserChannelListsDatabaseKt$deleteUserChannelList$1;->L$0:Ljava/lang/Object;

    check-cast p0, Landroid/content/Context;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 289
    sget-object p3, Lcom/gunes/tv/UserChannelListDatabase;->Companion:Lcom/gunes/tv/UserChannelListDatabase$Companion;

    invoke-virtual {p3, p0}, Lcom/gunes/tv/UserChannelListDatabase$Companion;->getDatabase(Landroid/content/Context;)Lcom/gunes/tv/UserChannelListDatabase;

    move-result-object p3

    .line 290
    invoke-virtual {p3}, Lcom/gunes/tv/UserChannelListDatabase;->userChannelListDao()Lcom/gunes/tv/UserChannelListDao;

    move-result-object p3

    .line 291
    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v0, Lcom/gunes/tv/UserChannelListsDatabaseKt$deleteUserChannelList$1;->L$0:Ljava/lang/Object;

    iput-wide p1, v0, Lcom/gunes/tv/UserChannelListsDatabaseKt$deleteUserChannelList$1;->J$0:J

    iput v3, v0, Lcom/gunes/tv/UserChannelListsDatabaseKt$deleteUserChannelList$1;->label:I

    invoke-interface {p3, p1, p2, v0}, Lcom/gunes/tv/UserChannelListDao;->deleteList(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p0

    if-lez p0, :cond_4

    goto :goto_2

    :cond_4
    const/4 v3, 0x0

    .line 289
    :goto_2
    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static final loadUserChannelCategories(Landroid/content/Context;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 255
    sget-object v0, Lcom/gunes/tv/UserChannelListDatabase;->Companion:Lcom/gunes/tv/UserChannelListDatabase$Companion;

    invoke-virtual {v0, p0}, Lcom/gunes/tv/UserChannelListDatabase$Companion;->getDatabase(Landroid/content/Context;)Lcom/gunes/tv/UserChannelListDatabase;

    move-result-object p0

    invoke-virtual {p0}, Lcom/gunes/tv/UserChannelListDatabase;->userChannelListDao()Lcom/gunes/tv/UserChannelListDao;

    move-result-object p0

    .line 256
    invoke-interface {p0, p1, p2, p3}, Lcom/gunes/tv/UserChannelListDao;->getCategoryNames(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final loadUserChannelListEntries(Landroid/content/Context;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 42
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/UserChannelListChannelEntry;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-wide/from16 v0, p1

    move-object/from16 v2, p3

    instance-of v3, v2, Lcom/gunes/tv/UserChannelListsDatabaseKt$loadUserChannelListEntries$1;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/UserChannelListsDatabaseKt$loadUserChannelListEntries$1;

    iget v4, v3, Lcom/gunes/tv/UserChannelListsDatabaseKt$loadUserChannelListEntries$1;->label:I

    const/high16 v5, -0x80000000

    and-int/2addr v4, v5

    if-eqz v4, :cond_0

    iget v2, v3, Lcom/gunes/tv/UserChannelListsDatabaseKt$loadUserChannelListEntries$1;->label:I

    sub-int/2addr v2, v5

    iput v2, v3, Lcom/gunes/tv/UserChannelListsDatabaseKt$loadUserChannelListEntries$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v3, Lcom/gunes/tv/UserChannelListsDatabaseKt$loadUserChannelListEntries$1;

    invoke-direct {v3, v2}, Lcom/gunes/tv/UserChannelListsDatabaseKt$loadUserChannelListEntries$1;-><init>(Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Lcom/gunes/tv/UserChannelListsDatabaseKt$loadUserChannelListEntries$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 259
    iget v5, v3, Lcom/gunes/tv/UserChannelListsDatabaseKt$loadUserChannelListEntries$1;->label:I

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    if-ne v5, v6, :cond_1

    iget-wide v0, v3, Lcom/gunes/tv/UserChannelListsDatabaseKt$loadUserChannelListEntries$1;->J$0:J

    iget-object v0, v3, Lcom/gunes/tv/UserChannelListsDatabaseKt$loadUserChannelListEntries$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/google/gson/Gson;

    iget-object v1, v3, Lcom/gunes/tv/UserChannelListsDatabaseKt$loadUserChannelListEntries$1;->L$0:Ljava/lang/Object;

    check-cast v1, Landroid/content/Context;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v41, v2

    move-object v2, v0

    move-object/from16 v0, v41

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 263
    new-instance v2, Lcom/google/gson/Gson;

    invoke-direct {v2}, Lcom/google/gson/Gson;-><init>()V

    .line 264
    sget-object v5, Lcom/gunes/tv/UserChannelListDatabase;->Companion:Lcom/gunes/tv/UserChannelListDatabase$Companion;

    move-object/from16 v7, p0

    invoke-virtual {v5, v7}, Lcom/gunes/tv/UserChannelListDatabase$Companion;->getDatabase(Landroid/content/Context;)Lcom/gunes/tv/UserChannelListDatabase;

    move-result-object v5

    .line 265
    invoke-virtual {v5}, Lcom/gunes/tv/UserChannelListDatabase;->userChannelListDao()Lcom/gunes/tv/UserChannelListDao;

    move-result-object v5

    .line 266
    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v3, Lcom/gunes/tv/UserChannelListsDatabaseKt$loadUserChannelListEntries$1;->L$0:Ljava/lang/Object;

    iput-object v2, v3, Lcom/gunes/tv/UserChannelListsDatabaseKt$loadUserChannelListEntries$1;->L$1:Ljava/lang/Object;

    iput-wide v0, v3, Lcom/gunes/tv/UserChannelListsDatabaseKt$loadUserChannelListEntries$1;->J$0:J

    iput v6, v3, Lcom/gunes/tv/UserChannelListsDatabaseKt$loadUserChannelListEntries$1;->label:I

    invoke-interface {v5, v0, v1, v3}, Lcom/gunes/tv/UserChannelListDao;->getItemsForList(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_3

    return-object v4

    .line 259
    :cond_3
    :goto_1
    check-cast v0, Ljava/lang/Iterable;

    .line 370
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 379
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 378
    move-object v4, v0

    check-cast v4, Lcom/gunes/tv/UserChannelListItemEntity;

    .line 268
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 269
    invoke-virtual {v4}, Lcom/gunes/tv/UserChannelListItemEntity;->getChannelJson()Ljava/lang/String;

    move-result-object v0

    const-class v5, Lcom/gunes/tv/Channel;

    invoke-virtual {v2, v0, v5}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gunes/tv/Channel;

    .line 268
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 270
    :goto_3
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_5

    move-object v0, v6

    :cond_5
    move-object v7, v0

    check-cast v7, Lcom/gunes/tv/Channel;

    if-eqz v7, :cond_6

    .line 271
    invoke-virtual {v4}, Lcom/gunes/tv/UserChannelListItemEntity;->getCategoryName()Ljava/lang/String;

    move-result-object v14

    .line 272
    invoke-virtual {v4}, Lcom/gunes/tv/UserChannelListItemEntity;->getItemOrder()I

    move-result v12

    const v31, 0x7fffaf

    const/16 v32, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    .line 270
    invoke-static/range {v7 .. v32}, Lcom/gunes/tv/Channel;->copy$default(Lcom/gunes/tv/Channel;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/lang/Object;)Lcom/gunes/tv/Channel;

    move-result-object v40

    if-eqz v40, :cond_6

    .line 274
    new-instance v33, Lcom/gunes/tv/UserChannelListChannelEntry;

    .line 275
    invoke-virtual {v4}, Lcom/gunes/tv/UserChannelListItemEntity;->getId()J

    move-result-wide v34

    .line 276
    invoke-virtual {v4}, Lcom/gunes/tv/UserChannelListItemEntity;->getListId()J

    move-result-wide v36

    .line 277
    invoke-virtual {v4}, Lcom/gunes/tv/UserChannelListItemEntity;->getCategoryName()Ljava/lang/String;

    move-result-object v38

    .line 278
    invoke-virtual {v4}, Lcom/gunes/tv/UserChannelListItemEntity;->getItemOrder()I

    move-result v39

    .line 274
    invoke-direct/range {v33 .. v40}, Lcom/gunes/tv/UserChannelListChannelEntry;-><init>(JJLjava/lang/String;ILcom/gunes/tv/Channel;)V

    move-object/from16 v6, v33

    :cond_6
    if-eqz v6, :cond_4

    .line 378
    invoke-interface {v1, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 382
    :cond_7
    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method public static final loadUserChannelLists(Landroid/content/Context;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/gunes/tv/UserChannelListSummary;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 246
    invoke-static {p1}, Lcom/gunes/tv/UserChannelListsDatabaseKt;->normalizeLiveContentType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 247
    sget-object v0, Lcom/gunes/tv/UserChannelListDatabase;->Companion:Lcom/gunes/tv/UserChannelListDatabase$Companion;

    invoke-virtual {v0, p0}, Lcom/gunes/tv/UserChannelListDatabase$Companion;->getDatabase(Landroid/content/Context;)Lcom/gunes/tv/UserChannelListDatabase;

    move-result-object p0

    invoke-virtual {p0}, Lcom/gunes/tv/UserChannelListDatabase;->userChannelListDao()Lcom/gunes/tv/UserChannelListDao;

    move-result-object p0

    .line 248
    invoke-interface {p0, p1, p2}, Lcom/gunes/tv/UserChannelListDao;->getListSummaries(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final normalizeLiveContentType(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    .line 239
    const-string/jumbo v1, "radio"

    invoke-static {p0, v1, v0}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    return-object v1

    :cond_0
    const-string/jumbo p0, "tv"

    return-object p0
.end method

.method public static final saveChannelToUserList(Landroid/content/Context;Lcom/gunes/tv/SaveChannelToUserListRequest;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 38
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/gunes/tv/SaveChannelToUserListRequest;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p2

    instance-of v1, v0, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;

    iget v2, v1, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    iget v0, v1, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;

    invoke-direct {v1, v0}, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;-><init>(Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v7, v1

    iget-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 295
    iget v2, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->label:I

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    iget-wide v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->J$0:J

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$10:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$9:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/UserChannelListItemEntity;

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$8:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/UserChannelListEntity;

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$7:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$6:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$5:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$4:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$3:Ljava/lang/Object;

    check-cast v1, Lcom/google/gson/Gson;

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$2:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/UserChannelListDao;

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$1:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/SaveChannelToUserListRequest;

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$0:Ljava/lang/Object;

    check-cast v1, Landroid/content/Context;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    :cond_1
    const/4 v13, 0x0

    goto/16 :goto_10

    :pswitch_1
    iget-wide v2, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->J$0:J

    iget-object v4, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$10:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$9:Ljava/lang/Object;

    check-cast v5, Lcom/gunes/tv/UserChannelListItemEntity;

    iget-object v6, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$8:Ljava/lang/Object;

    check-cast v6, Lcom/gunes/tv/UserChannelListEntity;

    iget-object v9, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$7:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v10, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$6:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    iget-object v11, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$5:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    iget-object v12, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$4:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    iget-object v13, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$3:Ljava/lang/Object;

    check-cast v13, Lcom/google/gson/Gson;

    iget-object v14, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$2:Ljava/lang/Object;

    check-cast v14, Lcom/gunes/tv/UserChannelListDao;

    iget-object v15, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$1:Ljava/lang/Object;

    check-cast v15, Lcom/gunes/tv/SaveChannelToUserListRequest;

    iget-object v8, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$0:Ljava/lang/Object;

    check-cast v8, Landroid/content/Context;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v17, v5

    :goto_1
    move-object v0, v6

    move-wide v5, v2

    move-object v2, v14

    goto/16 :goto_e

    :pswitch_2
    iget v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->I$0:I

    iget-wide v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->J$0:J

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$10:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$9:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/UserChannelListItemEntity;

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$8:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/UserChannelListEntity;

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$7:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$6:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$5:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$4:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$3:Ljava/lang/Object;

    check-cast v1, Lcom/google/gson/Gson;

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$2:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/UserChannelListDao;

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$1:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/SaveChannelToUserListRequest;

    iget-object v1, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$0:Ljava/lang/Object;

    check-cast v1, Landroid/content/Context;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    :cond_2
    const/16 v16, 0x1

    goto/16 :goto_d

    :pswitch_3
    iget v2, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->I$0:I

    iget-wide v3, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->J$0:J

    iget-object v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$10:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v6, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$9:Ljava/lang/Object;

    check-cast v6, Lcom/gunes/tv/UserChannelListItemEntity;

    iget-object v8, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$8:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/UserChannelListEntity;

    iget-object v10, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$7:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    iget-object v11, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$6:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    iget-object v12, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$5:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    iget-object v13, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$4:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    iget-object v14, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$3:Ljava/lang/Object;

    check-cast v14, Lcom/google/gson/Gson;

    iget-object v15, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$2:Ljava/lang/Object;

    check-cast v15, Lcom/gunes/tv/UserChannelListDao;

    iget-object v9, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$1:Ljava/lang/Object;

    check-cast v9, Lcom/gunes/tv/SaveChannelToUserListRequest;

    move-object/from16 v17, v0

    iget-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$0:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-static/range {v17 .. v17}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v29, v5

    :goto_2
    move-wide/from16 v36, v3

    move-object v3, v6

    move-wide/from16 v5, v36

    goto/16 :goto_c

    :pswitch_4
    move-object/from16 v17, v0

    iget-wide v2, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->J$0:J

    iget-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$10:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v4, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$9:Ljava/lang/Object;

    check-cast v4, Lcom/gunes/tv/UserChannelListItemEntity;

    iget-object v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$8:Ljava/lang/Object;

    check-cast v5, Lcom/gunes/tv/UserChannelListEntity;

    iget-object v6, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$7:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v8, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$6:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v9, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$5:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v10, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$4:Ljava/lang/Object;

    check-cast v10, Ljava/lang/String;

    iget-object v11, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$3:Ljava/lang/Object;

    check-cast v11, Lcom/google/gson/Gson;

    iget-object v12, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$2:Ljava/lang/Object;

    check-cast v12, Lcom/gunes/tv/UserChannelListDao;

    iget-object v13, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$1:Ljava/lang/Object;

    check-cast v13, Lcom/gunes/tv/SaveChannelToUserListRequest;

    iget-object v14, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$0:Ljava/lang/Object;

    check-cast v14, Landroid/content/Context;

    invoke-static/range {v17 .. v17}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v29, v0

    move-object/from16 v22, v6

    move-object/from16 v27, v8

    move-object v15, v12

    move-object/from16 v0, v17

    move-object v6, v4

    move-object v8, v5

    move-object v12, v9

    move-object v9, v13

    move-object v13, v10

    :goto_3
    move-wide/from16 v30, v2

    goto/16 :goto_a

    :pswitch_5
    move-object/from16 v17, v0

    iget-wide v2, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->J$0:J

    iget-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$8:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/UserChannelListEntity;

    iget-object v4, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$7:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$6:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v6, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$5:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v8, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$4:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v9, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$3:Ljava/lang/Object;

    check-cast v9, Lcom/google/gson/Gson;

    iget-object v10, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$2:Ljava/lang/Object;

    check-cast v10, Lcom/gunes/tv/UserChannelListDao;

    iget-object v11, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$1:Ljava/lang/Object;

    check-cast v11, Lcom/gunes/tv/SaveChannelToUserListRequest;

    iget-object v12, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$0:Ljava/lang/Object;

    check-cast v12, Landroid/content/Context;

    invoke-static/range {v17 .. v17}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v13, v9

    move-object v14, v10

    move-object v15, v11

    move-object v11, v12

    move-object v9, v4

    move-object v4, v6

    move-object v12, v8

    move-object v6, v0

    move-object v8, v5

    move-object/from16 v0, v17

    goto/16 :goto_9

    :pswitch_6
    move-object/from16 v17, v0

    iget v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->I$0:I

    iget-wide v2, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->J$0:J

    iget-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$7:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v4, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$6:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$5:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v6, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$4:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v8, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$3:Ljava/lang/Object;

    check-cast v8, Lcom/google/gson/Gson;

    iget-object v9, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$2:Ljava/lang/Object;

    check-cast v9, Lcom/gunes/tv/UserChannelListDao;

    iget-object v10, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$1:Ljava/lang/Object;

    check-cast v10, Lcom/gunes/tv/SaveChannelToUserListRequest;

    iget-object v11, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$0:Ljava/lang/Object;

    check-cast v11, Landroid/content/Context;

    invoke-static/range {v17 .. v17}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-wide/from16 v22, v2

    move-object/from16 v20, v5

    move-object/from16 v21, v6

    move-object v3, v8

    move-object v8, v0

    move-object/from16 v0, v17

    goto/16 :goto_7

    :pswitch_7
    move-object/from16 v17, v0

    iget-wide v2, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->J$0:J

    iget-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$7:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v4, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$6:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$5:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v6, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$4:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v8, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$3:Ljava/lang/Object;

    check-cast v8, Lcom/google/gson/Gson;

    iget-object v9, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$2:Ljava/lang/Object;

    check-cast v9, Lcom/gunes/tv/UserChannelListDao;

    iget-object v10, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$1:Ljava/lang/Object;

    check-cast v10, Lcom/gunes/tv/SaveChannelToUserListRequest;

    iget-object v11, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$0:Ljava/lang/Object;

    check-cast v11, Landroid/content/Context;

    invoke-static/range {v17 .. v17}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-wide/from16 v22, v2

    move-object v3, v8

    move-object v2, v11

    move-object v8, v0

    move-object/from16 v0, v17

    :goto_4
    move-object/from16 v20, v5

    move-object/from16 v21, v6

    goto/16 :goto_6

    :pswitch_8
    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 299
    sget-object v0, Lcom/gunes/tv/UserChannelListDatabase;->Companion:Lcom/gunes/tv/UserChannelListDatabase$Companion;

    move-object/from16 v2, p0

    invoke-virtual {v0, v2}, Lcom/gunes/tv/UserChannelListDatabase$Companion;->getDatabase(Landroid/content/Context;)Lcom/gunes/tv/UserChannelListDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/UserChannelListDatabase;->userChannelListDao()Lcom/gunes/tv/UserChannelListDao;

    move-result-object v0

    .line 300
    new-instance v3, Lcom/google/gson/Gson;

    invoke-direct {v3}, Lcom/google/gson/Gson;-><init>()V

    .line 301
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/SaveChannelToUserListRequest;->getContentType()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/gunes/tv/UserChannelListsDatabaseKt;->normalizeLiveContentType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 302
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/SaveChannelToUserListRequest;->getListName()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 303
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/SaveChannelToUserListRequest;->getCategoryName()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 304
    invoke-virtual/range {p1 .. p1}, Lcom/gunes/tv/SaveChannelToUserListRequest;->getSourceProviderId()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_3

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_5

    :cond_3
    const/4 v8, 0x0

    :goto_5
    if-nez v8, :cond_4

    const-string v8, ""

    .line 305
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    .line 307
    move-object v11, v5

    check-cast v11, Ljava/lang/CharSequence;

    invoke-interface {v11}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-lez v11, :cond_f

    .line 308
    move-object v11, v4

    check-cast v11, Ljava/lang/CharSequence;

    invoke-interface {v11}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-lez v11, :cond_e

    .line 310
    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$0:Ljava/lang/Object;

    move-object/from16 v11, p1

    iput-object v11, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$1:Ljava/lang/Object;

    iput-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$2:Ljava/lang/Object;

    iput-object v3, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$3:Ljava/lang/Object;

    iput-object v6, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$4:Ljava/lang/Object;

    iput-object v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$5:Ljava/lang/Object;

    iput-object v4, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$6:Ljava/lang/Object;

    iput-object v8, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$7:Ljava/lang/Object;

    iput-wide v9, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->J$0:J

    const/4 v12, 0x1

    iput v12, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->label:I

    invoke-interface {v0, v5, v6, v7}, Lcom/gunes/tv/UserChannelListDao;->getListByName(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v1, :cond_5

    goto/16 :goto_f

    :cond_5
    move-wide/from16 v22, v9

    move-object v10, v11

    move-object v9, v0

    move-object v0, v12

    goto/16 :goto_4

    :goto_6
    check-cast v0, Lcom/gunes/tv/UserChannelListEntity;

    if-nez v0, :cond_7

    .line 312
    new-instance v17, Lcom/gunes/tv/UserChannelListEntity;

    const/16 v26, 0x1

    const/16 v27, 0x0

    const-wide/16 v18, 0x0

    move-wide/from16 v24, v22

    invoke-direct/range {v17 .. v27}, Lcom/gunes/tv/UserChannelListEntity;-><init>(JLjava/lang/String;Ljava/lang/String;JJILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v0, v17

    move-object/from16 v11, v20

    move-object/from16 v12, v21

    move-wide/from16 v5, v22

    .line 311
    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    iput-object v13, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$0:Ljava/lang/Object;

    iput-object v10, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$1:Ljava/lang/Object;

    iput-object v9, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$2:Ljava/lang/Object;

    iput-object v3, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$3:Ljava/lang/Object;

    iput-object v12, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$4:Ljava/lang/Object;

    iput-object v11, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$5:Ljava/lang/Object;

    iput-object v4, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$6:Ljava/lang/Object;

    iput-object v8, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$7:Ljava/lang/Object;

    iput-wide v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->J$0:J

    const/4 v13, 0x0

    iput v13, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->I$0:I

    const/4 v13, 0x2

    iput v13, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->label:I

    invoke-interface {v9, v0, v7}, Lcom/gunes/tv/UserChannelListDao;->insertList(Lcom/gunes/tv/UserChannelListEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_6

    goto/16 :goto_f

    :cond_6
    move-wide/from16 v22, v5

    move-object/from16 v20, v11

    move-object/from16 v21, v12

    move-object v11, v2

    :goto_7
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v18

    .line 319
    new-instance v17, Lcom/gunes/tv/UserChannelListEntity;

    move-wide/from16 v24, v22

    invoke-direct/range {v17 .. v25}, Lcom/gunes/tv/UserChannelListEntity;-><init>(JLjava/lang/String;Ljava/lang/String;JJ)V

    move-object/from16 v0, v17

    move-wide/from16 v12, v22

    goto :goto_8

    :cond_7
    move-object/from16 v11, v20

    move-object/from16 v12, v21

    move-wide/from16 v5, v22

    move-object v11, v2

    move-wide v12, v5

    :goto_8
    move-object v5, v8

    move-object v2, v9

    move-object v8, v3

    move-object v9, v4

    .line 329
    invoke-virtual {v0}, Lcom/gunes/tv/UserChannelListEntity;->getId()J

    move-result-wide v3

    .line 331
    invoke-virtual {v10}, Lcom/gunes/tv/SaveChannelToUserListRequest;->getChannel()Lcom/gunes/tv/Channel;

    move-result-object v6

    invoke-virtual {v6}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v6

    .line 328
    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    iput-object v14, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$0:Ljava/lang/Object;

    iput-object v10, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$1:Ljava/lang/Object;

    iput-object v2, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$2:Ljava/lang/Object;

    iput-object v8, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$3:Ljava/lang/Object;

    invoke-static/range {v21 .. v21}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    iput-object v14, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$4:Ljava/lang/Object;

    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    iput-object v14, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$5:Ljava/lang/Object;

    iput-object v9, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$6:Ljava/lang/Object;

    iput-object v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$7:Ljava/lang/Object;

    iput-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$8:Ljava/lang/Object;

    iput-wide v12, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->J$0:J

    const/4 v14, 0x3

    iput v14, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->label:I

    invoke-interface/range {v2 .. v7}, Lcom/gunes/tv/UserChannelListDao;->getItemByIdentity(JLjava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_8

    goto/16 :goto_f

    :cond_8
    move-object v6, v0

    move-object v14, v2

    move-object v0, v3

    move-object v15, v10

    move-wide v2, v12

    move-object/from16 v4, v20

    move-object/from16 v12, v21

    move-object v13, v8

    move-object v8, v9

    move-object v9, v5

    .line 295
    :goto_9
    move-object/from16 v17, v0

    check-cast v17, Lcom/gunes/tv/UserChannelListItemEntity;

    .line 333
    invoke-virtual {v15}, Lcom/gunes/tv/SaveChannelToUserListRequest;->getChannel()Lcom/gunes/tv/Channel;

    move-result-object v0

    invoke-virtual {v13, v0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-nez v17, :cond_c

    move-object/from16 p0, v4

    .line 336
    invoke-virtual {v6}, Lcom/gunes/tv/UserChannelListEntity;->getId()J

    move-result-wide v4

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$0:Ljava/lang/Object;

    iput-object v15, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$1:Ljava/lang/Object;

    iput-object v14, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$2:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$3:Ljava/lang/Object;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$4:Ljava/lang/Object;

    invoke-static/range {p0 .. p0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$5:Ljava/lang/Object;

    iput-object v8, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$6:Ljava/lang/Object;

    iput-object v9, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$7:Ljava/lang/Object;

    iput-object v6, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$8:Ljava/lang/Object;

    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$9:Ljava/lang/Object;

    iput-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$10:Ljava/lang/Object;

    iput-wide v2, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->J$0:J

    const/4 v10, 0x4

    iput v10, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->label:I

    invoke-interface {v14, v4, v5, v8, v7}, Lcom/gunes/tv/UserChannelListDao;->getMaxItemOrder(JLjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_9

    goto/16 :goto_f

    :cond_9
    move-object/from16 v29, v0

    move-object v0, v4

    move-object/from16 v27, v8

    move-object/from16 v22, v9

    move-object v9, v15

    move-object v8, v6

    move-object v15, v14

    move-object/from16 v6, v17

    move-object v14, v11

    move-object v11, v13

    move-object v13, v12

    move-object/from16 v12, p0

    goto/16 :goto_3

    :goto_a
    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_b

    :cond_a
    const/4 v0, -0x1

    :goto_b
    const/16 v16, 0x1

    add-int/lit8 v28, v0, 0x1

    .line 338
    new-instance v17, Lcom/gunes/tv/UserChannelListItemEntity;

    .line 339
    invoke-virtual {v8}, Lcom/gunes/tv/UserChannelListEntity;->getId()J

    move-result-wide v20

    .line 341
    invoke-virtual {v9}, Lcom/gunes/tv/SaveChannelToUserListRequest;->getChannel()Lcom/gunes/tv/Channel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v23

    .line 342
    invoke-virtual {v9}, Lcom/gunes/tv/SaveChannelToUserListRequest;->getChannel()Lcom/gunes/tv/Channel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v24

    .line 343
    invoke-virtual {v9}, Lcom/gunes/tv/SaveChannelToUserListRequest;->getChannel()Lcom/gunes/tv/Channel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/Channel;->getLogo()Ljava/lang/String;

    move-result-object v25

    .line 344
    invoke-virtual {v9}, Lcom/gunes/tv/SaveChannelToUserListRequest;->getChannel()Lcom/gunes/tv/Channel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/Channel;->getUrl()Ljava/lang/String;

    move-result-object v26

    .line 347
    invoke-static/range {v29 .. v29}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/16 v34, 0x1

    const/16 v35, 0x0

    const-wide/16 v18, 0x0

    move-wide/from16 v32, v30

    .line 338
    invoke-direct/range {v17 .. v35}, Lcom/gunes/tv/UserChannelListItemEntity;-><init>(JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;JJILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v0, v17

    move/from16 v2, v28

    move-wide/from16 v3, v30

    .line 337
    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$0:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$1:Ljava/lang/Object;

    iput-object v15, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$2:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$3:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$4:Ljava/lang/Object;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$5:Ljava/lang/Object;

    invoke-static/range {v27 .. v27}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$6:Ljava/lang/Object;

    invoke-static/range {v22 .. v22}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$7:Ljava/lang/Object;

    iput-object v8, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$8:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$9:Ljava/lang/Object;

    invoke-static/range {v29 .. v29}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$10:Ljava/lang/Object;

    iput-wide v3, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->J$0:J

    iput v2, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->I$0:I

    const/4 v5, 0x5

    iput v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->label:I

    invoke-interface {v15, v0, v7}, Lcom/gunes/tv/UserChannelListDao;->insertItem(Lcom/gunes/tv/UserChannelListItemEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_b

    goto/16 :goto_f

    :cond_b
    move-object v0, v14

    move-object/from16 v10, v22

    move-object v14, v11

    move-object/from16 v11, v27

    goto/16 :goto_2

    .line 352
    :goto_c
    invoke-virtual {v8}, Lcom/gunes/tv/UserChannelListEntity;->getId()J

    move-result-wide v17

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$0:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$1:Ljava/lang/Object;

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$2:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$3:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$4:Ljava/lang/Object;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$5:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$6:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$7:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$8:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$9:Ljava/lang/Object;

    invoke-static/range {v29 .. v29}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$10:Ljava/lang/Object;

    iput-wide v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->J$0:J

    iput v2, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->I$0:I

    const/4 v0, 0x6

    iput v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->label:I

    move-object v2, v15

    move-wide/from16 v3, v17

    invoke-interface/range {v2 .. v7}, Lcom/gunes/tv/UserChannelListDao;->updateListTimestamp(JJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_2

    goto/16 :goto_f

    .line 353
    :goto_d
    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_c
    move-object/from16 p0, v4

    .line 358
    invoke-virtual {v15}, Lcom/gunes/tv/SaveChannelToUserListRequest;->getChannel()Lcom/gunes/tv/Channel;

    move-result-object v4

    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v24

    .line 359
    invoke-virtual {v15}, Lcom/gunes/tv/SaveChannelToUserListRequest;->getChannel()Lcom/gunes/tv/Channel;

    move-result-object v4

    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getLogo()Ljava/lang/String;

    move-result-object v25

    .line 360
    invoke-virtual {v15}, Lcom/gunes/tv/SaveChannelToUserListRequest;->getChannel()Lcom/gunes/tv/Channel;

    move-result-object v4

    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getUrl()Ljava/lang/String;

    move-result-object v26

    .line 362
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/16 v34, 0x50f

    const/16 v35, 0x0

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v28, 0x0

    const-wide/16 v30, 0x0

    move-object/from16 v29, v0

    move-wide/from16 v32, v2

    move-object/from16 v27, v8

    .line 357
    invoke-static/range {v17 .. v35}, Lcom/gunes/tv/UserChannelListItemEntity;->copy$default(Lcom/gunes/tv/UserChannelListItemEntity;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;JJILjava/lang/Object;)Lcom/gunes/tv/UserChannelListItemEntity;

    move-result-object v0

    .line 356
    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$0:Ljava/lang/Object;

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$1:Ljava/lang/Object;

    iput-object v14, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$2:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$3:Ljava/lang/Object;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$4:Ljava/lang/Object;

    invoke-static/range {p0 .. p0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$5:Ljava/lang/Object;

    invoke-static/range {v27 .. v27}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$6:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$7:Ljava/lang/Object;

    iput-object v6, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$8:Ljava/lang/Object;

    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$9:Ljava/lang/Object;

    invoke-static/range {v29 .. v29}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$10:Ljava/lang/Object;

    iput-wide v2, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->J$0:J

    const/4 v4, 0x7

    iput v4, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->label:I

    invoke-interface {v14, v0, v7}, Lcom/gunes/tv/UserChannelListDao;->updateItem(Lcom/gunes/tv/UserChannelListItemEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_d

    goto :goto_f

    :cond_d
    move-object v8, v11

    move-object/from16 v10, v27

    move-object/from16 v4, v29

    move-object/from16 v11, p0

    goto/16 :goto_1

    .line 366
    :goto_e
    invoke-virtual {v0}, Lcom/gunes/tv/UserChannelListEntity;->getId()J

    move-result-wide v18

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$0:Ljava/lang/Object;

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$1:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$2:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$3:Ljava/lang/Object;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$4:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$5:Ljava/lang/Object;

    invoke-static {v10}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$6:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iput-object v3, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$7:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$8:Ljava/lang/Object;

    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$9:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->L$10:Ljava/lang/Object;

    iput-wide v5, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->J$0:J

    const/16 v0, 0x8

    iput v0, v7, Lcom/gunes/tv/UserChannelListsDatabaseKt$saveChannelToUserList$1;->label:I

    move-wide/from16 v3, v18

    invoke-interface/range {v2 .. v7}, Lcom/gunes/tv/UserChannelListDao;->updateListTimestamp(JJLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_1

    :goto_f
    return-object v1

    .line 367
    :goto_10
    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    .line 308
    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Category name cannot be blank."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 307
    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "List name cannot be blank."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
