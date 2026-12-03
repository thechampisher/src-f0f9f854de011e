.class final Landroidx/media3/session/MediaSessionManager$ListenerWrapper;
.super Ljava/lang/Object;
.source "MediaSessionManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/session/MediaSessionManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ListenerWrapper"
.end annotation


# instance fields
.field private final isPackageSpecific:Z

.field private final platformListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;


# direct methods
.method private constructor <init>(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Z)V
    .locals 0

    .line 488
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 489
    iput-object p1, p0, Landroidx/media3/session/MediaSessionManager$ListenerWrapper;->platformListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 490
    iput-boolean p2, p0, Landroidx/media3/session/MediaSessionManager$ListenerWrapper;->isPackageSpecific:Z

    return-void
.end method

.method synthetic constructor <init>(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;ZLandroidx/media3/session/MediaSessionManager$1;)V
    .locals 0

    .line 481
    invoke-direct {p0, p1, p2}, Landroidx/media3/session/MediaSessionManager$ListenerWrapper;-><init>(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Z)V

    return-void
.end method

.method static synthetic access$100(Landroidx/media3/session/MediaSessionManager$ListenerWrapper;)Z
    .locals 0

    .line 481
    iget-boolean p0, p0, Landroidx/media3/session/MediaSessionManager$ListenerWrapper;->isPackageSpecific:Z

    return p0
.end method

.method static synthetic access$200(Landroidx/media3/session/MediaSessionManager$ListenerWrapper;)Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;
    .locals 0

    .line 481
    iget-object p0, p0, Landroidx/media3/session/MediaSessionManager$ListenerWrapper;->platformListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    return-object p0
.end method
