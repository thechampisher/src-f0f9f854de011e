.class public final Landroidx/media3/cast/MediaRouterState$Companion;
.super Ljava/lang/Object;
.source "MediaRouterState.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/cast/MediaRouterState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0002J\u0018\u0010\u0008\u001a\u00020\t2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0004\u001a\u00020\u0005H\u0002\u00a8\u0006\n"
    }
    d2 = {
        "Landroidx/media3/cast/MediaRouterState$Companion;",
        "",
        "<init>",
        "()V",
        "isConnectedToRemote",
        "",
        "mediaRouter",
        "Landroidx/mediarouter/media/MediaRouter;",
        "getConnectionState",
        "",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Landroidx/media3/cast/MediaRouterState$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$getConnectionState(Landroidx/media3/cast/MediaRouterState$Companion;Landroidx/mediarouter/media/MediaRouter;Z)I
    .locals 0

    .line 81
    invoke-direct {p0, p1, p2}, Landroidx/media3/cast/MediaRouterState$Companion;->getConnectionState(Landroidx/mediarouter/media/MediaRouter;Z)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$isConnectedToRemote(Landroidx/media3/cast/MediaRouterState$Companion;Landroidx/mediarouter/media/MediaRouter;)Z
    .locals 0

    .line 81
    invoke-direct {p0, p1}, Landroidx/media3/cast/MediaRouterState$Companion;->isConnectedToRemote(Landroidx/mediarouter/media/MediaRouter;)Z

    move-result p0

    return p0
.end method

.method private final getConnectionState(Landroidx/mediarouter/media/MediaRouter;Z)I
    .locals 0

    if-eqz p2, :cond_0

    .line 87
    invoke-virtual {p1}, Landroidx/mediarouter/media/MediaRouter;->getSelectedRoute()Landroidx/mediarouter/media/MediaRouter$RouteInfo;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/mediarouter/media/MediaRouter$RouteInfo;->getConnectionState()I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private final isConnectedToRemote(Landroidx/mediarouter/media/MediaRouter;)Z
    .locals 0

    .line 83
    invoke-virtual {p1}, Landroidx/mediarouter/media/MediaRouter;->getSelectedRoute()Landroidx/mediarouter/media/MediaRouter$RouteInfo;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/mediarouter/media/MediaRouter$RouteInfo;->isSystemRoute()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method
