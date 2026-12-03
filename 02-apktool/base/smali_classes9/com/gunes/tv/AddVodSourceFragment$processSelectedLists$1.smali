.class final Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AddVodSourceFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/AddVodSourceFragment;->processSelectedLists(Ljava/util/List;[ZLjava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$WhenMappings;
    }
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
    value = "SMAP\nAddVodSourceFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AddVodSourceFragment.kt\ncom/gunes/tv/AddVodSourceFragment$processSelectedLists$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,996:1\n1#2:997\n*E\n"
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
    c = "com.gunes.tv.AddVodSourceFragment$processSelectedLists$1"
    f = "AddVodSourceFragment.kt"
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
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2
    }
    l = {
        0x3b4,
        0x3b7,
        0x3bc
    }
    m = "invokeSuspend"
    n = {
        "addedCount",
        "updatedCount",
        "listInfo",
        "sourceType",
        "finalUrl",
        "existingSource",
        "newSource",
        "i",
        "isJsonSource",
        "addedCount",
        "updatedCount",
        "listInfo",
        "sourceType",
        "finalUrl",
        "existingSource",
        "newSource",
        "i",
        "isJsonSource",
        "addedCount",
        "updatedCount"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "I$0",
        "I$2",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "I$0",
        "I$2",
        "L$0",
        "L$1"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $checkedState:[Z

.field final synthetic $existingSources:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodSource;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $githubLists:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gunes/tv/GithubListInfo;",
            ">;"
        }
    .end annotation
.end field

.field I$0:I

.field I$1:I

.field I$2:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/AddVodSourceFragment;


# direct methods
.method constructor <init>([ZLjava/util/List;Ljava/util/List;Lcom/gunes/tv/AddVodSourceFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([Z",
            "Ljava/util/List<",
            "Lcom/gunes/tv/GithubListInfo;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gunes/tv/VodSource;",
            ">;",
            "Lcom/gunes/tv/AddVodSourceFragment;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->$checkedState:[Z

    iput-object p2, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->$githubLists:Ljava/util/List;

    iput-object p3, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->$existingSources:Ljava/util/List;

    iput-object p4, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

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

    new-instance v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;

    iget-object v1, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->$checkedState:[Z

    iget-object v2, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->$githubLists:Ljava/util/List;

    iget-object v3, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->$existingSources:Ljava/util/List;

    iget-object v4, p0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;-><init>([ZLjava/util/List;Ljava/util/List;Lcom/gunes/tv/AddVodSourceFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 29

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 908
    iget v2, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->label:I

    const/4 v3, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v6, :cond_2

    if-eq v2, v5, :cond_1

    if-ne v2, v3, :cond_0

    iget-object v1, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$1:Ljava/lang/Object;

    check-cast v1, Lkotlin/jvm/internal/Ref$IntRef;

    iget-object v1, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_10

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget v2, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->I$1:I

    iget v7, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->I$0:I

    iget-object v8, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$6:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/VodSource;

    iget-object v8, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$5:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/VodSource;

    iget-object v8, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$4:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v8, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$3:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/VodSource$SourceType;

    iget-object v8, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$2:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/GithubListInfo;

    iget-object v8, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$1:Ljava/lang/Object;

    check-cast v8, Lkotlin/jvm/internal/Ref$IntRef;

    iget-object v9, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$0:Ljava/lang/Object;

    check-cast v9, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v4, p1

    goto/16 :goto_d

    :cond_2
    iget v2, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->I$1:I

    iget v7, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->I$0:I

    iget-object v8, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$6:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/VodSource;

    iget-object v8, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$5:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/VodSource;

    iget-object v8, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$4:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v8, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$3:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/VodSource$SourceType;

    iget-object v8, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$2:Ljava/lang/Object;

    check-cast v8, Lcom/gunes/tv/GithubListInfo;

    iget-object v8, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$1:Ljava/lang/Object;

    check-cast v8, Lkotlin/jvm/internal/Ref$IntRef;

    iget-object v9, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$0:Ljava/lang/Object;

    check-cast v9, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_c

    :cond_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 909
    new-instance v2, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 910
    new-instance v7, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v7}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 911
    iget-object v8, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->$checkedState:[Z

    array-length v8, v8

    move-object v9, v2

    move v2, v8

    move-object v8, v7

    move v7, v4

    :goto_0
    const/4 v10, 0x0

    if-ge v7, v2, :cond_18

    .line 912
    iget-object v11, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->$checkedState:[Z

    aget-boolean v11, v11, v7

    if-eqz v11, :cond_17

    .line 913
    iget-object v11, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->$githubLists:Ljava/util/List;

    invoke-interface {v11, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/gunes/tv/GithubListInfo;

    .line 914
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getKaynak()Ljava/lang/String;

    move-result-object v12

    const-string v13, "dizipal"

    invoke-static {v12, v13, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v12

    if-nez v12, :cond_5

    .line 915
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getKaynak()Ljava/lang/String;

    move-result-object v12

    const-string v13, "json"

    invoke-static {v12, v13, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v12

    if-nez v12, :cond_5

    .line 916
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getKaynak()Ljava/lang/String;

    move-result-object v12

    const-string/jumbo v13, "vod"

    invoke-static {v12, v13, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v12

    if-nez v12, :cond_5

    .line 917
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getKaynak()Ljava/lang/String;

    move-result-object v12

    const-string v13, "film"

    invoke-static {v12, v13, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v12

    if-nez v12, :cond_5

    .line 918
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getKaynak()Ljava/lang/String;

    move-result-object v12

    const-string v13, "dizi"

    invoke-static {v12, v13, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v12

    if-nez v12, :cond_5

    .line 919
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v12

    const-string v13, ".json"

    invoke-static {v12, v13, v6}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v12

    if-nez v12, :cond_5

    .line 920
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    const-string v13, ".json?"

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v12, v13, v6}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v12

    if-eqz v12, :cond_4

    goto :goto_1

    :cond_4
    move v12, v4

    goto :goto_2

    :cond_5
    :goto_1
    move v12, v6

    .line 923
    :goto_2
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getKaynak()Ljava/lang/String;

    move-result-object v13

    const-string/jumbo v14, "xtream"

    invoke-static {v13, v14, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v13

    if-eqz v13, :cond_6

    sget-object v13, Lcom/gunes/tv/VodSource$SourceType;->XTREAM:Lcom/gunes/tv/VodSource$SourceType;

    :goto_3
    move-object/from16 v17, v13

    goto :goto_5

    .line 924
    :cond_6
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getKaynak()Ljava/lang/String;

    move-result-object v13

    const-string v14, "mac"

    invoke-static {v13, v14, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v13

    if-eqz v13, :cond_7

    sget-object v13, Lcom/gunes/tv/VodSource$SourceType;->MAC:Lcom/gunes/tv/VodSource$SourceType;

    goto :goto_3

    .line 925
    :cond_7
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getKaynak()Ljava/lang/String;

    move-result-object v13

    const-string v14, "mediahub"

    invoke-static {v13, v14, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v13

    if-nez v13, :cond_a

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getKaynak()Ljava/lang/String;

    move-result-object v13

    const-string v14, "mhub"

    invoke-static {v13, v14, v6}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v13

    if-eqz v13, :cond_8

    goto :goto_4

    :cond_8
    if-eqz v12, :cond_9

    .line 926
    sget-object v13, Lcom/gunes/tv/VodSource$SourceType;->DIZIPAL:Lcom/gunes/tv/VodSource$SourceType;

    goto :goto_3

    .line 927
    :cond_9
    sget-object v13, Lcom/gunes/tv/VodSource$SourceType;->M3U8:Lcom/gunes/tv/VodSource$SourceType;

    goto :goto_3

    .line 925
    :cond_a
    :goto_4
    sget-object v13, Lcom/gunes/tv/VodSource$SourceType;->MEDIAHUB:Lcom/gunes/tv/VodSource$SourceType;

    goto :goto_3

    .line 929
    :goto_5
    sget-object v13, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual/range {v17 .. v17}, Lcom/gunes/tv/VodSource$SourceType;->ordinal()I

    move-result v14

    aget v13, v13, v14

    if-eq v13, v6, :cond_c

    if-eq v13, v5, :cond_b

    .line 932
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v13

    goto :goto_6

    .line 931
    :cond_b
    sget-object v13, Lcom/gunes/tv/MediaHubClient;->INSTANCE:Lcom/gunes/tv/MediaHubClient;

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/gunes/tv/MediaHubClient;->normalizeEndpointUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    :goto_6
    move-object/from16 v18, v13

    goto :goto_7

    .line 930
    :cond_c
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v13

    const-string v14, "http"

    invoke-static {v13, v14, v4, v5, v10}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_d

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "http://"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_6

    :cond_d
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUrl()Ljava/lang/String;

    move-result-object v13

    goto :goto_6

    .line 934
    :goto_7
    iget-object v13, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->$existingSources:Ljava/util/List;

    check-cast v13, Ljava/lang/Iterable;

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_8
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_f

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    move-object v15, v14

    check-cast v15, Lcom/gunes/tv/VodSource;

    invoke-virtual {v15}, Lcom/gunes/tv/VodSource;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v15, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    goto :goto_9

    :cond_e
    const/4 v4, 0x0

    goto :goto_8

    :cond_f
    move-object v14, v10

    :goto_9
    move-object v4, v14

    check-cast v4, Lcom/gunes/tv/VodSource;

    .line 935
    new-instance v14, Lcom/gunes/tv/VodSource;

    if-eqz v4, :cond_10

    .line 936
    invoke-virtual {v4}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v13

    move v15, v13

    goto :goto_a

    :cond_10
    const/4 v15, 0x0

    .line 937
    :goto_a
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getName()Ljava/lang/String;

    move-result-object v16

    .line 940
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUserAgent()Ljava/lang/String;

    move-result-object v19

    .line 941
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getReferer()Ljava/lang/String;

    move-result-object v20

    .line 942
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getOrigin()Ljava/lang/String;

    move-result-object v21

    .line 943
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getUsername()Ljava/lang/String;

    move-result-object v22

    .line 944
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getPassword()Ljava/lang/String;

    move-result-object v23

    .line 945
    invoke-virtual {v11}, Lcom/gunes/tv/GithubListInfo;->getPoster()Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_12

    if-eqz v4, :cond_11

    invoke-virtual {v4}, Lcom/gunes/tv/VodSource;->getPosterUrl()Ljava/lang/String;

    move-result-object v10

    :cond_11
    move-object/from16 v26, v10

    goto :goto_b

    :cond_12
    move-object/from16 v26, v13

    :goto_b
    const/16 v27, 0x600

    const/16 v28, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    .line 935
    invoke-direct/range {v14 .. v28}, Lcom/gunes/tv/VodSource;-><init>(ILjava/lang/String;Lcom/gunes/tv/VodSource$SourceType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    if-eqz v4, :cond_14

    .line 948
    iget-object v10, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {v10}, Lcom/gunes/tv/AddVodSourceFragment;->access$getVodDao(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/VodDao;

    move-result-object v10

    if-eqz v10, :cond_13

    move-object v13, v0

    check-cast v13, Lkotlin/coroutines/Continuation;

    iput-object v9, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$0:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$1:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$2:Ljava/lang/Object;

    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$3:Ljava/lang/Object;

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$4:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$5:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$6:Ljava/lang/Object;

    iput v7, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->I$0:I

    iput v2, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->I$1:I

    iput v12, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->I$2:I

    iput v6, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->label:I

    invoke-interface {v10, v14, v13}, Lcom/gunes/tv/VodDao;->updateVodSource(Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_13

    goto/16 :goto_f

    .line 949
    :cond_13
    :goto_c
    iget v4, v8, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    add-int/2addr v4, v6

    iput v4, v8, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    goto :goto_e

    .line 951
    :cond_14
    iget-object v10, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {v10}, Lcom/gunes/tv/AddVodSourceFragment;->access$getVodDao(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/VodDao;

    move-result-object v10

    if-eqz v10, :cond_16

    move-object v13, v0

    check-cast v13, Lkotlin/coroutines/Continuation;

    iput-object v9, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$0:Ljava/lang/Object;

    iput-object v8, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$1:Ljava/lang/Object;

    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$2:Ljava/lang/Object;

    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$3:Ljava/lang/Object;

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$4:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$5:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$6:Ljava/lang/Object;

    iput v7, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->I$0:I

    iput v2, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->I$1:I

    iput v12, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->I$2:I

    iput v5, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->label:I

    invoke-interface {v10, v14, v13}, Lcom/gunes/tv/VodDao;->insertVodSource(Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_15

    goto :goto_f

    :cond_15
    :goto_d
    check-cast v4, Ljava/lang/Long;

    .line 952
    :cond_16
    iget v4, v9, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    add-int/2addr v4, v6

    iput v4, v9, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    :cond_17
    :goto_e
    add-int/2addr v7, v6

    const/4 v4, 0x0

    goto/16 :goto_0

    .line 956
    :cond_18
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;

    iget-object v5, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-direct {v4, v9, v8, v5, v10}, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1$1;-><init>(Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lcom/gunes/tv/AddVodSourceFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    move-object v5, v0

    check-cast v5, Lkotlin/coroutines/Continuation;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$0:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$1:Ljava/lang/Object;

    iput-object v10, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$2:Ljava/lang/Object;

    iput-object v10, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$3:Ljava/lang/Object;

    iput-object v10, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$4:Ljava/lang/Object;

    iput-object v10, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$5:Ljava/lang/Object;

    iput-object v10, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->L$6:Ljava/lang/Object;

    iput v3, v0, Lcom/gunes/tv/AddVodSourceFragment$processSelectedLists$1;->label:I

    invoke-static {v2, v4, v5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_19

    :goto_f
    return-object v1

    .line 968
    :cond_19
    :goto_10
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
