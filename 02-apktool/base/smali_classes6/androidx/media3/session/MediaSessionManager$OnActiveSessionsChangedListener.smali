.class public interface abstract Landroidx/media3/session/MediaSessionManager$OnActiveSessionsChangedListener;
.super Ljava/lang/Object;
.source "MediaSessionManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/session/MediaSessionManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnActiveSessionsChangedListener"
.end annotation


# virtual methods
.method public abstract onActiveSessionsChanged(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/session/SessionToken;",
            ">;)V"
        }
    .end annotation
.end method
