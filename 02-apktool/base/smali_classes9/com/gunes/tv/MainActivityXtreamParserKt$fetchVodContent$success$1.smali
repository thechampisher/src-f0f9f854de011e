.class final Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityXtreamParser.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityXtreamParserKt;->fetchVodContent(Lcom/gunes/tv/MainActivity;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Ljava/lang/Boolean;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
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
    c = "com.gunes.tv.MainActivityXtreamParserKt$fetchVodContent$success$1"
    f = "MainActivityXtreamParser.kt"
    i = {
        0x1,
        0x2,
        0x2,
        0x3,
        0x3,
        0x3,
        0x4,
        0x4,
        0x4,
        0x5,
        0x5,
        0x6,
        0x6,
        0x7,
        0x7,
        0x7,
        0x8,
        0x8,
        0x9,
        0x9,
        0x9,
        0xa,
        0xa
    }
    l = {
        0x90,
        0x94,
        0x97,
        0x9e,
        0x9f,
        0xa1,
        0xa4,
        0xa8,
        0xb3,
        0xb9,
        0xc4
    }
    m = "invokeSuspend"
    n = {
        "source",
        "source",
        "existingCount",
        "source",
        "updatedSource",
        "existingCount",
        "source",
        "updatedSource",
        "existingCount",
        "source",
        "existingCount",
        "source",
        "existingCount",
        "source",
        "existingCount",
        "VOD_CACHE_MAX_AGE_MS",
        "source",
        "existingCount",
        "source",
        "existingCount",
        "VOD_CACHE_MAX_AGE_MS",
        "source",
        "existingCount"
    }
    s = {
        "L$0",
        "L$0",
        "I$0",
        "L$0",
        "L$1",
        "I$0",
        "L$0",
        "L$1",
        "I$0",
        "L$0",
        "I$0",
        "L$0",
        "I$0",
        "L$0",
        "I$0",
        "J$0",
        "L$0",
        "I$0",
        "L$0",
        "I$0",
        "J$0",
        "L$0",
        "I$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $forceRefresh:Z

.field final synthetic $hadCachedItemsBeforeFetch:Lkotlin/jvm/internal/Ref$BooleanRef;

.field final synthetic $sourceId:I

.field final synthetic $this_fetchVodContent:Lcom/gunes/tv/MainActivity;

.field final synthetic $vodDao:Lcom/gunes/tv/VodDao;

.field I$0:I

.field J$0:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodDao;ILkotlin/jvm/internal/Ref$BooleanRef;Lcom/gunes/tv/MainActivity;ZLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodDao;",
            "I",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "Lcom/gunes/tv/MainActivity;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$vodDao:Lcom/gunes/tv/VodDao;

    iput p2, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$sourceId:I

    iput-object p3, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$hadCachedItemsBeforeFetch:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$this_fetchVodContent:Lcom/gunes/tv/MainActivity;

    iput-boolean p5, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$forceRefresh:Z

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

    new-instance v0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$vodDao:Lcom/gunes/tv/VodDao;

    iget v2, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$sourceId:I

    iget-object v3, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$hadCachedItemsBeforeFetch:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$this_fetchVodContent:Lcom/gunes/tv/MainActivity;

    iget-boolean v5, p0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$forceRefresh:Z

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;-><init>(Lcom/gunes/tv/VodDao;ILkotlin/jvm/internal/Ref$BooleanRef;Lcom/gunes/tv/MainActivity;ZLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 31

    move-object/from16 v1, p0

    const-string v0, "M3U8 kay\u0131tl\u0131 kaynak JSON tespit edildi, DIZIPAL olarak g\u00fcncelleniyor (sourceId="

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 142
    iget v3, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->label:I

    const/4 v4, 0x0

    const-string v5, " dk), arka planda g\u00fcncelleniyor..."

    const/4 v6, 0x5

    const v7, 0xea60

    const/4 v8, 0x2

    const/4 v12, 0x1

    const-string v13, "Cache bayat ("

    packed-switch v3, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    iget-object v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodSource;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v0, p1

    goto/16 :goto_5

    :pswitch_1
    iget-wide v2, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodSource;

    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-wide v11, v2

    move-object v3, v0

    move-object/from16 v0, p1

    goto/16 :goto_3

    :pswitch_2
    iget-object v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodSource;

    :try_start_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move-object/from16 v0, p1

    goto/16 :goto_9

    :pswitch_3
    iget-wide v2, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->J$0:J

    iget-object v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodSource;

    :try_start_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    move-wide v11, v2

    move-object v3, v0

    move-object/from16 v0, p1

    goto/16 :goto_6

    :pswitch_4
    iget-object v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodSource;

    :try_start_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    move-object/from16 v0, p1

    goto/16 :goto_a

    :pswitch_5
    iget-object v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodSource;

    :try_start_5
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    move-object/from16 v0, p1

    goto/16 :goto_b

    :pswitch_6
    iget-object v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$1:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodSource;

    iget-object v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodSource;

    :try_start_6
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    move-object/from16 v0, p1

    goto/16 :goto_e

    :pswitch_7
    iget v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->I$0:I

    iget-object v3, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$1:Ljava/lang/Object;

    check-cast v3, Lcom/gunes/tv/VodSource;

    iget-object v4, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcom/gunes/tv/VodSource;

    :try_start_7
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    goto/16 :goto_d

    :pswitch_8
    iget-object v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodSource;

    :try_start_8
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    move-object/from16 v0, p1

    goto/16 :goto_10

    :pswitch_9
    iget-object v3, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lcom/gunes/tv/VodSource;

    :try_start_9
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v9, p1

    goto :goto_1

    :pswitch_a
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    move-object/from16 v3, p1

    goto :goto_0

    :catch_0
    move-exception v0

    goto/16 :goto_12

    :pswitch_b
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 144
    :try_start_a
    iget-object v3, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$vodDao:Lcom/gunes/tv/VodDao;

    iget v14, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$sourceId:I

    move-object v15, v1

    check-cast v15, Lkotlin/coroutines/Continuation;

    iput v12, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->label:I

    invoke-interface {v3, v14, v15}, Lcom/gunes/tv/VodDao;->getSourceById(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_0

    goto/16 :goto_f

    .line 142
    :cond_0
    :goto_0
    check-cast v3, Lcom/gunes/tv/VodSource;

    if-nez v3, :cond_1

    goto/16 :goto_13

    .line 148
    :cond_1
    iget-object v14, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$vodDao:Lcom/gunes/tv/VodDao;

    invoke-virtual {v3}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v15

    move-object v9, v1

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$0:Ljava/lang/Object;

    iput v8, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->label:I

    invoke-interface {v14, v15, v9}, Lcom/gunes/tv/VodDao;->getItemCountForSource(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v2, :cond_2

    goto/16 :goto_f

    :cond_2
    :goto_1
    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    .line 149
    iget-object v10, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$hadCachedItemsBeforeFetch:Lkotlin/jvm/internal/Ref$BooleanRef;

    if-lez v9, :cond_3

    move v14, v12

    goto :goto_2

    :cond_3
    const/4 v14, 0x0

    :goto_2
    iput-boolean v14, v10, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 150
    invoke-virtual {v3}, Lcom/gunes/tv/VodSource;->getSourceType()Lcom/gunes/tv/VodSource$SourceType;

    move-result-object v10

    sget-object v14, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v10}, Lcom/gunes/tv/VodSource$SourceType;->ordinal()I

    move-result v10

    aget v10, v14, v10

    const/4 v14, 0x3

    if-eq v10, v12, :cond_17

    const/4 v15, 0x4

    if-eq v10, v8, :cond_11

    if-eq v10, v14, :cond_f

    const-wide/32 v11, 0x1499700

    if-eq v10, v15, :cond_9

    if-ne v10, v6, :cond_8

    .line 183
    iget-boolean v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$forceRefresh:Z

    if-nez v0, :cond_6

    if-lez v9, :cond_6

    .line 185
    iget-object v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$vodDao:Lcom/gunes/tv/VodDao;

    invoke-virtual {v3}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v6

    move-object v10, v1

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$0:Ljava/lang/Object;

    iput v9, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->I$0:I

    iput-wide v11, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->J$0:J

    const/16 v9, 0xa

    iput v9, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->label:I

    invoke-interface {v0, v6, v10}, Lcom/gunes/tv/VodDao;->getMaxAddedTimestampForSource(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_4

    goto/16 :goto_f

    :cond_4
    :goto_3
    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    goto :goto_4

    :cond_5
    const-wide/16 v9, 0x0

    .line 186
    :goto_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sub-long/2addr v14, v9

    cmp-long v0, v14, v11

    if-ltz v0, :cond_c

    .line 188
    const-string v0, "MEDIAHUB_VOD"

    int-to-long v6, v7

    div-long/2addr v14, v6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    iget-object v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$this_fetchVodContent:Lcom/gunes/tv/MainActivity;

    check-cast v0, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    sget-object v2, Lkotlinx/coroutines/NonCancellable;->INSTANCE:Lkotlinx/coroutines/NonCancellable;

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    invoke-virtual {v0, v2}, Lkotlinx/coroutines/CoroutineDispatcher;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v10

    new-instance v0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;

    iget-object v2, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$this_fetchVodContent:Lcom/gunes/tv/MainActivity;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$vodDao:Lcom/gunes/tv/VodDao;

    invoke-direct {v0, v2, v3, v5, v4}, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$2;-><init>(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)V

    move-object v12, v0

    check-cast v12, Lkotlin/jvm/functions/Function2;

    const/4 v13, 0x2

    const/4 v14, 0x0

    const/4 v11, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto/16 :goto_8

    .line 196
    :cond_6
    iget-object v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$this_fetchVodContent:Lcom/gunes/tv/MainActivity;

    iget-object v4, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$vodDao:Lcom/gunes/tv/VodDao;

    move-object v5, v1

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$0:Ljava/lang/Object;

    iput v9, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->I$0:I

    const/16 v6, 0xb

    iput v6, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->label:I

    invoke-static {v0, v3, v4, v5}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->fetchMediaHubVod(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_7

    goto/16 :goto_f

    :cond_7
    :goto_5
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto/16 :goto_11

    .line 150
    :cond_8
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 166
    :cond_9
    iget-boolean v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$forceRefresh:Z

    if-nez v0, :cond_d

    if-lez v9, :cond_d

    .line 168
    iget-object v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$vodDao:Lcom/gunes/tv/VodDao;

    invoke-virtual {v3}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v6

    move-object v10, v1

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$0:Ljava/lang/Object;

    iput v9, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->I$0:I

    iput-wide v11, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->J$0:J

    const/16 v9, 0x8

    iput v9, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->label:I

    invoke-interface {v0, v6, v10}, Lcom/gunes/tv/VodDao;->getMaxAddedTimestampForSource(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_a

    goto/16 :goto_f

    :cond_a
    :goto_6
    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    goto :goto_7

    :cond_b
    const-wide/16 v9, 0x0

    .line 169
    :goto_7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sub-long/2addr v14, v9

    cmp-long v0, v14, v11

    if-ltz v0, :cond_c

    .line 171
    const-string v0, "MAC_VOD"

    int-to-long v6, v7

    div-long/2addr v14, v6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    iget-object v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$this_fetchVodContent:Lcom/gunes/tv/MainActivity;

    check-cast v0, Landroidx/lifecycle/LifecycleOwner;

    invoke-static {v0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    sget-object v2, Lkotlinx/coroutines/NonCancellable;->INSTANCE:Lkotlinx/coroutines/NonCancellable;

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    invoke-virtual {v0, v2}, Lkotlinx/coroutines/CoroutineDispatcher;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v10

    new-instance v0, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$1;

    iget-object v2, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$this_fetchVodContent:Lcom/gunes/tv/MainActivity;

    iget-object v5, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$vodDao:Lcom/gunes/tv/VodDao;

    invoke-direct {v0, v2, v3, v5, v4}, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1$1;-><init>(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)V

    move-object v12, v0

    check-cast v12, Lkotlin/jvm/functions/Function2;

    const/4 v13, 0x2

    const/4 v14, 0x0

    const/4 v11, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_c
    :goto_8
    const/4 v11, 0x1

    goto/16 :goto_14

    .line 179
    :cond_d
    iget-object v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$this_fetchVodContent:Lcom/gunes/tv/MainActivity;

    iget-object v4, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$vodDao:Lcom/gunes/tv/VodDao;

    move-object v5, v1

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$0:Ljava/lang/Object;

    iput v9, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->I$0:I

    const/16 v6, 0x9

    iput v6, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->label:I

    invoke-static {v0, v3, v4, v5}, Lcom/gunes/tv/MainActivityMacVodKt;->fetchMacVod(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_e

    goto/16 :goto_f

    :cond_e
    :goto_9
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto/16 :goto_11

    .line 164
    :cond_f
    iget-object v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$this_fetchVodContent:Lcom/gunes/tv/MainActivity;

    iget-object v4, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$vodDao:Lcom/gunes/tv/VodDao;

    move-object v5, v1

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$0:Ljava/lang/Object;

    iput v9, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->I$0:I

    const/4 v6, 0x7

    iput v6, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->label:I

    invoke-static {v0, v3, v4, v5}, Lcom/gunes/tv/MainActivityDizipalVodKt;->fetchDizipalVod(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_10

    goto/16 :goto_f

    :cond_10
    :goto_a
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto/16 :goto_11

    .line 153
    :cond_11
    invoke-virtual {v3}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v4

    const-string v5, ".json"

    const/4 v7, 0x1

    invoke-static {v4, v5, v7}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_14

    .line 154
    invoke-virtual {v3}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    const-string v5, ".json?"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v4, v5, v7}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_12

    goto :goto_c

    .line 161
    :cond_12
    iget-object v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$this_fetchVodContent:Lcom/gunes/tv/MainActivity;

    iget-object v4, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$vodDao:Lcom/gunes/tv/VodDao;

    move-object v5, v1

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$0:Ljava/lang/Object;

    iput v9, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->I$0:I

    const/4 v6, 0x6

    iput v6, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->label:I

    invoke-static {v0, v3, v4, v5}, Lcom/gunes/tv/MainActivityM3u8VodKt;->fetchM3u8Vod(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_13

    goto/16 :goto_f

    :cond_13
    :goto_b
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto/16 :goto_11

    .line 156
    :cond_14
    :goto_c
    const-string v4, "XtreamParser"

    invoke-virtual {v3}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    sget-object v19, Lcom/gunes/tv/VodSource$SourceType;->DIZIPAL:Lcom/gunes/tv/VodSource$SourceType;

    const/16 v29, 0xffb

    const/16 v30, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v16, v3

    invoke-static/range {v16 .. v30}, Lcom/gunes/tv/VodSource;->copy$default(Lcom/gunes/tv/VodSource;ILjava/lang/String;Lcom/gunes/tv/VodSource$SourceType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/VodSource;

    move-result-object v3

    move-object/from16 v4, v16

    .line 158
    iget-object v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$vodDao:Lcom/gunes/tv/VodDao;

    move-object v5, v1

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$0:Ljava/lang/Object;

    iput-object v3, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$1:Ljava/lang/Object;

    iput v9, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->I$0:I

    iput v15, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->label:I

    invoke-interface {v0, v3, v5}, Lcom/gunes/tv/VodDao;->updateVodSource(Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_15

    goto :goto_f

    :cond_15
    move v0, v9

    .line 159
    :goto_d
    iget-object v5, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$this_fetchVodContent:Lcom/gunes/tv/MainActivity;

    iget-object v7, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$vodDao:Lcom/gunes/tv/VodDao;

    move-object v9, v1

    check-cast v9, Lkotlin/coroutines/Continuation;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$0:Ljava/lang/Object;

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$1:Ljava/lang/Object;

    iput v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->I$0:I

    iput v6, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->label:I

    invoke-static {v5, v3, v7, v9}, Lcom/gunes/tv/MainActivityDizipalVodKt;->fetchDizipalVod(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_16

    goto :goto_f

    :cond_16
    :goto_e
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_11

    :cond_17
    move-object v4, v3

    .line 151
    iget-object v0, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$this_fetchVodContent:Lcom/gunes/tv/MainActivity;

    iget-object v3, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->$vodDao:Lcom/gunes/tv/VodDao;

    move-object v5, v1

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->L$0:Ljava/lang/Object;

    iput v9, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->I$0:I

    iput v14, v1, Lcom/gunes/tv/MainActivityXtreamParserKt$fetchVodContent$success$1;->label:I

    invoke-static {v0, v4, v3, v5}, Lcom/gunes/tv/MainActivityXtreamVodKt;->fetchXtreamVod(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDao;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_18

    :goto_f
    return-object v2

    :cond_18
    :goto_10
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0

    :goto_11
    move v11, v0

    goto :goto_14

    .line 202
    :goto_12
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "VOD i\u00e7eri\u011fi \u00e7ekilirken hata: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Ljava/lang/Throwable;

    const-string v3, "MainActivity"

    invoke-static {v3, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_13
    const/4 v11, 0x0

    .line 203
    :goto_14
    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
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
