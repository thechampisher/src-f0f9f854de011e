.class public final synthetic Landroidx/media3/session/MediaSessionImpl$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroidx/media3/session/MediaSessionImpl;

.field public final synthetic f$1:Landroidx/media3/session/MediaSession$ControllerInfo;

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroidx/media3/session/SessionCommand;

.field public final synthetic f$4:Landroid/os/Bundle;

.field public final synthetic f$5:Landroid/os/Bundle;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/session/MediaSessionImpl;Landroidx/media3/session/MediaSession$ControllerInfo;ILandroidx/media3/session/SessionCommand;Landroid/os/Bundle;Landroid/os/Bundle;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/session/MediaSessionImpl$$ExternalSyntheticLambda34;->f$0:Landroidx/media3/session/MediaSessionImpl;

    iput-object p2, p0, Landroidx/media3/session/MediaSessionImpl$$ExternalSyntheticLambda34;->f$1:Landroidx/media3/session/MediaSession$ControllerInfo;

    iput p3, p0, Landroidx/media3/session/MediaSessionImpl$$ExternalSyntheticLambda34;->f$2:I

    iput-object p4, p0, Landroidx/media3/session/MediaSessionImpl$$ExternalSyntheticLambda34;->f$3:Landroidx/media3/session/SessionCommand;

    iput-object p5, p0, Landroidx/media3/session/MediaSessionImpl$$ExternalSyntheticLambda34;->f$4:Landroid/os/Bundle;

    iput-object p6, p0, Landroidx/media3/session/MediaSessionImpl$$ExternalSyntheticLambda34;->f$5:Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Landroidx/media3/session/MediaSessionImpl$$ExternalSyntheticLambda34;->f$0:Landroidx/media3/session/MediaSessionImpl;

    iget-object v1, p0, Landroidx/media3/session/MediaSessionImpl$$ExternalSyntheticLambda34;->f$1:Landroidx/media3/session/MediaSession$ControllerInfo;

    iget v2, p0, Landroidx/media3/session/MediaSessionImpl$$ExternalSyntheticLambda34;->f$2:I

    iget-object v3, p0, Landroidx/media3/session/MediaSessionImpl$$ExternalSyntheticLambda34;->f$3:Landroidx/media3/session/SessionCommand;

    iget-object v4, p0, Landroidx/media3/session/MediaSessionImpl$$ExternalSyntheticLambda34;->f$4:Landroid/os/Bundle;

    iget-object v5, p0, Landroidx/media3/session/MediaSessionImpl$$ExternalSyntheticLambda34;->f$5:Landroid/os/Bundle;

    invoke-virtual/range {v0 .. v5}, Landroidx/media3/session/MediaSessionImpl;->lambda$sendCustomCommandProgressUpdate$26$androidx-media3-session-MediaSessionImpl(Landroidx/media3/session/MediaSession$ControllerInfo;ILandroidx/media3/session/SessionCommand;Landroid/os/Bundle;Landroid/os/Bundle;)V

    return-void
.end method
