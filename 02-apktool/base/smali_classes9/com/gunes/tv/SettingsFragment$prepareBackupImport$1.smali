.class final Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SettingsFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/SettingsFragment;->prepareBackupImport(Landroid/net/Uri;)V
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
    value = "SMAP\nSettingsFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SettingsFragment.kt\ncom/gunes/tv/SettingsFragment$prepareBackupImport$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,2200:1\n1#2:2201\n3919#3:2202\n4434#3,2:2203\n*S KotlinDebug\n*F\n+ 1 SettingsFragment.kt\ncom/gunes/tv/SettingsFragment$prepareBackupImport$1\n*L\n803#1:2202\n803#1:2203,2\n*E\n"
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
    c = "com.gunes.tv.SettingsFragment$prepareBackupImport$1"
    f = "SettingsFragment.kt"
    i = {
        0x0,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x30e,
        0x31e
    }
    m = "invokeSuspend"
    n = {
        "$this$launch",
        "$this$launch",
        "effectiveUri",
        "$this$invokeSuspend_u24lambda_u240",
        "$i$a$-runCatching-SettingsFragment$prepareBackupImport$1$1"
    }
    s = {
        "L$0",
        "L$0",
        "L$1",
        "L$2",
        "I$0"
    }
    v = 0x1
.end annotation


# instance fields
.field final synthetic $uri:Landroid/net/Uri;

.field I$0:I

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/SettingsFragment;


