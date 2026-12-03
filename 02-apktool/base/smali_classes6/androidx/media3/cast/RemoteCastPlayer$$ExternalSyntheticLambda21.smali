.class public final synthetic Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroidx/media3/common/util/ListenerSet$Event;


# instance fields
.field public final synthetic f$0:Landroidx/media3/cast/RemoteCastPlayer;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/cast/RemoteCastPlayer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda21;->f$0:Landroidx/media3/cast/RemoteCastPlayer;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Landroidx/media3/cast/RemoteCastPlayer$$ExternalSyntheticLambda21;->f$0:Landroidx/media3/cast/RemoteCastPlayer;

    check-cast p1, Landroidx/media3/common/Player$Listener;

    invoke-virtual {v0, p1}, Landroidx/media3/cast/RemoteCastPlayer;->lambda$updateAvailableCommandsAndNotifyIfChanged$11$androidx-media3-cast-RemoteCastPlayer(Landroidx/media3/common/Player$Listener;)V

    return-void
.end method
