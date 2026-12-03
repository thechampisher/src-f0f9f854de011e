.class final Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "LiveTvFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/LiveTvFragment;->refreshServiceCards(Z)V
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
    value = "SMAP\nLiveTvFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LiveTvFragment.kt\ncom/gunes/tv/LiveTvFragment$refreshServiceCards$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,622:1\n774#2:623\n865#2,2:624\n1617#2,9:626\n1869#2:635\n1870#2:638\n1626#2:639\n1#3:636\n1#3:637\n*S KotlinDebug\n*F\n+ 1 LiveTvFragment.kt\ncom/gunes/tv/LiveTvFragment$refreshServiceCards$1\n*L\n182#1:623\n182#1:624,2\n183#1:626,9\n183#1:635\n183#1:638\n183#1:639\n183#1:637\n*E\n"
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
    c = "com.gunes.tv.LiveTvFragment$refreshServiceCards$1"
    f = "LiveTvFragment.kt"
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
        0x0,
        0x0
    }
    l = {
        0xbe
    }
    m = "invokeSuspend"
    n = {
        "$this$mapNotNull$iv",
        "$this$mapNotNullTo$iv$iv",
        "destination$iv$iv",
        "$this$forEach$iv$iv$iv",
        "element$iv$iv$iv",
        "element$iv$iv",
        "provider",
        "serviceName",
        "serviceId",
        "$i$f$mapNotNull",
        "$i$f$mapNotNullTo",
        "$i$f$forEach",
        "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv",
        "$i$a$-mapNotNull-LiveTvFragment$refreshServiceCards$1$providerServices$2"
    }
    s = {
        "L$0",
        "L$3",
        "L$4",
        "L$5",
        "L$7",
        "L$8",
        "L$9",
        "L$10",
        "L$11",
        "I$0",
        "I$1",
        "I$2",
        "I$3",
        "I$4"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $currentContext:Landroid/content/Context;

.field final synthetic $mainActivity:Lcom/gunes/tv/MainActivity;

.field final synthetic $requestFocus:Z

.field I$0:I

.field I$1:I

.field I$2:I

.field I$3:I

.field I$4:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$10:Ljava/lang/Object;

.field L$11:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field L$9:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/LiveTvFragment;


# direct methods
.method public static synthetic $r8$lambda$rwXQNiGssaUTyBm7VcBkveaX8vw(Lcom/gunes/tv/LiveTvFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->invokeSuspend$lambda$2(Lcom/gunes/tv/LiveTvFragment;)V

    return-void
.end method

.method constructor <init>(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/LiveTvFragment;ZLandroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/MainActivity;",
            "Lcom/gunes/tv/LiveTvFragment;",
            "Z",
            "Landroid/content/Context;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->$mainActivity:Lcom/gunes/tv/MainActivity;

    iput-object p2, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->this$0:Lcom/gunes/tv/LiveTvFragment;

    iput-boolean p3, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->$requestFocus:Z

    iput-object p4, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->$currentContext:Landroid/content/Context;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$2(Lcom/gunes/tv/LiveTvFragment;)V
    .locals 1

    .line 221
    invoke-static {p0}, Lcom/gunes/tv/LiveTvFragment;->access$get_binding$p(Lcom/gunes/tv/LiveTvFragment;)Lcom/gunes/tv/databinding/FragmentLiveTvBinding;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 222
    :cond_0
    iget-object p0, p0, Lcom/gunes/tv/databinding/FragmentLiveTvBinding;->serviceRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    if-eqz p0, :cond_1

    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_1
    :goto_0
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

    new-instance v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;

    iget-object v1, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->$mainActivity:Lcom/gunes/tv/MainActivity;

    iget-object v2, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->this$0:Lcom/gunes/tv/LiveTvFragment;

    iget-boolean v3, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->$requestFocus:Z

    iget-object v4, p0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->$currentContext:Landroid/content/Context;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;-><init>(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/LiveTvFragment;ZLandroid/content/Context;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 29

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 180
    iget v2, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    iget v2, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->I$2:I

    iget v6, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->I$1:I

    iget v7, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->I$0:I

    iget-object v8, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$11:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v9, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$10:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    iget-object v10, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$9:Ljava/lang/Object;

    check-cast v10, Lcom/gunes/tv/Provider;

    iget-object v11, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$6:Ljava/lang/Object;

    check-cast v11, Ljava/util/Iterator;

    iget-object v12, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$5:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Iterable;

    iget-object v13, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$4:Ljava/lang/Object;

    check-cast v13, Ljava/util/Collection;

    iget-object v14, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$3:Ljava/lang/Object;

    check-cast v14, Ljava/lang/Iterable;

    iget-object v15, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$2:Ljava/lang/Object;

    check-cast v15, Lcom/gunes/tv/MainActivity;

    iget-object v3, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$1:Ljava/lang/Object;

    check-cast v3, Landroid/content/Context;

    iget-object v4, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$0:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Iterable;

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v5, v4

    move-object/from16 v18, v8

    move-object/from16 v4, p1

    goto/16 :goto_4

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 181
    iget-object v2, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->$mainActivity:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v2}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 623
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 624
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Lcom/gunes/tv/Provider;

    .line 182
    invoke-virtual {v6}, Lcom/gunes/tv/Provider;->getSource()Ljava/lang/String;

    move-result-object v6

    const-string v7, "TV"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 624
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 625
    :cond_3
    check-cast v3, Ljava/util/List;

    .line 623
    check-cast v3, Ljava/lang/Iterable;

    .line 183
    iget-object v2, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->$currentContext:Landroid/content/Context;

    iget-object v4, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->$mainActivity:Lcom/gunes/tv/MainActivity;

    .line 626
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .line 635
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move-object v12, v3

    move-object v14, v12

    move-object v15, v4

    move-object v13, v6

    move-object v11, v7

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, v2

    move-object v4, v14

    const/4 v2, 0x0

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_10

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 634
    move-object v10, v8

    check-cast v10, Lcom/gunes/tv/Provider;

    .line 184
    invoke-virtual {v10}, Lcom/gunes/tv/Provider;->getId()Ljava/lang/String;

    move-result-object v9

    move-object/from16 v16, v9

    check-cast v16, Ljava/lang/CharSequence;

    invoke-static/range {v16 .. v16}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_4

    goto :goto_2

    :cond_4
    const/4 v9, 0x0

    .line 185
    :goto_2
    invoke-virtual {v10}, Lcom/gunes/tv/Provider;->getName()Ljava/lang/String;

    move-result-object v16

    check-cast v16, Ljava/lang/CharSequence;

    invoke-static/range {v16 .. v16}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v16

    move-object/from16 v17, v16

    check-cast v17, Ljava/lang/CharSequence;

    invoke-interface/range {v17 .. v17}, Ljava/lang/CharSequence;->length()I

    move-result v17

    if-lez v17, :cond_5

    move-object/from16 v5, v16

    goto :goto_3

    :cond_5
    const/4 v5, 0x0

    :goto_3
    if-eqz v9, :cond_e

    if-nez v5, :cond_6

    goto/16 :goto_b

    .line 190
    :cond_6
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v17

    move-object/from16 p1, v4

    move-object/from16 v4, v17

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    move-object/from16 v17, v8

    new-instance v8, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;

    move-object/from16 v18, v12

    const/4 v12, 0x0

    invoke-direct {v8, v15, v9, v12}, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$providerServices$2$cachedCount$1;-><init>(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/jvm/functions/Function2;

    invoke-static/range {p1 .. p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$0:Ljava/lang/Object;

    iput-object v3, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$1:Ljava/lang/Object;

    iput-object v15, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$2:Ljava/lang/Object;

    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$3:Ljava/lang/Object;

    iput-object v13, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$4:Ljava/lang/Object;

    invoke-static/range {v18 .. v18}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$5:Ljava/lang/Object;

    iput-object v11, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$6:Ljava/lang/Object;

    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$7:Ljava/lang/Object;

    invoke-static/range {v17 .. v17}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    iput-object v12, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$8:Ljava/lang/Object;

    iput-object v10, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$9:Ljava/lang/Object;

    iput-object v5, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$10:Ljava/lang/Object;

    iput-object v9, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->L$11:Ljava/lang/Object;

    iput v7, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->I$0:I

    iput v6, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->I$1:I

    iput v2, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->I$2:I

    const/4 v12, 0x0

    iput v12, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->I$3:I

    iput v12, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->I$4:I

    const/4 v12, 0x1

    iput v12, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->label:I

    invoke-static {v4, v8, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_7

    return-object v1

    :cond_7
    move-object/from16 v12, v18

    move-object/from16 v18, v9

    move-object v9, v5

    move-object/from16 v5, p1

    :goto_4
    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    if-lez v4, :cond_8

    .line 198
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " kanal"

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_5

    :cond_8
    const-string v4, ""

    :goto_5
    move-object/from16 v24, v4

    .line 202
    instance-of v4, v10, Lcom/gunes/tv/Provider$M3u8;

    if-eqz v4, :cond_9

    move-object v4, v10

    check-cast v4, Lcom/gunes/tv/Provider$M3u8;

    goto :goto_6

    :cond_9
    const/4 v4, 0x0

    :goto_6
    if-eqz v4, :cond_b

    .line 203
    invoke-static {v3, v4}, Lcom/gunes/tv/UserM3uListManagerKt;->isManagedUserM3uProvider(Landroid/content/Context;Lcom/gunes/tv/Provider$M3u8;)Z

    move-result v8

    if-eqz v8, :cond_a

    goto :goto_7

    :cond_a
    const/4 v4, 0x0

    :goto_7
    if-eqz v4, :cond_b

    .line 204
    invoke-virtual {v4}, Lcom/gunes/tv/Provider$M3u8;->getM3u8Provider()Lcom/gunes/tv/M3u8Provider;

    move-result-object v4

    if-eqz v4, :cond_b

    .line 205
    invoke-virtual {v4}, Lcom/gunes/tv/M3u8Provider;->getSource()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v22, v4

    goto :goto_8

    :cond_b
    const/16 v22, 0x0

    .line 206
    :goto_8
    invoke-virtual {v10}, Lcom/gunes/tv/Provider;->getPosterUrl()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_d

    const-string v4, "Tr Ulusal"

    const/4 v8, 0x1

    invoke-static {v9, v4, v8}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_c

    .line 207
    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    sget v10, Lcom/gunes/tv/R$drawable;->poster_kanallar_concept:I

    new-instance v8, Ljava/lang/StringBuilder;

    move-object/from16 v28, v1

    const-string v1, "android.resource://"

    invoke-direct {v8, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_9

    :cond_c
    move-object/from16 v28, v1

    const/16 v23, 0x0

    goto :goto_a

    :cond_d
    move-object/from16 v28, v1

    :goto_9
    move-object/from16 v23, v4

    .line 199
    :goto_a
    new-instance v17, Lcom/gunes/tv/Service;

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x8c

    const/16 v27, 0x0

    move-object/from16 v19, v9

    invoke-direct/range {v17 .. v27}, Lcom/gunes/tv/Service;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/ServiceKind;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v4, v5

    move-object/from16 v1, v17

    goto :goto_c

    :cond_e
    :goto_b
    move-object/from16 v28, v1

    move-object/from16 p1, v4

    move-object/from16 v18, v12

    .line 187
    invoke-virtual {v10}, Lcom/gunes/tv/Provider;->getSource()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Invalid provider skipped in UI: source="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "LiveTvFragment"

    invoke-static {v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v4, p1

    move-object/from16 v12, v18

    const/4 v1, 0x0

    :goto_c
    if-eqz v1, :cond_f

    .line 634
    invoke-interface {v13, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_f
    move-object/from16 v1, v28

    goto/16 :goto_1

    .line 639
    :cond_10
    check-cast v13, Ljava/util/List;

    .line 214
    iget-object v1, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->this$0:Lcom/gunes/tv/LiveTvFragment;

    invoke-static {v1}, Lcom/gunes/tv/LiveTvFragment;->access$get_binding$p(Lcom/gunes/tv/LiveTvFragment;)Lcom/gunes/tv/databinding/FragmentLiveTvBinding;

    move-result-object v1

    if-nez v1, :cond_11

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 215
    :cond_11
    iget-object v2, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->this$0:Lcom/gunes/tv/LiveTvFragment;

    invoke-static {v2}, Lcom/gunes/tv/LiveTvFragment;->access$getServiceAdapter$p(Lcom/gunes/tv/LiveTvFragment;)Lcom/gunes/tv/ServiceCardAdapter;

    move-result-object v2

    const-string/jumbo v3, "serviceAdapter"

    if-nez v2, :cond_12

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_12
    invoke-virtual {v2}, Lcom/gunes/tv/ServiceCardAdapter;->getServices()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 216
    iget-object v2, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->this$0:Lcom/gunes/tv/LiveTvFragment;

    invoke-static {v2}, Lcom/gunes/tv/LiveTvFragment;->access$getServiceAdapter$p(Lcom/gunes/tv/LiveTvFragment;)Lcom/gunes/tv/ServiceCardAdapter;

    move-result-object v2

    if-nez v2, :cond_13

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_13
    invoke-virtual {v2}, Lcom/gunes/tv/ServiceCardAdapter;->getServices()Ljava/util/List;

    move-result-object v2

    check-cast v13, Ljava/util/Collection;

    invoke-interface {v2, v13}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 217
    iget-object v2, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->this$0:Lcom/gunes/tv/LiveTvFragment;

    invoke-static {v2}, Lcom/gunes/tv/LiveTvFragment;->access$getServiceAdapter$p(Lcom/gunes/tv/LiveTvFragment;)Lcom/gunes/tv/ServiceCardAdapter;

    move-result-object v2

    if-nez v2, :cond_14

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v5, 0x0

    goto :goto_d

    :cond_14
    move-object v5, v2

    :goto_d
    invoke-virtual {v5}, Lcom/gunes/tv/ServiceCardAdapter;->notifyDataSetChanged()V

    .line 219
    iget-boolean v2, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->$requestFocus:Z

    if-eqz v2, :cond_15

    .line 220
    iget-object v1, v1, Lcom/gunes/tv/databinding/FragmentLiveTvBinding;->serviceRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v2, v0, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1;->this$0:Lcom/gunes/tv/LiveTvFragment;

    new-instance v3, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2}, Lcom/gunes/tv/LiveTvFragment$refreshServiceCards$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/LiveTvFragment;)V

    invoke-virtual {v1, v3}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    .line 225
    :cond_15
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method
