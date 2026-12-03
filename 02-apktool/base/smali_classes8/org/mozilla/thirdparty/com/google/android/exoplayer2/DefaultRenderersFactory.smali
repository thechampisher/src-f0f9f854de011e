.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;
.super Ljava/lang/Object;
.source "DefaultRenderersFactory.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/RenderersFactory;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory$ExtensionRendererMode;
    }
.end annotation


# static fields
.field public static final DEFAULT_ALLOWED_VIDEO_JOINING_TIME_MS:J = 0x1388L

.field public static final EXTENSION_RENDERER_MODE_OFF:I = 0x0

.field public static final EXTENSION_RENDERER_MODE_ON:I = 0x1

.field public static final EXTENSION_RENDERER_MODE_PREFER:I = 0x2

.field protected static final MAX_DROPPED_VIDEO_FRAME_COUNT_TO_NOTIFY:I = 0x32

.field private static final TAG:Ljava/lang/String; = "DefaultRenderersFactory"


# instance fields
.field private allowedVideoJoiningTimeMs:J

.field private final context:Landroid/content/Context;

.field private drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;"
        }
    .end annotation
.end field

.field private enableDecoderFallback:Z

.field private extensionRendererMode:I

.field private mediaCodecSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

.field private playClearSamplesWithoutKeys:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->context:Landroid/content/Context;

    const/4 p1, 0x0

    .line 100
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->extensionRendererMode:I

    const-wide/16 v0, 0x1388

    .line 101
    iput-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->allowedVideoJoiningTimeMs:J

    .line 102
    sget-object p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->mediaCodecSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-wide/16 v0, 0x1388

    .line 124
    invoke-direct {p0, p1, p2, v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;-><init>(Landroid/content/Context;IJ)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IJ)V
    .locals 6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move-wide v4, p3

    .line 151
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;IJ)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 113
    invoke-direct {p0, p1, p2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;I)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;I)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-wide/16 v4, 0x1388

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    .line 138
    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;IJ)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;IJ)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 165
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->context:Landroid/content/Context;

    .line 166
    iput p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->extensionRendererMode:I

    .line 167
    iput-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->allowedVideoJoiningTimeMs:J

    .line 168
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    .line 169
    sget-object p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->mediaCodecSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    return-void
.end method


# virtual methods
.method protected buildAudioProcessors()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;
    .locals 1

    const/4 v0, 0x0

    .line 577
    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    return-object v0
.end method

