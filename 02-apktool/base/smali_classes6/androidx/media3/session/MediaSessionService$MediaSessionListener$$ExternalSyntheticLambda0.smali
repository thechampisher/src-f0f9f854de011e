.class public final synthetic Landroidx/media3/session/MediaSessionService$MediaSessionListener$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/common/util/concurrent/AsyncCallable;


# instance fields
.field public final synthetic f$0:Landroidx/media3/session/MediaSessionService$MediaSessionListener;

.field public final synthetic f$1:Landroidx/media3/session/MediaSession;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/session/MediaSessionService$MediaSessionListener;Landroidx/media3/session/MediaSession;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/session/MediaSessionService$MediaSessionListener$$ExternalSyntheticLambda0;->f$0:Landroidx/media3/session/MediaSessionService$MediaSessionListener;

    iput-object p2, p0, Landroidx/media3/session/MediaSessionService$MediaSessionListener$$ExternalSyntheticLambda0;->f$1:Landroidx/media3/session/MediaSession;

    return-void
.end method


# virtual methods
.method public final call()Lcom/google/common/util/concurrent/ListenableFuture;
    .locals 2

    .line 0
    iget-object v0, p0, Landroidx/media3/session/MediaSessionService$MediaSessionListener$$ExternalSyntheticLambda0;->f$0:Landroidx/media3/session/MediaSessionService$MediaSessionListener;

    iget-object v1, p0, Landroidx/media3/session/MediaSessionService$MediaSessionListener$$ExternalSyntheticLambda0;->f$1:Landroidx/media3/session/MediaSession;

    invoke-virtual {v0, v1}, Landroidx/media3/session/MediaSessionService$MediaSessionListener;->lambda$onPlayRequested$0$androidx-media3-session-MediaSessionService$MediaSessionListener(Landroidx/media3/session/MediaSession;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    return-object v0
.end method
