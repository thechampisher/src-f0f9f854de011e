.class final Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivityDeepLink.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2$WhenMappings;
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
    value = "SMAP\nMainActivityDeepLink.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivityDeepLink.kt\ncom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,425:1\n360#2,7:426\n*S KotlinDebug\n*F\n+ 1 MainActivityDeepLink.kt\ncom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2\n*L\n197#1:426,7\n*E\n"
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
    c = "com.gunes.tv.MainActivityDeepLinkKt$importExternalSource$1$2"
    f = "MainActivityDeepLink.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
    v = 0x1
.end annotation


# instance fields
.field final synthetic $destination:Lcom/gunes/tv/ExternalSourceDestination;

.field final synthetic $isFileSource:Z

.field final synthetic $kind:Lcom/gunes/tv/ExternalOpenKind;

.field final synthetic $sourceName:Ljava/lang/String;

.field final synthetic $storedPath:Ljava/lang/String;

.field final synthetic $this_importExternalSource:Lcom/gunes/tv/MainActivity;

.field label:I


# direct methods
.method constructor <init>(Lcom/gunes/tv/ExternalSourceDestination;Lcom/gunes/tv/ExternalOpenKind;Ljava/lang/String;Ljava/lang/String;ZLcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gunes/tv/ExternalSourceDestination;",
            "Lcom/gunes/tv/ExternalOpenKind;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Lcom/gunes/tv/MainActivity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$destination:Lcom/gunes/tv/ExternalSourceDestination;

    iput-object p2, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$kind:Lcom/gunes/tv/ExternalOpenKind;

    iput-object p3, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$sourceName:Ljava/lang/String;

    iput-object p4, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$storedPath:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$isFileSource:Z

    iput-object p6, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$this_importExternalSource:Lcom/gunes/tv/MainActivity;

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

    new-instance v0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$destination:Lcom/gunes/tv/ExternalSourceDestination;

    iget-object v2, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$kind:Lcom/gunes/tv/ExternalOpenKind;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$sourceName:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$storedPath:Ljava/lang/String;

    iget-boolean v5, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$isFileSource:Z

    iget-object v6, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$this_importExternalSource:Lcom/gunes/tv/MainActivity;

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;-><init>(Lcom/gunes/tv/ExternalSourceDestination;Lcom/gunes/tv/ExternalOpenKind;Ljava/lang/String;Ljava/lang/String;ZLcom/gunes/tv/MainActivity;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 184
    iget v0, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->label:I

    if-nez v0, :cond_8

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 185
    iget-object p1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$destination:Lcom/gunes/tv/ExternalSourceDestination;

    invoke-virtual {p1}, Lcom/gunes/tv/ExternalSourceDestination;->getProviderSource()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 186
    :cond_0
    iget-object v0, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$kind:Lcom/gunes/tv/ExternalOpenKind;

    sget-object v1, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Lcom/gunes/tv/ExternalOpenKind;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 187
    new-instance v0, Lcom/gunes/tv/Provider$Service;

    .line 188
    new-instance v2, Lcom/gunes/tv/ServiceProvider;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$sourceName:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$storedPath:Ljava/lang/String;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/16 v11, 0xfc

    const/4 v12, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v2 .. v12}, Lcom/gunes/tv/ServiceProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 187
    invoke-direct {v0, v2, p1}, Lcom/gunes/tv/Provider$Service;-><init>(Lcom/gunes/tv/ServiceProvider;Ljava/lang/String;)V

    check-cast v0, Lcom/gunes/tv/Provider;

    goto :goto_0

    .line 191
    :cond_1
    new-instance v0, Lcom/gunes/tv/Provider$M3u8;

    .line 192
    new-instance v2, Lcom/gunes/tv/M3u8Provider;

    iget-object v3, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$sourceName:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$storedPath:Ljava/lang/String;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-boolean v5, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$isFileSource:Z

    const/16 v12, 0x1f8

    const/4 v13, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v2 .. v13}, Lcom/gunes/tv/M3u8Provider;-><init>(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 191
    invoke-direct {v0, v2, p1}, Lcom/gunes/tv/Provider$M3u8;-><init>(Lcom/gunes/tv/M3u8Provider;Ljava/lang/String;)V

    check-cast v0, Lcom/gunes/tv/Provider;

    .line 197
    :goto_0
    iget-object p1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$this_importExternalSource:Lcom/gunes/tv/MainActivity;

    invoke-virtual {p1}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object p1

    iget-object v2, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$storedPath:Ljava/lang/String;

    .line 427
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v3, 0x0

    move v4, v3

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, -0x1

    if-eqz v5, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 428
    check-cast v5, Lcom/gunes/tv/Provider;

    .line 199
    instance-of v7, v5, Lcom/gunes/tv/Provider$Service;

    if-eqz v7, :cond_2

    check-cast v5, Lcom/gunes/tv/Provider$Service;

    invoke-virtual {v5}, Lcom/gunes/tv/Provider$Service;->getServiceProvider()Lcom/gunes/tv/ServiceProvider;

    move-result-object v5

    invoke-virtual {v5}, Lcom/gunes/tv/ServiceProvider;->getUrl()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v2, v1}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    goto :goto_2

    .line 200
    :cond_2
    instance-of v7, v5, Lcom/gunes/tv/Provider$M3u8;

    if-eqz v7, :cond_3

    check-cast v5, Lcom/gunes/tv/Provider$M3u8;

    invoke-virtual {v5}, Lcom/gunes/tv/Provider$M3u8;->getM3u8Provider()Lcom/gunes/tv/M3u8Provider;

    move-result-object v5

    invoke-virtual {v5}, Lcom/gunes/tv/M3u8Provider;->getSource()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v2, v1}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    goto :goto_2

    .line 201
    :cond_3
    instance-of v7, v5, Lcom/gunes/tv/Provider$MediaHub;

    if-eqz v7, :cond_4

    check-cast v5, Lcom/gunes/tv/Provider$MediaHub;

    invoke-virtual {v5}, Lcom/gunes/tv/Provider$MediaHub;->getMediaHubProvider()Lcom/gunes/tv/MediaHubProvider;

    move-result-object v5

    invoke-virtual {v5}, Lcom/gunes/tv/MediaHubProvider;->getServerUrl()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v2, v1}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    goto :goto_2

    :cond_4
    move v5, v3

    :goto_2
    if-eqz v5, :cond_5

    goto :goto_3

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_6
    move v4, v6

    :goto_3
    if-eq v4, v6, :cond_7

    .line 206
    iget-object p1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$this_importExternalSource:Lcom/gunes/tv/MainActivity;

    invoke-virtual {p1}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v4, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 208
    :cond_7
    iget-object p1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$this_importExternalSource:Lcom/gunes/tv/MainActivity;

    invoke-virtual {p1}, Lcom/gunes/tv/MainActivity;->getProviders()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    .line 211
    :goto_4
    iget-object p1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$this_importExternalSource:Lcom/gunes/tv/MainActivity;

    invoke-static {p1}, Lcom/gunes/tv/MainActivityProviderRepoKt;->saveProviders(Lcom/gunes/tv/MainActivity;)V

    .line 212
    iget-object p1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$this_importExternalSource:Lcom/gunes/tv/MainActivity;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$destination:Lcom/gunes/tv/ExternalSourceDestination;

    invoke-static {p1, v0}, Lcom/gunes/tv/MainActivityDeepLinkKt;->access$showImportedSourceSection(Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/ExternalSourceDestination;)V

    .line 213
    iget-object p1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$this_importExternalSource:Lcom/gunes/tv/MainActivity;

    iget-object v0, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$sourceName:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/MainActivityDeepLinkKt$importExternalSource$1$2;->$destination:Lcom/gunes/tv/ExternalSourceDestination;

    invoke-static {p1, v0, v1}, Lcom/gunes/tv/MainActivityDeepLinkKt;->access$showExternalImportToast(Lcom/gunes/tv/MainActivity;Ljava/lang/String;Lcom/gunes/tv/ExternalSourceDestination;)V

    .line 214
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 184
    :cond_8
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
