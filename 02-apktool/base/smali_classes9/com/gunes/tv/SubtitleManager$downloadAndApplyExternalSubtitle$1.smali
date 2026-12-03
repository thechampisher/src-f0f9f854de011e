.class final Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SubtitleManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SubtitleManager;->downloadAndApplyExternalSubtitle(Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V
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
    value = "SMAP\nSubtitleManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SubtitleManager.kt\ncom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,4385:1\n1#2:4386\n1761#3,3:4387\n*S KotlinDebug\n*F\n+ 1 SubtitleManager.kt\ncom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1\n*L\n695#1:4387,3\n*E\n"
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
    c = "com.gunes.tv.SubtitleManager$downloadAndApplyExternalSubtitle$1"
    f = "SubtitleManager.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x1,
        0x1
    }
    l = {
        0x336,
        0x345
    }
    m = "invokeSuspend"
    n = {
        "$this$launch",
        "cacheDir",
        "effectiveSubUrl",
        "subUri",
        "gateKeys",
        "hashHex",
        "targetFile",
        "guessed",
        "subLangCode",
        "finalName",
        "hasGate",
        "isVtt",
        "$this$launch",
        "e"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9",
        "I$0",
        "I$1",
        "L$0",
        "L$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $lowerUrl:Ljava/lang/String;

.field final synthetic $myGen:J

.field final synthetic $onComplete:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onError:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $showToast:Z

.field final synthetic $subtitle:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

.field I$0:I

.field I$1:I

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field L$9:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/SubtitleManager;


# direct methods
.method constructor <init>(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;Ljava/lang/String;JZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/SubtitleManager;",
            "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;",
            "Ljava/lang/String;",
            "JZ",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iput-object p2, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$subtitle:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    iput-object p3, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$lowerUrl:Ljava/lang/String;

    iput-wide p4, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$myGen:J

    iput-boolean p6, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$showToast:Z

    iput-object p7, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$onComplete:Lkotlin/jvm/functions/Function0;

    iput-object p8, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$onError:Lkotlin/jvm/functions/Function1;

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

    new-instance v0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;

    iget-object v1, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v2, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$subtitle:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    iget-object v3, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$lowerUrl:Ljava/lang/String;

    iget-wide v4, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$myGen:J

    iget-boolean v6, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$showToast:Z

    iget-object v7, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$onComplete:Lkotlin/jvm/functions/Function0;

    iget-object v8, p0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$onError:Lkotlin/jvm/functions/Function1;

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;-><init>(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;Ljava/lang/String;JZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 37

    move-object/from16 v1, p0

    const-string v2, "Cookie"

    const-string v3, "Accept-Language"

    const-string v4, "Origin"

    const-string v5, "User-Agent"

    const-string v6, "Referer"

    const-string v7, "?"

    const-string v8, "."

    const-string/jumbo v9, "sub_"

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$0:Ljava/lang/Object;

    move-object v10, v0

    check-cast v10, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v11

    .line 687
    iget v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->label:I

    const/4 v12, 0x2

    const/4 v13, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v13, :cond_1

    if-ne v0, v12, :cond_0

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Exception;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3a

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$9:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$8:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$7:Ljava/lang/Object;

    check-cast v0, Lkotlin/Pair;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$6:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$5:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$4:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$3:Ljava/lang/Object;

    check-cast v0, Landroid/net/Uri;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$2:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/io/File;

    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_3a

    :catch_0
    move-exception v0

    move-object v8, v0

    move-object/from16 v20, v10

    move-object v2, v11

    goto/16 :goto_38

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 689
    :try_start_1
    new-instance v15, Ljava/io/File;

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v0}, Lcom/gunes/tv/SubtitleManager;->access$getContext$p(Lcom/gunes/tv/SubtitleManager;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    const-string/jumbo v13, "subtitles"

    invoke-direct {v15, v0, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 690
    invoke-virtual {v15}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_c

    if-nez v0, :cond_3

    :try_start_2
    invoke-virtual {v15}, Ljava/io/File;->mkdirs()Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 692
    :cond_3
    :try_start_3
    new-instance v13, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v13}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$subtitle:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    invoke-virtual {v0}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_c

    .line 693
    :try_start_4
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    iget-object v0, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_5
    sget-object v16, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_4

    const/4 v0, 0x0

    :cond_4
    move-object/from16 v16, v0

    check-cast v16, Landroid/net/Uri;

    .line 694
    sget-object v0, Lcom/gunes/tv/RemoteResolverManager;->INSTANCE:Lcom/gunes/tv/RemoteResolverManager;

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteResolverManager;->getSubtitleRules()Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gunes/tv/RemoteResolverManager$SubtitleRulesConfig;->getGateParamKeys()Ljava/util/List;

    move-result-object v17

    .line 695
    move-object/from16 v0, v17

    check-cast v0, Ljava/lang/Iterable;

    .line 4387
    instance-of v12, v0, Ljava/util/Collection;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_c

    const-string v14, "="

    move-object/from16 v18, v7

    if-eqz v12, :cond_6

    :try_start_6
    move-object v12, v0

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    if-eqz v12, :cond_6

    :cond_5
    move-object/from16 v20, v10

    move-object/from16 v21, v11

    const/4 v10, 0x0

    goto :goto_3

    .line 4388
    :cond_6
    :try_start_7
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_c

    if-eqz v12, :cond_5

    :try_start_8
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 695
    iget-object v7, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v7, Ljava/lang/CharSequence;

    move-object/from16 v19, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1

    move-object/from16 v20, v10

    move-object/from16 v21, v11

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x2

    :try_start_9
    invoke-static {v7, v0, v10, v12, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_2

    if-eqz v0, :cond_7

    const/4 v10, 0x1

    goto :goto_3

    :cond_7
    move-object/from16 v0, v19

    move-object/from16 v10, v20

    move-object/from16 v11, v21

    goto :goto_1

    :catch_1
    move-exception v0

    move-object/from16 v20, v10

    move-object/from16 v21, v11

    :goto_2
    move-object v8, v0

    move-object/from16 v2, v21

    goto/16 :goto_38

    .line 696
    :goto_3
    const-string v7, "SubtitleManager"

    if-eqz v16, :cond_10

    if-nez v10, :cond_10

    .line 697
    :try_start_a
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2

    :try_start_b
    sget-object v11, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lcom/gunes/tv/SubtitleManager;->access$getPlayer$p(Lcom/gunes/tv/SubtitleManager;)Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentMediaItem()Landroidx/media3/common/MediaItem;

    move-result-object v0

    if-eqz v0, :cond_8

    iget-object v0, v0, Landroidx/media3/common/MediaItem;->localConfiguration:Landroidx/media3/common/MediaItem$LocalConfiguration;

    if-eqz v0, :cond_8

    iget-object v0, v0, Landroidx/media3/common/MediaItem$LocalConfiguration;->uri:Landroid/net/Uri;

    goto :goto_4

    :cond_8
    const/4 v0, 0x0

    :goto_4
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    :try_start_c
    sget-object v11, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_5
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_9

    const/4 v0, 0x0

    :cond_9
    check-cast v0, Landroid/net/Uri;

    .line 698
    move-object/from16 v11, v17

    check-cast v11, Ljava/lang/Iterable;

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_6
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_e

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-eqz v0, :cond_a

    .line 699
    invoke-virtual {v0, v12}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    move-object/from16 v36, v19

    move-object/from16 v19, v0

    move-object/from16 v0, v36

    goto :goto_7

    :cond_a
    move-object/from16 v19, v0

    const/4 v0, 0x0

    .line 700
    :goto_7
    move-object/from16 v22, v0

    check-cast v22, Ljava/lang/CharSequence;

    if-eqz v22, :cond_c

    invoke-static/range {v22 .. v22}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v22

    if-eqz v22, :cond_b

    goto :goto_8

    :cond_b
    move-object/from16 v22, v11

    new-instance v11, Lkotlin/Pair;

    invoke-direct {v11, v12, v0}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_9

    :cond_c
    :goto_8
    move-object/from16 v22, v11

    const/4 v11, 0x0

    :goto_9
    if-eqz v11, :cond_d

    goto :goto_a

    :cond_d
    move-object/from16 v0, v19

    move-object/from16 v11, v22

    goto :goto_6

    :cond_e
    const/4 v11, 0x0

    :goto_a
    if-eqz v11, :cond_10

    .line 703
    invoke-virtual {v11}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v11}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 704
    iget-object v12, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v12, Ljava/lang/CharSequence;

    move/from16 v19, v10

    move-object/from16 v10, v18

    check-cast v10, Ljava/lang/CharSequence;

    move-object/from16 v22, v2

    move-object/from16 v23, v3

    move-object/from16 v24, v4

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v12, v10, v3, v2, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_f

    const-string v2, "&"

    goto :goto_b

    :cond_f
    move-object/from16 v2, v18

    .line 705
    :goto_b
    iget-object v3, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 706
    iget-object v2, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "\ud83d\udd11 Altyaz\u0131 URL\'sine oynat\u0131c\u0131daki ak\u0131\u015f kap\u0131 parametresi ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") eklendi: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_2

    goto :goto_c

    :catch_2
    move-exception v0

    goto/16 :goto_2

    :cond_10
    move-object/from16 v22, v2

    move-object/from16 v23, v3

    move-object/from16 v24, v4

    move/from16 v19, v10

    .line 710
    :goto_c
    :try_start_d
    iget-object v0, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-static {v0}, Lkotlin/UInt;->constructor-impl(I)I

    move-result v0

    const/16 v2, 0x10

    invoke-static {v0, v2}, Lkotlin/text/UStringsKt;->toString-V7xB4Y4(II)Ljava/lang/String;

    move-result-object v2

    .line 711
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$lowerUrl:Ljava/lang/String;

    const-string v3, ".vtt"

    const/4 v4, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x2

    invoke-static {v0, v3, v10, v12, v4}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_b

    if-nez v0, :cond_12

    :try_start_e
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$lowerUrl:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    const-string v3, ".vtt?"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v10, v12, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$lowerUrl:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    const-string v3, "/vtt/"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v10, v12, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_2

    if-eqz v0, :cond_11

    goto :goto_d

    :cond_11
    const/4 v10, 0x0

    goto :goto_e

    :cond_12
    :goto_d
    const/4 v10, 0x1

    .line 712
    :goto_e
    :try_start_f
    new-instance v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    new-instance v0, Ljava/io/File;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_b

    const-string/jumbo v4, "vtt"

    const-string/jumbo v11, "srt"

    if-eqz v10, :cond_13

    move-object v12, v4

    goto :goto_f

    :cond_13
    move-object v12, v11

    :goto_f
    :try_start_10
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v0, v15, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 714
    iget-object v0, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_b

    if-eqz v0, :cond_15

    :try_start_11
    iget-object v0, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v25
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_2

    const-wide/16 v27, 0x0

    cmp-long v0, v25, v27

    if-nez v0, :cond_14

    goto :goto_10

    :cond_14
    move-object v4, v15

    goto/16 :goto_33

    .line 715
    :cond_15
    :goto_10
    :try_start_12
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v0}, Lcom/gunes/tv/SubtitleManager;->access$getExternalSubtitleRequestHeaders$p(Lcom/gunes/tv/SubtitleManager;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 716
    move-object v12, v0

    check-cast v12, Ljava/lang/CharSequence;
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_b

    if-eqz v12, :cond_18

    :try_start_13
    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_16

    goto :goto_11

    :cond_16
    const-string v12, "http://"

    const/4 v14, 0x1

    invoke-static {v0, v12, v14}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v12

    if-nez v12, :cond_17

    const-string v12, "https://"

    invoke-static {v0, v12, v14}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v12
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_2

    if-eqz v12, :cond_18

    :cond_17
    move-object/from16 v28, v0

    goto :goto_12

    :cond_18
    :goto_11
    const/16 v28, 0x0

    .line 720
    :goto_12
    :try_start_14
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v0}, Lcom/gunes/tv/SubtitleManager;->access$getExternalSubtitleRequestHeaders$p(Lcom/gunes/tv/SubtitleManager;)Ljava/util/Map;

    move-result-object v0

    const-string v12, "IframeUrl"

    invoke-interface {v0, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v25, v0

    check-cast v25, Ljava/lang/String;

    .line 721
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v0}, Lcom/gunes/tv/SubtitleManager;->access$getExternalSubtitleRequestHeaders$p(Lcom/gunes/tv/SubtitleManager;)Ljava/util/Map;

    move-result-object v0

    const-string v12, "WebPageUrl"

    invoke-interface {v0, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v29, v0

    check-cast v29, Ljava/lang/String;
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_b

    .line 723
    :try_start_15
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 724
    iget-object v0, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 725
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    if-eqz v12, :cond_1b

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_19

    goto :goto_13

    :cond_19
    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    if-eqz v12, :cond_1b

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_1a

    goto :goto_13

    :cond_1a
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "://"

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_14

    :cond_1b
    :goto_13
    const/4 v0, 0x0

    .line 723
    :goto_14
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_2

    goto :goto_15

    :catchall_2
    move-exception v0

    :try_start_16
    sget-object v12, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 726
    :goto_15
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1c

    const/4 v0, 0x0

    :cond_1c
    check-cast v0, Ljava/lang/String;
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_b

    if-eqz v0, :cond_1d

    .line 728
    :try_start_17
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "/"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    move-object/from16 v26, v12

    goto :goto_16

    :cond_1d
    const/16 v26, 0x0

    :goto_16
    if-eqz v0, :cond_1e

    .line 729
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "/iframe.php"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_2

    move-object/from16 v27, v12

    goto :goto_17

    :cond_1e
    const/16 v27, 0x0

    :goto_17
    const/16 v30, 0x0

    .line 737
    :try_start_18
    filled-new-array/range {v25 .. v30}, [Ljava/lang/String;

    move-result-object v12

    .line 731
    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->listOfNotNull([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v12

    check-cast v12, Ljava/lang/Iterable;

    .line 738
    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v12

    .line 740
    iget-object v14, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v14}, Lcom/gunes/tv/SubtitleManager;->access$getExternalSubtitleRequestHeaders$p(Lcom/gunes/tv/SubtitleManager;)Ljava/util/Map;

    move-result-object v14

    invoke-interface {v14, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_b

    if-eqz v14, :cond_20

    .line 741
    :try_start_19
    move-object/from16 v18, v14

    check-cast v18, Ljava/lang/CharSequence;

    invoke-static/range {v18 .. v18}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v18
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_2

    if-nez v18, :cond_1f

    goto :goto_18

    :cond_1f
    const/4 v14, 0x0

    :goto_18
    if-eqz v14, :cond_20

    goto :goto_19

    .line 742
    :cond_20
    :try_start_1a
    const-string v14, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36"

    :goto_19
    move-object/from16 v18, v0

    .line 744
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v0}, Lcom/gunes/tv/SubtitleManager;->access$getExternalSubtitleRequestHeaders$p(Lcom/gunes/tv/SubtitleManager;)Ljava/util/Map;

    move-result-object v0

    move-object/from16 v25, v4

    move-object/from16 v4, v24

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_b

    if-eqz v0, :cond_22

    .line 745
    :try_start_1b
    move-object/from16 v24, v0

    check-cast v24, Ljava/lang/CharSequence;

    invoke-static/range {v24 .. v24}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v24
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_2

    if-nez v24, :cond_21

    goto :goto_1a

    :cond_21
    const/4 v0, 0x0

    :goto_1a
    if-eqz v0, :cond_22

    move/from16 v24, v10

    move-object v10, v0

    goto :goto_1b

    :cond_22
    move/from16 v24, v10

    move-object/from16 v10, v18

    .line 748
    :goto_1b
    :try_start_1c
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v0}, Lcom/gunes/tv/SubtitleManager;->access$getExternalSubtitleRequestHeaders$p(Lcom/gunes/tv/SubtitleManager;)Ljava/util/Map;

    move-result-object v0

    move-object/from16 v18, v11

    move-object/from16 v11, v23

    invoke-interface {v0, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_b

    if-eqz v0, :cond_24

    .line 749
    :try_start_1d
    move-object/from16 v23, v0

    check-cast v23, Ljava/lang/CharSequence;

    invoke-static/range {v23 .. v23}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v23
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_2

    if-nez v23, :cond_23

    goto :goto_1c

    :cond_23
    const/4 v0, 0x0

    :goto_1c
    if-eqz v0, :cond_24

    goto :goto_1d

    .line 750
    :cond_24
    :try_start_1e
    const-string/jumbo v0, "tr-TR,tr;q=0.9,en-US;q=0.8,en;q=0.7"

    :goto_1d
    move-object/from16 v23, v12

    move-object v12, v0

    .line 752
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    invoke-static {v0}, Lcom/gunes/tv/SubtitleManager;->access$getExternalSubtitleRequestHeaders$p(Lcom/gunes/tv/SubtitleManager;)Ljava/util/Map;

    move-result-object v0
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_1e} :catch_b

    move-object/from16 v1, v22

    :try_start_1f
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_1f} :catch_a

    if-eqz v0, :cond_27

    :try_start_20
    move-object/from16 v22, v0

    check-cast v22, Ljava/lang/CharSequence;

    invoke-static/range {v22 .. v22}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v22
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_20} :catch_3

    if-nez v22, :cond_25

    goto :goto_1e

    :cond_25
    const/4 v0, 0x0

    :goto_1e
    if-nez v0, :cond_26

    goto :goto_20

    :cond_26
    move-object/from16 v29, v3

    :goto_1f
    move-object v3, v0

    goto :goto_23

    :catch_3
    move-exception v0

    move-object/from16 v1, p0

    goto/16 :goto_2

    .line 753
    :cond_27
    :goto_20
    :try_start_21
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_4

    move-object/from16 v29, v3

    :try_start_22
    iget-object v3, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_3

    goto :goto_22

    :catchall_3
    move-exception v0

    goto :goto_21

    :catchall_4
    move-exception v0

    move-object/from16 v29, v3

    :goto_21
    :try_start_23
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_22
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    const/4 v0, 0x0

    :cond_28
    check-cast v0, Ljava/lang/String;

    goto :goto_1f

    .line 758
    :goto_23
    invoke-interface/range {v23 .. v23}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v22

    const/4 v0, 0x0

    const/16 v23, 0x0

    :goto_24
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->hasNext()Z

    move-result v26
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_23} :catch_a

    move-object/from16 v27, v0

    if-eqz v26, :cond_3a

    :try_start_24
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v26

    move-object/from16 v0, v26

    check-cast v0, Ljava/lang/String;
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_24} :catch_3

    move-object/from16 v35, v15

    .line 760
    :try_start_25
    new-instance v15, Lokhttp3/Request$Builder;

    invoke-direct {v15}, Lokhttp3/Request$Builder;-><init>()V
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_25} :catch_8

    move-object/from16 v26, v8

    .line 761
    :try_start_26
    iget-object v8, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v15, v8}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v8

    .line 762
    invoke-virtual {v8}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v8

    .line 763
    invoke-virtual {v8, v5, v14}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v8

    .line 764
    const-string v15, "Accept"
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_26} :catch_7

    move-object/from16 v30, v5

    :try_start_27
    const-string v5, "*/*"

    invoke-virtual {v8, v15, v5}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v5

    .line 765
    invoke-virtual {v5, v11, v12}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v5

    .line 767
    move-object v8, v10

    check-cast v8, Ljava/lang/CharSequence;

    if-eqz v8, :cond_2a

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_29

    goto :goto_25

    .line 768
    :cond_29
    invoke-virtual {v5, v4, v10}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 770
    :cond_2a
    :goto_25
    move-object v8, v0

    check-cast v8, Ljava/lang/CharSequence;

    if-eqz v8, :cond_2c

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_2b

    goto :goto_26

    .line 771
    :cond_2b
    invoke-virtual {v5, v6, v0}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 773
    :cond_2c
    :goto_26
    move-object v0, v3

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_2e

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2d

    goto :goto_27

    .line 774
    :cond_2d
    invoke-virtual {v5, v1, v3}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 776
    :cond_2e
    :goto_27
    const-string v0, "Sec-Fetch-Dest"

    const-string v8, "empty"

    invoke-virtual {v5, v0, v8}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 777
    const-string v0, "Sec-Fetch-Mode"

    const-string v8, "cors"

    invoke-virtual {v5, v0, v8}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 778
    const-string v0, "Sec-Fetch-Site"

    if-eqz v10, :cond_2f

    iget-object v8, v13, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_27} :catch_6

    move-object/from16 v31, v1

    move-object/from16 v32, v3

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v15, 0x2

    :try_start_28
    invoke-static {v8, v10, v1, v15, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_30

    const-string/jumbo v1, "same-origin"

    goto :goto_28

    :cond_2f
    move-object/from16 v31, v1

    move-object/from16 v32, v3

    :cond_30
    const-string v1, "cross-site"

    :goto_28
    invoke-virtual {v5, v0, v1}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 780
    sget-object v0, Lcom/gunes/tv/ConfiguredDataSourceFactory;->Companion:Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;

    invoke-virtual {v0}, Lcom/gunes/tv/ConfiguredDataSourceFactory$Companion;->getHttpClient()Lokhttp3/OkHttpClient;

    move-result-object v0

    invoke-virtual {v5}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/io/Closeable;
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_28} :catch_5

    :try_start_29
    move-object v0, v1

    check-cast v0, Lokhttp3/Response;

    .line 781
    invoke-virtual {v0}, Lokhttp3/Response;->isSuccessful()Z

    move-result v3
    :try_end_29
    .catchall {:try_start_29 .. :try_end_29} :catchall_6

    if-eqz v3, :cond_35

    .line 782
    :try_start_2a
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    if-eqz v0, :cond_31

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->bytes()[B

    move-result-object v0

    goto :goto_29

    :cond_31
    const/4 v0, 0x0

    :goto_29
    if-eqz v0, :cond_33

    .line 783
    array-length v3, v0

    if-nez v3, :cond_32

    const/4 v3, 0x1

    goto :goto_2a

    :cond_32
    const/4 v3, 0x0

    :goto_2a
    if-nez v3, :cond_33

    new-instance v3, Ljava/lang/String;

    const/16 v5, 0xc8

    .line 784
    invoke-static {v0, v5}, Lkotlin/collections/ArraysKt;->take([BI)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/util/Collection;

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->toByteArray(Ljava/util/Collection;)[B

    move-result-object v5

    sget-object v8, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v5, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 v5, 0x4

    new-array v8, v5, [C

    fill-array-data v8, :array_0

    invoke-static {v3, v8}, Lkotlin/text/StringsKt;->trimStart(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v3

    .line 785
    move-object v5, v3

    check-cast v5, Ljava/lang/CharSequence;

    const-string v8, "<html"

    check-cast v8, Ljava/lang/CharSequence;

    const/4 v15, 0x1

    invoke-static {v5, v8, v15}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-nez v5, :cond_34

    check-cast v3, Ljava/lang/CharSequence;

    const-string v5, "<!doctype"

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v3, v5, v15}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_34

    move-object/from16 v23, v0

    :cond_33
    move-object/from16 v0, v27

    goto :goto_2b

    .line 789
    :cond_34
    const-string v0, "Ge\u00e7ersiz altyaz\u0131 (HTML hata sayfas\u0131 d\u00f6nd\u00fc)"
    :try_end_2a
    .catchall {:try_start_2a .. :try_end_2a} :catchall_5

    goto :goto_2b

    :catchall_5
    move-exception v0

    move-object v3, v0

    const/4 v8, 0x0

    goto :goto_2d

    .line 793
    :cond_35
    :try_start_2b
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "HTTP "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 794
    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v0
    :try_end_2b
    .catchall {:try_start_2b .. :try_end_2b} :catchall_6

    const/16 v5, 0x1ad

    if-ne v0, v5, :cond_36

    .line 795
    :try_start_2c
    const-string v0, "Sunucu istek s\u0131n\u0131r\u0131na tak\u0131ld\u0131 (HTTP 429), referer d\u00f6ng\u00fcs\u00fc durduruluyor."

    invoke-static {v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2c
    .catchall {:try_start_2c .. :try_end_2c} :catchall_5

    :cond_36
    move-object v0, v3

    .line 799
    :goto_2b
    :try_start_2d
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2d
    .catchall {:try_start_2d .. :try_end_2d} :catchall_6

    const/4 v3, 0x0

    .line 780
    :try_start_2e
    invoke-static {v1, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    if-eqz v0, :cond_37

    .line 800
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v5, "429"

    check-cast v5, Ljava/lang/CharSequence;
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_2e} :catch_5

    const/4 v8, 0x0

    const/4 v15, 0x2

    :try_start_2f
    invoke-static {v1, v5, v8, v15, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_2f} :catch_4

    const/4 v15, 0x1

    if-ne v1, v15, :cond_38

    goto :goto_2c

    :cond_37
    const/4 v8, 0x0

    :cond_38
    if-eqz v23, :cond_39

    :goto_2c
    goto :goto_30

    :catchall_6
    move-exception v0

    const/4 v8, 0x0

    move-object v3, v0

    .line 780
    :goto_2d
    :try_start_30
    throw v3
    :try_end_30
    .catchall {:try_start_30 .. :try_end_30} :catchall_7

    :catchall_7
    move-exception v0

    :try_start_31
    invoke-static {v1, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_31} :catch_4

    :catch_4
    move-exception v0

    goto :goto_2f

    :catch_5
    move-exception v0

    goto :goto_2e

    :catch_6
    move-exception v0

    move-object/from16 v31, v1

    move-object/from16 v32, v3

    goto :goto_2e

    :catch_7
    move-exception v0

    move-object/from16 v31, v1

    move-object/from16 v32, v3

    move-object/from16 v30, v5

    goto :goto_2e

    :catch_8
    move-exception v0

    move-object/from16 v31, v1

    move-object/from16 v32, v3

    move-object/from16 v30, v5

    move-object/from16 v26, v8

    :goto_2e
    const/4 v8, 0x0

    .line 803
    :goto_2f
    :try_start_32
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    :cond_39
    move-object/from16 v8, v26

    move-object/from16 v5, v30

    move-object/from16 v1, v31

    move-object/from16 v3, v32

    move-object/from16 v15, v35

    goto/16 :goto_24

    :cond_3a
    move-object/from16 v26, v8

    move-object/from16 v35, v15

    move-object/from16 v0, v27

    :goto_30
    move-object/from16 v1, v23

    if-nez v1, :cond_3c

    .line 807
    new-instance v1, Ljava/lang/Exception;

    if-nez v0, :cond_3b

    const-string/jumbo v0, "\u0130ndirilemedi"

    :cond_3b
    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_32} :catch_3

    :cond_3c
    :try_start_33
    new-instance v0, Ljava/lang/String;

    const/16 v3, 0x14

    .line 810
    invoke-static {v1, v3}, Lkotlin/collections/ArraysKt;->take([BI)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->toByteArray(Ljava/util/Collection;)[B

    move-result-object v3

    sget-object v4, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_33} :catch_a

    const/4 v5, 0x4

    :try_start_34
    new-array v3, v5, [C

    fill-array-data v3, :array_1
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_34} :catch_9

    :try_start_35
    invoke-static {v0, v3}, Lkotlin/text/StringsKt;->trimStart(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v0

    .line 811
    const-string v3, "WEBVTT"

    const/4 v15, 0x1

    invoke-static {v0, v3, v15}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3d

    const/4 v10, 0x1

    goto :goto_31

    :cond_3d
    move/from16 v10, v24

    :goto_31
    if-eqz v10, :cond_3e

    move-object/from16 v4, v25

    goto :goto_32

    :cond_3e
    move-object/from16 v4, v18

    .line 815
    :goto_32
    new-instance v0, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, v26

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v4, v35

    invoke-direct {v0, v4, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object/from16 v3, v29

    iput-object v0, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 816
    iget-object v0, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Ljava/io/File;

    invoke-static {v0, v1}, Lkotlin/io/FilesKt;->writeBytes(Ljava/io/File;[B)V
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_35} :catch_a

    move-object/from16 v1, p0

    .line 819
    :goto_33
    :try_start_36
    iget-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$subtitle:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    invoke-virtual {v0}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getUrl()Ljava/lang/String;

    move-result-object v0

    iget-object v5, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$subtitle:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    invoke-virtual {v5}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$subtitle:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    invoke-virtual {v6}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLanguage()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v5, v6}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->guessSubtitleLanguage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v0

    .line 820
    iget-object v5, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$subtitle:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    invoke-virtual {v5}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLanguage()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_36} :catch_b

    if-nez v5, :cond_3f

    :try_start_37
    iget-object v5, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$subtitle:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    invoke-virtual {v5}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLanguage()Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "und"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3f

    iget-object v5, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$subtitle:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    invoke-virtual {v5}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLanguage()Ljava/lang/String;

    move-result-object v5
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_37} :catch_2

    goto :goto_34

    :cond_3f
    :try_start_38
    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    :goto_34
    move-object/from16 v30, v5

    .line 821
    iget-object v5, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$subtitle:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    invoke-virtual {v5}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_38} :catch_b

    if-nez v5, :cond_40

    :try_start_39
    iget-object v5, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$subtitle:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    invoke-virtual {v5}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/gunes/tv/IframeVideoExtractorNavigationKt;->isGenericSubtitleLabel(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_40

    iget-object v5, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$subtitle:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    invoke-virtual {v5}, Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;->getLabel()Ljava/lang/String;

    move-result-object v5
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_39} :catch_2

    goto :goto_35

    :cond_40
    :try_start_3a
    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    :goto_35
    move-object/from16 v31, v5

    .line 822
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v5

    check-cast v5, Lkotlin/coroutines/CoroutineContext;

    new-instance v25, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;

    iget-object v6, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-wide v7, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$myGen:J

    iget-boolean v9, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$showToast:Z

    iget-object v11, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$onComplete:Lkotlin/jvm/functions/Function0;

    const/16 v34, 0x0

    move-object/from16 v29, v3

    move-object/from16 v26, v6

    move-wide/from16 v27, v7

    move/from16 v32, v9

    move-object/from16 v33, v11

    invoke-direct/range {v25 .. v34}, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$2;-><init>(Lcom/gunes/tv/SubtitleManager;JLkotlin/jvm/internal/Ref$ObjectRef;Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v3, v25

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v6, v1

    check-cast v6, Lkotlin/coroutines/Continuation;

    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$0:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$1:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$2:Ljava/lang/Object;

    invoke-static/range {v16 .. v16}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$3:Ljava/lang/Object;

    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$4:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$5:Ljava/lang/Object;

    invoke-static/range {v29 .. v29}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$6:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$7:Ljava/lang/Object;

    invoke-static/range {v30 .. v30}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$8:Ljava/lang/Object;

    invoke-static/range {v31 .. v31}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$9:Ljava/lang/Object;

    move/from16 v7, v19

    iput v7, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->I$0:I

    iput v10, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->I$1:I

    const/4 v15, 0x1

    iput v15, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->label:I

    invoke-static {v5, v3, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_3a} :catch_b

    move-object/from16 v2, v21

    if-ne v0, v2, :cond_41

    goto :goto_39

    :catch_9
    move-exception v0

    move-object/from16 v1, p0

    goto :goto_36

    :catch_a
    move-exception v0

    move-object/from16 v1, p0

    goto :goto_36

    :catch_b
    move-exception v0

    :goto_36
    move-object/from16 v2, v21

    goto :goto_37

    :catch_c
    move-exception v0

    move-object/from16 v20, v10

    move-object v2, v11

    :goto_37
    move-object v8, v0

    .line 837
    :goto_38
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;

    iget-object v4, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->this$0:Lcom/gunes/tv/SubtitleManager;

    iget-object v5, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$subtitle:Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;

    iget-wide v6, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$myGen:J

    iget-boolean v9, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$showToast:Z

    iget-object v10, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->$onError:Lkotlin/jvm/functions/Function1;

    const/4 v11, 0x0

    invoke-direct/range {v3 .. v11}, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1$3;-><init>(Lcom/gunes/tv/SubtitleManager;Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;JLjava/lang/Exception;ZLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v4, v1

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$0:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$1:Ljava/lang/Object;

    const/4 v11, 0x0

    iput-object v11, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$2:Ljava/lang/Object;

    iput-object v11, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$3:Ljava/lang/Object;

    iput-object v11, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$4:Ljava/lang/Object;

    iput-object v11, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$5:Ljava/lang/Object;

    iput-object v11, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$6:Ljava/lang/Object;

    iput-object v11, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$7:Ljava/lang/Object;

    iput-object v11, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$8:Ljava/lang/Object;

    iput-object v11, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->L$9:Ljava/lang/Object;

    const/4 v15, 0x2

    iput v15, v1, Lcom/gunes/tv/SubtitleManager$downloadAndApplyExternalSubtitle$1;->label:I

    invoke-static {v0, v3, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_41

    :goto_39
    return-object v2

    .line 855
    :cond_41
    :goto_3a
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    nop

    :array_0
    .array-data 2
        -0x101s
        0x20s
        0xas
        0xds
    .end array-data

    :array_1
    .array-data 2
        -0x101s
        0x20s
        0xas
        0xds
    .end array-data
.end method
