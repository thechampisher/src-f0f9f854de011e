.class public final Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;
.super Ljava/lang/Object;
.source "DecoderRendererController.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDecoderRendererController.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DecoderRendererController.kt\nio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 5 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n*L\n1#1,125:1\n1740#2,3:126\n1#3:129\n12637#4,2:130\n11228#4:132\n11563#4,3:133\n13537#4,3:140\n37#5:136\n36#5,3:137\n*S KotlinDebug\n*F\n+ 1 DecoderRendererController.kt\nio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController\n*L\n37#1:126,3\n45#1:130,2\n48#1:132\n48#1:133,3\n60#1:140,3\n55#1:136\n55#1:137,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000P\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0001\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u00032\u0006\u0010\u0018\u001a\u00020\u000fJ\u000e\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u001cJ\u000e\u0010\u001d\u001a\u00020\u00032\u0006\u0010\u001e\u001a\u00020\u001fJ\u001f\u0010 \u001a\u0008\u0012\u0004\u0012\u00020\u00150\u00142\u000c\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00150\u0014\u00a2\u0006\u0002\u0010!J\u000e\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020%R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\nR\u001a\u0010\u0004\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u0008\"\u0004\u0008\u000c\u0010\nR \u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u00100\u000eX\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0018\u0010\u0013\u001a\n\u0012\u0004\u0012\u00020\u0015\u0018\u00010\u0014X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0016\u00a8\u0006&"
    }
    d2 = {
        "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;",
        "",
        "videoMode",
        "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;",
        "audioMode",
        "<init>",
        "(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V",
        "getVideoMode",
        "()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;",
        "setVideoMode",
        "(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V",
        "getAudioMode",
        "setAudioMode",
        "decoderInfos",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "",
        "Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;",
        "getDecoderInfos$media3ext",
        "()Ljava/util/concurrent/ConcurrentHashMap;",
        "renderers",
        "",
        "Landroidx/media3/exoplayer/Renderer;",
        "[Landroidx/media3/exoplayer/Renderer;",
        "activeMode",
        "decoderName",
        "owns",
        "",
        "player",
        "Landroidx/media3/exoplayer/ExoPlayer;",
        "mode",
        "trackType",
        "",
        "wrapRenderers",
        "([Landroidx/media3/exoplayer/Renderer;)[Landroidx/media3/exoplayer/Renderer;",
        "apply",
        "",
        "trackSelector",
        "Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;",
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
.field private volatile audioMode:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

.field private final decoderInfos:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;",
            ">;"
        }
    .end annotation
.end field

