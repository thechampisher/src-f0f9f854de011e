.class public Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;
.super Ljava/lang/Object;
.source "GeckoHLSResourceWrapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper$Callbacks;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "GeckoHLSResourceWrapper"


# instance fields
.field private mDestroy:Z

.field private mPlayer:Lorg/mozilla/gecko/media/BaseHlsPlayer;


# direct methods
.method private constructor <init>(Ljava/lang/String;Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;)V
    .locals 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 15
    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->mPlayer:Lorg/mozilla/gecko/media/BaseHlsPlayer;

    const/4 v0, 0x0

    .line 16
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->mDestroy:Z

    if-eqz p2, :cond_0

    const/4 v0, 0x1

    .line 43
    :cond_0
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->assertTrue(Z)V

    .line 45
    invoke-static {}, Lorg/mozilla/gecko/media/GeckoPlayerFactory;->getPlayer()Lorg/mozilla/gecko/media/BaseHlsPlayer;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->mPlayer:Lorg/mozilla/gecko/media/BaseHlsPlayer;

    .line 47
    :try_start_0
    invoke-interface {v0, p1, p2}, Lorg/mozilla/gecko/media/BaseHlsPlayer;->init(Ljava/lang/String;Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 49
    const-string v0, "GeckoHLSResourceWrapper"

    const-string v1, "Failed to create GeckoHlsResourceWrapper !"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 50
    sget-object p1, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->UNKNOWN:Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;

    invoke-virtual {p1}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceError;->code()I

    move-result p1

    invoke-interface {p2, p1}, Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;->onError(I)V

    return-void
.end method

.method private static assertTrue(Z)V
    .locals 0

    return-void
.end method

.method public static create(Ljava/lang/String;Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;)Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 57
    new-instance v0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;-><init>(Ljava/lang/String;Lorg/mozilla/gecko/media/BaseHlsPlayer$ResourceCallbacks;)V

    return-object v0
.end method

.method private destroy()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 109
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->mDestroy:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 112
    iput-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->mDestroy:Z

    .line 113
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->mPlayer:Lorg/mozilla/gecko/media/BaseHlsPlayer;

    if-eqz v0, :cond_1

    .line 114
    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoPlayerFactory;->removePlayer(Lorg/mozilla/gecko/media/BaseHlsPlayer;)V

    .line 115
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->mPlayer:Lorg/mozilla/gecko/media/BaseHlsPlayer;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer;->release()V

    const/4 v0, 0x0

    .line 116
    iput-object v0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->mPlayer:Lorg/mozilla/gecko/media/BaseHlsPlayer;

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public getPlayerId()I
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 63
    iget-boolean v0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->mDestroy:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->assertTrue(Z)V

    .line 64
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->mPlayer:Lorg/mozilla/gecko/media/BaseHlsPlayer;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->assertTrue(Z)V

    .line 65
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->mPlayer:Lorg/mozilla/gecko/media/BaseHlsPlayer;

    invoke-interface {v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer;->getId()I

    move-result v0

    return v0
.end method

.method public pause()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 95
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->mPlayer:Lorg/mozilla/gecko/media/BaseHlsPlayer;

    if-eqz v0, :cond_0

    .line 96
    invoke-interface {v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer;->pause()V

    :cond_0
    return-void
.end method

.method public play()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 87
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->mPlayer:Lorg/mozilla/gecko/media/BaseHlsPlayer;

    if-eqz v0, :cond_0

    .line 88
    invoke-interface {v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer;->play()V

    :cond_0
    return-void
.end method

.method public resume()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 79
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->mPlayer:Lorg/mozilla/gecko/media/BaseHlsPlayer;

    if-eqz v0, :cond_0

    .line 80
    invoke-interface {v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer;->resume()V

    :cond_0
    return-void
.end method

.method public suspend()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 71
    iget-object v0, p0, Lorg/mozilla/gecko/media/GeckoHLSResourceWrapper;->mPlayer:Lorg/mozilla/gecko/media/BaseHlsPlayer;

    if-eqz v0, :cond_0

    .line 72
    invoke-interface {v0}, Lorg/mozilla/gecko/media/BaseHlsPlayer;->suspend()V

    :cond_0
    return-void
.end method
