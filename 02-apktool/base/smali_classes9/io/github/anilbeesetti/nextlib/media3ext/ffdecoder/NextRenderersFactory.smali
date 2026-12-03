.class public Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/NextRenderersFactory;
.super Landroidx/media3/exoplayer/DefaultRenderersFactory;
.source "NextRenderersFactory.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/NextRenderersFactory$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nNextRenderersFactory.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NextRenderersFactory.kt\nio/github/anilbeesetti/nextlib/media3ext/ffdecoder/NextRenderersFactory\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,148:1\n1#2:149\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0080\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0017\u0018\u0000 ,2\u00020\u0001:\u0001,B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u0008\u001a\u00020\u00002\u0006\u0010\u0006\u001a\u00020\u0007J;\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\n2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015H\u0016\u00a2\u0006\u0002\u0010\u0016JX\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020 2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010!\u001a\u00020\u00112\u0016\u0010\"\u001a\u0012\u0012\u0004\u0012\u00020\u000b0#j\u0008\u0012\u0004\u0012\u00020\u000b`$H\u0014JX\u0010%\u001a\u00020\u00182\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010!\u001a\u00020\u000f2\u0006\u0010&\u001a\u00020\'2\u0016\u0010\"\u001a\u0012\u0012\u0004\u0012\u00020\u000b0#j\u0008\u0012\u0004\u0012\u00020\u000b`$H\u0014J@\u0010(\u001a\u00020\u00182\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010)\u001a\u00020\u00132\u0006\u0010*\u001a\u00020+2\u0006\u0010\u0019\u001a\u00020\u001a2\u0016\u0010\"\u001a\u0012\u0012\u0004\u0012\u00020\u000b0#j\u0008\u0012\u0004\u0012\u00020\u000b`$H\u0014R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006-"
    }
    d2 = {
        "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/NextRenderersFactory;",
        "Landroidx/media3/exoplayer/DefaultRenderersFactory;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "decoderManager",
        "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;",
        "setDecoderManager",
        "createRenderers",
        "",
        "Landroidx/media3/exoplayer/Renderer;",
        "eventHandler",
        "Landroid/os/Handler;",
        "videoRendererEventListener",
        "Landroidx/media3/exoplayer/video/VideoRendererEventListener;",
        "audioRendererEventListener",
        "Landroidx/media3/exoplayer/audio/AudioRendererEventListener;",
        "textRendererOutput",
        "Landroidx/media3/exoplayer/text/TextOutput;",
        "metadataRendererOutput",
        "Landroidx/media3/exoplayer/metadata/MetadataOutput;",
        "(Landroid/os/Handler;Landroidx/media3/exoplayer/video/VideoRendererEventListener;Landroidx/media3/exoplayer/audio/AudioRendererEventListener;Landroidx/media3/exoplayer/text/TextOutput;Landroidx/media3/exoplayer/metadata/MetadataOutput;)[Landroidx/media3/exoplayer/Renderer;",
        "buildAudioRenderers",
        "",
        "extensionRendererMode",
        "",
        "mediaCodecSelector",
        "Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;",
        "enableDecoderFallback",
        "",
        "audioSink",
        "Landroidx/media3/exoplayer/audio/AudioSink;",
        "eventListener",
        "out",
        "Ljava/util/ArrayList;",
        "Lkotlin/collections/ArrayList;",
        "buildVideoRenderers",
        "allowedVideoJoiningTimeMs",
        "",
        "buildTextRenderers",
        "output",
        "outputLooper",
        "Landroid/os/Looper;",
        "Companion",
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


# static fields
.field public static final Companion:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/NextRenderersFactory$Companion;

.field public static final TAG:Ljava/lang/String; = "NextRenderersFactory"


# instance fields
.field private decoderManager:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/NextRenderersFactory$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/NextRenderersFactory$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/NextRenderersFactory;->Companion:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/NextRenderersFactory$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/DefaultRenderersFactory;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected buildAudioRenderers(Landroid/content/Context;ILandroidx/media3/exoplayer/mediacodec/MediaCodecSelector;ZLandroidx/media3/exoplayer/audio/AudioSink;Landroid/os/Handler;Landroidx/media3/exoplayer/audio/AudioRendererEventListener;Ljava/util/ArrayList;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;",
            "Z",
            "Landroidx/media3/exoplayer/audio/AudioSink;",
            "Landroid/os/Handler;",
            "Landroidx/media3/exoplayer/audio/AudioRendererEventListener;",
            "Ljava/util/ArrayList<",
            "Landroidx/media3/exoplayer/Renderer;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mediaCodecSelector"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "audioSink"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "eventHandler"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "eventListener"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "out"

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/NextRenderersFactory;->decoderManager:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;

    if-eqz v0, :cond_0

    new-instance v1, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMediaCodecSelector;

    invoke-virtual {v0}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->getController$media3ext()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    move-result-object v0

    invoke-direct {v1, v0, p3}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMediaCodecSelector;-><init>(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;)V

    move-object p3, v1

    check-cast p3, Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;

    :cond_0
    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, p5

    .line 61
    invoke-super/range {v1 .. v9}, Landroidx/media3/exoplayer/DefaultRenderersFactory;->buildAudioRenderers(Landroid/content/Context;ILandroidx/media3/exoplayer/mediacodec/MediaCodecSelector;ZLandroidx/media3/exoplayer/audio/AudioSink;Landroid/os/Handler;Landroidx/media3/exoplayer/audio/AudioRendererEventListener;Ljava/util/ArrayList;)V

    if-nez p2, :cond_1

    return-void

    .line 75
    :cond_1
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 p3, 0x2

    if-ne p2, p3, :cond_2

    add-int/lit8 p1, p1, -0x1

    .line 81
    :cond_2
    :try_start_0
    new-instance p2, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/FfmpegAudioRenderer;

    invoke-direct {p2, v7, v8, p5}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/FfmpegAudioRenderer;-><init>(Landroid/os/Handler;Landroidx/media3/exoplayer/audio/AudioRendererEventListener;Landroidx/media3/exoplayer/audio/AudioSink;)V

    .line 82
    invoke-virtual {v9, p1, p2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 83
    const-string p1, "NextRenderersFactory"

    const-string p2, "Loaded FfmpegAudioRenderer."

    invoke-static {p1, p2}, Landroidx/media3/common/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 86
    new-instance p2, Ljava/lang/RuntimeException;

    const-string p3, "Error instantiating Ffmpeg extension"

    check-cast p1, Ljava/lang/Throwable;

    invoke-direct {p2, p3, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method protected buildTextRenderers(Landroid/content/Context;Landroidx/media3/exoplayer/text/TextOutput;Landroid/os/Looper;ILjava/util/ArrayList;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/media3/exoplayer/text/TextOutput;",
            "Landroid/os/Looper;",
            "I",
            "Ljava/util/ArrayList<",
            "Landroidx/media3/exoplayer/Renderer;",
            ">;)V"
        }
    .end annotation

    const-string p4, "context"

    invoke-static {p1, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "output"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "outputLooper"

    invoke-static {p3, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "out"

    invoke-static {p5, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 141
    new-instance v0, Lio/github/anilbeesetti/nextlib/media3ext/renderer/NextTextRenderer;

    const/16 v5, 0xc

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p2

    move-object v2, p3

    invoke-direct/range {v0 .. v6}, Lio/github/anilbeesetti/nextlib/media3ext/renderer/NextTextRenderer;-><init>(Landroidx/media3/exoplayer/text/TextOutput;Landroid/os/Looper;Landroidx/media3/exoplayer/text/SubtitleDecoderFactory;Landroidx/media3/exoplayer/text/TextRenderer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {p5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected buildVideoRenderers(Landroid/content/Context;ILandroidx/media3/exoplayer/mediacodec/MediaCodecSelector;ZLandroid/os/Handler;Landroidx/media3/exoplayer/video/VideoRendererEventListener;JLjava/util/ArrayList;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;",
            "Z",
            "Landroid/os/Handler;",
            "Landroidx/media3/exoplayer/video/VideoRendererEventListener;",
            "J",
            "Ljava/util/ArrayList<",
            "Landroidx/media3/exoplayer/Renderer;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v10, p9

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mediaCodecSelector"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "eventHandler"

    move-object/from16 v6, p5

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "eventListener"

    move-object/from16 v7, p6

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "out"

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 103
    iget-object v0, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/NextRenderersFactory;->decoderManager:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;

    if-eqz v0, :cond_0

    new-instance v1, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMediaCodecSelector;

    invoke-virtual {v0}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->getController$media3ext()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    move-result-object v0

    invoke-direct {v1, v0, p3}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMediaCodecSelector;-><init>(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;)V

    move-object p3, v1

    check-cast p3, Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;

    :cond_0
    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    move-wide/from16 v8, p7

    .line 100
    invoke-super/range {v1 .. v10}, Landroidx/media3/exoplayer/DefaultRenderersFactory;->buildVideoRenderers(Landroid/content/Context;ILandroidx/media3/exoplayer/mediacodec/MediaCodecSelector;ZLandroid/os/Handler;Landroidx/media3/exoplayer/video/VideoRendererEventListener;JLjava/util/ArrayList;)V

    if-nez p2, :cond_1

    return-void

    .line 114
    :cond_1
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 p3, 0x2

    if-ne p2, p3, :cond_2

    add-int/lit8 p1, p1, -0x1

    .line 120
    :cond_2
    :try_start_0
    new-instance v1, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/FfmpegVideoRenderer;

    const/16 v6, 0x32

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-wide/from16 v2, p7

    invoke-direct/range {v1 .. v6}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/FfmpegVideoRenderer;-><init>(JLandroid/os/Handler;Landroidx/media3/exoplayer/video/VideoRendererEventListener;I)V

    .line 126
    invoke-virtual {v10, p1, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 127
    const-string p1, "NextRenderersFactory"

    const-string p2, "Loaded FfmpegVideoRenderer."

    invoke-static {p1, p2}, Landroidx/media3/common/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 130
    new-instance p2, Ljava/lang/RuntimeException;

    const-string p3, "Error instantiating Ffmpeg extension"

    check-cast p1, Ljava/lang/Throwable;

    invoke-direct {p2, p3, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public createRenderers(Landroid/os/Handler;Landroidx/media3/exoplayer/video/VideoRendererEventListener;Landroidx/media3/exoplayer/audio/AudioRendererEventListener;Landroidx/media3/exoplayer/text/TextOutput;Landroidx/media3/exoplayer/metadata/MetadataOutput;)[Landroidx/media3/exoplayer/Renderer;
    .locals 1

    const-string v0, "eventHandler"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "videoRendererEventListener"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "audioRendererEventListener"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "textRendererOutput"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "metadataRendererOutput"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    invoke-super/range {p0 .. p5}, Landroidx/media3/exoplayer/DefaultRenderersFactory;->createRenderers(Landroid/os/Handler;Landroidx/media3/exoplayer/video/VideoRendererEventListener;Landroidx/media3/exoplayer/audio/AudioRendererEventListener;Landroidx/media3/exoplayer/text/TextOutput;Landroidx/media3/exoplayer/metadata/MetadataOutput;)[Landroidx/media3/exoplayer/Renderer;

    move-result-object p1

    move-object p2, p0

    const-string p3, "createRenderers(...)"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    iget-object p3, p2, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/NextRenderersFactory;->decoderManager:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;->getController$media3ext()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;

    move-result-object p3

    if-eqz p3, :cond_1

    invoke-virtual {p3, p1}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;->wrapRenderers([Landroidx/media3/exoplayer/Renderer;)[Landroidx/media3/exoplayer/Renderer;

    move-result-object p3

    if-nez p3, :cond_0

    goto :goto_0

    :cond_0
    return-object p3

    :cond_1
    :goto_0
    return-object p1
.end method

.method public final setDecoderManager(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;)Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/NextRenderersFactory;
    .locals 1

    const-string v0, "decoderManager"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    move-object v0, p0

    check-cast v0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/NextRenderersFactory;

    .line 29
    iput-object p1, p0, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/NextRenderersFactory;->decoderManager:Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;

    const/4 p1, 0x1

    .line 30
    invoke-virtual {p0, p1}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/NextRenderersFactory;->setEnableDecoderFallback(Z)Landroidx/media3/exoplayer/DefaultRenderersFactory;

    .line 31
    invoke-virtual {p0, p1}, Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/NextRenderersFactory;->setExtensionRendererMode(I)Landroidx/media3/exoplayer/DefaultRenderersFactory;

    return-object p0
.end method