# direct methods
.method public static synthetic $r8$lambda$m3F5p3EworIfI7V_ZmqdKgUF5V0(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Lcom/gunes/tv/BackupPreviewResult;Ljava/util/Set;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->invokeSuspend$lambda$1$1(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Lcom/gunes/tv/BackupPreviewResult;Ljava/util/Set;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroid/net/Uri;Lcom/gunes/tv/SettingsFragment;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Lcom/gunes/tv/SettingsFragment;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->$uri:Landroid/net/Uri;

    iput-object p2, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$1$1(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Lcom/gunes/tv/BackupPreviewResult;Ljava/util/Set;)Lkotlin/Unit;
    .locals 0

    .line 820
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p2}, Lcom/gunes/tv/BackupPreviewResult;->isPasswordProtected()Z

    move-result p2

    invoke-static {p0, p1, p3, p2}, Lcom/gunes/tv/SettingsFragment;->access$confirmBackupImport(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Ljava/util/Set;Z)V

    .line 821
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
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

    new-instance v0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;

    iget-object v1, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->$uri:Landroid/net/Uri;

    iget-object v2, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    invoke-direct {v0, v1, v2, p2}, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;-><init>(Landroid/net/Uri;Lcom/gunes/tv/SettingsFragment;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 781
    iget v2, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_2

    if-eq v2, v5, :cond_1

    if-ne v2, v4, :cond_0

    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->L$2:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->L$1:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Landroid/net/Uri;

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    :goto_0
    move-object p1, v0

    goto :goto_4

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 782
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v2, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1$effectiveUri$1;

    iget-object v6, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->$uri:Landroid/net/Uri;

    iget-object v7, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    const/4 v8, 0x0

    invoke-direct {v2, v6, v7, v8}, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1$effectiveUri$1;-><init>(Landroid/net/Uri;Lcom/gunes/tv/SettingsFragment;Lkotlin/coroutines/Continuation;)V

    check-cast v2, Lkotlin/jvm/functions/Function2;

    move-object v6, p0

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->L$0:Ljava/lang/Object;

    iput v5, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->label:I

    invoke-static {p1, v2, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    goto :goto_2

    .line 781
    :cond_3
    :goto_1
    check-cast p1, Landroid/net/Uri;

    .line 798
    iget-object v2, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    :try_start_1
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lcom/gunes/tv/SettingsFragment;->access$getBackupManager(Lcom/gunes/tv/SettingsFragment;)Lcom/gunes/tv/AppBackupManager;

    move-result-object v2

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->L$0:Ljava/lang/Object;

    iput-object p1, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->L$1:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->L$2:Ljava/lang/Object;

    iput v3, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->I$0:I

    iput v4, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->label:I

    invoke-virtual {v2, p1, p0}, Lcom/gunes/tv/AppBackupManager;->readBackupPreview(Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne v0, v1, :cond_4

    :goto_2
    return-object v1

    :cond_4
    move-object v1, p1

    move-object p1, v0

    :goto_3
    :try_start_2
    check-cast p1, Lcom/gunes/tv/BackupPreviewResult;

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object v1, p1

    goto :goto_0

    :goto_4
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 799
    :goto_5
    iget-object v6, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    invoke-static {p1}, Lkotlin/Result;->isSuccess-impl(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    move-object v0, p1

    check-cast v0, Lcom/gunes/tv/BackupPreviewResult;

    .line 800
    invoke-static {v6}, Lcom/gunes/tv/SettingsFragment;->access$hideBackupProgress(Lcom/gunes/tv/SettingsFragment;)V

    .line 801
    invoke-virtual {v6}, Lcom/gunes/tv/SettingsFragment;->isAdded()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 802
    invoke-static {}, Lcom/gunes/tv/BackupSection;->values()[Lcom/gunes/tv/BackupSection;

    move-result-object v2

    .line 2202
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 2203
    array-length v7, v2

    :goto_6
    if-ge v3, v7, :cond_6

    aget-object v8, v2, v3

    .line 803
    invoke-virtual {v0}, Lcom/gunes/tv/BackupPreviewResult;->getAvailableSections()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 2203
    invoke-interface {v4, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 2204
    :cond_6
    check-cast v4, Ljava/util/List;

    .line 2202
    check-cast v4, Ljava/lang/Iterable;

    .line 804
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v10

    .line 805
    invoke-interface {v10}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 807
    invoke-virtual {v6}, Lcom/gunes/tv/SettingsFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    .line 808
    sget v1, Lcom/gunes/tv/R$string;->settings_backup_no_supported_data:I

    invoke-virtual {v6, v1}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 806
    invoke-static {v0, v1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 810
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_7

    .line 815
    :cond_7
    sget v2, Lcom/gunes/tv/R$string;->settings_backup_import_picker_title:I

    invoke-virtual {v6, v2}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-string v2, "getString(...)"

    invoke-static {v7, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 816
    invoke-static {v6, v0}, Lcom/gunes/tv/SettingsFragment;->access$buildBackupPreviewMessage(Lcom/gunes/tv/SettingsFragment;Lcom/gunes/tv/BackupPreviewResult;)Ljava/lang/String;

    move-result-object v8

    .line 817
    sget v3, Lcom/gunes/tv/R$string;->settings_backup_import:I

    invoke-virtual {v6, v3}, Lcom/gunes/tv/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 814
    new-instance v11, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1$$ExternalSyntheticLambda0;

    invoke-direct {v11, v6, v1, v0}, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/SettingsFragment;Landroid/net/Uri;Lcom/gunes/tv/BackupPreviewResult;)V

    invoke-static/range {v6 .. v11}, Lcom/gunes/tv/SettingsFragment;->access$showBackupSectionPicker(Lcom/gunes/tv/SettingsFragment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Lkotlin/jvm/functions/Function1;)V

    .line 823
    :cond_8
    :goto_7
    iget-object v0, p0, Lcom/gunes/tv/SettingsFragment$prepareBackupImport$1;->this$0:Lcom/gunes/tv/SettingsFragment;

    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 824
    invoke-static {v0}, Lcom/gunes/tv/SettingsFragment;->access$hideBackupProgress(Lcom/gunes/tv/SettingsFragment;)V

    .line 825
    invoke-virtual {v0}, Lcom/gunes/tv/SettingsFragment;->isAdded()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 826
    invoke-static {v0, p1}, Lcom/gunes/tv/SettingsFragment;->access$showBackupError(Lcom/gunes/tv/SettingsFragment;Ljava/lang/Throwable;)V

    .line 828
    :cond_9
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
