.class public final synthetic Landroidx/media3/session/MediaSessionStub$$ExternalSyntheticLambda99;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroidx/media3/session/MediaSessionStub;

.field public final synthetic f$1:Landroid/os/IBinder;

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroidx/media3/session/SessionResult;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/session/MediaSessionStub;Landroid/os/IBinder;ILandroidx/media3/session/SessionResult;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/session/MediaSessionStub$$ExternalSyntheticLambda99;->f$0:Landroidx/media3/session/MediaSessionStub;

    iput-object p2, p0, Landroidx/media3/session/MediaSessionStub$$ExternalSyntheticLambda99;->f$1:Landroid/os/IBinder;

    iput p3, p0, Landroidx/media3/session/MediaSessionStub$$ExternalSyntheticLambda99;->f$2:I

    iput-object p4, p0, Landroidx/media3/session/MediaSessionStub$$ExternalSyntheticLambda99;->f$3:Landroidx/media3/session/SessionResult;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Landroidx/media3/session/MediaSessionStub$$ExternalSyntheticLambda99;->f$0:Landroidx/media3/session/MediaSessionStub;

    iget-object v1, p0, Landroidx/media3/session/MediaSessionStub$$ExternalSyntheticLambda99;->f$1:Landroid/os/IBinder;

    iget v2, p0, Landroidx/media3/session/MediaSessionStub$$ExternalSyntheticLambda99;->f$2:I

    iget-object v3, p0, Landroidx/media3/session/MediaSessionStub$$ExternalSyntheticLambda99;->f$3:Landroidx/media3/session/SessionResult;

    invoke-virtual {v0, v1, v2, v3}, Landroidx/media3/session/MediaSessionStub;->lambda$onControllerResult$20$androidx-media3-session-MediaSessionStub(Landroid/os/IBinder;ILandroidx/media3/session/SessionResult;)V

    return-void
.end method
