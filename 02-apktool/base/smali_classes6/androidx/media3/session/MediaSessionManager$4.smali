.class Landroidx/media3/session/MediaSessionManager$4;
.super Ljava/lang/Object;
.source "MediaSessionManager.java"

# interfaces
.implements Lcom/google/common/util/concurrent/FutureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/media3/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/content/Context;Ljava/lang/String;Landroidx/media3/session/MediaSessionManager$OnActiveSessionsChangedListener;Ljava/util/concurrent/Executor;Landroid/content/ComponentName;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/common/util/concurrent/FutureCallback<",
        "Ljava/util/List<",
        "Landroidx/media3/session/SessionToken;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic val$listener:Landroidx/media3/session/MediaSessionManager$OnActiveSessionsChangedListener;


# direct methods
.method constructor <init>(Landroidx/media3/session/MediaSessionManager$OnActiveSessionsChangedListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 269
    iput-object p1, p0, Landroidx/media3/session/MediaSessionManager$4;->val$listener:Landroidx/media3/session/MediaSessionManager$OnActiveSessionsChangedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Throwable;)V
    .locals 2

    .line 277
    const-string v0, "MediaSessionManager"

    const-string v1, "Failed to create session tokens"

    invoke-static {v0, v1, p1}, Landroidx/media3/common/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 269
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Landroidx/media3/session/MediaSessionManager$4;->onSuccess(Ljava/util/List;)V

    return-void
.end method

.method public onSuccess(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/session/SessionToken;",
            ">;)V"
        }
    .end annotation

    .line 272
    iget-object v0, p0, Landroidx/media3/session/MediaSessionManager$4;->val$listener:Landroidx/media3/session/MediaSessionManager$OnActiveSessionsChangedListener;

    invoke-interface {v0, p1}, Landroidx/media3/session/MediaSessionManager$OnActiveSessionsChangedListener;->onActiveSessionsChanged(Ljava/util/List;)V

    return-void
.end method
