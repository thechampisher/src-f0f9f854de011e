.class public final Lcom/gunes/tv/ChannelListFragmentEpgKt;
.super Ljava/lang/Object;
.source "ChannelListFragmentEpg.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nChannelListFragmentEpg.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChannelListFragmentEpg.kt\ncom/gunes/tv/ChannelListFragmentEpgKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,488:1\n1#2:489\n295#3,2:490\n1869#3,2:492\n1869#3,2:494\n382#4,7:496\n382#4,7:503\n382#4,7:510\n*S KotlinDebug\n*F\n+ 1 ChannelListFragmentEpg.kt\ncom/gunes/tv/ChannelListFragmentEpgKt\n*L\n328#1:490,2\n343#1:492,2\n346#1:494,2\n358#1:496,7\n365#1:503,7\n366#1:510,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000Z\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0006\n\u0002\u0008\u0005\n\u0002\u0010\"\n\u0000\u001a\u001c\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0000\u001a\u001b\u0010\u0007\u001a\u00020\u0001*\u00020\u00022\u0008\u0010\u0008\u001a\u0004\u0018\u00010\tH\u0000\u00a2\u0006\u0002\u0010\n\u001a\u0014\u0010\u000b\u001a\u0004\u0018\u00010\u0006*\u00020\u0002H\u0080@\u00a2\u0006\u0002\u0010\u000c\u001a\u001c\u0010\r\u001a\u0004\u0018\u00010\u0006*\u00020\u00022\u0006\u0010\u000e\u001a\u00020\u000fH\u0080@\u00a2\u0006\u0002\u0010\u0010\u001a\u0014\u0010\u0011\u001a\u00020\u0012*\u00020\u00022\u0006\u0010\u0013\u001a\u00020\u0014H\u0000\u001a\u0014\u0010\u0015\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0016\u001a\u00020\u0012H\u0000\u001a\u0016\u0010\u0017\u001a\u0004\u0018\u00010\u0006*\u00020\u00022\u0006\u0010\u0018\u001a\u00020\u0019H\u0000\u001a&\u0010\u001a\u001a\u0004\u0018\u00010\u0006*\u00020\u00022\u000e\u0010\u001b\u001a\n\u0012\u0004\u0012\u00020\u001d\u0018\u00010\u001c2\u0006\u0010\u001e\u001a\u00020\tH\u0000\u001a\u0016\u0010\u001f\u001a\u00020\u0006*\u00020\u00022\u0008\u0010 \u001a\u0004\u0018\u00010\u0006H\u0000\u001a\u001c\u0010!\u001a\u00020\"*\u00020\u00022\u0006\u0010#\u001a\u00020\u00062\u0006\u0010$\u001a\u00020\u0006H\u0000\u001a\u000c\u0010%\u001a\u00020\u0001*\u00020\u0002H\u0000\u001a\u001a\u0010&\u001a\u00020\u0001*\u00020\u00022\u000c\u0010\'\u001a\u0008\u0012\u0004\u0012\u00020\u00060(H\u0000\u00a8\u0006)"
    }
    d2 = {
        "startEpgFlow",
        "",
        "Lcom/gunes/tv/ChannelListFragment;",
        "forceNetwork",
        "",
        "reason",
        "",
        "scheduleNextEpgRefresh",
        "earliestNowEndMillis",
        "",
        "(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/Long;)V",
        "ensureEpgUrlResolved",
        "(Lcom/gunes/tv/ChannelListFragment;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "resolveEpgUrlFromM3u",
        "provider",
        "Lcom/gunes/tv/Provider$M3u8;",
        "(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Provider$M3u8;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "calculateEpgUpdates",
        "Lcom/gunes/tv/EpgUpdateResult;",
        "result",
        "Lcom/gunes/tv/EpgParser$EpgResult;",
        "applyEpgUpdates",
        "epgUpdateResult",
        "formatNowNextOptimized",
        "nn",
        "Lcom/gunes/tv/EpgParser$NowNext;",
        "formatFullScheduleOptimized",
        "slots",
        "",
        "Lcom/gunes/tv/EpgParser$ProgramSlot;",
        "nowMillis",
        "normalizeForMatch",
        "input",
        "similarityDice",
        "",
        "a",
        "b",
        "forceRefreshAllChannelAdapters",
        "refreshVisibleChannelAdaptersOptimized",
        "changedChannelIds",
        "",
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
.method public static final applyEpgUpdates(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/EpgUpdateResult;)V
    .locals 6

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "epgUpdateResult"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 342
    invoke-virtual {p1}, Lcom/gunes/tv/EpgUpdateResult;->getSummaryUpdates()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 343
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getAllChannels$app_release()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 492
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/Channel;

    .line 343
    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v4, v1}, Lcom/gunes/tv/Channel;->setCurrentEpg(Ljava/lang/String;)V

    goto :goto_0

    .line 345
    :cond_2
    invoke-virtual {p1}, Lcom/gunes/tv/EpgUpdateResult;->getFullUpdates()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 346
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getAllChannels$app_release()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 494
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/Channel;

    .line 346
    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-virtual {v3, v0}, Lcom/gunes/tv/Channel;->setCurrentEpgFull(Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    return-void
.end method

.method public static final calculateEpgUpdates(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/EpgParser$EpgResult;)Lcom/gunes/tv/EpgUpdateResult;
    .locals 21

    move-object/from16 v0, p0

    const-string v1, "<this>"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v1, "result"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 240
    invoke-virtual {v2}, Lcom/gunes/tv/EpgParser$EpgResult;->getDisplayNameToChannelIdNormalized()Ljava/util/Map;

    move-result-object v1

    .line 241
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    .line 243
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v4, Ljava/util/Map;

    .line 244
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v5, Ljava/util/Map;

    .line 245
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 248
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->getAllChannels$app_release()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/4 v8, 0x0

    :cond_0
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_17

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/gunes/tv/Channel;

    .line 249
    invoke-virtual {v9}, Lcom/gunes/tv/Channel;->getTvgId()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_2

    move-object v12, v11

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_1

    goto :goto_1

    :cond_1
    const/4 v11, 0x0

    :goto_1
    if-nez v11, :cond_3

    :cond_2
    invoke-virtual {v9}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v11

    .line 253
    :cond_3
    invoke-virtual {v2}, Lcom/gunes/tv/EpgParser$EpgResult;->getNowNextByChannelId()Ljava/util/Map;

    move-result-object v12

    invoke-interface {v12, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/gunes/tv/EpgParser$NowNext;

    if-eqz v12, :cond_4

    .line 255
    invoke-static {v0, v12}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->formatNowNextOptimized(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/EpgParser$NowNext;)Ljava/lang/String;

    move-result-object v12

    add-int/lit8 v8, v8, 0x1

    move-object v13, v11

    goto/16 :goto_5

    .line 259
    :cond_4
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->getNormalizedChannelNames$app_release()Ljava/util/HashMap;

    move-result-object v12

    invoke-virtual {v9}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-nez v12, :cond_5

    invoke-virtual {v9}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-static {v0, v12}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->normalizeForMatch(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 260
    :cond_5
    invoke-interface {v1, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 261
    move-object v14, v13

    check-cast v14, Ljava/lang/CharSequence;

    if-eqz v14, :cond_7

    invoke-static {v14}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_6

    goto :goto_2

    .line 262
    :cond_6
    invoke-virtual {v2}, Lcom/gunes/tv/EpgParser$EpgResult;->getNowNextByChannelId()Ljava/util/Map;

    move-result-object v12

    invoke-interface {v12, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/gunes/tv/EpgParser$NowNext;

    if-eqz v12, :cond_b

    .line 264
    invoke-static {v0, v12}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->formatNowNextOptimized(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/EpgParser$NowNext;)Ljava/lang/String;

    move-result-object v12

    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    .line 271
    :cond_7
    :goto_2
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    const-wide/16 v14, 0x0

    move-wide v15, v14

    const/4 v14, 0x0

    :cond_8
    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_9

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/util/Map$Entry;

    .line 272
    invoke-interface/range {v17 .. v17}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v10, v18

    check-cast v10, Ljava/lang/String;

    invoke-static {v0, v12, v10}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->similarityDice(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v19

    cmpl-double v10, v19, v15

    if-lez v10, :cond_8

    .line 275
    invoke-interface/range {v17 .. v17}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    move-object v14, v10

    check-cast v14, Ljava/lang/String;

    move-wide/from16 v15, v19

    goto :goto_3

    :cond_9
    if-eqz v14, :cond_b

    const-wide v12, 0x3fe70a3d70a3d70aL    # 0.72

    cmpl-double v10, v15, v12

    if-ltz v10, :cond_b

    .line 279
    invoke-virtual {v2}, Lcom/gunes/tv/EpgParser$EpgResult;->getNowNextByChannelId()Ljava/util/Map;

    move-result-object v10

    invoke-interface {v10, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/gunes/tv/EpgParser$NowNext;

    if-eqz v10, :cond_a

    .line 280
    invoke-static {v0, v10}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->formatNowNextOptimized(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/EpgParser$NowNext;)Ljava/lang/String;

    move-result-object v10

    move-object v12, v10

    goto :goto_4

    :cond_a
    const/4 v12, 0x0

    :goto_4
    if-eqz v12, :cond_c

    add-int/lit8 v8, v8, 0x1

    move-object v13, v14

    goto :goto_5

    :cond_b
    const/4 v12, 0x0

    :cond_c
    const/4 v13, 0x0

    :goto_5
    const/4 v10, 0x1

    if-nez v13, :cond_d

    .line 290
    invoke-virtual {v2}, Lcom/gunes/tv/EpgParser$EpgResult;->getScheduleByChannelId()Ljava/util/Map;

    move-result-object v14

    invoke-interface {v14, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/List;

    if-eqz v14, :cond_d

    check-cast v14, Ljava/util/Collection;

    invoke-interface {v14}, Ljava/util/Collection;->isEmpty()Z

    move-result v14

    xor-int/2addr v14, v10

    if-ne v14, v10, :cond_d

    goto :goto_6

    :cond_d
    move-object v11, v13

    :goto_6
    if-nez v11, :cond_10

    .line 294
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->getNormalizedChannelNames$app_release()Ljava/util/HashMap;

    move-result-object v13

    invoke-virtual {v9}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    if-nez v13, :cond_e

    invoke-virtual {v9}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-static {v0, v13}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->normalizeForMatch(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    :cond_e
    invoke-interface {v1, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 295
    move-object v14, v13

    check-cast v14, Ljava/lang/CharSequence;

    if-eqz v14, :cond_10

    invoke-static {v14}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_f

    goto :goto_7

    :cond_f
    invoke-virtual {v2}, Lcom/gunes/tv/EpgParser$EpgResult;->getScheduleByChannelId()Ljava/util/Map;

    move-result-object v14

    invoke-interface {v14, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/List;

    if-eqz v14, :cond_10

    check-cast v14, Ljava/util/Collection;

    invoke-interface {v14}, Ljava/util/Collection;->isEmpty()Z

    move-result v14

    xor-int/2addr v14, v10

    if-ne v14, v10, :cond_10

    move-object v11, v13

    :cond_10
    :goto_7
    if-eqz v11, :cond_11

    .line 300
    invoke-virtual {v2}, Lcom/gunes/tv/EpgParser$EpgResult;->getScheduleByChannelId()Ljava/util/Map;

    move-result-object v10

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/List;

    goto :goto_8

    :cond_11
    const/4 v10, 0x0

    .line 301
    :goto_8
    move-object v11, v10

    check-cast v11, Ljava/util/Collection;

    if-eqz v11, :cond_13

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_12

    goto :goto_9

    .line 302
    :cond_12
    sget-object v11, Lcom/gunes/tv/EpgDataStore;->INSTANCE:Lcom/gunes/tv/EpgDataStore;

    invoke-virtual {v11, v9, v10}, Lcom/gunes/tv/EpgDataStore;->putChannelEpg(Lcom/gunes/tv/Channel;Ljava/util/List;)V

    .line 306
    :cond_13
    :goto_9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    .line 304
    invoke-static {v0, v10, v13, v14}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->formatFullScheduleOptimized(Lcom/gunes/tv/ChannelListFragment;Ljava/util/List;J)Ljava/lang/String;

    move-result-object v10

    .line 309
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->getChannelEpgCache$app_release()Ljava/util/HashMap;

    move-result-object v11

    invoke-virtual {v9}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 310
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->getChannelEpgFullCache$app_release()Ljava/util/HashMap;

    move-result-object v13

    invoke-virtual {v9}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    .line 311
    invoke-static {v12, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    .line 312
    invoke-static {v10, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-nez v11, :cond_14

    .line 315
    invoke-virtual {v9}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v4, v14, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->getChannelEpgCache$app_release()Ljava/util/HashMap;

    move-result-object v14

    check-cast v14, Ljava/util/Map;

    invoke-virtual {v9}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v15

    invoke-interface {v14, v15, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_14
    if-nez v13, :cond_15

    .line 319
    invoke-virtual {v9}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v5, v12, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 320
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->getChannelEpgFullCache$app_release()Ljava/util/HashMap;

    move-result-object v12

    check-cast v12, Ljava/util/Map;

    invoke-virtual {v9}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v12, v14, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_15
    if-eqz v11, :cond_16

    if-nez v13, :cond_0

    .line 323
    :cond_16
    invoke-virtual {v9}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 327
    :cond_17
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->getAllChannels$app_release()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 490
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_18
    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/gunes/tv/Channel;

    .line 329
    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    if-eqz v7, :cond_19

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_1b

    :cond_19
    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_18

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1b

    goto :goto_a

    :cond_1a
    const/4 v2, 0x0

    .line 328
    :cond_1b
    check-cast v2, Lcom/gunes/tv/Channel;

    if-eqz v2, :cond_1d

    .line 332
    invoke-virtual {v2}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 333
    invoke-virtual {v2}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 334
    invoke-virtual {v2}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v2

    if-eqz v3, :cond_1c

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object v3

    if-eqz v3, :cond_1c

    invoke-static {v3}, Lkotlin/sequences/SequencesKt;->firstOrNull(Lkotlin/sequences/Sequence;)Ljava/lang/Object;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Ljava/lang/String;

    goto :goto_b

    :cond_1c
    const/4 v10, 0x0

    :goto_b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " -> summary="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " full="

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_c

    :cond_1d
    const/4 v10, 0x0

    .line 337
    :goto_c
    invoke-virtual {v0}, Lcom/gunes/tv/ChannelListFragment;->getAllChannels$app_release()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v6}, Ljava/util/HashSet;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "matched channels="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " / "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " changed="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " sample="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EPG"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 338
    new-instance v0, Lcom/gunes/tv/EpgUpdateResult;

    check-cast v6, Ljava/util/Set;

    invoke-direct {v0, v4, v5, v6, v8}, Lcom/gunes/tv/EpgUpdateResult;-><init>(Ljava/util/Map;Ljava/util/Map;Ljava/util/Set;I)V

    return-object v0
.end method

.method public static final ensureEpgUrlResolved(Lcom/gunes/tv/ChannelListFragment;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelListFragment;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 135
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$ensureEpgUrlResolved$2;-><init>(Lcom/gunes/tv/ChannelListFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final forceRefreshAllChannelAdapters(Lcom/gunes/tv/ChannelListFragment;)V
    .locals 5

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 416
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 417
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isGridMode$app_release()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 418
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGridChannelAdapter$app_release()Lcom/gunes/tv/ChannelAdapter;

    move-result-object p0

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelAdapter;->notifyDataSetChanged()V

    return-void

    .line 422
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    instance-of v1, v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    check-cast v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    goto :goto_0

    :cond_2
    move-object v0, v2

    :goto_0
    if-nez v0, :cond_3

    .line 425
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isCategoryAdapterInitialized$app_release()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getCategoryAdapter$app_release()Lcom/gunes/tv/CategoryAdapter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/gunes/tv/CategoryAdapter;->notifyDataSetChanged()V

    return-void

    .line 429
    :cond_3
    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result v1

    .line 430
    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    move-result v0

    const/4 v3, -0x1

    if-eq v1, v3, :cond_9

    if-ne v0, v3, :cond_4

    goto :goto_5

    :cond_4
    if-gt v1, v0, :cond_a

    .line 439
    :goto_1
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v3, v1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v3

    instance-of v4, v3, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    if-eqz v4, :cond_5

    check-cast v3, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    goto :goto_2

    :cond_5
    move-object v3, v2

    :goto_2
    if-eqz v3, :cond_6

    .line 441
    invoke-virtual {v3}, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->getBinding()Lcom/gunes/tv/databinding/ItemCategoryBinding;

    move-result-object v3

    if-eqz v3, :cond_6

    iget-object v3, v3, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v3, :cond_6

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v3

    goto :goto_3

    :cond_6
    move-object v3, v2

    :goto_3
    instance-of v4, v3, Lcom/gunes/tv/ChannelAdapter;

    if-eqz v4, :cond_7

    check-cast v3, Lcom/gunes/tv/ChannelAdapter;

    goto :goto_4

    :cond_7
    move-object v3, v2

    :goto_4
    if-eqz v3, :cond_8

    .line 442
    invoke-virtual {v3}, Lcom/gunes/tv/ChannelAdapter;->notifyDataSetChanged()V

    :cond_8
    if-eq v1, v0, :cond_a

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 434
    :cond_9
    :goto_5
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isCategoryAdapterInitialized$app_release()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getCategoryAdapter$app_release()Lcom/gunes/tv/CategoryAdapter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/gunes/tv/CategoryAdapter;->notifyDataSetChanged()V

    :cond_a
    :goto_6
    return-void
.end method

.method public static final formatFullScheduleOptimized(Lcom/gunes/tv/ChannelListFragment;Ljava/util/List;J)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelListFragment;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/EpgParser$ProgramSlot;",
            ">;J)",
            "Ljava/lang/String;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 374
    sget-object p0, Lcom/gunes/tv/EpgDataStore;->INSTANCE:Lcom/gunes/tv/EpgDataStore;

    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/EpgDataStore;->formatFullScheduleFromSlots(Ljava/util/List;J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final formatNowNextOptimized(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/EpgParser$NowNext;)Ljava/lang/String;
    .locals 6

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "nn"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 353
    invoke-virtual {p1}, Lcom/gunes/tv/EpgParser$NowNext;->getNowTitle()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    const-string v2, ""

    if-nez v0, :cond_1

    move-object v0, v2

    .line 354
    :cond_1
    invoke-virtual {p1}, Lcom/gunes/tv/EpgParser$NowNext;->getNextTitle()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    move-object p1, v1

    :goto_1
    if-nez p1, :cond_3

    goto :goto_2

    :cond_3
    move-object v2, p1

    .line 356
    :goto_2
    move-object p1, v0

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const-string/jumbo v4, "\u25b6 "

    if-lez v3, :cond_5

    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_5

    .line 357
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "|"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 358
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getEpgStringPool$app_release()Ljava/util/HashMap;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    .line 496
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_4

    .line 359
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v3, v5

    add-int/lit8 v3, v3, 0xa

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 360
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 361
    const-string v0, "\n\u23ed "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 362
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v0, "toString(...)"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 499
    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 497
    :cond_4
    check-cast v1, Ljava/lang/String;

    return-object v1

    .line 365
    :cond_5
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_7

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getEpgStringPool$app_release()Ljava/util/HashMap;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "now:"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 503
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_6

    .line 365
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 506
    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 504
    :cond_6
    check-cast v1, Ljava/lang/String;

    return-object v1

    .line 366
    :cond_7
    move-object p1, v2

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_9

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getEpgStringPool$app_release()Ljava/util/HashMap;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "next:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 510
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_8

    .line 366
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u23ed "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 513
    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 511
    :cond_8
    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_9
    return-object v1
.end method

.method public static final normalizeForMatch(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 17

    move-object/from16 v0, p1

    const-string v1, "<this>"

    move-object/from16 v2, p0

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 377
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, ""

    if-eqz v1, :cond_1

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_0

    .line 378
    :cond_0
    new-instance v1, Ljava/util/Locale;

    const-string/jumbo v3, "tr"

    const-string v4, "TR"

    invoke-direct {v1, v3, v4}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/16 v6, 0x131

    const/16 v7, 0x69

    const/4 v8, 0x0

    .line 379
    invoke-static/range {v5 .. v10}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    const/4 v15, 0x4

    const/16 v16, 0x0

    const/16 v12, 0x130

    const/16 v13, 0x69

    const/4 v14, 0x0

    invoke-static/range {v11 .. v16}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x4

    const/4 v8, 0x0

    const/16 v4, 0x15f

    const/16 v5, 0x73

    const/4 v6, 0x0

    .line 380
    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const/4 v13, 0x4

    const/4 v14, 0x0

    const/16 v10, 0x15e

    const/16 v11, 0x73

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x11f

    const/16 v5, 0x67

    .line 381
    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const/16 v10, 0x11e

    const/16 v11, 0x67

    invoke-static/range {v9 .. v14}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xfc

    const/16 v5, 0x75

    .line 382
    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const/16 v10, 0xdc

    const/16 v11, 0x75

    invoke-static/range {v9 .. v14}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xf6

    const/16 v5, 0x6f

    .line 383
    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const/16 v10, 0xd6

    const/16 v11, 0x6f

    invoke-static/range {v9 .. v14}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0xe7

    const/16 v5, 0x63

    .line 384
    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const/16 v10, 0xc7

    const/16 v11, 0x63

    invoke-static/range {v9 .. v14}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 385
    check-cast v0, Ljava/lang/CharSequence;

    new-instance v1, Lkotlin/text/Regex;

    const-string v3, "[^a-z0-9]+"

    invoke-direct {v1, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    :goto_0
    return-object v2
.end method

.method public static final refreshVisibleChannelAdaptersOptimized(Lcom/gunes/tv/ChannelListFragment;Ljava/util/Set;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelListFragment;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "changedChannelIds"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 447
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_6

    .line 449
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isGridMode$app_release()Z

    move-result v0

    const-string v1, "PAYLOAD_EPG_UPDATE"

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 450
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getGridChannelAdapter$app_release()Lcom/gunes/tv/ChannelAdapter;

    move-result-object p0

    if-eqz p0, :cond_a

    .line 451
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelAdapter;->getItemCount()I

    move-result v0

    :goto_0
    if-ge v2, v0, :cond_a

    .line 452
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelAdapter;->getChannels$app_release()Ljava/util/List;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gunes/tv/Channel;

    if-eqz v3, :cond_1

    .line 453
    invoke-virtual {v3}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 454
    invoke-virtual {p0, v2, v1}, Lcom/gunes/tv/ChannelAdapter;->notifyItemChanged(ILjava/lang/Object;)V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 461
    :cond_2
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    instance-of v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    const/4 v4, 0x0

    if-eqz v3, :cond_3

    check-cast v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    goto :goto_1

    :cond_3
    move-object v0, v4

    :goto_1
    if-nez v0, :cond_4

    goto/16 :goto_6

    .line 463
    :cond_4
    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result v3

    .line 464
    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    move-result v0

    const/4 v5, -0x1

    if-eq v3, v5, :cond_9

    if-ne v0, v5, :cond_5

    goto :goto_5

    :cond_5
    if-gt v3, v0, :cond_a

    .line 473
    :goto_2
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getBinding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v5

    iget-object v5, v5, Lcom/gunes/tv/databinding/FragmentChannelListBinding;->categoryRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v5, v3}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v5

    instance-of v6, v5, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    if-eqz v6, :cond_6

    check-cast v5, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;

    goto :goto_3

    :cond_6
    move-object v5, v4

    :goto_3
    if-eqz v5, :cond_8

    .line 475
    invoke-virtual {v5}, Lcom/gunes/tv/CategoryAdapter$CategoryViewHolder;->getBinding()Lcom/gunes/tv/databinding/ItemCategoryBinding;

    move-result-object v5

    if-eqz v5, :cond_8

    iget-object v5, v5, Lcom/gunes/tv/databinding/ItemCategoryBinding;->channelRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v5, :cond_8

    invoke-virtual {v5}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v5

    if-eqz v5, :cond_8

    .line 476
    instance-of v6, v5, Lcom/gunes/tv/ChannelAdapter;

    if-eqz v6, :cond_8

    .line 477
    check-cast v5, Lcom/gunes/tv/ChannelAdapter;

    invoke-virtual {v5}, Lcom/gunes/tv/ChannelAdapter;->getItemCount()I

    move-result v6

    move v7, v2

    :goto_4
    if-ge v7, v6, :cond_8

    .line 478
    invoke-virtual {v5}, Lcom/gunes/tv/ChannelAdapter;->getChannels$app_release()Ljava/util/List;

    move-result-object v8

    invoke-static {v8, v7}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/gunes/tv/Channel;

    if-eqz v8, :cond_7

    .line 479
    invoke-virtual {v8}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v8

    invoke-interface {p1, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 480
    invoke-virtual {v5, v7, v1}, Lcom/gunes/tv/ChannelAdapter;->notifyItemChanged(ILjava/lang/Object;)V

    :cond_7
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_8
    if-eq v3, v0, :cond_a

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 468
    :cond_9
    :goto_5
    invoke-static {p0}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->forceRefreshAllChannelAdapters(Lcom/gunes/tv/ChannelListFragment;)V

    :cond_a
    :goto_6
    return-void
.end method

.method public static final resolveEpgUrlFromM3u(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Provider$M3u8;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelListFragment;",
            "Lcom/gunes/tv/Provider$M3u8;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 185
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p0, v2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$resolveEpgUrlFromM3u$2;-><init>(Lcom/gunes/tv/Provider$M3u8;Lcom/gunes/tv/ChannelListFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final scheduleNextEpgRefresh(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/Long;)V
    .locals 10

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 116
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 117
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getEpgRefreshJob$app_release()Lkotlinx/coroutines/Job;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 119
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x7530

    if-nez p1, :cond_2

    const-wide/32 v2, 0x2bf20

    goto :goto_0

    .line 122
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    cmp-long v0, v6, v2

    if-gtz v0, :cond_3

    move-wide v2, v4

    goto :goto_0

    .line 123
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    sub-long/2addr v6, v2

    const-wide/16 v2, 0x7d0

    add-long/2addr v2, v6

    .line 124
    :goto_0
    invoke-static {v2, v3, v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide v2

    const-wide/32 v4, 0x493e0

    .line 125
    invoke-static {v2, v3, v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtMost(JJ)J

    move-result-wide v2

    const/16 p1, 0x3e8

    int-to-long v4, p1

    .line 127
    div-long v4, v2, v4

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Next refresh in "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " seconds"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "EPG"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object p1

    const-string v0, "getViewLifecycleOwner(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    new-instance p1, Lcom/gunes/tv/ChannelListFragmentEpgKt$scheduleNextEpgRefresh$1;

    invoke-direct {p1, v2, v3, p0, v1}, Lcom/gunes/tv/ChannelListFragmentEpgKt$scheduleNextEpgRefresh$1;-><init>(JLcom/gunes/tv/ChannelListFragment;Lkotlin/coroutines/Continuation;)V

    move-object v7, p1

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/gunes/tv/ChannelListFragment;->setEpgRefreshJob$app_release(Lkotlinx/coroutines/Job;)V

    :cond_4
    :goto_1
    return-void
.end method

.method public static final similarityDice(Lcom/gunes/tv/ChannelListFragment;Ljava/lang/String;Ljava/lang/String;)D
    .locals 5

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "a"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "b"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 389
    move-object p0, p1

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p0

    const-wide/16 v0, 0x0

    if-nez p0, :cond_6

    move-object p0, p2

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {p0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto/16 :goto_3

    .line 390
    :cond_0
    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    if-eqz p0, :cond_1

    return-wide v2

    .line 391
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v4, 0x2

    if-lt p0, v4, :cond_5

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p0

    if-ge p0, v4, :cond_2

    goto :goto_2

    .line 402
    :cond_2
    invoke-static {p1}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->similarityDice$bigrams(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    .line 403
    invoke-static {p2}, Lcom/gunes/tv/ChannelListFragmentEpgKt;->similarityDice$bigrams(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    .line 405
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    .line 406
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    goto :goto_1

    :cond_3
    move v4, v1

    .line 407
    :goto_1
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int/2addr v2, v3

    goto :goto_0

    .line 409
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    add-int/2addr p0, p1

    const-wide/high16 p1, 0x4000000000000000L    # 2.0

    int-to-double v0, v2

    mul-double/2addr v0, p1

    int-to-double p0, p0

    div-double/2addr v0, p0

    return-wide v0

    .line 391
    :cond_5
    :goto_2
    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    return-wide v2

    :cond_6
    :goto_3
    return-wide v0
.end method

.method private static final similarityDice$bigrams(Ljava/lang/String;)Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 394
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    .line 395
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    add-int/lit8 v4, v3, 0x2

    .line 396
    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "substring(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 397
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    if-eqz v5, :cond_0

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_1

    :cond_0
    move v5, v2

    :goto_1
    add-int/lit8 v5, v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static final startEpgFlow(Lcom/gunes/tv/ChannelListFragment;ZLjava/lang/String;)V
    .locals 9

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "reason"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->get_binding$app_release()Lcom/gunes/tv/databinding/FragmentChannelListBinding;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 30
    :cond_0
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isEpgLoading$app_release()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 32
    :cond_1
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getEpgRefreshJob$app_release()Lkotlinx/coroutines/Job;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 33
    :cond_2
    invoke-virtual {p0, v1}, Lcom/gunes/tv/ChannelListFragment;->setEpgLoading$app_release(Z)V

    .line 34
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getProviderId$app_release()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getAllChannels$app_release()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->isGridMode$app_release()Z

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "startEpgFlow: reason="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " providerId="

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " allChannels="

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " isGridMode="

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "EPG"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    invoke-virtual {p0}, Lcom/gunes/tv/ChannelListFragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;

    move-result-object p2

    const-string v0, "getViewLifecycleOwner(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object p2

    move-object v3, p2

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    new-instance p2, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;

    invoke-direct {p2, p0, p1, v2}, Lcom/gunes/tv/ChannelListFragmentEpgKt$startEpgFlow$1;-><init>(Lcom/gunes/tv/ChannelListFragment;ZLkotlin/coroutines/Continuation;)V

    move-object v6, p2

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_3
    :goto_0
    return-void
.end method
