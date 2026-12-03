.class final Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AddVodSourceFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/AddVodSourceFragment;->saveSource(Lcom/gunes/tv/VodSource;Z)V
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
    value = "SMAP\nAddVodSourceFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AddVodSourceFragment.kt\ncom/gunes/tv/AddVodSourceFragment$saveSource$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,996:1\n1761#2,3:997\n*S KotlinDebug\n*F\n+ 1 AddVodSourceFragment.kt\ncom/gunes/tv/AddVodSourceFragment$saveSource$1\n*L\n833#1:997,3\n*E\n"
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
    c = "com.gunes.tv.AddVodSourceFragment$saveSource$1"
    f = "AddVodSourceFragment.kt"
    i = {
        0x2,
        0x2,
        0x3,
        0x3,
        0x3
    }
    l = {
        0x33d,
        0x340,
        0x347,
        0x349
    }
    m = "invokeSuspend"
    n = {
        "existingSources",
        "isDuplicate",
        "existingSources",
        "insertedId",
        "isDuplicate"
    }
    s = {
        "L$0",
        "I$0",
        "L$0",
        "L$1",
        "I$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $showToast:Z

.field final synthetic $source:Lcom/gunes/tv/VodSource;

.field I$0:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/AddVodSourceFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/AddVodSourceFragment;Lcom/gunes/tv/VodSource;ZLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/AddVodSourceFragment;",
            "Lcom/gunes/tv/VodSource;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    iput-object p2, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->$source:Lcom/gunes/tv/VodSource;

    iput-boolean p3, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->$showToast:Z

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

    new-instance p1, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;

    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    iget-object v1, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->$source:Lcom/gunes/tv/VodSource;

    iget-boolean v2, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->$showToast:Z

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;-><init>(Lcom/gunes/tv/AddVodSourceFragment;Lcom/gunes/tv/VodSource;ZLkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 827
    iget v1, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v1, :cond_4

    if-eq v1, v6, :cond_3

    if-eq v1, v5, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->L$1:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->L$0:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget v1, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->I$0:I

    iget-object v4, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->L$0:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 828
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getEditId$p(Lcom/gunes/tv/AddVodSourceFragment;)I

    move-result p1

    const/4 v1, -0x1

    if-eq p1, v1, :cond_6

    .line 829
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getVodDao(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/VodDao;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object v1, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->$source:Lcom/gunes/tv/VodSource;

    move-object v2, p0

    check-cast v2, Lkotlin/coroutines/Continuation;

    iput v6, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->label:I

    invoke-interface {p1, v1, v2}, Lcom/gunes/tv/VodDao;->updateVodSource(Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    goto/16 :goto_5

    .line 830
    :cond_5
    :goto_0
    iget-boolean p1, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->$showToast:Z

    if-eqz p1, :cond_13

    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/AddVodSourceFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    sget v1, Lcom/gunes/tv/R$string;->toast_item_updated_format:I

    iget-object v2, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v2}, Lcom/gunes/tv/VodSource;->getName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto/16 :goto_7

    .line 832
    :cond_6
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getVodDao(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/VodDao;

    move-result-object p1

    if-eqz p1, :cond_8

    invoke-interface {p1}, Lcom/gunes/tv/VodDao;->getAllSources()Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    if-eqz p1, :cond_8

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    iput v5, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->label:I

    invoke-static {p1, v1}, Lkotlinx/coroutines/flow/FlowKt;->firstOrNull(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_7

    goto/16 :goto_5

    :cond_7
    :goto_1
    check-cast p1, Ljava/util/List;

    if-nez p1, :cond_9

    :cond_8
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    .line 833
    :cond_9
    move-object v1, p1

    check-cast v1, Ljava/lang/Iterable;

    iget-object v5, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->$source:Lcom/gunes/tv/VodSource;

    .line 997
    instance-of v8, v1, Ljava/util/Collection;

    if-eqz v8, :cond_b

    move-object v8, v1

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_b

    :cond_a
    move v6, v7

    goto :goto_2

    .line 998
    :cond_b
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/gunes/tv/VodSource;

    .line 834
    invoke-virtual {v8}, Lcom/gunes/tv/VodSource;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5}, Lcom/gunes/tv/VodSource;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c

    invoke-virtual {v8}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_c

    :goto_2
    if-eqz v6, :cond_d

    .line 837
    iget-boolean p1, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->$showToast:Z

    if-eqz p1, :cond_13

    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/AddVodSourceFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    sget v1, Lcom/gunes/tv/R$string;->toast_item_already_exists_format:I

    iget-object v2, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v2}, Lcom/gunes/tv/VodSource;->getName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto/16 :goto_7

    .line 839
    :cond_d
    iget-object v1, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {v1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getVodDao(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/VodDao;

    move-result-object v1

    if-eqz v1, :cond_f

    iget-object v5, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->$source:Lcom/gunes/tv/VodSource;

    move-object v8, p0

    check-cast v8, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->L$0:Ljava/lang/Object;

    iput v6, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->I$0:I

    iput v4, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->label:I

    invoke-interface {v1, v5, v8}, Lcom/gunes/tv/VodDao;->insertVodSource(Lcom/gunes/tv/VodSource;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_e

    goto :goto_5

    :cond_e
    move-object v4, p1

    move-object p1, v1

    move v1, v6

    :goto_3
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    long-to-int p1, v5

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    move v6, v1

    goto :goto_4

    :cond_f
    move-object v4, p1

    move-object p1, v2

    :goto_4
    if-eqz p1, :cond_12

    .line 840
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-lez v1, :cond_12

    .line 841
    iget-object v1, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-virtual {v1}, Lcom/gunes/tv/AddVodSourceFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    instance-of v5, v1, Lcom/gunes/tv/MainActivity;

    if-eqz v5, :cond_10

    move-object v2, v1

    check-cast v2, Lcom/gunes/tv/MainActivity;

    :cond_10
    move-object v8, v2

    if-eqz v8, :cond_12

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v9

    move-object v11, p0

    check-cast v11, Lkotlin/coroutines/Continuation;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->L$0:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->L$1:Ljava/lang/Object;

    iput v6, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->I$0:I

    iput v3, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->label:I

    const/4 v10, 0x0

    const/4 v12, 0x2

    const/4 v13, 0x0

    invoke-static/range {v8 .. v13}, Lcom/gunes/tv/MainActivityXtreamParserKt;->fetchVodContent$default(Lcom/gunes/tv/MainActivity;IZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_11

    :goto_5
    return-object v0

    :cond_11
    :goto_6
    check-cast p1, Ljava/lang/Boolean;

    .line 843
    :cond_12
    iget-boolean p1, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->$showToast:Z

    if-eqz p1, :cond_13

    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/AddVodSourceFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    sget v1, Lcom/gunes/tv/R$string;->toast_item_added_format:I

    iget-object v2, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->$source:Lcom/gunes/tv/VodSource;

    invoke-virtual {v2}, Lcom/gunes/tv/VodSource;->getName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 846
    :cond_13
    :goto_7
    iget-boolean p1, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->$showToast:Z

    if-eqz p1, :cond_14

    .line 847
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$saveSource$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/AddVodSourceFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    .line 849
    :cond_14
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
