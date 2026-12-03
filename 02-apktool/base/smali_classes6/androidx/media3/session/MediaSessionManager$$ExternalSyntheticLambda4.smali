.class public final synthetic Landroidx/media3/session/MediaSessionManager$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Landroidx/media3/session/MediaSessionManager$OnActiveSessionsChangedListener;

.field public final synthetic f$3:Ljava/util/concurrent/Executor;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Landroid/content/Context;Landroidx/media3/session/MediaSessionManager$OnActiveSessionsChangedListener;Ljava/util/concurrent/Executor;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/session/MediaSessionManager$$ExternalSyntheticLambda4;->f$0:Ljava/lang/String;

    iput-object p2, p0, Landroidx/media3/session/MediaSessionManager$$ExternalSyntheticLambda4;->f$1:Landroid/content/Context;

    iput-object p3, p0, Landroidx/media3/session/MediaSessionManager$$ExternalSyntheticLambda4;->f$2:Landroidx/media3/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iput-object p4, p0, Landroidx/media3/session/MediaSessionManager$$ExternalSyntheticLambda4;->f$3:Ljava/util/concurrent/Executor;

    return-void
.end method


# virtual methods
.method public final onActiveSessionsChanged(Ljava/util/List;)V
    .locals 4

    .line 0
    iget-object v0, p0, Landroidx/media3/session/MediaSessionManager$$ExternalSyntheticLambda4;->f$0:Ljava/lang/String;

    iget-object v1, p0, Landroidx/media3/session/MediaSessionManager$$ExternalSyntheticLambda4;->f$1:Landroid/content/Context;

    iget-object v2, p0, Landroidx/media3/session/MediaSessionManager$$ExternalSyntheticLambda4;->f$2:Landroidx/media3/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v3, p0, Landroidx/media3/session/MediaSessionManager$$ExternalSyntheticLambda4;->f$3:Ljava/util/concurrent/Executor;

    invoke-static {v0, v1, v2, v3, p1}, Landroidx/media3/session/MediaSessionManager;->lambda$addOnActiveSessionsChangedListener$0(Ljava/lang/String;Landroid/content/Context;Landroidx/media3/session/MediaSessionManager$OnActiveSessionsChangedListener;Ljava/util/concurrent/Executor;Ljava/util/List;)V

    return-void
.end method
