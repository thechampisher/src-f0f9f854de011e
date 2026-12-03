.class final Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ChannelSearchFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/ChannelSearchFragment;->performSearch(Ljava/lang/String;Z)V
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
    value = "SMAP\nChannelSearchFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ChannelSearchFragment.kt\ncom/gunes/tv/ChannelSearchFragment$performSearch$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1656:1\n774#2:1657\n865#2,2:1658\n1563#2:1661\n1634#2,3:1662\n774#2:1665\n865#2,2:1666\n1#3:1660\n*S KotlinDebug\n*F\n+ 1 ChannelSearchFragment.kt\ncom/gunes/tv/ChannelSearchFragment$performSearch$1\n*L\n1163#1:1657\n1163#1:1658,2\n1190#1:1661\n1190#1:1662,3\n1209#1:1665\n1209#1:1666,2\n*E\n"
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
    c = "com.gunes.tv.ChannelSearchFragment$performSearch$1"
    f = "ChannelSearchFragment.kt"
    i = {
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2,
        0x2
    }
    l = {
        0x47a,
        0x47d,
        0x494
    }
    m = "invokeSuspend"
    n = {
        "searchPool",
        "searchPool",
        "liveResults",
        "trimmedQuery",
        "rawTerms",
        "term1",
        "term2",
        "term3",
        "v1",
        "v2",
        "v3"
    }
    s = {
        "L$0",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$7",
        "L$8",
        "L$9"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $query:Ljava/lang/String;

.field L$0:Ljava/lang/Object;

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

.field final synthetic this$0:Lcom/gunes/tv/ChannelSearchFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ChannelSearchFragment;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    iput-object p2, p0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->$query:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance p1, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;

    iget-object v0, p0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    iget-object v1, p0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->$query:Ljava/lang/String;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;-><init>(Lcom/gunes/tv/ChannelSearchFragment;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 49

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1145
    iget v2, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->label:I

    const-string v3, "channels"

    const-string/jumbo v4, "vod"

    const/4 v5, 0x3

    const-string/jumbo v6, "radio"

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v10, :cond_2

    if-eq v2, v7, :cond_1

    if-ne v2, v5, :cond_0

    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$9:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/SearchMatcher$SearchVariants;

    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$8:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/SearchMatcher$SearchVariants;

    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$7:Ljava/lang/Object;

    check-cast v1, Lcom/gunes/tv/SearchMatcher$SearchVariants;

    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$6:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$5:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$4:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$3:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$2:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$1:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    iget-object v2, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$0:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto/16 :goto_7

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-object v2, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$0:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v11, p1

    goto :goto_1

    :cond_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto :goto_0

    :cond_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1146
    iget-object v2, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    move-object v11, v0

    check-cast v11, Lkotlin/coroutines/Continuation;

    iput v10, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->label:I

    invoke-static {v2, v11}, Lcom/gunes/tv/ChannelSearchFragment;->access$getEffectiveSearchPool(Lcom/gunes/tv/ChannelSearchFragment;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_4

    goto/16 :goto_6

    .line 1145
    :cond_4
    :goto_0
    check-cast v2, Ljava/util/List;

    .line 1148
    iget-object v11, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v11}, Lcom/gunes/tv/ChannelSearchFragment;->access$getActiveSearchCategoryFilter$p(Lcom/gunes/tv/ChannelSearchFragment;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_6

    .line 1149
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v11

    check-cast v11, Lkotlin/coroutines/CoroutineContext;

    new-instance v12, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$liveResults$1;

    iget-object v13, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->$query:Ljava/lang/String;

    invoke-direct {v12, v13, v2, v9}, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$liveResults$1;-><init>(Ljava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v12, Lkotlin/jvm/functions/Function2;

    move-object v13, v0

    check-cast v13, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    iput-object v14, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$0:Ljava/lang/Object;

    iput v7, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->label:I

    invoke-static {v11, v12, v13}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v1, :cond_5

    goto/16 :goto_6

    :cond_5
    :goto_1
    check-cast v11, Ljava/util/List;

    goto :goto_2

    .line 1158
    :cond_6
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v11

    .line 1161
    :goto_2
    iget-object v12, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v12}, Lcom/gunes/tv/ChannelSearchFragment;->access$getContentType(Lcom/gunes/tv/ChannelSearchFragment;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "all"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_f

    iget-object v12, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v12}, Lcom/gunes/tv/ChannelSearchFragment;->access$getActiveSearchCategoryFilter$p(Lcom/gunes/tv/ChannelSearchFragment;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_f

    iget-object v12, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v12}, Lcom/gunes/tv/ChannelSearchFragment;->access$getActiveSearchCategoryFilter$p(Lcom/gunes/tv/ChannelSearchFragment;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_f

    .line 1162
    iget-object v12, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->$query:Ljava/lang/String;

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    .line 1163
    move-object v13, v12

    check-cast v13, Ljava/lang/CharSequence;

    new-instance v14, Lkotlin/text/Regex;

    const-string v15, "\\s+"

    invoke-direct {v14, v15}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13, v8}, Lkotlin/text/Regex;->split(Ljava/lang/CharSequence;I)Ljava/util/List;

    move-result-object v13

    check-cast v13, Ljava/lang/Iterable;

    .line 1657
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    check-cast v14, Ljava/util/Collection;

    .line 1658
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_7
    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_8

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    move-object/from16 v16, v15

    check-cast v16, Ljava/lang/String;

    .line 1163
    check-cast v16, Ljava/lang/CharSequence;

    invoke-static/range {v16 .. v16}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_7

    .line 1658
    invoke-interface {v14, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 1659
    :cond_8
    check-cast v14, Ljava/util/List;

    .line 1164
    invoke-static {v14, v8}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    if-nez v13, :cond_9

    move-object v13, v12

    .line 1165
    :cond_9
    invoke-static {v14, v10}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    .line 1166
    invoke-static {v14, v7}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 1168
    sget-object v9, Lcom/gunes/tv/SearchMatcher;->INSTANCE:Lcom/gunes/tv/SearchMatcher;

    invoke-virtual {v9, v13}, Lcom/gunes/tv/SearchMatcher;->generateVariants(Ljava/lang/String;)Lcom/gunes/tv/SearchMatcher$SearchVariants;

    move-result-object v19

    if-eqz v15, :cond_a

    .line 1169
    sget-object v9, Lcom/gunes/tv/SearchMatcher;->INSTANCE:Lcom/gunes/tv/SearchMatcher;

    invoke-virtual {v9, v15}, Lcom/gunes/tv/SearchMatcher;->generateVariants(Ljava/lang/String;)Lcom/gunes/tv/SearchMatcher$SearchVariants;

    move-result-object v9

    move-object/from16 v20, v9

    goto :goto_4

    :cond_a
    const/16 v20, 0x0

    :goto_4
    if-eqz v7, :cond_b

    .line 1170
    sget-object v9, Lcom/gunes/tv/SearchMatcher;->INSTANCE:Lcom/gunes/tv/SearchMatcher;

    invoke-virtual {v9, v7}, Lcom/gunes/tv/SearchMatcher;->generateVariants(Ljava/lang/String;)Lcom/gunes/tv/SearchMatcher$SearchVariants;

    move-result-object v9

    move-object/from16 v21, v9

    goto :goto_5

    :cond_b
    const/16 v21, 0x0

    .line 1172
    :goto_5
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v9

    check-cast v9, Lkotlin/coroutines/CoroutineContext;

    new-instance v17, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$vodChannels$vodList$1;

    iget-object v8, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    const/16 v22, 0x0

    move-object/from16 v18, v8

    invoke-direct/range {v17 .. v22}, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1$vodChannels$vodList$1;-><init>(Lcom/gunes/tv/ChannelSearchFragment;Lcom/gunes/tv/SearchMatcher$SearchVariants;Lcom/gunes/tv/SearchMatcher$SearchVariants;Lcom/gunes/tv/SearchMatcher$SearchVariants;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v8, v17

    check-cast v8, Lkotlin/jvm/functions/Function2;

    move-object v10, v0

    check-cast v10, Lkotlin/coroutines/Continuation;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$0:Ljava/lang/Object;

    iput-object v11, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$1:Ljava/lang/Object;

    invoke-static {v12}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$2:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$3:Ljava/lang/Object;

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$4:Ljava/lang/Object;

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$5:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$6:Ljava/lang/Object;

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$7:Ljava/lang/Object;

    invoke-static/range {v20 .. v20}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$8:Ljava/lang/Object;

    invoke-static/range {v21 .. v21}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->L$9:Ljava/lang/Object;

    iput v5, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->label:I

    invoke-static {v9, v8, v10}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_c

    :goto_6
    return-object v1

    :cond_c
    move-object v1, v11

    .line 1145
    :goto_7
    check-cast v2, Ljava/util/List;

    .line 1190
    check-cast v2, Ljava/lang/Iterable;

    .line 1661
    new-instance v5, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v2, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .line 1662
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 1663
    check-cast v7, Lcom/gunes/tv/VodListSummary;

    .line 1191
    new-instance v23, Lcom/gunes/tv/Channel;

    .line 1192
    invoke-virtual {v7}, Lcom/gunes/tv/VodListSummary;->getSourceId()I

    move-result v8

    invoke-virtual {v7}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string/jumbo v11, "vod_"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "_"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    .line 1193
    invoke-virtual {v7}, Lcom/gunes/tv/VodListSummary;->getName()Ljava/lang/String;

    move-result-object v25

    .line 1194
    invoke-virtual {v7}, Lcom/gunes/tv/VodListSummary;->getSourceId()I

    move-result v8

    invoke-virtual {v7}, Lcom/gunes/tv/VodListSummary;->getStreamId()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string/jumbo v11, "vod://"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "/"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v26

    .line 1197
    invoke-virtual {v7}, Lcom/gunes/tv/VodListSummary;->getPosterUrl()Ljava/lang/String;

    move-result-object v29

    .line 1198
    invoke-virtual {v7}, Lcom/gunes/tv/VodListSummary;->getType()Ljava/lang/String;

    move-result-object v7

    const-string/jumbo v8, "series"

    const/4 v9, 0x1

    invoke-static {v7, v8, v9}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_d

    const-string/jumbo v7, "\ud83c\udfac Dizi"

    goto :goto_9

    :cond_d
    const-string/jumbo v7, "\ud83c\udfac Film"

    :goto_9
    move-object/from16 v30, v7

    const v47, 0x7ffb80

    const/16 v48, 0x0

    .line 1191
    const-string v27, ""

    const/16 v28, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const-string/jumbo v34, "vod"

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    invoke-direct/range {v23 .. v48}, Lcom/gunes/tv/Channel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v7, v23

    .line 1663
    invoke-interface {v5, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto/16 :goto_8

    .line 1664
    :cond_e
    check-cast v5, Ljava/util/List;

    move-object v11, v1

    goto :goto_a

    .line 1203
    :cond_f
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v5

    .line 1206
    :goto_a
    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v1}, Lcom/gunes/tv/ChannelSearchFragment;->access$getActiveSearchCategoryFilter$p(Lcom/gunes/tv/ChannelSearchFragment;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const v7, 0x1c8cb

    if-eq v2, v7, :cond_17

    const v4, 0x67413fb

    if-eq v2, v4, :cond_12

    const v4, 0x556423d0

    if-eq v2, v4, :cond_10

    goto :goto_c

    :cond_10
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    goto :goto_c

    :cond_11
    move-object v5, v11

    goto :goto_d

    :cond_12
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    goto :goto_c

    .line 1209
    :cond_13
    check-cast v11, Ljava/lang/Iterable;

    .line 1665
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 1666
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_14
    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_16

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/gunes/tv/Channel;

    .line 1209
    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getCategory()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    const-string v7, "Radyo"

    check-cast v7, Ljava/lang/CharSequence;

    const/4 v9, 0x1

    invoke-static {v5, v7, v9}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    if-nez v5, :cond_15

    invoke-virtual {v4}, Lcom/gunes/tv/Channel;->getUrl()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    move-object v5, v6

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v4, v5, v9}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_14

    .line 1666
    :cond_15
    invoke-interface {v1, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 1667
    :cond_16
    move-object v5, v1

    check-cast v5, Ljava/util/List;

    goto :goto_d

    .line 1206
    :cond_17
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    .line 1211
    :goto_c
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v3

    add-int/2addr v2, v3

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 1212
    check-cast v11, Ljava/util/Collection;

    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1213
    check-cast v5, Ljava/util/Collection;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1214
    move-object v5, v1

    check-cast v5, Ljava/util/List;

    .line 1218
    :cond_18
    :goto_d
    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v1}, Lcom/gunes/tv/ChannelSearchFragment;->access$get_binding$p(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    if-nez v1, :cond_19

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 1220
    :cond_19
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/16 v2, 0x8

    if-eqz v1, :cond_1c

    .line 1221
    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v1}, Lcom/gunes/tv/ChannelSearchFragment;->access$getBinding(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->hasFocus()Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 1223
    sget-object v1, Lcom/gunes/tv/SearchKeyboardPreference;->INSTANCE:Lcom/gunes/tv/SearchKeyboardPreference;

    iget-object v3, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-virtual {v3}, Lcom/gunes/tv/ChannelSearchFragment;->requireContext()Landroid/content/Context;

    move-result-object v3

    const-string/jumbo v4, "requireContext(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lcom/gunes/tv/SearchKeyboardPreference;->isSystemKeyboard(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 1224
    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v1}, Lcom/gunes/tv/ChannelSearchFragment;->access$getBinding(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvSearchQuery:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    move-result v1

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    goto :goto_e

    .line 1226
    :cond_1a
    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v1}, Lcom/gunes/tv/ChannelSearchFragment;->access$focusFirstKeyboardKey(Lcom/gunes/tv/ChannelSearchFragment;)V

    .line 1229
    :cond_1b
    :goto_e
    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v1}, Lcom/gunes/tv/ChannelSearchFragment;->access$getBinding(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvNoResults:Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1230
    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v1}, Lcom/gunes/tv/ChannelSearchFragment;->access$getBinding(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    goto :goto_10

    .line 1232
    :cond_1c
    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v1}, Lcom/gunes/tv/ChannelSearchFragment;->access$getBinding(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->tvNoResults:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1233
    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v1}, Lcom/gunes/tv/ChannelSearchFragment;->access$getBinding(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentChannelSearchBinding;->searchResultsRecycler:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 1234
    iget-object v1, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v1}, Lcom/gunes/tv/ChannelSearchFragment;->access$getSearchAdapter$p(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/ChannelAdapter;

    move-result-object v1

    const-string/jumbo v2, "searchAdapter"

    if-nez v1, :cond_1d

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_1d
    iget-object v3, v0, Lcom/gunes/tv/ChannelSearchFragment$performSearch$1;->this$0:Lcom/gunes/tv/ChannelSearchFragment;

    invoke-static {v3}, Lcom/gunes/tv/ChannelSearchFragment;->access$getSearchAdapter$p(Lcom/gunes/tv/ChannelSearchFragment;)Lcom/gunes/tv/ChannelAdapter;

    move-result-object v3

    if-nez v3, :cond_1e

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v9, 0x0

    goto :goto_f

    :cond_1e
    move-object v9, v3

    :goto_f
    invoke-virtual {v9}, Lcom/gunes/tv/ChannelAdapter;->getFavoriteChannelIds$app_release()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Lcom/gunes/tv/ChannelAdapter;->updateChannels(Ljava/util/List;Ljava/util/Set;)V

    .line 1236
    :goto_10
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