.method protected buildAudioRenderers(Landroid/content/Context;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZ[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Ljava/util/ArrayList;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;ZZ[",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;",
            "Landroid/os/Handler;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p7

    move-object/from16 v10, p10

    .line 428
    const-string v11, "DefaultRenderersFactory"

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;

    new-instance v9, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;

    .line 437
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;->getCapabilities(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;

    move-result-object v2

    invoke-direct {v9, v2, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/DefaultAudioSink;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioCapabilities;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;)V

    move-object v2, p1

    move-object v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p8

    move-object/from16 v8, p9

    invoke-direct/range {v1 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/MediaCodecAudioRenderer;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioSink;)V

    .line 428
    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-nez p2, :cond_0

    goto/16 :goto_4

    .line 442
    :cond_0
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v1, 0x2

    if-ne p2, v1, :cond_1

    add-int/lit8 p1, p1, -0x1

    .line 450
    :cond_1
    :try_start_0
    const-string p2, "org.mozilla.thirdparty.com.google.android.exoplayer2.ext.opus.LibopusAudioRenderer"

    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    .line 451
    const-class v1, Landroid/os/Handler;

    const-class v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    const-class v3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    filled-new-array {v1, v2, v3}, [Ljava/lang/Class;

    move-result-object v1

    .line 452
    invoke-virtual {p2, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p2

    .line 457
    filled-new-array {v7, v8, v0}, [Ljava/lang/Object;

    move-result-object v1

    .line 458
    invoke-virtual {p2, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    add-int/lit8 v1, p1, 0x1

    .line 459
    :try_start_1
    invoke-virtual {v10, p1, p2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 460
    const-string p1, "Loaded LibopusAudioRenderer."

    invoke-static {v11, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_0
    move p1, v1

    goto :goto_0

    :catch_1
    move-exception v0

    move-object p1, v0

    .line 465
    new-instance p2, Ljava/lang/RuntimeException;

    const-string v0, "Error instantiating Opus extension"

    invoke-direct {p2, v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_2
    :goto_0
    move v1, p1

    .line 471
    :goto_1
    :try_start_2
    const-string p1, "org.mozilla.thirdparty.com.google.android.exoplayer2.ext.flac.LibflacAudioRenderer"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 472
    const-class p2, Landroid/os/Handler;

    const-class v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    const-class v3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    filled-new-array {p2, v2, v3}, [Ljava/lang/Class;

    move-result-object p2

    .line 473
    invoke-virtual {p1, p2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    .line 478
    filled-new-array {v7, v8, v0}, [Ljava/lang/Object;

    move-result-object p2

    .line 479
    invoke-virtual {p1, p2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :try_end_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_4

    add-int/lit8 p2, v1, 0x1

    .line 480
    :try_start_3
    invoke-virtual {v10, v1, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 481
    const-string p1, "Loaded LibflacAudioRenderer."

    invoke-static {v11, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/ClassNotFoundException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_4

    goto :goto_3

    :catch_3
    move v1, p2

    goto :goto_2

    :catch_4
    move-exception v0

    move-object p1, v0

    .line 486
    new-instance p2, Ljava/lang/RuntimeException;

    const-string v0, "Error instantiating FLAC extension"

    invoke-direct {p2, v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_5
    :goto_2
    move p2, v1

    .line 492
    :goto_3
    :try_start_4
    const-string p1, "org.mozilla.thirdparty.com.google.android.exoplayer2.ext.ffmpeg.FfmpegAudioRenderer"

    .line 493
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 494
    const-class v1, Landroid/os/Handler;

    const-class v2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;

    const-class v3, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    filled-new-array {v1, v2, v3}, [Ljava/lang/Class;

    move-result-object v1

    .line 495
    invoke-virtual {p1, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    .line 500
    filled-new-array {v7, v8, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 501
    invoke-virtual {p1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    .line 502
    invoke-virtual {v10, p2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 503
    const-string p1, "Loaded FfmpegAudioRenderer."

    invoke-static {v11, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/ClassNotFoundException; {:try_start_4 .. :try_end_4} :catch_7
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_6

    goto :goto_4

    :catch_6
    move-exception v0

    move-object p1, v0

    .line 508
    new-instance p2, Ljava/lang/RuntimeException;

    const-string v0, "Error instantiating FFmpeg extension"

    invoke-direct {p2, v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_7
    :goto_4
    return-void
.end method

.method protected buildCameraMotionRenderers(Landroid/content/Context;ILjava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;",
            ">;)V"
        }
    .end annotation

    .line 557
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/spherical/CameraMotionRenderer;

    invoke-direct {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/spherical/CameraMotionRenderer;-><init>()V

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected buildMetadataRenderers(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;Landroid/os/Looper;ILjava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;",
            "Landroid/os/Looper;",
            "I",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;",
            ">;)V"
        }
    .end annotation

    .line 545
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;

    invoke-direct {p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataRenderer;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;Landroid/os/Looper;)V

    invoke-virtual {p5, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected buildMiscellaneousRenderers(Landroid/content/Context;Landroid/os/Handler;ILjava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/os/Handler;",
            "I",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method protected buildTextRenderers(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;Landroid/os/Looper;ILjava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;",
            "Landroid/os/Looper;",
            "I",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;",
            ">;)V"
        }
    .end annotation

    .line 527
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;

    invoke-direct {p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextRenderer;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;Landroid/os/Looper;)V

    invoke-virtual {p5, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected buildVideoRenderers(Landroid/content/Context;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;JLjava/util/ArrayList;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;ZZ",
            "Landroid/os/Handler;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;",
            "J",
            "Ljava/util/ArrayList<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;",
            ">;)V"
        }
    .end annotation

    move/from16 v0, p2

    move-object/from16 v12, p11

    .line 322
    const-string v13, "DefaultRenderersFactory"

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;

    const/16 v11, 0x32

    move-object v2, p1

    move-object/from16 v3, p3

    move-object/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move-wide/from16 v4, p9

    invoke-direct/range {v1 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/MediaCodecVideoRenderer;-><init>(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;JLorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;I)V

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 337
    :cond_0
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    add-int/lit8 p1, p1, -0x1

    :cond_1
    const/16 v0, 0x32

    .line 345
    :try_start_0
    const-string v1, "org.mozilla.thirdparty.com.google.android.exoplayer2.ext.vp9.LibvpxVideoRenderer"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 346
    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-class v3, Landroid/os/Handler;

    const-class v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/Class;

    move-result-object v2

    .line 347
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 356
    invoke-static/range {p9 .. p10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 359
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v9, v10, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 355
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    add-int/lit8 v2, p1, 0x1

    .line 360
    :try_start_1
    invoke-virtual {v12, p1, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 361
    const-string p1, "Loaded LibvpxVideoRenderer."

    invoke-static {v13, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_0
    move p1, v2

    goto :goto_0

    :catch_1
    move-exception v0

    move-object p1, v0

    .line 366
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Error instantiating VP9 extension"

    invoke-direct {v0, v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_2
    :goto_0
    move v2, p1

    .line 372
    :goto_1
    :try_start_2
    const-string p1, "org.mozilla.thirdparty.com.google.android.exoplayer2.ext.av1.Libgav1VideoRenderer"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 373
    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-class v3, Landroid/os/Handler;

    const-class v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v3, v4, v5}, [Ljava/lang/Class;

    move-result-object v1

    .line 374
    invoke-virtual {p1, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    .line 383
    invoke-static/range {p9 .. p10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 386
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v1, v9, v10, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 382
    invoke-virtual {p1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    .line 387
    invoke-virtual {v12, v2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 388
    const-string p1, "Loaded Libgav1VideoRenderer."

    invoke-static {v13, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_2

    :catch_3
    move-exception v0

    move-object p1, v0

    .line 393
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Error instantiating AV1 extension"

    invoke-direct {v0, v1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_4
    :goto_2
    return-void
.end method

.method public createRenderers(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Handler;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/FrameworkMediaCrypto;",
            ">;)[",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;"
        }
    .end annotation

    if-nez p6, :cond_0

    .line 257
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->drmSessionManager:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;

    move-object v4, v1

    goto :goto_0

    :cond_0
    move-object/from16 v4, p6

    .line 259
    :goto_0
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 260
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->context:Landroid/content/Context;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->extensionRendererMode:I

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->mediaCodecSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    move-object v10, v5

    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->playClearSamplesWithoutKeys:Z

    iget-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->enableDecoderFallback:Z

    move-object v11, v10

    iget-wide v9, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->allowedVideoJoiningTimeMs:J

    move-object v0, p0

    move-object v7, p1

    move-object v8, p2

    invoke-virtual/range {v0 .. v11}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->buildVideoRenderers(Landroid/content/Context;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZLandroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/VideoRendererEventListener;JLjava/util/ArrayList;)V

    move-object v10, v11

    .line 271
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->context:Landroid/content/Context;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->extensionRendererMode:I

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->mediaCodecSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    iget-boolean v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->playClearSamplesWithoutKeys:Z

    iget-boolean v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->enableDecoderFallback:Z

    .line 278
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->buildAudioProcessors()[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;

    move-result-object v7

    move-object v8, p1

    move-object v9, p3

    .line 271
    invoke-virtual/range {v0 .. v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->buildAudioRenderers(Landroid/content/Context;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;ZZ[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioProcessor;Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/audio/AudioRendererEventListener;Ljava/util/ArrayList;)V

    .line 282
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->context:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v3

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->extensionRendererMode:I

    move-object/from16 v2, p4

    move-object v5, v10

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->buildTextRenderers(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/TextOutput;Landroid/os/Looper;ILjava/util/ArrayList;)V

    .line 284
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->context:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v3

    iget v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->extensionRendererMode:I

    move-object/from16 v2, p5

    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->buildMetadataRenderers(Landroid/content/Context;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/metadata/MetadataOutput;Landroid/os/Looper;ILjava/util/ArrayList;)V

    .line 286
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->context:Landroid/content/Context;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->extensionRendererMode:I

    invoke-virtual {p0, v1, v2, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->buildCameraMotionRenderers(Landroid/content/Context;ILjava/util/ArrayList;)V

    .line 287
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->context:Landroid/content/Context;

    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->extensionRendererMode:I

    invoke-virtual {p0, v1, p1, v2, v10}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->buildMiscellaneousRenderers(Landroid/content/Context;Landroid/os/Handler;ILjava/util/ArrayList;)V

    const/4 v1, 0x0

    .line 288
    new-array v1, v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Renderer;

    return-object v1
.end method

.method public setAllowedVideoJoiningTimeMs(J)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;
    .locals 0

    .line 244
    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->allowedVideoJoiningTimeMs:J

    return-object p0
.end method

.method public setEnableDecoderFallback(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;
    .locals 0

    .line 216
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->enableDecoderFallback:Z

    return-object p0
.end method

.method public setExtensionRendererMode(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;
    .locals 0

    .line 184
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->extensionRendererMode:I

    return-object p0
.end method

.method public setMediaCodecSelector(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;
    .locals 0

    .line 229
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->mediaCodecSelector:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/mediacodec/MediaCodecSelector;

    return-object p0
.end method

.method public setPlayClearSamplesWithoutKeys(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;
    .locals 0

    .line 203
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/DefaultRenderersFactory;->playClearSamplesWithoutKeys:Z

    return-object p0
.end method
