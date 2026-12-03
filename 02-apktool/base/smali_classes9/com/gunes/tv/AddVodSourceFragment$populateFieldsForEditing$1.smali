.class final Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AddVodSourceFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/AddVodSourceFragment;->populateFieldsForEditing()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1$WhenMappings;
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
    value = "SMAP\nAddVodSourceFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AddVodSourceFragment.kt\ncom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,996:1\n1#2:997\n*E\n"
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
    c = "com.gunes.tv.AddVodSourceFragment$populateFieldsForEditing$1"
    f = "AddVodSourceFragment.kt"
    i = {}
    l = {
        0x1ae
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lcom/gunes/tv/AddVodSourceFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/AddVodSourceFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/AddVodSourceFragment;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1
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

    new-instance p1, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;

    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-direct {p1, v0, p2}, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;-><init>(Lcom/gunes/tv/AddVodSourceFragment;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 429
    iget v1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 430
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getVodDao(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/VodDao;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-interface {p1}, Lcom/gunes/tv/VodDao;->getAllSources()Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    if-eqz p1, :cond_3

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->label:I

    invoke-static {p1, v1}, Lkotlinx/coroutines/flow/FlowKt;->firstOrNull(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    check-cast p1, Ljava/util/List;

    if-nez p1, :cond_4

    :cond_3
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    .line 431
    :cond_4
    check-cast p1, Ljava/lang/Iterable;

    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcom/gunes/tv/VodSource;

    invoke-virtual {v4}, Lcom/gunes/tv/VodSource;->getId()I

    move-result v4

    invoke-static {v0}, Lcom/gunes/tv/AddVodSourceFragment;->access$getEditId$p(Lcom/gunes/tv/AddVodSourceFragment;)I

    move-result v5

    if-ne v4, v5, :cond_5

    goto :goto_1

    :cond_6
    move-object v1, v3

    :goto_1
    check-cast v1, Lcom/gunes/tv/VodSource;

    const/4 p1, 0x0

    if-nez v1, :cond_7

    .line 434
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/AddVodSourceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    sget v2, Lcom/gunes/tv/R$string;->toast_source_not_found:I

    invoke-virtual {v1, v2}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 435
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/AddVodSourceFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    .line 436
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 439
    :cond_7
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {v0}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->tvTopBannerTitleVod:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    sget v5, Lcom/gunes/tv/R$string;->add_vod_edit_banner_title:I

    invoke-virtual {v4, v5}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 440
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {v0}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceDirectVod:Lcom/google/android/material/card/MaterialCardView;

    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    .line 441
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {v0}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->cardSourceBulkVod:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v0, v4}, Lcom/google/android/material/card/MaterialCardView;->setVisibility(I)V

    .line 443
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {v0}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etUserAgent:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getUserAgent()Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    if-nez v4, :cond_8

    move-object v4, v5

    :cond_8
    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v0, v4}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 444
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {v0}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etReferer:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getReferer()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_9

    move-object v4, v5

    :cond_9
    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v0, v4}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 445
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {v0}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etOrigin:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getOrigin()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_a

    move-object v4, v5

    :cond_a
    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v0, v4}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 446
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {v0}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etPosterUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getPosterUrl()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_b

    move-object v4, v5

    :cond_b
    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v0, v4}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 448
    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getSourceType()Lcom/gunes/tv/VodSource$SourceType;

    move-result-object v0

    sget-object v4, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Lcom/gunes/tv/VodSource$SourceType;->ordinal()I

    move-result v0

    aget v0, v4, v0

    const/4 v4, 0x2

    if-eq v0, v2, :cond_12

    if-eq v0, v4, :cond_10

    const/4 v2, 0x3

    if-eq v0, v2, :cond_e

    const/4 v2, 0x4

    if-eq v0, v2, :cond_d

    const/4 v2, 0x5

    if-ne v0, v2, :cond_c

    .line 482
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    sget-object v2, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->M3U:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    invoke-static {v0, v2, p1, v4, v3}, Lcom/gunes/tv/AddVodSourceFragment;->selectSource$default(Lcom/gunes/tv/AddVodSourceFragment;Lcom/gunes/tv/AddVodSourceFragment$SourceType;ZILjava/lang/Object;)V

    .line 483
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etM3u8Name:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getName()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 484
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etM3u8Url:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 485
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnAddM3u8:Landroid/widget/Button;

    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    sget v1, Lcom/gunes/tv/R$string;->common_update:I

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 486
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    const-string v0, "json"

    invoke-static {p1, v0}, Lcom/gunes/tv/AddVodSourceFragment;->access$updateM3uFormatChips(Lcom/gunes/tv/AddVodSourceFragment;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 448
    :cond_c
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 476
    :cond_d
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    sget-object v2, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->MEDIAHUB:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    invoke-static {v0, v2, p1, v4, v3}, Lcom/gunes/tv/AddVodSourceFragment;->selectSource$default(Lcom/gunes/tv/AddVodSourceFragment;Lcom/gunes/tv/AddVodSourceFragment$SourceType;ZILjava/lang/Object;)V

    .line 477
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etMediaHubVodName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getName()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 478
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etMediaHubVodUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 479
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnAddMediaHubVod:Landroid/widget/Button;

    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    sget v1, Lcom/gunes/tv/R$string;->common_update:I

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_3

    .line 469
    :cond_e
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    sget-object v2, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->MAC:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    invoke-static {v0, v2, p1, v4, v3}, Lcom/gunes/tv/AddVodSourceFragment;->selectSource$default(Lcom/gunes/tv/AddVodSourceFragment;Lcom/gunes/tv/AddVodSourceFragment$SourceType;ZILjava/lang/Object;)V

    .line 470
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etMacVodName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getName()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 471
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etMacVodPortalUrl:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 472
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etMacVodAddress:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getMacAddress()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_f

    goto :goto_2

    :cond_f
    move-object v5, v0

    :goto_2
    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {p1, v5}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 473
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnAddMacVod:Landroid/widget/Button;

    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    sget v1, Lcom/gunes/tv/R$string;->common_update:I

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_3

    .line 458
    :cond_10
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    sget-object v5, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->M3U:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    invoke-static {v0, v5, p1, v4, v3}, Lcom/gunes/tv/AddVodSourceFragment;->selectSource$default(Lcom/gunes/tv/AddVodSourceFragment;Lcom/gunes/tv/AddVodSourceFragment$SourceType;ZILjava/lang/Object;)V

    .line 459
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etM3u8Name:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getName()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 460
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etM3u8Url:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 461
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnAddM3u8:Landroid/widget/Button;

    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    sget v3, Lcom/gunes/tv/R$string;->common_update:I

    invoke-virtual {v0, v3}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 462
    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object p1

    const-string v0, ".html"

    invoke-static {p1, v0, v2}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 463
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    const-string v0, "html"

    invoke-static {p1, v0}, Lcom/gunes/tv/AddVodSourceFragment;->access$updateM3uFormatChips(Lcom/gunes/tv/AddVodSourceFragment;Ljava/lang/String;)V

    goto :goto_3

    .line 465
    :cond_11
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    const-string v0, "m3u"

    invoke-static {p1, v0}, Lcom/gunes/tv/AddVodSourceFragment;->access$updateM3uFormatChips(Lcom/gunes/tv/AddVodSourceFragment;Ljava/lang/String;)V

    goto :goto_3

    .line 450
    :cond_12
    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    sget-object v2, Lcom/gunes/tv/AddVodSourceFragment$SourceType;->XTREAM:Lcom/gunes/tv/AddVodSourceFragment$SourceType;

    invoke-static {v0, v2, p1, v4, v3}, Lcom/gunes/tv/AddVodSourceFragment;->selectSource$default(Lcom/gunes/tv/AddVodSourceFragment;Lcom/gunes/tv/AddVodSourceFragment$SourceType;ZILjava/lang/Object;)V

    .line 451
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etXtreamName:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getName()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 452
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etXtreamServer:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getServerUrl()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 453
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etXtreamUsername:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getUsername()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 454
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->etXtreamPassword:Lcom/google/android/material/textfield/TextInputEditText;

    invoke-virtual {v1}, Lcom/gunes/tv/VodSource;->getPassword()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Lcom/google/android/material/textfield/TextInputEditText;->setText(Ljava/lang/CharSequence;)V

    .line 455
    iget-object p1, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    invoke-static {p1}, Lcom/gunes/tv/AddVodSourceFragment;->access$getBinding(Lcom/gunes/tv/AddVodSourceFragment;)Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/gunes/tv/databinding/FragmentAddVodSourceBinding;->btnAddXtream:Landroid/widget/Button;

    iget-object v0, p0, Lcom/gunes/tv/AddVodSourceFragment$populateFieldsForEditing$1;->this$0:Lcom/gunes/tv/AddVodSourceFragment;

    sget v1, Lcom/gunes/tv/R$string;->common_update:I

    invoke-virtual {v0, v1}, Lcom/gunes/tv/AddVodSourceFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 489
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
