.class Landroidx/media3/session/MediaSessionManager$2;
.super Ljava/lang/Object;
.source "MediaSessionManager.java"

# interfaces
.implements Lcom/google/common/base/Supplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/session/MediaSessionManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/common/base/Supplier<",
        "Ljava/lang/reflect/Method;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic get()Ljava/lang/Object;
    .locals 1

    .line 98
    invoke-virtual {p0}, Landroidx/media3/session/MediaSessionManager$2;->get()Ljava/lang/reflect/Method;

    move-result-object v0

    return-object v0
.end method

.method public get()Ljava/lang/reflect/Method;
    .locals 6

    .line 101
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x25

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return-object v2

    .line 105
    :cond_0
    :try_start_0
    const-class v0, Landroid/media/session/MediaSessionManager;

    const-string v1, "addOnActiveSessionsForPackageChangedListener"

    const-class v3, Ljava/lang/String;

    const-class v4, Ljava/util/concurrent/Executor;

    const-class v5, Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    filled-new-array {v3, v4, v5}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 112
    const-string v1, "MediaSessionManager"

    const-string v3, "Failed to resolve addOnActiveSessionsForPackageChangedListener method"

    invoke-static {v1, v3, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v2
.end method
