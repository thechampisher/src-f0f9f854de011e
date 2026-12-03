.class final Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "YouTubeHubFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/YouTubeHubFragment;->resolveAndSaveChannel(Ljava/lang/String;)V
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
    c = "com.gunes.tv.YouTubeHubFragment$resolveAndSaveChannel$1"
    f = "YouTubeHubFragment.kt"
    i = {}
    l = {
        0x37a
    }
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $ctx:Landroid/content/Context;

.field final synthetic $rawInput:Ljava/lang/String;

.field label:I

.field final synthetic this$0:Lcom/gunes/tv/YouTubeHubFragment;


# direct methods
.method constructor <init>(Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/Context;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/YouTubeHubFragment;",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    iput-object p2, p0, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;->$ctx:Landroid/content/Context;

    iput-object p3, p0, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;->$rawInput:Ljava/lang/String;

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

    new-instance p1, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;

    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    iget-object v1, p0, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;->$ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;->$rawInput:Ljava/lang/String;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;-><init>(Lcom/gunes/tv/YouTubeHubFragment;Landroid/content/Context;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 889
    iget v1, p0, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;->label:I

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

    .line 890
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1$resolved$1;

    iget-object v4, p0, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;->$rawInput:Ljava/lang/String;

    invoke-direct {v1, v4, v2}, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1$resolved$1;-><init>(Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput v3, p0, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;->label:I

    invoke-static {p1, v1, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    .line 889
    :cond_2
    :goto_0
    check-cast p1, Lcom/gunes/tv/YouTubeSavedChannel;

    .line 893
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    invoke-virtual {v0}, Lcom/gunes/tv/YouTubeHubFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_3

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 894
    :cond_3
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    invoke-static {v0}, Lcom/gunes/tv/YouTubeHubFragment;->access$getProgressFeed$p(Lcom/gunes/tv/YouTubeHubFragment;)Landroid/widget/ProgressBar;

    move-result-object v0

    if-nez v0, :cond_4

    const-string v0, "progressFeed"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    move-object v2, v0

    :goto_1
    const/16 v0, 0x8

    invoke-virtual {v2, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    if-eqz p1, :cond_5

    .line 896
    sget-object v0, Lcom/gunes/tv/YouTubeLibraryManager;->INSTANCE:Lcom/gunes/tv/YouTubeLibraryManager;

    iget-object v1, p0, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;->$ctx:Landroid/content/Context;

    invoke-virtual {v0, v1, p1}, Lcom/gunes/tv/YouTubeLibraryManager;->addChannel(Landroid/content/Context;Lcom/gunes/tv/YouTubeSavedChannel;)V

    .line 897
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeSavedChannel;->getChannelId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gunes/tv/YouTubeHubFragment;->access$setSelectedChannelId$p(Lcom/gunes/tv/YouTubeHubFragment;Ljava/lang/String;)V

    .line 898
    iget-object v0, p0, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;->$ctx:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/gunes/tv/YouTubeSavedChannel;->getName()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\" eklendi"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 899
    iget-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    invoke-static {p1, v3}, Lcom/gunes/tv/YouTubeHubFragment;->access$renderChannelChipsAndLoadFeed(Lcom/gunes/tv/YouTubeHubFragment;Z)V

    .line 900
    iget-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;->this$0:Lcom/gunes/tv/YouTubeHubFragment;

    invoke-static {p1, v1}, Lcom/gunes/tv/YouTubeHubFragment;->access$renderDiscoverSectionAndLoadFeed(Lcom/gunes/tv/YouTubeHubFragment;Z)V

    goto :goto_2

    .line 902
    :cond_5
    iget-object p1, p0, Lcom/gunes/tv/YouTubeHubFragment$resolveAndSaveChannel$1;->$ctx:Landroid/content/Context;

    const-string v0, "Kanal bulunamad\u0131. \u00d6rnek: @BarisOzcan veya kanal ba\u011flant\u0131s\u0131"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 904
    :goto_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
