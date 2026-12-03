.class public final synthetic Landroidx/media3/session/MediaSessionStub$$ExternalSyntheticLambda64;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroidx/media3/session/MediaSessionStub;

.field public final synthetic f$1:Landroid/os/IBinder;

.field public final synthetic f$2:Landroidx/media3/session/MediaSessionStub$PlayerCommandTask;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/session/MediaSessionStub;Landroid/os/IBinder;Landroidx/media3/session/MediaSessionStub$PlayerCommandTask;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/session/MediaSessionStub$$ExternalSyntheticLambda64;->f$0:Landroidx/media3/session/MediaSessionStub;

    iput-object p2, p0, Landroidx/media3/session/MediaSessionStub$$ExternalSyntheticLambda64;->f$1:Landroid/os/IBinder;

    iput-object p3, p0, Landroidx/media3/session/MediaSessionStub$$ExternalSyntheticLambda64;->f$2:Landroidx/media3/session/MediaSessionStub$PlayerCommandTask;

    iput p4, p0, Landroidx/media3/session/MediaSessionStub$$ExternalSyntheticLambda64;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Landroidx/media3/session/MediaSessionStub$$ExternalSyntheticLambda64;->f$0:Landroidx/media3/session/MediaSessionStub;

    iget-object v1, p0, Landroidx/media3/session/MediaSessionStub$$ExternalSyntheticLambda64;->f$1:Landroid/os/IBinder;

    iget-object v2, p0, Landroidx/media3/session/MediaSessionStub$$ExternalSyntheticLambda64;->f$2:Landroidx/media3/session/MediaSessionStub$PlayerCommandTask;

    iget v3, p0, Landroidx/media3/session/MediaSessionStub$$ExternalSyntheticLambda64;->f$3:I

    invoke-virtual {v0, v1, v2, v3}, Landroidx/media3/session/MediaSessionStub;->lambda$dispatchPlayerCommand$14$androidx-media3-session-MediaSessionStub(Landroid/os/IBinder;Landroidx/media3/session/MediaSessionStub$PlayerCommandTask;I)V

    return-void
.end method
