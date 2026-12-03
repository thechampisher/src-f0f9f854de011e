.class final Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityDeepLink.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "com.gunes.tv.MainActivityDeepLinkKt$handleVodDeepLink$1$1"
    f = "MainActivityDeepLink.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $sourceId:I

.field final synthetic $startMs:J

.field final synthetic $streamId:Ljava/lang/String;

.field final synthetic $this_handleVodDeepLink:Lcom/gunes/tv/MainActivity;

.field final synthetic $vodItem:Lcom/gunes/tv/VodItem;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/VodItem;Lcom/gunes/tv/MainActivity;ILjava/lang/String;JLkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/VodItem;",
            "Lcom/gunes/tv/MainActivity;",
            "I",
            "Ljava/lang/String;",
            "J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;->$vodItem:Lcom/gunes/tv/VodItem;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;->$this_handleVodDeepLink:Lcom/gunes/tv/MainActivity;

    iput p3, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;->$sourceId:I

    iput-object p4, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;->$streamId:Ljava/lang/String;

    iput-wide p5, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;->$startMs:J

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance v0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;->$vodItem:Lcom/gunes/tv/VodItem;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;->$this_handleVodDeepLink:Lcom/gunes/tv/MainActivity;

    iget v3, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;->$sourceId:I

    iget-object v4, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;->$streamId:Ljava/lang/String;

    iget-wide v5, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;->$startMs:J

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;-><init>(Lcom/gunes/tv/VodItem;Lcom/gunes/tv/MainActivity;ILjava/lang/String;JLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 367
    iget v1, v0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;->label:I

    if-nez v1, :cond_1

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 368
    iget-object v1, v0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;->$vodItem:Lcom/gunes/tv/VodItem;

    if-nez v1, :cond_0

    .line 370
    iget-object v1, v0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;->$this_handleVodDeepLink:Lcom/gunes/tv/MainActivity;

    move-object v2, v1

    check-cast v2, Landroid/content/Context;

    .line 371
    sget v3, Lcom/gunes/tv/R$string;->toast_content_not_found_source_must_be_loaded:I

    invoke-virtual {v1, v3}, Lcom/gunes/tv/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v3, 0x1

    .line 369
    invoke-static {v2, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    .line 373
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 374
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 376
    :cond_0
    sget-object v2, Lcom/gunes/tv/PlayerFragment;->Companion:Lcom/gunes/tv/PlayerFragment$Companion;

    .line 377
    iget v3, v0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;->$sourceId:I

    .line 378
    iget-object v4, v0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;->$streamId:Ljava/lang/String;

    .line 379
    iget-wide v5, v0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;->$startMs:J

    const/16 v15, 0x7f8

    const/16 v16, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    .line 376
    invoke-static/range {v2 .. v16}, Lcom/gunes/tv/PlayerFragment$Companion;->newInstanceForVod$default(Lcom/gunes/tv/PlayerFragment$Companion;ILjava/lang/String;JLjava/lang/Integer;Ljava/lang/String;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/PlayerFragment;

    move-result-object v1

    .line 381
    iget-object v2, v0, Lcom/gunes/tv/MainActivityDeepLinkKt$handleVodDeepLink$1$1;->$this_handleVodDeepLink:Lcom/gunes/tv/MainActivity;

    invoke-virtual {v2}, Lcom/gunes/tv/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v2

    .line 382
    sget v3, Lcom/gunes/tv/R$id;->main_content:I

    check-cast v1, Landroidx/fragment/app/Fragment;

    invoke-virtual {v2, v3, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    const/4 v2, 0x0

    .line 383
    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    .line 384
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    .line 385
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 367
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
