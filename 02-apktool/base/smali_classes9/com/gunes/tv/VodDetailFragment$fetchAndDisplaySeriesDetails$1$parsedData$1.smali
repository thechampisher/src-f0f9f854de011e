.class final Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "VodDetailFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lcom/gunes/tv/ParsedSeriesData;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nVodDetailFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 VodDetailFragment.kt\ncom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1904:1\n1#2:1905\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/gunes/tv/ParsedSeriesData;",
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
    c = "com.gunes.tv.VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1"
    f = "VodDetailFragment.kt"
    i = {
        0x0,
        0x1,
        0x1,
        0x2
    }
    l = {
        0x449,
        0x44e,
        0x452,
        0x454
    }
    m = "invokeSuspend"
    n = {
        "item",
        "item",
        "macOriginalId",
        "item"
    }
    s = {
        "L$0",
        "L$0",
        "L$1",
        "L$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $seriesStreamId:I

.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/VodDetailFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDetailFragment;ILkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodSource;",
            "Lcom/gunes/tv/VodDetailFragment;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->$source:Lcom/gunes/tv/VodSource;

    iput-object p2, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iput p3, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->$seriesStreamId:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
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

    new-instance p1, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;

    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->$source:Lcom/gunes/tv/VodSource;

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    iget v2, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->$seriesStreamId:I

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;-><init>(Lcom/gunes/tv/VodSource;Lcom/gunes/tv/VodDetailFragment;ILkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/gunes/tv/ParsedSeriesData;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1093
    iget v1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->label:I

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v1, :cond_4

    if-eq v1, v5, :cond_3

    if-eq v1, v4, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodItem;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_2
    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodItem;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/gunes/tv/VodItem;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_8

    :cond_4
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1094
    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {p1}, Lcom/gunes/tv/VodSource;->getSourceType()Lcom/gunes/tv/VodSource$SourceType;

    move-result-object p1

    sget-object v1, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/gunes/tv/VodSource$SourceType;->ordinal()I

    move-result p1

    aget p1, v1, p1

    const/4 v1, 0x0

    if-eq p1, v5, :cond_10

    if-eq p1, v4, :cond_b

    if-eq p1, v3, :cond_7

    .line 1108
    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodDetailFragment;->access$getMainActivity(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/MainActivity;

    move-result-object v3

    if-eqz v3, :cond_6

    iget-object v4, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->$source:Lcom/gunes/tv/VodSource;

    iget v5, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->$seriesStreamId:I

    move-object v7, p0

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->label:I

    const/4 v6, 0x0

    const/4 v8, 0x4

    const/4 v9, 0x0

    invoke-static/range {v3 .. v9}, Lcom/gunes/tv/MainActivityXtreamVodKt;->fetchSeriesInfo$default(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;ILjava/lang/String;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    goto/16 :goto_7

    :cond_5
    :goto_0
    check-cast p1, Lcom/gunes/tv/ParsedSeriesData;

    return-object p1

    :cond_6
    return-object v1

    .line 1105
    :cond_7
    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodDetailFragment;->access$getCurrentVodItemWithSource$p(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/VodItemWithSource;

    move-result-object p1

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithSource;->getItem()Lcom/gunes/tv/VodItem;

    move-result-object p1

    goto :goto_1

    :cond_8
    move-object p1, v1

    :goto_1
    if-eqz p1, :cond_a

    .line 1106
    iget-object v2, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodDetailFragment;->access$getMainActivity(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/MainActivity;

    move-result-object v2

    if-eqz v2, :cond_a

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {p1}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/gunes/tv/VodItem;->getName()Ljava/lang/String;

    move-result-object v5

    move-object v6, p0

    check-cast v6, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->L$0:Ljava/lang/Object;

    iput v3, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->label:I

    invoke-static {v2, v1, v4, v5, v6}, Lcom/gunes/tv/MainActivityMediaHubVodKt;->fetchMediaHubSeriesInfo(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_9

    goto/16 :goto_7

    :cond_9
    :goto_2
    check-cast p1, Lcom/gunes/tv/ParsedSeriesData;

    return-object p1

    :cond_a
    return-object v1

    .line 1100
    :cond_b
    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodDetailFragment;->access$getCurrentVodItemWithSource$p(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/VodItemWithSource;

    move-result-object p1

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithSource;->getItem()Lcom/gunes/tv/VodItem;

    move-result-object p1

    goto :goto_3

    :cond_c
    move-object p1, v1

    :goto_3
    if-eqz p1, :cond_d

    .line 1101
    invoke-virtual {p1}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_d

    const-string/jumbo v3, "series"

    invoke-static {v2, v3}, Lcom/gunes/tv/VodStreamIdsKt;->parseMacOriginalId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_4

    :cond_d
    move-object v2, v1

    .line 1102
    :goto_4
    iget-object v3, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v3}, Lcom/gunes/tv/VodDetailFragment;->access$getMainActivity(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/MainActivity;

    move-result-object v3

    if-eqz v3, :cond_f

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->$source:Lcom/gunes/tv/VodSource;

    iget v5, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->$seriesStreamId:I

    move-object v6, p0

    check-cast v6, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->L$0:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->L$1:Ljava/lang/Object;

    iput v4, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->label:I

    invoke-static {v3, v1, v5, v2, v6}, Lcom/gunes/tv/MainActivityXtreamVodKt;->fetchSeriesInfo(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_e

    goto :goto_7

    :cond_e
    :goto_5
    check-cast p1, Lcom/gunes/tv/ParsedSeriesData;

    return-object p1

    :cond_f
    return-object v1

    .line 1096
    :cond_10
    iget-object p1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {p1}, Lcom/gunes/tv/VodDetailFragment;->access$getCurrentVodItemWithSource$p(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/VodItemWithSource;

    move-result-object p1

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/gunes/tv/VodItemWithSource;->getItem()Lcom/gunes/tv/VodItem;

    move-result-object p1

    goto :goto_6

    :cond_11
    move-object p1, v1

    :goto_6
    if-eqz p1, :cond_13

    .line 1097
    iget-object v2, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->this$0:Lcom/gunes/tv/VodDetailFragment;

    invoke-static {v2}, Lcom/gunes/tv/VodDetailFragment;->access$getMainActivity(Lcom/gunes/tv/VodDetailFragment;)Lcom/gunes/tv/MainActivity;

    move-result-object v2

    if-eqz v2, :cond_13

    iget-object v1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {p1}, Lcom/gunes/tv/VodItem;->getStreamId()Ljava/lang/String;

    move-result-object v3

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->L$0:Ljava/lang/Object;

    iput v5, p0, Lcom/gunes/tv/VodDetailFragment$fetchAndDisplaySeriesDetails$1$parsedData$1;->label:I

    invoke-static {v2, v1, v3, v4}, Lcom/gunes/tv/MainActivityDizipalVodKt;->fetchDizipalSeriesInfo(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/VodSource;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_12

    :goto_7
    return-object v0

    :cond_12
    :goto_8
    check-cast p1, Lcom/gunes/tv/ParsedSeriesData;

    return-object p1

    :cond_13
    return-object v1
.end method
