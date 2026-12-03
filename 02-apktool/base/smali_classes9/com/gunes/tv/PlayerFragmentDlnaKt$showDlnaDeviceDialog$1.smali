.class final Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlayerFragmentDlna.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/PlayerFragmentDlnaKt;->showDlnaDeviceDialog(Lcom/gunes/tv/PlayerFragment;)V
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
    value = "SMAP\nPlayerFragmentDlna.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlayerFragmentDlna.kt\ncom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n*L\n1#1,227:1\n1869#2,2:228\n37#3,2:230\n*S KotlinDebug\n*F\n+ 1 PlayerFragmentDlna.kt\ncom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1\n*L\n58#1:228,2\n66#1:230,2\n*E\n"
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
    c = "com.gunes.tv.PlayerFragmentDlnaKt$showDlnaDeviceDialog$1"
    f = "PlayerFragmentDlna.kt"
    i = {}
    l = {
        0x20
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $controller:Lcom/gunes/tv/DlnaController;

.field final synthetic $this_showDlnaDeviceDialog:Lcom/gunes/tv/PlayerFragment;

.field label:I


# direct methods
.method public static synthetic $r8$lambda$CUR6EIifjFi-Rtae8gos7zsFaJs(Lcom/gunes/tv/DlnaDevice;Lcom/gunes/tv/PlayerFragment;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;->invokeSuspend$lambda$2(Lcom/gunes/tv/DlnaDevice;Lcom/gunes/tv/PlayerFragment;Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method constructor <init>(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/DlnaController;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/PlayerFragment;",
            "Lcom/gunes/tv/DlnaController;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;->$this_showDlnaDeviceDialog:Lcom/gunes/tv/PlayerFragment;

    iput-object p2, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;->$controller:Lcom/gunes/tv/DlnaController;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$lambda$2(Lcom/gunes/tv/DlnaDevice;Lcom/gunes/tv/PlayerFragment;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 7

    if-eqz p0, :cond_0

    if-nez p4, :cond_0

    const/4 p0, 0x1

    .line 68
    invoke-static {p1, p0}, Lcom/gunes/tv/PlayerFragmentDlnaKt;->stopDlnaCasting(Lcom/gunes/tv/PlayerFragment;Z)V

    return-void

    :cond_0
    if-eqz p0, :cond_1

    add-int/lit8 p4, p4, -0x1

    .line 73
    :cond_1
    invoke-static {p2, p4}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/DlnaDevice;

    if-nez v1, :cond_2

    return-void

    :cond_2
    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    move-object v0, p1

    .line 74
    invoke-static/range {v0 .. v6}, Lcom/gunes/tv/PlayerFragmentDlnaKt;->sendCurrentPlaybackToDlna$default(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/DlnaDevice;Ljava/lang/String;Ljava/util/Map;ZILjava/lang/Object;)V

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

    new-instance p1, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;->$this_showDlnaDeviceDialog:Lcom/gunes/tv/PlayerFragment;

    iget-object v1, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;->$controller:Lcom/gunes/tv/DlnaController;

    invoke-direct {p1, v0, v1, p2}, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;-><init>(Lcom/gunes/tv/PlayerFragment;Lcom/gunes/tv/DlnaController;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 31
    iget v1, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 32
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$result$1;

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;->$controller:Lcom/gunes/tv/DlnaController;

    invoke-direct {v1, v4, v2}, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$result$1;-><init>(Lcom/gunes/tv/DlnaController;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput v3, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;->label:I

    invoke-static {p1, v1, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    check-cast p1, Lkotlin/Result;

    invoke-virtual {p1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p1

    .line 36
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;->$this_showDlnaDeviceDialog:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getBtnDlna$app_release()Landroid/widget/ImageButton;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 37
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;->$this_showDlnaDeviceDialog:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;->$this_showDlnaDeviceDialog:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_4

    goto/16 :goto_4

    .line 39
    :cond_4
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;->$this_showDlnaDeviceDialog:Lcom/gunes/tv/PlayerFragment;

    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_a

    check-cast p1, Ljava/util/List;

    .line 45
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 46
    iget-object p1, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;->$this_showDlnaDeviceDialog:Lcom/gunes/tv/PlayerFragment;

    const-string v0, "DLNA cihaz bulunamadi."

    invoke-static {p1, v0}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->showErrorToast(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V

    .line 47
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 50
    :cond_5
    iget-object v0, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;->$this_showDlnaDeviceDialog:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getSelectedDlnaDevice$app_release()Lcom/gunes/tv/DlnaDevice;

    move-result-object v0

    .line 51
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 52
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/List;

    if-eqz v0, :cond_6

    .line 55
    invoke-virtual {v0}, Lcom/gunes/tv/DlnaDevice;->getFriendlyName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Aktif DLNA aktarimini durdur ("

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 58
    :cond_6
    check-cast p1, Ljava/lang/Iterable;

    .line 228
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gunes/tv/DlnaDevice;

    if-eqz v0, :cond_7

    .line 59
    invoke-virtual {v0}, Lcom/gunes/tv/DlnaDevice;->getUsn()Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    :cond_7
    move-object v5, v2

    :goto_2
    invoke-virtual {v4}, Lcom/gunes/tv/DlnaDevice;->getUsn()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    const-string v5, " [Bagli]"

    goto :goto_3

    :cond_8
    const-string v5, ""

    .line 60
    :goto_3
    invoke-virtual {v4}, Lcom/gunes/tv/DlnaDevice;->getFriendlyName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 61
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 64
    :cond_9
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;->$this_showDlnaDeviceDialog:Lcom/gunes/tv/PlayerFragment;

    invoke-virtual {v4}, Lcom/gunes/tv/PlayerFragment;->requireContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {p1, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 65
    sget v4, Lcom/gunes/tv/R$string;->dialog_dlna_select_device_title:I

    invoke-virtual {p1, v4}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 66
    check-cast v1, Ljava/util/Collection;

    const/4 v4, 0x0

    .line 231
    new-array v4, v4, [Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/CharSequence;

    .line 66
    iget-object v4, p0, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1;->$this_showDlnaDeviceDialog:Lcom/gunes/tv/PlayerFragment;

    new-instance v5, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$$ExternalSyntheticLambda0;

    invoke-direct {v5, v0, v4, v3}, Lcom/gunes/tv/PlayerFragmentDlnaKt$showDlnaDeviceDialog$1$$ExternalSyntheticLambda0;-><init>(Lcom/gunes/tv/DlnaDevice;Lcom/gunes/tv/PlayerFragment;Ljava/util/List;)V

    invoke-virtual {p1, v1, v5}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 76
    sget v0, Lcom/gunes/tv/R$string;->common_cancel:I

    invoke-virtual {p1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 77
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 78
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 40
    :cond_a
    invoke-virtual {v0}, Lcom/gunes/tv/PlayerFragment;->getTAG_PLAYER$app_release()Ljava/lang/String;

    move-result-object p1

    const-string v2, "DLNA discovery hatasi"

    invoke-static {p1, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 41
    const-string p1, "DLNA cihaz aramasi basarisiz."

    invoke-static {v0, p1}, Lcom/gunes/tv/PlayerFragmentPlaybackStateKt;->showErrorToast(Lcom/gunes/tv/PlayerFragment;Ljava/lang/String;)V

    .line 42
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 37
    :cond_b
    :goto_4
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
