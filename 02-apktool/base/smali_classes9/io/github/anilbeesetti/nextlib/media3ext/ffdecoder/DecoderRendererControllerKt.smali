.class public final Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererControllerKt;
.super Ljava/lang/Object;
.source "DecoderRendererController.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0000\u001a\u0014\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0001H\u0000\u001a\u000c\u0010\u0004\u001a\u00020\u0005*\u00020\u0006H\u0003\u00a8\u0006\u0007"
    }
    d2 = {
        "enables",
        "",
        "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;",
        "ffmpeg",
        "decoderPriority",
        "",
        "Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;",
        "media3ext"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final synthetic access$decoderPriority(Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;)I
    .locals 0

    .line 1
    invoke-static {p0}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererControllerKt;->decoderPriority(Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;)I

    move-result p0

    return p0
.end method

.method private static final decoderPriority(Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;)I
    .locals 1

    .line 120
    iget-boolean v0, p0, Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;->hardwareAccelerated:Z

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 121
    :cond_0
    iget-boolean p0, p0, Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;->softwareOnly:Z

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x2

    return p0
.end method

.method public static final enables(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;Z)Z
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    sget-object v0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;->AUTO:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    const/4 v1, 0x1

    if-eq p0, v0, :cond_2

    sget-object v0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;->FFMPEG:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    const/4 v2, 0x0

    if-ne p0, v0, :cond_0

    move p0, v1

    goto :goto_0

    :cond_0
    move p0, v2

    :goto_0
    if-ne p0, p1, :cond_1

    goto :goto_1

    :cond_1
    return v2

    :cond_2
    :goto_1
    return v1
.end method
