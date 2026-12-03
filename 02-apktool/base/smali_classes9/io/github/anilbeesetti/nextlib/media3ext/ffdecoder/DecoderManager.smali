.class public final Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;
.super Ljava/lang/Object;
.source "DecoderManager.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDecoderManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DecoderManager.kt\nio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,160:1\n1#2:161\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000;\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0008\n\u0000*\u0001\u001a\u0008\u0007\u0018\u00002\u00020\u0001B\u001b\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u000e\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u0015\u001a\u00020\u0016J\u000e\u0010\u001e\u001a\u00020\u001d2\u0006\u0010\u001f\u001a\u00020\u0003J\u000e\u0010 \u001a\u00020\u001d2\u0006\u0010\u001f\u001a\u00020\u0003J\u0006\u0010!\u001a\u00020\u001dJ\u0018\u0010\"\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\u0006\u0010\u001f\u001a\u00020\u0003H\u0002R\"\u0010\u0008\u001a\u0004\u0018\u00010\u00032\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0003@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\"\u0010\u000b\u001a\u0004\u0018\u00010\u00032\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0003@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\nR\u0011\u0010\r\u001a\u00020\u00038F\u00a2\u0006\u0006\u001a\u0004\u0008\u000e\u0010\nR\u0011\u0010\u000f\u001a\u00020\u00038F\u00a2\u0006\u0006\u001a\u0004\u0008\u0010\u0010\nR\u0014\u0010\u0011\u001a\u00020\u0012X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0019\u001a\u00020\u001aX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u001b\u00a8\u0006%"
    }
    d2 = {
        "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;",
        "",
        "initialVideoMode",
        "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;",
        "initialAudioMode",
        "<init>",
        "(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V",
        "value",
        "activeVideoMode",
        "getActiveVideoMode",
        "()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;",
        "activeAudioMode",
        "getActiveAudioMode",
        "videoMode",
        "getVideoMode",
        "audioMode",
        "getAudioMode",
        "controller",
        "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;",
        "getController$media3ext",
        "()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;",
        "player",
        "Landroidx/media3/exoplayer/ExoPlayer;",
        "trackSelector",
        "Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;",
        "analyticsListener",
        "io/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager$analyticsListener$1",
        "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager$analyticsListener$1;",
        "attach",
        "",
        "selectVideoDecoder",
        "mode",
        "selectAudioDecoder",
        "detach",
        "select",
        "trackType",
        "",
        "media3ext"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private volatile activeAudioMode:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

.field private volatile activeVideoMode:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

.field private final analyticsListener:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager$analyticsListener$1;

.field private final controller:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

.field private player:Landroidx/media3/exoplayer/ExoPlayer;

.field private trackSelector:Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-direct {p0, v0, v0, v1, v0}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;-><init>(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V
    .locals 1

    const-string v0, "initialVideoMode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "initialAudioMode"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    invoke-direct {v0, p1, p2}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;-><init>(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V

    iput-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->controller:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    .line 46
    new-instance p1, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager$analyticsListener$1;

    invoke-direct {p1, p0}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager$analyticsListener$1;-><init>(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;)V

    iput-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->analyticsListener:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager$analyticsListener$1;

    return-void
.end method

.method public synthetic constructor <init>(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    .line 22
    sget-object p1, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;->AUTO:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    .line 23
    sget-object p2, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;->AUTO:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    .line 21
    :cond_1
    invoke-direct {p0, p1, p2}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;-><init>(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V

    return-void
.end method

.method public static final synthetic access$setActiveAudioMode$p(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V
    .locals 0

    .line 20
    iput-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->activeAudioMode:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    return-void
.end method

.method public static final synthetic access$setActiveVideoMode$p(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V
    .locals 0

    .line 20
    iput-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->activeVideoMode:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    return-void
.end method

.method private final select(ILio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V
    .locals 4

    .line 139
    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    if-eqz v0, :cond_7

    .line 140
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getApplicationLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 141
    iget-object v1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->trackSelector:Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;

    if-eqz v1, :cond_5

    .line 142
    iget-object v2, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->controller:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    invoke-virtual {v2, p1}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->mode(I)Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    move-result-object v2

    if-ne v2, p2, :cond_0

    goto :goto_2

    :cond_0
    const/4 v3, 0x2

    if-ne p1, v3, :cond_1

    .line 145
    iget-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->controller:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    invoke-virtual {p1, p2}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->setVideoMode(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->controller:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    invoke-virtual {p1, p2}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->setAudioMode(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V

    .line 146
    :goto_0
    invoke-static {v2, p2}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManagerKt;->requiresMediaCodecRestart(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 147
    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getPlaybackState()I

    move-result p2

    const/4 v2, 0x1

    if-eq p2, v2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    if-eqz p1, :cond_3

    const/4 p1, 0x0

    .line 149
    iput-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->activeVideoMode:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    .line 150
    iput-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->activeAudioMode:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    .line 151
    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->stop()V

    .line 153
    :cond_3
    iget-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->controller:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    invoke-virtual {p1, v1}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->apply(Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;)V

    if-eqz v2, :cond_4

    .line 154
    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->prepare()V

    :cond_4
    :goto_2
    return-void

    .line 141
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Required value was null."

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 140
    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Use the player\'s application thread"

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 139
    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Attach DecoderManager before selecting a decoder"

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final attach(Landroidx/media3/exoplayer/ExoPlayer;)V
    .locals 2

    const-string v0, "player"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 103
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getApplicationLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 104
    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getTrackSelector()Landroidx/media3/exoplayer/trackselection/TrackSelector;

    move-result-object v0

    instance-of v1, v0, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;

    if-eqz v1, :cond_0

    check-cast v0, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    .line 106
    iget-object v1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    if-nez v1, :cond_2

    .line 107
    iget-object v1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->controller:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    invoke-virtual {v1, p1}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->owns(Landroidx/media3/exoplayer/ExoPlayer;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 111
    iput-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    .line 112
    iput-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->trackSelector:Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;

    .line 113
    iget-object v1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->analyticsListener:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager$analyticsListener$1;

    check-cast v1, Landroidx/media3/exoplayer/analytics/AnalyticsListener;

    invoke-interface {p1, v1}, Landroidx/media3/exoplayer/ExoPlayer;->addAnalyticsListener(Landroidx/media3/exoplayer/analytics/AnalyticsListener;)V

    .line 114
    iget-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->controller:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    invoke-virtual {p1, v0}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->apply(Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;)V

    return-void

    .line 107
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Set this DecoderManager on NextRenderersFactory before building the player"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 106
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "DecoderManager is already attached to a player"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 104
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 105
    const-string v0, "DecoderManager requires DefaultTrackSelector"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 103
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Use the player\'s application thread"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final detach()V
    .locals 3

    .line 129
    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    if-nez v0, :cond_0

    return-void

    .line 130
    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getApplicationLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 131
    iget-object v1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->analyticsListener:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager$analyticsListener$1;

    check-cast v1, Landroidx/media3/exoplayer/analytics/AnalyticsListener;

    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->removeAnalyticsListener(Landroidx/media3/exoplayer/analytics/AnalyticsListener;)V

    const/4 v0, 0x0

    .line 132
    iput-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->player:Landroidx/media3/exoplayer/ExoPlayer;

    .line 133
    iput-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->trackSelector:Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;

    .line 134
    iput-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->activeVideoMode:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    .line 135
    iput-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->activeAudioMode:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    return-void

    .line 130
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Use the player\'s application thread"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final getActiveAudioMode()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;
    .locals 1

    .line 31
    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->activeAudioMode:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    return-object v0
.end method

.method public final getActiveVideoMode()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;
    .locals 1

    .line 26
    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->activeVideoMode:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    return-object v0
.end method

.method public final getAudioMode()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;
    .locals 1

    .line 39
    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->controller:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    invoke-virtual {v0}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->getAudioMode()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    move-result-object v0

    return-object v0
.end method

.method public final getController$media3ext()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;
    .locals 1

    .line 41
    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->controller:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    return-object v0
.end method

.method public final getVideoMode()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;
    .locals 1

    .line 36
    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->controller:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    invoke-virtual {v0}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->getVideoMode()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    move-result-object v0

    return-object v0
.end method

.method public final selectAudioDecoder(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V
    .locals 1

    const-string v0, "mode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 124
    invoke-direct {p0, v0, p1}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->select(ILio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V

    return-void
.end method

.method public final selectVideoDecoder(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V
    .locals 1

    const-string v0, "mode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x2

    .line 119
    invoke-direct {p0, v0, p1}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->select(ILio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V

    return-void
.end method