.field private renderers:[Landroidx/media3/exoplayer/Renderer;

.field private volatile videoMode:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;


# direct methods
.method public static synthetic $r8$lambda$VIXUud5gflV_2RXg8b5PoQWBDmY(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;Landroidx/media3/exoplayer/Renderer;)Z
    .locals 0

    invoke-static {p0, p1}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->wrapRenderers$lambda$7$lambda$6(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;Landroidx/media3/exoplayer/Renderer;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V
    .locals 1

    const-string/jumbo v0, "videoMode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "audioMode"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->videoMode:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    .line 19
    iput-object p2, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->audioMode:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    .line 21
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->decoderInfos:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private static final wrapRenderers$lambda$7$lambda$6(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;Landroidx/media3/exoplayer/Renderer;)Z
    .locals 1

    .line 51
    invoke-interface {p1}, Landroidx/media3/exoplayer/Renderer;->getTrackType()I

    move-result v0

    invoke-virtual {p0, v0}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->mode(I)Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    move-result-object p0

    instance-of v0, p1, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/FfmpegVideoRenderer;

    if-nez v0, :cond_1

    instance-of p1, p1, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/FfmpegAudioRenderer;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    invoke-static {p0, p1}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererControllerKt;->enables(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;Z)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final activeMode(Ljava/lang/String;)Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;
    .locals 4

    const-string v0, "decoderName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    const-string v0, "ffmpeg"

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p1, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;->FFMPEG:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    return-object p1

    .line 27
    :cond_0
    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->decoderInfos:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 29
    iget-boolean v1, p1, Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;->hardwareAccelerated:Z

    if-ne v1, v0, :cond_1

    sget-object p1, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;->HARDWARE:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    return-object p1

    :cond_1
    if-eqz p1, :cond_2

    .line 30
    iget-boolean p1, p1, Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;->softwareOnly:Z

    if-ne p1, v0, :cond_2

    sget-object p1, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;->SOFTWARE:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    return-object p1

    :cond_2
    return-object v3
.end method

.method public final apply(Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;)V
    .locals 8

    const-string/jumbo v0, "trackSelector"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    invoke-virtual {p1}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;->buildUponParameters()Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;

    move-result-object v0

    const-string v1, "buildUponParameters(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    iget-object v1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->renderers:[Landroidx/media3/exoplayer/Renderer;

    if-eqz v1, :cond_1

    .line 141
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v5, v1, v3

    add-int/lit8 v6, v4, 0x1

    .line 61
    instance-of v7, v5, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer;

    if-eqz v7, :cond_0

    .line 62
    check-cast v5, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer;

    invoke-virtual {v5}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer;->isEnabled()Lkotlin/jvm/functions/Function0;

    move-result-object v5

    invoke-interface {v5}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    xor-int/lit8 v5, v5, 0x1

    invoke-virtual {v0, v4, v5}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;->setRendererDisabled(IZ)Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;

    :cond_0
    add-int/lit8 v3, v3, 0x1

    move v4, v6

    goto :goto_0

    .line 65
    :cond_1
    invoke-virtual {p1, v0}, Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;->setParameters(Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector$Parameters$Builder;)V

    return-void
.end method

.method public final getAudioMode()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;
    .locals 1

    .line 19
    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->audioMode:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    return-object v0
.end method

.method public final getDecoderInfos$media3ext()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;",
            ">;"
        }
    .end annotation

    .line 21
    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->decoderInfos:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method public final getVideoMode()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;
    .locals 1

    .line 18
    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->videoMode:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    return-object v0
.end method

.method public final mode(I)Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;
    .locals 1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 41
    iget-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->videoMode:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    return-object p1

    :cond_0
    iget-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->audioMode:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    return-object p1
.end method

.method public final owns(Landroidx/media3/exoplayer/ExoPlayer;)Z
    .locals 5

    const-string v0, "player"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->renderers:[Landroidx/media3/exoplayer/Renderer;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 36
    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getRendererCount()I

    move-result v2

    array-length v3, v0

    if-ne v2, v3, :cond_2

    .line 37
    invoke-static {v0}, Lkotlin/collections/ArraysKt;->getIndices([Ljava/lang/Object;)Lkotlin/ranges/IntRange;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 126
    instance-of v3, v2, Ljava/util/Collection;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    .line 127
    :cond_0
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    move-object v3, v2

    check-cast v3, Lkotlin/collections/IntIterator;

    invoke-virtual {v3}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v3

    .line 37
    invoke-interface {p1, v3}, Landroidx/media3/exoplayer/ExoPlayer;->getRenderer(I)Landroidx/media3/exoplayer/Renderer;

    move-result-object v4

    aget-object v3, v0, v3

    if-ne v4, v3, :cond_2

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p1, 0x1

    return p1

    :cond_2
    return v1
.end method

.method public final setAudioMode(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    iput-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->audioMode:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    return-void
.end method

.method public final setVideoMode(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    iput-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->videoMode:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    return-void
.end method

.method public final wrapRenderers([Landroidx/media3/exoplayer/Renderer;)[Landroidx/media3/exoplayer/Renderer;
    .locals 7

    const-string/jumbo v0, "renderers"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->renderers:[Landroidx/media3/exoplayer/Renderer;

    if-nez v0, :cond_5

    .line 130
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_4

    aget-object v3, p1, v2

    .line 45
    instance-of v3, v3, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/FfmpegVideoRenderer;

    if-eqz v3, :cond_3

    .line 130
    array-length v0, p1

    move v2, v1

    :goto_1
    if-ge v2, v0, :cond_4

    aget-object v3, p1, v2

    .line 45
    instance-of v3, v3, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/FfmpegAudioRenderer;

    if-eqz v3, :cond_2

    .line 132
    new-instance v0, Ljava/util/ArrayList;

    array-length v2, p1

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 133
    array-length v2, p1

    move v3, v1

    :goto_2
    if-ge v3, v2, :cond_1

    aget-object v4, p1, v3

    .line 49
    invoke-interface {v4}, Landroidx/media3/exoplayer/Renderer;->getTrackType()I

    move-result v5

    const/4 v6, 0x1

    if-eq v5, v6, :cond_0

    const/4 v6, 0x2

    if-eq v5, v6, :cond_0

    goto :goto_3

    .line 50
    :cond_0
    new-instance v5, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer;

    new-instance v6, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0, v4}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController$$ExternalSyntheticLambda0;-><init>(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;Landroidx/media3/exoplayer/Renderer;)V

    invoke-direct {v5, v4, v6}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/ModeAwareRenderer;-><init>(Landroidx/media3/exoplayer/Renderer;Lkotlin/jvm/functions/Function0;)V

    move-object v4, v5

    check-cast v4, Landroidx/media3/exoplayer/Renderer;

    .line 134
    :goto_3
    invoke-interface {v0, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 135
    :cond_1
    check-cast v0, Ljava/util/List;

    .line 132
    check-cast v0, Ljava/util/Collection;

    .line 139
    new-array p1, v1, [Landroidx/media3/exoplayer/Renderer;

    invoke-interface {v0, p1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    .line 55
    check-cast p1, [Landroidx/media3/exoplayer/Renderer;

    iput-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->renderers:[Landroidx/media3/exoplayer/Renderer;

    return-object p1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 45
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Runtime decoder switching requires FFmpeg audio and video renderers"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 44
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "NextRenderersFactory can only create one renderer set"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
