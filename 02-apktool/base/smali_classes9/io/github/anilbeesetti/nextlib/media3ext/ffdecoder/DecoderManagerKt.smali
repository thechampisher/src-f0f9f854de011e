.class public final Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManagerKt;
.super Ljava/lang/Object;
.source "DecoderManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a\u0014\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0002H\u0000\u00a8\u0006\u0004"
    }
    d2 = {
        "requiresMediaCodecRestart",
        "",
        "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;",
        "other",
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
.method public static final requiresMediaCodecRestart(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)Z
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "other"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eq p0, p1, :cond_0

    .line 159
    sget-object v0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;->FFMPEG:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    if-eq p0, v0, :cond_0

    sget-object p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;->FFMPEG:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;

    if-eq p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
