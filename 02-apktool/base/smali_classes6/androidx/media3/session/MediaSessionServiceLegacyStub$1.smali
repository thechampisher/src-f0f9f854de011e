.class Landroidx/media3/session/MediaSessionServiceLegacyStub$1;
.super Ljava/lang/Object;
.source "MediaSessionServiceLegacyStub.java"

# interfaces
.implements Lcom/google/common/util/concurrent/FutureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/media3/session/MediaSessionServiceLegacyStub;->onGetRoot(Ljava/lang/String;ILandroid/os/Bundle;)Landroidx/media3/session/legacy/MediaBrowserServiceCompat$BrowserRoot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/common/util/concurrent/FutureCallback<",
        "Landroidx/media3/session/MediaSession$ConnectionResult;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Landroidx/media3/session/MediaSessionServiceLegacyStub;

.field final synthetic val$haveResult:Landroidx/media3/common/util/ConditionVariable;

.field final synthetic val$resultReference:Ljava/util/concurrent/atomic/AtomicReference;


# direct methods
.method constructor <init>(Landroidx/media3/session/MediaSessionServiceLegacyStub;Ljava/util/concurrent/atomic/AtomicReference;Landroidx/media3/common/util/ConditionVariable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 84
    iput-object p1, p0, Landroidx/media3/session/MediaSessionServiceLegacyStub$1;->this$0:Landroidx/media3/session/MediaSessionServiceLegacyStub;

    iput-object p2, p0, Landroidx/media3/session/MediaSessionServiceLegacyStub$1;->val$resultReference:Ljava/util/concurrent/atomic/AtomicReference;

    iput-object p3, p0, Landroidx/media3/session/MediaSessionServiceLegacyStub$1;->val$haveResult:Landroidx/media3/common/util/ConditionVariable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Throwable;)V
    .locals 1

    .line 96
    iget-object p1, p0, Landroidx/media3/session/MediaSessionServiceLegacyStub$1;->val$resultReference:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {}, Landroidx/media3/session/MediaSession$ConnectionResult;->reject()Landroidx/media3/session/MediaSession$ConnectionResult;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 97
    iget-object p1, p0, Landroidx/media3/session/MediaSessionServiceLegacyStub$1;->val$haveResult:Landroidx/media3/common/util/ConditionVariable;

    invoke-virtual {p1}, Landroidx/media3/common/util/ConditionVariable;->open()Z

    return-void
.end method

.method public onSuccess(Landroidx/media3/session/MediaSession$ConnectionResult;)V
    .locals 1

    .line 88
    iget-object v0, p0, Landroidx/media3/session/MediaSessionServiceLegacyStub$1;->val$resultReference:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 89
    iget-object p1, p0, Landroidx/media3/session/MediaSessionServiceLegacyStub$1;->val$haveResult:Landroidx/media3/common/util/ConditionVariable;

    invoke-virtual {p1}, Landroidx/media3/common/util/ConditionVariable;->open()Z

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

    .line 84
    check-cast p1, Landroidx/media3/session/MediaSession$ConnectionResult;

    invoke-virtual {p0, p1}, Landroidx/media3/session/MediaSessionServiceLegacyStub$1;->onSuccess(Landroidx/media3/session/MediaSession$ConnectionResult;)V

    return-void
.end method
