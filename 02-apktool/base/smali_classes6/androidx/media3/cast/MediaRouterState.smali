.class public final Landroidx/media3/cast/MediaRouterState;
.super Ljava/lang/Object;
.source "MediaRouterState.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/cast/MediaRouterState$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMediaRouterState.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MediaRouterState.kt\nandroidx/media3/cast/MediaRouterState\n+ 2 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n+ 3 SnapshotIntState.kt\nandroidx/compose/runtime/SnapshotIntStateKt__SnapshotIntStateKt\n*L\n1#1,93:1\n85#2:94\n117#2,2:95\n78#3:97\n111#3,2:98\n*S KotlinDebug\n*F\n+ 1 MediaRouterState.kt\nandroidx/media3/cast/MediaRouterState\n*L\n59#1:94\n59#1:95,2\n62#1:97\n62#1:98,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0006\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0010\u0001\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008\u0001\u0018\u0000 %2\u00020\u0001:\u0001%B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u000e\u0010 \u001a\u00020!H\u0086@\u00a2\u0006\u0002\u0010\"J\u0008\u0010#\u001a\u00020$H\u0002R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u000c\u001a\u00020\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR+\u0010\u0012\u001a\u00020\u00112\u0006\u0010\u0010\u001a\u00020\u00118F@BX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u0016\u0010\u0017\u001a\u0004\u0008\u0012\u0010\u0013\"\u0004\u0008\u0014\u0010\u0015R+\u0010\u0019\u001a\u00020\u00182\u0006\u0010\u0010\u001a\u00020\u00188F@BX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u001e\u0010\u001f\u001a\u0004\u0008\u001a\u0010\u001b\"\u0004\u0008\u001c\u0010\u001d\u00a8\u0006&"
    }
    d2 = {
        "Landroidx/media3/cast/MediaRouterState;",
        "",
        "context",
        "Landroid/content/Context;",
        "selector",
        "Landroidx/mediarouter/media/MediaRouteSelector;",
        "<init>",
        "(Landroid/content/Context;Landroidx/mediarouter/media/MediaRouteSelector;)V",
        "getContext",
        "()Landroid/content/Context;",
        "getSelector",
        "()Landroidx/mediarouter/media/MediaRouteSelector;",
        "mediaRouter",
        "Landroidx/mediarouter/media/MediaRouter;",
        "getMediaRouter",
        "()Landroidx/mediarouter/media/MediaRouter;",
        "<set-?>",
        "",
        "isConnectedToRemote",
        "()Z",
        "setConnectedToRemote",
        "(Z)V",
        "isConnectedToRemote$delegate",
        "Landroidx/compose/runtime/MutableState;",
        "",
        "connectionState",
        "getConnectionState",
        "()I",
        "setConnectionState",
        "(I)V",
        "connectionState$delegate",
        "Landroidx/compose/runtime/MutableIntState;",
        "observe",
        "",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "updateMediaRouteState",
        "",
        "Companion",
        "lib-cast"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field public static final Companion:Landroidx/media3/cast/MediaRouterState$Companion;


# instance fields
.field private final connectionState$delegate:Landroidx/compose/runtime/MutableIntState;

.field private final context:Landroid/content/Context;

.field private final isConnectedToRemote$delegate:Landroidx/compose/runtime/MutableState;

.field private final mediaRouter:Landroidx/mediarouter/media/MediaRouter;

.field private final selector:Landroidx/mediarouter/media/MediaRouteSelector;


# direct methods
.method public static synthetic $r8$lambda$Gcq8uKpDzb9wtpVeyjVtWRh5INc(Landroidx/media3/cast/MediaRouterState;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Landroidx/media3/cast/MediaRouterState;->observe$lambda$0(Landroidx/media3/cast/MediaRouterState;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroidx/media3/cast/MediaRouterState$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroidx/media3/cast/MediaRouterState$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Landroidx/media3/cast/MediaRouterState;->Companion:Landroidx/media3/cast/MediaRouterState$Companion;

    const/16 v0, 0x8

    sput v0, Landroidx/media3/cast/MediaRouterState;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/mediarouter/media/MediaRouteSelector;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "selector"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/cast/MediaRouterState;->context:Landroid/content/Context;

    iput-object p2, p0, Landroidx/media3/cast/MediaRouterState;->selector:Landroidx/mediarouter/media/MediaRouteSelector;

    .line 57
    invoke-static {p1}, Landroidx/mediarouter/media/MediaRouter;->getInstance(Landroid/content/Context;)Landroidx/mediarouter/media/MediaRouter;

    move-result-object p1

    const-string p2, "getInstance(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Landroidx/media3/cast/MediaRouterState;->mediaRouter:Landroidx/mediarouter/media/MediaRouter;

    .line 59
    sget-object p2, Landroidx/media3/cast/MediaRouterState;->Companion:Landroidx/media3/cast/MediaRouterState$Companion;

    invoke-static {p2, p1}, Landroidx/media3/cast/MediaRouterState$Companion;->access$isConnectedToRemote(Landroidx/media3/cast/MediaRouterState$Companion;Landroidx/mediarouter/media/MediaRouter;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {v0, v1, v2, v1}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/cast/MediaRouterState;->isConnectedToRemote$delegate:Landroidx/compose/runtime/MutableState;

    .line 62
    invoke-virtual {p0}, Landroidx/media3/cast/MediaRouterState;->isConnectedToRemote()Z

    move-result v0

    invoke-static {p2, p1, v0}, Landroidx/media3/cast/MediaRouterState$Companion;->access$getConnectionState(Landroidx/media3/cast/MediaRouterState$Companion;Landroidx/mediarouter/media/MediaRouter;Z)I

    move-result p1

    invoke-static {p1}, Landroidx/compose/runtime/SnapshotIntStateKt;->mutableIntStateOf(I)Landroidx/compose/runtime/MutableIntState;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/cast/MediaRouterState;->connectionState$delegate:Landroidx/compose/runtime/MutableIntState;

    return-void
.end method

.method private static final observe$lambda$0(Landroidx/media3/cast/MediaRouterState;)Lkotlin/Unit;
    .locals 0

    .line 73
    invoke-direct {p0}, Landroidx/media3/cast/MediaRouterState;->updateMediaRouteState()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final setConnectedToRemote(Z)V
    .locals 1

    .line 59
    iget-object v0, p0, Landroidx/media3/cast/MediaRouterState;->isConnectedToRemote$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 95
    invoke-interface {v0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method private final setConnectionState(I)V
    .locals 1

    .line 62
    iget-object v0, p0, Landroidx/media3/cast/MediaRouterState;->connectionState$delegate:Landroidx/compose/runtime/MutableIntState;

    .line 98
    invoke-interface {v0, p1}, Landroidx/compose/runtime/MutableIntState;->setIntValue(I)V

    return-void
.end method

.method private final updateMediaRouteState()V
    .locals 3

    .line 77
    sget-object v0, Landroidx/media3/cast/MediaRouterState;->Companion:Landroidx/media3/cast/MediaRouterState$Companion;

    iget-object v1, p0, Landroidx/media3/cast/MediaRouterState;->mediaRouter:Landroidx/mediarouter/media/MediaRouter;

    invoke-static {v0, v1}, Landroidx/media3/cast/MediaRouterState$Companion;->access$isConnectedToRemote(Landroidx/media3/cast/MediaRouterState$Companion;Landroidx/mediarouter/media/MediaRouter;)Z

    move-result v1

    invoke-direct {p0, v1}, Landroidx/media3/cast/MediaRouterState;->setConnectedToRemote(Z)V

    .line 78
    iget-object v1, p0, Landroidx/media3/cast/MediaRouterState;->mediaRouter:Landroidx/mediarouter/media/MediaRouter;

    invoke-virtual {p0}, Landroidx/media3/cast/MediaRouterState;->isConnectedToRemote()Z

    move-result v2

    invoke-static {v0, v1, v2}, Landroidx/media3/cast/MediaRouterState$Companion;->access$getConnectionState(Landroidx/media3/cast/MediaRouterState$Companion;Landroidx/mediarouter/media/MediaRouter;Z)I

    move-result v0

    invoke-direct {p0, v0}, Landroidx/media3/cast/MediaRouterState;->setConnectionState(I)V

    return-void
.end method


# virtual methods
.method public final getConnectionState()I
    .locals 1

    .line 62
    iget-object v0, p0, Landroidx/media3/cast/MediaRouterState;->connectionState$delegate:Landroidx/compose/runtime/MutableIntState;

    check-cast v0, Landroidx/compose/runtime/IntState;

    .line 97
    invoke-interface {v0}, Landroidx/compose/runtime/IntState;->getIntValue()I

    move-result v0

    return v0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 1

    .line 56
    iget-object v0, p0, Landroidx/media3/cast/MediaRouterState;->context:Landroid/content/Context;

    return-object v0
.end method

.method public final getMediaRouter()Landroidx/mediarouter/media/MediaRouter;
    .locals 1

    .line 57
    iget-object v0, p0, Landroidx/media3/cast/MediaRouterState;->mediaRouter:Landroidx/mediarouter/media/MediaRouter;

    return-object v0
.end method

.method public final getSelector()Landroidx/mediarouter/media/MediaRouteSelector;
    .locals 1

    .line 56
    iget-object v0, p0, Landroidx/media3/cast/MediaRouterState;->selector:Landroidx/mediarouter/media/MediaRouteSelector;

    return-object v0
.end method

.method public final isConnectedToRemote()Z
    .locals 1

    .line 59
    iget-object v0, p0, Landroidx/media3/cast/MediaRouterState;->isConnectedToRemote$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .line 94
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public final observe(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p1, Landroidx/media3/cast/MediaRouterState$observe$1;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Landroidx/media3/cast/MediaRouterState$observe$1;

    iget v1, v0, Landroidx/media3/cast/MediaRouterState$observe$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p1, v0, Landroidx/media3/cast/MediaRouterState$observe$1;->label:I

    sub-int/2addr p1, v2

    iput p1, v0, Landroidx/media3/cast/MediaRouterState$observe$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Landroidx/media3/cast/MediaRouterState$observe$1;

    invoke-direct {v0, p0, p1}, Landroidx/media3/cast/MediaRouterState$observe$1;-><init>(Landroidx/media3/cast/MediaRouterState;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Landroidx/media3/cast/MediaRouterState$observe$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 71
    iget v2, v0, Landroidx/media3/cast/MediaRouterState$observe$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-eq v2, v3, :cond_1

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 72
    invoke-direct {p0}, Landroidx/media3/cast/MediaRouterState;->updateMediaRouteState()V

    .line 73
    iget-object p1, p0, Landroidx/media3/cast/MediaRouterState;->mediaRouter:Landroidx/mediarouter/media/MediaRouter;

    iget-object v2, p0, Landroidx/media3/cast/MediaRouterState;->selector:Landroidx/mediarouter/media/MediaRouteSelector;

    new-instance v4, Landroidx/media3/cast/MediaRouterState$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0}, Landroidx/media3/cast/MediaRouterState$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/cast/MediaRouterState;)V

    iput v3, v0, Landroidx/media3/cast/MediaRouterState$observe$1;->label:I

    invoke-static {p1, v2, v4, v0}, Landroidx/media3/cast/MediaRouterCallbackKt;->observeCallback(Landroidx/mediarouter/media/MediaRouter;Landroidx/mediarouter/media/MediaRouteSelector;Lkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    new-instance p1, Lkotlin/KotlinNothingValueException;

    invoke-direct {p1}, Lkotlin/KotlinNothingValueException;-><init>()V

    throw p1
.end method
