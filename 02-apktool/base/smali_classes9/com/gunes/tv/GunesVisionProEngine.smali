.class public final Lcom/gunes/tv/GunesVisionProEngine;
.super Ljava/lang/Object;
.source "GunesVisionProEngine.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;,
        Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;,
        Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;,
        Lcom/gunes/tv/GunesVisionProEngine$MaxResolutionCapEffect;,
        Lcom/gunes/tv/GunesVisionProEngine$Preset;,
        Lcom/gunes/tv/GunesVisionProEngine$VisionProGlEffect;,
        Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;,
        Lcom/gunes/tv/GunesVisionProEngine$VisionTelemetry;,
        Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;,
        Lcom/gunes/tv/GunesVisionProEngine$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGunesVisionProEngine.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GunesVisionProEngine.kt\ncom/gunes/tv/GunesVisionProEngine\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,1587:1\n1#2:1588\n295#3,2:1589\n1563#3:1594\n1634#3,3:1595\n2423#3,14:1598\n3919#4:1591\n4434#4,2:1592\n*S KotlinDebug\n*F\n+ 1 GunesVisionProEngine.kt\ncom/gunes/tv/GunesVisionProEngine\n*L\n497#1:1589,2\n948#1:1594\n948#1:1595,3\n973#1:1598,14\n941#1:1591\n941#1:1592,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00d2\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0006\n\u0002\u0010\u0007\n\u0002\u0008\u0007\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0017\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u000c\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0012\u0097\u0001\u0098\u0001\u0099\u0001\u009a\u0001\u009b\u0001\u009c\u0001\u009d\u0001\u009e\u0001\u009f\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0006\u0010\u0016\u001a\u00020\u0017J=\u0010A\u001a\u0002052\u0006\u0010B\u001a\u00020+2\u0006\u0010C\u001a\u00020\u00172\u0006\u0010D\u001a\u00020\u00172\u0006\u0010E\u001a\u00020&2\u0006\u0010F\u001a\u00020\u00052\u0006\u0010G\u001a\u00020\u0005H\u0000\u00a2\u0006\u0002\u0008HJ\u0010\u0010I\u001a\u0002052\u0006\u0010J\u001a\u00020KH\u0002J\u001f\u0010L\u001a\u00020M2\u0006\u0010N\u001a\u00020O2\u0008\u0010P\u001a\u0004\u0018\u00010QH\u0000\u00a2\u0006\u0002\u0008RJ>\u0010S\u001a\u00020T2\u0006\u0010U\u001a\u00020K2\u0006\u0010V\u001a\u00020W2\u0006\u0010X\u001a\u00020Y2\u0006\u0010Z\u001a\u00020&2\u0006\u0010[\u001a\u00020\u00172\u0006\u0010\\\u001a\u00020]2\u0006\u0010^\u001a\u00020_J\u001a\u0010`\u001a\u0004\u0018\u00010\u00082\u0006\u0010J\u001a\u00020K2\u0008\u0010a\u001a\u0004\u0018\u00010\u0005J\"\u0010b\u001a\u00020c2\u0006\u0010J\u001a\u00020K2\u0008\u0010a\u001a\u0004\u0018\u00010\u00052\u0008\u0010d\u001a\u0004\u0018\u00010\u0008J9\u0010e\u001a\u00020\u00082\u0006\u0010f\u001a\u00020\u00172\u0008\u0010g\u001a\u0004\u0018\u00010\u00052\u0008\u0010h\u001a\u0004\u0018\u00010\u00052\u0006\u0010i\u001a\u00020+2\u0006\u0010j\u001a\u00020+H\u0000\u00a2\u0006\u0002\u0008kJG\u0010l\u001a\u00020\u00122\u0006\u0010d\u001a\u00020\u00082\u0008\u0008\u0002\u0010m\u001a\u00020+2\u0008\u0008\u0002\u0010n\u001a\u00020+2\u0008\u0008\u0002\u0010o\u001a\u00020+2\u0008\u0008\u0002\u0010p\u001a\u00020+2\u0008\u0008\u0002\u0010q\u001a\u00020+H\u0000\u00a2\u0006\u0002\u0008rJ\u0015\u0010s\u001a\u00020\u001e2\u0006\u0010t\u001a\u00020\u001eH\u0000\u00a2\u0006\u0002\u0008uJ\u001d\u0010v\u001a\u00020\u001e2\u0006\u0010w\u001a\u00020\u001e2\u0006\u0010x\u001a\u00020\u001eH\u0000\u00a2\u0006\u0002\u0008yJ%\u0010z\u001a\u00020{2\u0006\u0010|\u001a\u00020+2\u0006\u0010}\u001a\u00020+2\u0006\u0010~\u001a\u00020+H\u0000\u00a2\u0006\u0002\u0008\u007fJV\u0010\u0080\u0001\u001a\u00020c2\u0006\u0010J\u001a\u00020K2\t\u0010\u0081\u0001\u001a\u0004\u0018\u00010<2\u0008\u0008\u0002\u0010f\u001a\u00020\u00172\n\u0008\u0002\u0010a\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010g\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010h\u001a\u0004\u0018\u00010\u00052\u000c\u0008\u0002\u0010\u0082\u0001\u001a\u0005\u0018\u00010\u0083\u0001J!\u0010\u0084\u0001\u001a\u00020\u00122\u0007\u0010\u0085\u0001\u001a\u00020\u00122\u0007\u0010\u0086\u0001\u001a\u00020\u000eH\u0000\u00a2\u0006\u0003\u0008\u0087\u0001J?\u0010\u0088\u0001\u001a\u00020c2\u0006\u0010J\u001a\u00020K2\t\u0010\u0081\u0001\u001a\u0004\u0018\u00010<2\u0006\u0010i\u001a\u00020+2\u0006\u0010j\u001a\u00020+2\u0007\u0010\u0089\u0001\u001a\u00020\u001e2\n\u0010\u0082\u0001\u001a\u0005\u0018\u00010\u0083\u0001J$\u0010\u008a\u0001\u001a\u00020c2\u0006\u0010J\u001a\u00020K2\t\u0010\u0081\u0001\u001a\u0004\u0018\u00010<2\u0008\u0010\u008b\u0001\u001a\u00030\u008c\u0001J\u0010\u0010\u008d\u0001\u001a\u00030\u008e\u00012\u0006\u0010J\u001a\u00020KJ-\u0010\u008f\u0001\u001a\u00020c2\u0007\u0010\u0081\u0001\u001a\u00020<2\u0007\u0010\u0090\u0001\u001a\u00020\u00172\u0007\u0010\u0091\u0001\u001a\u00020\u00082\u0007\u0010\u0092\u0001\u001a\u000205H\u0002J1\u0010\u0093\u0001\u001a\u00030\u0094\u00012\n\u0010\u0082\u0001\u001a\u0005\u0018\u00010\u0083\u00012\u0007\u0010\u0081\u0001\u001a\u00020<2\u0007\u0010\u0095\u0001\u001a\u00020\u00172\t\u0008\u0002\u0010\u0096\u0001\u001a\u00020\u001eR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u001e\u0010\t\u001a\u00020\u00082\u0006\u0010\u0007\u001a\u00020\u0008@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u001e\u0010\u000c\u001a\u00020\u00082\u0006\u0010\u0007\u001a\u00020\u0008@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000bR\u001e\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\u0007\u001a\u00020\u000e@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u001e\u0010\u0013\u001a\u00020\u00122\u0006\u0010\u0007\u001a\u00020\u0012@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u001a\u0010\u0018\u001a\u00020\u0017X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0019\u0010\u001a\"\u0004\u0008\u001b\u0010\u001cR\u001a\u0010\u001d\u001a\u00020\u001eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001f\u0010 \"\u0004\u0008!\u0010\"R\u001a\u0010#\u001a\u00020\u0017X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008$\u0010\u001a\"\u0004\u0008%\u0010\u001cR\u001e\u0010\'\u001a\u00020&2\u0006\u0010\u0007\u001a\u00020&@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008(\u0010)R\u000e\u0010*\u001a\u00020+X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010,\u001a\u00020+X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020+X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020+X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00101\u001a\u00020\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00102\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00103\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00104\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u00106\u001a\u0002052\u0006\u0010\u0007\u001a\u000205@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u00087\u00108R\u000e\u00109\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010:\u001a\u000e\u0012\u0004\u0012\u00020<\u0012\u0004\u0012\u00020\u00050;X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020>X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020>X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010@\u001a\u00020>X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u00a0\u0001"
    }
    d2 = {
        "Lcom/gunes/tv/GunesVisionProEngine;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "PREFS_CHANNEL_VISION",
        "value",
        "Lcom/gunes/tv/GunesVisionProEngine$Preset;",
        "selectedPreset",
        "getSelectedPreset",
        "()Lcom/gunes/tv/GunesVisionProEngine$Preset;",
        "resolvedEffectivePreset",
        "getResolvedEffectivePreset",
        "Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;",
        "activeBoosters",
        "getActiveBoosters",
        "()Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;",
        "Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;",
        "activeParams",
        "getActiveParams",
        "()Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;",
        "isProcessingActive",
        "",
        "interactiveWipeEnabled",
        "getInteractiveWipeEnabled",
        "()Z",
        "setInteractiveWipeEnabled",
        "(Z)V",
        "interactiveWipePosition",
        "",
        "getInteractiveWipePosition",
        "()F",
        "setInteractiveWipePosition",
        "(F)V",
        "zoomLoupeEnabled",
        "getZoomLoupeEnabled",
        "setZoomLoupeEnabled",
        "",
        "renderedShaderFrames",
        "getRenderedShaderFrames",
        "()J",
        "streamSourceWidth",
        "",
        "streamSourceHeight",
        "streamFrameRate",
        "screenPhysicalMaxLongPx",
        "screenPhysicalMaxShortPx",
        "avgGpuFrameCpuSubmitMs",
        "lastContextIsLive",
        "lastChannelId",
        "lastTitleHint",
        "lastCategoryHint",
        "Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;",
        "detectedHardwareTier",
        "getDetectedHardwareTier",
        "()Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;",
        "glRendererStringCache",
        "playerEffectState",
        "",
        "Landroidx/media3/exoplayer/ExoPlayer;",
        "LIVE_VISION_EFFECT",
        "Landroidx/media3/common/Effect;",
        "LIVE_VISION_EFFECT_TV_LITE",
        "TV_1080P_CAP_EFFECT",
        "classifyHardwareGpuTier",
        "glEsVersionHex",
        "isTv",
        "isLowRam",
        "totalMemMb",
        "boardPlatform",
        "glRendererHint",
        "classifyHardwareGpuTier$app_release",
        "resolveDeviceGpuTier",
        "ctx",
        "Landroid/content/Context;",
        "computeCodecDecodedVideoSize",
        "Landroidx/media3/common/VideoSize;",
        "format",
        "Landroidx/media3/common/Format;",
        "mediaFormat",
        "Landroid/media/MediaFormat;",
        "computeCodecDecodedVideoSize$app_release",
        "createFastSdrMediaCodecVideoRenderer",
        "Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer;",
        "context",
        "codecAdapterFactory",
        "Landroidx/media3/exoplayer/mediacodec/MediaCodecAdapter$Factory;",
        "mediaCodecSelector",
        "Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;",
        "allowedJoiningTimeMs",
        "enableDecoderFallback",
        "eventHandler",
        "Landroid/os/Handler;",
        "eventListener",
        "Landroidx/media3/exoplayer/video/VideoRendererEventListener;",
        "getChannelPinnedPreset",
        "channelId",
        "setChannelPinnedPreset",
        "",
        "preset",
        "classifyAutoScenePreset",
        "isLive",
        "title",
        "category",
        "videoWidth",
        "videoHeight",
        "classifyAutoScenePreset$app_release",
        "paramsForPreset",
        "sourceHeight",
        "customTurfPct",
        "customSharpPct",
        "customCleanPct",
        "customHdrPct",
        "paramsForPreset$app_release",
        "computeWorstCaseCasDenominator",
        "sharpness",
        "computeWorstCaseCasDenominator$app_release",
        "computeWhiteLineProtectionMask",
        "minLuma",
        "maxLuma",
        "computeWhiteLineProtectionMask$app_release",
        "computeTargetUpscaleSize",
        "Landroidx/media3/common/util/Size;",
        "inputWidth",
        "inputHeight",
        "maxTargetLongSide",
        "computeTargetUpscaleSize$app_release",
        "syncAndApply",
        "player",
        "activity",
        "Landroid/app/Activity;",
        "combinePresetWithBoosters",
        "base",
        "boosters",
        "combinePresetWithBoosters$app_release",
        "onStreamMetadataChanged",
        "frameRate",
        "onChannelSwitchedZeroOverhead",
        "channel",
        "Lcom/gunes/tv/Channel;",
        "snapshotTelemetry",
        "Lcom/gunes/tv/GunesVisionProEngine$VisionTelemetry;",
        "syncPlayerEffectPipeline",
        "shouldRunShader",
        "effectivePreset",
        "gpuTier",
        "applyFrameRateMatching",
        "Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;",
        "enabled",
        "fps",
        "Preset",
        "VisionUniformParams",
        "ExtraBoosters",
        "AfrStatusResult",
        "VisionTelemetry",
        "HardwareGpuTier",
        "MaxResolutionCapEffect",
        "VisionProGlEffect",
        "VisionProShaderProgram",
        "app_release"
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
.field public static final $stable:I

.field public static final INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

.field private static final LIVE_VISION_EFFECT:Landroidx/media3/common/Effect;

.field private static final LIVE_VISION_EFFECT_TV_LITE:Landroidx/media3/common/Effect;

.field private static final PREFS_CHANNEL_VISION:Ljava/lang/String; = "gunes_vision_channel_memory"

.field private static final TAG:Ljava/lang/String; = "GunesVisionPro"

.field private static final TV_1080P_CAP_EFFECT:Landroidx/media3/common/Effect;

.field private static volatile activeBoosters:Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;

.field private static volatile activeParams:Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;

.field private static volatile avgGpuFrameCpuSubmitMs:F

.field private static volatile detectedHardwareTier:Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

.field private static volatile glRendererStringCache:Ljava/lang/String;

.field private static volatile interactiveWipeEnabled:Z

.field private static volatile interactiveWipePosition:F

.field private static volatile lastCategoryHint:Ljava/lang/String;

.field private static volatile lastChannelId:Ljava/lang/String;

.field private static volatile lastContextIsLive:Z

.field private static volatile lastTitleHint:Ljava/lang/String;

.field private static final playerEffectState:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroidx/media3/exoplayer/ExoPlayer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile renderedShaderFrames:J

.field private static volatile resolvedEffectivePreset:Lcom/gunes/tv/GunesVisionProEngine$Preset;

.field private static volatile screenPhysicalMaxLongPx:I

.field private static volatile screenPhysicalMaxShortPx:I

.field private static volatile selectedPreset:Lcom/gunes/tv/GunesVisionProEngine$Preset;

.field private static volatile streamFrameRate:F

.field private static volatile streamSourceHeight:I

.field private static volatile streamSourceWidth:I

.field private static volatile zoomLoupeEnabled:Z


# direct methods
.method public static synthetic $r8$lambda$Y5FUkgDcoYTsS-9ilHPnIauvSS0(F)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/gunes/tv/GunesVisionProEngine;->applyFrameRateMatching$lambda$7(F)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/gunes/tv/GunesVisionProEngine;

    invoke-direct {v0}, Lcom/gunes/tv/GunesVisionProEngine;-><init>()V

    sput-object v0, Lcom/gunes/tv/GunesVisionProEngine;->INSTANCE:Lcom/gunes/tv/GunesVisionProEngine;

    .line 192
    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine$Preset;->OFF:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    sput-object v1, Lcom/gunes/tv/GunesVisionProEngine;->selectedPreset:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    .line 196
    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine$Preset;->OFF:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    sput-object v1, Lcom/gunes/tv/GunesVisionProEngine;->resolvedEffectivePreset:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    .line 200
    new-instance v2, Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;

    const/16 v7, 0xf

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;-><init>(ZZZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v2, Lcom/gunes/tv/GunesVisionProEngine;->activeBoosters:Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;

    .line 204
    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine$Preset;->OFF:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    const/16 v7, 0x3e

    const/4 v2, 0x0

    invoke-static/range {v0 .. v8}, Lcom/gunes/tv/GunesVisionProEngine;->paramsForPreset$app_release$default(Lcom/gunes/tv/GunesVisionProEngine;Lcom/gunes/tv/GunesVisionProEngine$Preset;IIIIIILjava/lang/Object;)Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;

    move-result-object v0

    sput-object v0, Lcom/gunes/tv/GunesVisionProEngine;->activeParams:Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;

    const/high16 v0, 0x3f000000    # 0.5f

    .line 214
    sput v0, Lcom/gunes/tv/GunesVisionProEngine;->interactiveWipePosition:F

    const/16 v0, 0x780

    .line 233
    sput v0, Lcom/gunes/tv/GunesVisionProEngine;->screenPhysicalMaxLongPx:I

    const/16 v1, 0x438

    .line 236
    sput v1, Lcom/gunes/tv/GunesVisionProEngine;->screenPhysicalMaxShortPx:I

    const v2, 0x3e3851ec    # 0.18f

    .line 239
    sput v2, Lcom/gunes/tv/GunesVisionProEngine;->avgGpuFrameCpuSubmitMs:F

    const/4 v2, 0x1

    .line 242
    sput-boolean v2, Lcom/gunes/tv/GunesVisionProEngine;->lastContextIsLive:Z

    .line 248
    const-string v3, ""

    sput-object v3, Lcom/gunes/tv/GunesVisionProEngine;->lastTitleHint:Ljava/lang/String;

    .line 251
    sput-object v3, Lcom/gunes/tv/GunesVisionProEngine;->lastCategoryHint:Ljava/lang/String;

    .line 287
    sget-object v4, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->FULL_PRO:Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    sput-object v4, Lcom/gunes/tv/GunesVisionProEngine;->detectedHardwareTier:Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    .line 291
    sput-object v3, Lcom/gunes/tv/GunesVisionProEngine;->glRendererStringCache:Ljava/lang/String;

    .line 294
    new-instance v3, Ljava/util/WeakHashMap;

    invoke-direct {v3}, Ljava/util/WeakHashMap;-><init>()V

    check-cast v3, Ljava/util/Map;

    invoke-static {v3}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    const-string/jumbo v4, "synchronizedMap(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v3, Lcom/gunes/tv/GunesVisionProEngine;->playerEffectState:Ljava/util/Map;

    .line 296
    new-instance v3, Lcom/gunes/tv/GunesVisionProEngine$VisionProGlEffect;

    const/4 v4, 0x0

    const/4 v5, 0x4

    invoke-direct {v3, v4, v5}, Lcom/gunes/tv/GunesVisionProEngine$VisionProGlEffect;-><init>(ZI)V

    check-cast v3, Landroidx/media3/common/Effect;

    sput-object v3, Lcom/gunes/tv/GunesVisionProEngine;->LIVE_VISION_EFFECT:Landroidx/media3/common/Effect;

    .line 297
    new-instance v3, Lcom/gunes/tv/GunesVisionProEngine$VisionProGlEffect;

    const/4 v4, 0x3

    invoke-direct {v3, v2, v4}, Lcom/gunes/tv/GunesVisionProEngine$VisionProGlEffect;-><init>(ZI)V

    check-cast v3, Landroidx/media3/common/Effect;

    sput-object v3, Lcom/gunes/tv/GunesVisionProEngine;->LIVE_VISION_EFFECT_TV_LITE:Landroidx/media3/common/Effect;

    .line 299
    new-instance v2, Lcom/gunes/tv/GunesVisionProEngine$MaxResolutionCapEffect;

    invoke-direct {v2, v0, v1}, Lcom/gunes/tv/GunesVisionProEngine$MaxResolutionCapEffect;-><init>(II)V

    check-cast v2, Landroidx/media3/common/Effect;

    sput-object v2, Lcom/gunes/tv/GunesVisionProEngine;->TV_1080P_CAP_EFFECT:Landroidx/media3/common/Effect;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/GunesVisionProEngine;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$getAvgGpuFrameCpuSubmitMs$p()F
    .locals 1

    .line 57
    sget v0, Lcom/gunes/tv/GunesVisionProEngine;->avgGpuFrameCpuSubmitMs:F

    return v0
.end method

.method public static final synthetic access$getGlRendererStringCache$p()Ljava/lang/String;
    .locals 1

    .line 57
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->glRendererStringCache:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getScreenPhysicalMaxLongPx$p()I
    .locals 1

    .line 57
    sget v0, Lcom/gunes/tv/GunesVisionProEngine;->screenPhysicalMaxLongPx:I

    return v0
.end method

.method public static final synthetic access$getScreenPhysicalMaxShortPx$p()I
    .locals 1

    .line 57
    sget v0, Lcom/gunes/tv/GunesVisionProEngine;->screenPhysicalMaxShortPx:I

    return v0
.end method

.method public static final synthetic access$setAvgGpuFrameCpuSubmitMs$p(F)V
    .locals 0

    .line 57
    sput p0, Lcom/gunes/tv/GunesVisionProEngine;->avgGpuFrameCpuSubmitMs:F

    return-void
.end method

.method public static final synthetic access$setGlRendererStringCache$p(Ljava/lang/String;)V
    .locals 0

    .line 57
    sput-object p0, Lcom/gunes/tv/GunesVisionProEngine;->glRendererStringCache:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$setRenderedShaderFrames$p(J)V
    .locals 0

    .line 57
    sput-wide p0, Lcom/gunes/tv/GunesVisionProEngine;->renderedShaderFrames:J

    return-void
.end method

.method public static synthetic applyFrameRateMatching$default(Lcom/gunes/tv/GunesVisionProEngine;Landroid/app/Activity;Landroidx/media3/exoplayer/ExoPlayer;ZFILjava/lang/Object;)Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    .line 914
    sget p4, Lcom/gunes/tv/GunesVisionProEngine;->streamFrameRate:F

    .line 910
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/gunes/tv/GunesVisionProEngine;->applyFrameRateMatching(Landroid/app/Activity;Landroidx/media3/exoplayer/ExoPlayer;ZF)Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;

    move-result-object p0

    return-object p0
.end method

.method private static final applyFrameRateMatching$lambda$7(F)Ljava/lang/CharSequence;
    .locals 1

    .line 1005
    invoke-static {p0}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "Hz"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method

.method private static final computeWhiteLineProtectionMask$glSmoothstep(FFF)F
    .locals 0

    sub-float/2addr p2, p0

    sub-float/2addr p1, p0

    div-float/2addr p2, p1

    const/4 p0, 0x0

    const/high16 p1, 0x3f800000    # 1.0f

    .line 702
    invoke-static {p2, p0, p1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p0

    mul-float p1, p0, p0

    const/high16 p2, 0x40000000    # 2.0f

    mul-float/2addr p0, p2

    const/high16 p2, 0x40400000    # 3.0f

    sub-float/2addr p2, p0

    mul-float/2addr p1, p2

    return p1
.end method

.method public static synthetic paramsForPreset$app_release$default(Lcom/gunes/tv/GunesVisionProEngine;Lcom/gunes/tv/GunesVisionProEngine$Preset;IIIIIILjava/lang/Object;)Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;
    .locals 7

    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_0

    const/4 p2, 0x0

    :cond_0
    move v2, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_1

    const/16 p3, 0x41

    :cond_1
    move v3, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_2

    const/16 p4, 0x44

    :cond_2
    move v4, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_3

    const/16 p5, 0x3a

    :cond_3
    move v5, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_4

    const/16 p6, 0x40

    :cond_4
    move-object v0, p0

    move-object v1, p1

    move v6, p6

    .line 572
    invoke-virtual/range {v0 .. v6}, Lcom/gunes/tv/GunesVisionProEngine;->paramsForPreset$app_release(Lcom/gunes/tv/GunesVisionProEngine$Preset;IIIII)Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;

    move-result-object p0

    return-object p0
.end method

.method private final resolveDeviceGpuTier(Landroid/content/Context;)Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;
    .locals 11

    .line 336
    const-string v0, "activity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/app/ActivityManager;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Landroid/app/ActivityManager;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_1

    .line 337
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getDeviceConfigurationInfo()Landroid/content/pm/ConfigurationInfo;

    move-result-object v1

    if-eqz v1, :cond_1

    iget v1, v1, Landroid/content/pm/ConfigurationInfo;->reqGlEsVersion:I

    goto :goto_1

    :cond_1
    const/high16 v1, 0x30000

    :goto_1
    move v4, v1

    const/4 v1, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    .line 338
    invoke-virtual {v0}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result v5

    if-ne v5, v1, :cond_2

    move v6, v1

    goto :goto_2

    :cond_2
    move v6, v3

    .line 339
    :goto_2
    new-instance v5, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v5}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 340
    :try_start_0
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v7, p0

    check-cast v7, Lcom/gunes/tv/GunesVisionProEngine;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v5}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_3
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    :goto_3
    iget-wide v7, v5, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide/16 v9, 0x0

    cmp-long v0, v7, v9

    if-lez v0, :cond_4

    iget-wide v7, v5, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide/32 v9, 0x100000

    div-long/2addr v7, v9

    goto :goto_4

    :cond_4
    const-wide/16 v7, 0x1000

    .line 342
    :goto_4
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 343
    const-string v0, "android.software.leanback"

    invoke-virtual {p1, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 344
    const-string v0, "android.hardware.type.television"

    invoke-virtual {p1, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_5

    :cond_5
    move v5, v3

    goto :goto_6

    :cond_6
    :goto_5
    move v5, v1

    .line 345
    :goto_6
    sget-object p1, Landroid/os/Build;->BOARD:Ljava/lang/String;

    const-string v0, ""

    if-nez p1, :cond_7

    move-object p1, v0

    :cond_7
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_9

    sget-object p1, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    if-nez p1, :cond_8

    goto :goto_7

    :cond_8
    move-object v0, p1

    :goto_7
    move-object p1, v0

    :cond_9
    move-object v9, p1

    check-cast v9, Ljava/lang/String;

    .line 352
    sget-object v10, Lcom/gunes/tv/GunesVisionProEngine;->glRendererStringCache:Ljava/lang/String;

    move-object v3, p0

    .line 346
    invoke-virtual/range {v3 .. v10}, Lcom/gunes/tv/GunesVisionProEngine;->classifyHardwareGpuTier$app_release(IZZJLjava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    move-result-object p1

    .line 354
    sput-object p1, Lcom/gunes/tv/GunesVisionProEngine;->detectedHardwareTier:Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    return-object p1
.end method

.method public static synthetic syncAndApply$default(Lcom/gunes/tv/GunesVisionProEngine;Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;ILjava/lang/Object;)V
    .locals 8

    and-int/lit8 v0, p8, 0x4

    if-eqz v0, :cond_0

    .line 731
    sget-boolean p3, Lcom/gunes/tv/GunesVisionProEngine;->lastContextIsLive:Z

    :cond_0
    move v3, p3

    and-int/lit8 p3, p8, 0x8

    if-eqz p3, :cond_1

    .line 732
    sget-object p4, Lcom/gunes/tv/GunesVisionProEngine;->lastChannelId:Ljava/lang/String;

    :cond_1
    move-object v4, p4

    and-int/lit8 p3, p8, 0x10

    if-eqz p3, :cond_2

    .line 733
    sget-object p5, Lcom/gunes/tv/GunesVisionProEngine;->lastTitleHint:Ljava/lang/String;

    :cond_2
    move-object v5, p5

    and-int/lit8 p3, p8, 0x20

    if-eqz p3, :cond_3

    .line 734
    sget-object p6, Lcom/gunes/tv/GunesVisionProEngine;->lastCategoryHint:Ljava/lang/String;

    :cond_3
    move-object v6, p6

    and-int/lit8 p3, p8, 0x40

    if-eqz p3, :cond_4

    const/4 p3, 0x0

    move-object v7, p3

    goto :goto_0

    :cond_4
    move-object v7, p7

    :goto_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    .line 728
    invoke-virtual/range {v0 .. v7}, Lcom/gunes/tv/GunesVisionProEngine;->syncAndApply(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;)V

    return-void
.end method

.method private final syncPlayerEffectPipeline(Landroidx/media3/exoplayer/ExoPlayer;ZLcom/gunes/tv/GunesVisionProEngine$Preset;Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;)V
    .locals 6

    .line 880
    const-string v0, "OFF"

    const-string v1, "GunesVisionPro"

    .line 0
    const-string/jumbo v2, "\u2728 G\u00fcne\u015f Vision Pro GPU aktif (mod="

    .line 881
    :try_start_0
    sget-object v3, Lcom/gunes/tv/GunesVisionProEngine;->playerEffectState:Ljava/util/Map;

    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez p2, :cond_1

    if-nez v4, :cond_0

    goto :goto_1

    .line 885
    :cond_0
    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    .line 886
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p2

    invoke-interface {p1, p2}, Landroidx/media3/exoplayer/ExoPlayer;->setVideoEffects(Ljava/util/List;)V

    .line 887
    invoke-interface {v3, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 888
    const-string/jumbo p2, "\u26a1 G\u00fcne\u015f Vision Pro s\u0131f\u0131r-FBO ge\u00e7i\u015f moduna al\u0131nd\u0131 (0 ek GPU y\u00fck\u00fc)"

    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 893
    :cond_1
    invoke-virtual {p4}, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->name()Ljava/lang/String;

    move-result-object p2

    .line 894
    invoke-static {v4, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 895
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine$WhenMappings;->$EnumSwitchMapping$1:[I

    invoke-virtual {p4}, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->ordinal()I

    move-result p4

    aget p4, v0, p4

    const/4 v0, 0x2

    const/4 v4, 0x1

    if-eq p4, v4, :cond_3

    if-eq p4, v0, :cond_3

    const/4 v0, 0x3

    if-ne p4, v0, :cond_2

    .line 898
    sget-object p4, Lcom/gunes/tv/GunesVisionProEngine;->LIVE_VISION_EFFECT:Landroidx/media3/common/Effect;

    invoke-static {p4}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p4

    goto :goto_0

    .line 895
    :cond_2
    new-instance p2, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p2}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p2

    .line 897
    :cond_3
    new-array p4, v0, [Landroidx/media3/common/Effect;

    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->TV_1080P_CAP_EFFECT:Landroidx/media3/common/Effect;

    const/4 v5, 0x0

    aput-object v0, p4, v5

    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->LIVE_VISION_EFFECT_TV_LITE:Landroidx/media3/common/Effect;

    aput-object v0, p4, v4

    invoke-static {p4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p4

    .line 900
    :goto_0
    invoke-interface {p1, p4}, Landroidx/media3/exoplayer/ExoPlayer;->setVideoEffects(Ljava/util/List;)V

    .line 901
    invoke-interface {v3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 902
    invoke-virtual {p3}, Lcom/gunes/tv/GunesVisionProEngine$Preset;->getId()Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ", profil="

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    :goto_1
    return-void

    :catchall_0
    move-exception p2

    .line 905
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "G\u00fcne\u015f Vision Pro GPU efekti g\u00fcncellenemedi: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 906
    sget-object p2, Lcom/gunes/tv/GunesVisionProEngine;->playerEffectState:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final applyFrameRateMatching(Landroid/app/Activity;Landroidx/media3/exoplayer/ExoPlayer;ZF)Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;
    .locals 17

    move-object/from16 v0, p2

    const-string v1, "player"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 916
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v2, p0

    check-cast v2, Lcom/gunes/tv/GunesVisionProEngine;

    if-eqz p3, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    const/high16 v2, -0x80000000

    .line 917
    :goto_0
    invoke-interface {v0, v2}, Landroidx/media3/exoplayer/ExoPlayer;->setVideoChangeFrameRateStrategy(I)V

    .line 922
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 916
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    const/high16 v2, 0x42700000    # 60.0f

    const/4 v3, 0x0

    if-eqz p1, :cond_19

    .line 927
    invoke-virtual/range {p1 .. p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    if-nez v4, :cond_1

    new-instance v0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;

    const-string v4, "Pencere haz\u0131r de\u011fil."

    invoke-direct {v0, v1, v3, v2, v4}, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;-><init>(ZLjava/lang/Float;FLjava/lang/String;)V

    return-object v0

    .line 930
    :cond_1
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/gunes/tv/GunesVisionProEngine;

    .line 931
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1e

    if-lt v0, v5, :cond_2

    .line 932
    invoke-static/range {p1 .. p1}, Lcom/gunes/tv/GunesTvApp$$ExternalSyntheticApiModelOutline0;->m(Landroid/app/Activity;)Landroid/view/Display;

    move-result-object v0

    if-nez v0, :cond_3

    invoke-virtual {v4}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    goto :goto_2

    .line 934
    :cond_2
    invoke-virtual {v4}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 930
    :cond_3
    :goto_2
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 936
    :goto_3
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    move-object v0, v3

    :cond_4
    check-cast v0, Landroid/view/Display;

    if-eqz v0, :cond_5

    .line 938
    invoke-virtual {v0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v5

    goto :goto_4

    :cond_5
    move-object v5, v3

    :goto_4
    if-eqz v5, :cond_6

    .line 939
    invoke-virtual {v5}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v2

    :cond_6
    move v6, v2

    if-eqz v0, :cond_9

    if-eqz v5, :cond_9

    .line 941
    invoke-virtual {v0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v0

    const-string v2, "getSupportedModes(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, [Ljava/lang/Object;

    .line 1591
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 1592
    array-length v7, v0

    move v8, v1

    :goto_5
    if-ge v8, v7, :cond_8

    aget-object v9, v0, v8

    move-object v10, v9

    check-cast v10, Landroid/view/Display$Mode;

    .line 942
    invoke-virtual {v10}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v11

    invoke-virtual {v5}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v12

    if-ne v11, v12, :cond_7

    .line 943
    invoke-virtual {v10}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v10

    invoke-virtual {v5}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v11

    if-ne v10, v11, :cond_7

    .line 1592
    invoke-interface {v2, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_7
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    .line 1593
    :cond_8
    check-cast v2, Ljava/util/List;

    goto :goto_6

    .line 946
    :cond_9
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    .line 948
    :goto_6
    check-cast v2, Ljava/lang/Iterable;

    .line 1594
    new-instance v0, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v2, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v0, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 1595
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/high16 v8, 0x41200000    # 10.0f

    if-eqz v7, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 1596
    check-cast v7, Landroid/view/Display$Mode;

    .line 948
    invoke-virtual {v7}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v7

    mul-float/2addr v7, v8

    invoke-static {v7}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    .line 1596
    invoke-interface {v0, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 1597
    :cond_a
    check-cast v0, Ljava/util/List;

    .line 1594
    check-cast v0, Ljava/lang/Iterable;

    .line 948
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->sorted(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 949
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    const/4 v7, 0x1

    if-le v5, v7, :cond_b

    move v5, v7

    goto :goto_8

    :cond_b
    move v5, v1

    :goto_8
    if-nez p3, :cond_d

    .line 952
    :try_start_2
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/gunes/tv/GunesVisionProEngine;

    .line 953
    invoke-virtual {v4}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 954
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    if-eqz v2, :cond_c

    .line 955
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    .line 956
    invoke-virtual {v4, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 958
    :cond_c
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 952
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_9

    :catchall_2
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 959
    :goto_9
    new-instance v0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;

    invoke-static {v6}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\ud83c\udf9e\ufe0f Kare h\u0131z\u0131 e\u015fleme kapat\u0131ld\u0131 ("

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "Hz)"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v5, v3, v6, v1}, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;-><init>(ZLjava/lang/Float;FLjava/lang/String;)V

    return-object v0

    :cond_d
    if-nez v5, :cond_f

    cmpl-float v0, p4, v8

    if-lez v0, :cond_e

    .line 963
    invoke-static/range {p4 .. p4}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "fps yay\u0131n \u2022 "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    :cond_e
    const-string v0, ""

    .line 964
    :goto_a
    new-instance v2, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;

    .line 968
    invoke-static {v6}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v7, "\u2139\ufe0f Bu cihaz\u0131n ekran\u0131 sabit "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "Hz ("

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "50/24Hz ge\u00e7i\u015fi Android TV ekranlar\u0131nda \u00e7al\u0131\u015f\u0131r)"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 964
    invoke-direct {v2, v1, v3, v6, v0}, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;-><init>(ZLjava/lang/Float;FLjava/lang/String;)V

    return-object v2

    :cond_f
    cmpl-float v1, p4, v8

    if-lez v1, :cond_10

    move/from16 v5, p4

    goto :goto_b

    :cond_10
    const/high16 v1, 0x42480000    # 50.0f

    move v5, v1

    .line 1598
    :goto_b
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    .line 1599
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const v9, 0x3df5c28f    # 0.12f

    const/high16 v10, 0x3f800000    # 1.0f

    if-nez v1, :cond_11

    move-object v1, v3

    goto/16 :goto_e

    .line 1600
    :cond_11
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 1601
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_12

    goto :goto_e

    .line 1602
    :cond_12
    move-object v2, v1

    check-cast v2, Landroid/view/Display$Mode;

    .line 974
    invoke-virtual {v2}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v2

    div-float v11, v2, v5

    float-to-double v11, v11

    .line 976
    invoke-static {v11, v12}, Ljava/lang/Math;->rint(D)D

    move-result-wide v11

    double-to-float v11, v11

    invoke-static {v11, v10}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v11

    mul-float v12, v5, v11

    sub-float/2addr v2, v12

    .line 977
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v12, v2, v9

    const v13, 0x3c23d70a    # 0.01f

    const/high16 v14, 0x42c80000    # 100.0f

    if-gez v12, :cond_13

    sub-float/2addr v11, v10

    mul-float/2addr v11, v13

    add-float/2addr v2, v11

    goto :goto_c

    :cond_13
    add-float/2addr v2, v14

    .line 1604
    :goto_c
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 1605
    move-object v12, v11

    check-cast v12, Landroid/view/Display$Mode;

    .line 974
    invoke-virtual {v12}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v12

    div-float v15, v12, v5

    move/from16 p1, v13

    move/from16 p2, v14

    float-to-double v13, v15

    .line 976
    invoke-static {v13, v14}, Ljava/lang/Math;->rint(D)D

    move-result-wide v13

    double-to-float v13, v13

    invoke-static {v13, v10}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v13

    mul-float v14, v5, v13

    sub-float/2addr v12, v14

    .line 977
    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v12

    cmpg-float v14, v12, v9

    if-gez v14, :cond_14

    sub-float/2addr v13, v10

    mul-float v13, v13, p1

    add-float/2addr v12, v13

    goto :goto_d

    :cond_14
    add-float v12, v12, p2

    .line 1606
    :goto_d
    invoke-static {v2, v12}, Ljava/lang/Float;->compare(FF)I

    move-result v13

    if-lez v13, :cond_15

    move-object v1, v11

    move v2, v12

    .line 1610
    :cond_15
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-nez v11, :cond_18

    .line 973
    :goto_e
    check-cast v1, Landroid/view/Display$Mode;

    if-eqz v1, :cond_17

    .line 986
    invoke-virtual {v1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v2

    div-float/2addr v2, v5

    float-to-double v11, v2

    .line 987
    invoke-static {v11, v12}, Ljava/lang/Math;->rint(D)D

    move-result-wide v11

    double-to-float v2, v11

    invoke-static {v2, v10}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v2

    .line 988
    invoke-virtual {v1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v8

    mul-float/2addr v2, v5

    sub-float/2addr v8, v2

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v9

    if-gez v2, :cond_17

    .line 989
    :try_start_3
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/gunes/tv/GunesVisionProEngine;

    .line 990
    invoke-virtual {v4}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getModeId()I

    move-result v2

    if-eq v0, v2, :cond_16

    .line 991
    invoke-virtual {v4}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 992
    invoke-virtual {v1}, Landroid/view/Display$Mode;->getModeId()I

    move-result v2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    .line 993
    invoke-virtual {v4, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 995
    :cond_16
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 989
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_f

    :catchall_3
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 996
    :goto_f
    new-instance v0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;

    .line 998
    invoke-virtual {v1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    .line 999
    invoke-virtual {v1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v3

    .line 1000
    invoke-virtual {v1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v1

    invoke-static {v1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v1

    invoke-static {v5}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u2705 Ekran "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "Hz moduna kilitlendi ("

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "fps ak\u0131\u015f ile 1:1 s\u0131f\u0131r titreme!)"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 996
    invoke-direct {v0, v7, v2, v3, v1}, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;-><init>(ZLjava/lang/Float;FLjava/lang/String;)V

    return-object v0

    .line 1005
    :cond_17
    move-object v8, v0

    check-cast v8, Ljava/lang/Iterable;

    const-string v0, "/"

    move-object v9, v0

    check-cast v9, Ljava/lang/CharSequence;

    new-instance v14, Lcom/gunes/tv/GunesVisionProEngine$$ExternalSyntheticLambda1;

    invoke-direct {v14}, Lcom/gunes/tv/GunesVisionProEngine$$ExternalSyntheticLambda1;-><init>()V

    const/16 v15, 0x1e

    const/16 v16, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v8 .. v16}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1006
    new-instance v1, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;

    .line 1010
    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\ud83c\udf9e\ufe0f AFR A\u00e7\u0131k (Desteklenen ekran h\u0131zlar\u0131: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1006
    invoke-direct {v1, v7, v3, v6, v0}, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;-><init>(ZLjava/lang/Float;FLjava/lang/String;)V

    return-object v1

    :cond_18
    move/from16 v13, p1

    move/from16 v14, p2

    goto/16 :goto_c

    .line 925
    :cond_19
    new-instance v0, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;

    const-string v4, "Bu Android s\u00fcr\u00fcm\u00fc ekran yenileme h\u0131z\u0131 ge\u00e7i\u015fini desteklemiyor."

    invoke-direct {v0, v1, v3, v2, v4}, Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;-><init>(ZLjava/lang/Float;FLjava/lang/String;)V

    return-object v0
.end method

.method public final classifyAutoScenePreset$app_release(ZLjava/lang/String;Ljava/lang/String;II)Lcom/gunes/tv/GunesVisionProEngine$Preset;
    .locals 2

    .line 518
    const-string p4, ""

    if-nez p2, :cond_0

    move-object p2, p4

    :cond_0
    if-nez p3, :cond_1

    move-object p3, p4

    :cond_1
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string/jumbo p3, "tr"

    invoke-static {p3}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object p3

    const-string p4, "forLanguageTag(...)"

    invoke-static {p3, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    const-string/jumbo p3, "toLowerCase(...)"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 520
    check-cast p2, Ljava/lang/CharSequence;

    const-string p3, "anime"

    check-cast p3, Ljava/lang/CharSequence;

    const/4 p4, 0x0

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_c

    const-string/jumbo p3, "\u00e7izgi"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_c

    const-string p3, "cizgi"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_c

    .line 521
    const-string p3, "cartoon"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_c

    const-string/jumbo p3, "\u00e7ocuk"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_c

    const-string p3, "cocuk"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_c

    .line 522
    const-string p3, "minika"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_c

    const-string p3, "disney"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_c

    const-string p3, "nick"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_c

    .line 523
    const-string p3, "animation"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    goto/16 :goto_4

    .line 528
    :cond_2
    const-string/jumbo p3, "spor"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_b

    const-string/jumbo p3, "sport"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_b

    const-string p3, "bein"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_b

    .line 529
    const-string/jumbo p3, "s sport"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_b

    const-string/jumbo p3, "ssport"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_b

    const-string/jumbo p3, "tivibu spor"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_b

    .line 530
    const-string/jumbo p3, "smart spor"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_b

    const-string p3, "futbol"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_b

    const-string p3, "ma\u00e7"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_b

    .line 531
    const-string p3, "mac "

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_b

    const-string p3, "eurosport"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_b

    const-string p3, "nba"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_b

    .line 532
    const-string p3, "f1"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_b

    const-string/jumbo p3, "stadyum"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_b

    const-string p3, "fb tv"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_b

    .line 533
    const-string p3, "gs tv"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_b

    const-string p3, "bjk"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_b

    const-string p3, "ht spor"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_b

    .line 534
    const-string p3, "a spor"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_b

    const-string p3, "exxen spor"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_b

    const-string/jumbo p3, "tabii spor"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    goto/16 :goto_3

    .line 539
    :cond_3
    const-string p3, "belgesel"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_a

    const-string p3, "nat geo"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_a

    .line 540
    const-string p3, "national geographic"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_a

    const-string p3, "discovery"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_a

    .line 541
    const-string p3, "animal"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_a

    const-string p3, "bbc earth"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_a

    .line 542
    const-string p3, "history"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_a

    const-string/jumbo p3, "yaban"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_a

    .line 543
    const-string p3, "do\u011fa"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_a

    const-string p3, "doga"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    goto/16 :goto_2

    .line 548
    :cond_4
    const-string p3, "haber"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_9

    const-string p3, "cnn"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_9

    const-string p3, "ntv"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_9

    .line 549
    const-string/jumbo p3, "s\u00f6zc\u00fc"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_9

    const-string/jumbo p3, "sozcu"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_9

    const-string p3, "halk tv"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_9

    .line 550
    const-string/jumbo p3, "ulke"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_9

    const-string/jumbo p3, "\u00fclke"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_9

    const-string p3, "24 tv"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_9

    .line 551
    const-string/jumbo p3, "tv100"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_9

    const-string p3, "habert\u00fcrk"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_9

    const-string p3, "haberturk"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_9

    .line 552
    const-string p3, "a para"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_9

    const-string p3, "bloomberg"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_9

    const-string p3, "ekot\u00fcrk"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_9

    .line 553
    const-string p3, "news"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_9

    const-string p3, "cnbc"

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p2, p3, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_5

    goto :goto_1

    :cond_5
    const/4 p3, 0x1

    if-gt p3, p5, :cond_6

    const/16 p3, 0x245

    if-ge p5, p3, :cond_6

    .line 559
    sget-object p1, Lcom/gunes/tv/GunesVisionProEngine$Preset;->SD_RESTORATION:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    return-object p1

    :cond_6
    if-eqz p1, :cond_8

    .line 562
    const-string/jumbo p1, "sinema"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p2, p1, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    const-string p1, "film"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p2, p1, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    .line 563
    const-string p1, "movie"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p2, p1, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    const-string p1, "dizi"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p2, p1, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    .line 564
    const-string p1, "cinema"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p2, p1, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    const-string p1, "box office"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p2, p1, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    const-string p1, "fx"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p2, p1, p4, v0, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_0

    .line 569
    :cond_7
    sget-object p1, Lcom/gunes/tv/GunesVisionProEngine$Preset;->STUDIO_NEWS_CRYSTAL:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    return-object p1

    .line 566
    :cond_8
    :goto_0
    sget-object p1, Lcom/gunes/tv/GunesVisionProEngine$Preset;->CINEMA_OLED_HDR:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    return-object p1

    .line 555
    :cond_9
    :goto_1
    sget-object p1, Lcom/gunes/tv/GunesVisionProEngine$Preset;->STUDIO_NEWS_CRYSTAL:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    return-object p1

    .line 545
    :cond_a
    :goto_2
    sget-object p1, Lcom/gunes/tv/GunesVisionProEngine$Preset;->DOCUMENTARY_VIVID:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    return-object p1

    .line 536
    :cond_b
    :goto_3
    sget-object p1, Lcom/gunes/tv/GunesVisionProEngine$Preset;->STADIUM_ULTRA:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    return-object p1

    .line 525
    :cond_c
    :goto_4
    sget-object p1, Lcom/gunes/tv/GunesVisionProEngine$Preset;->ANIME_LINE_ART:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    return-object p1
.end method

.method public final classifyHardwareGpuTier$app_release(IZZJLjava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;
    .locals 17

    move/from16 v0, p1

    move-object/from16 v1, p6

    move-object/from16 v2, p7

    const-string v3, "boardPlatform"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "glRendererHint"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 309
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "US"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "toLowerCase(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 310
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v5, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x1

    if-gt v3, v0, :cond_0

    const/high16 v4, 0x30000

    if-ge v0, v4, :cond_0

    goto/16 :goto_2

    .line 313
    :cond_0
    check-cast v2, Ljava/lang/CharSequence;

    const-string v0, "mali-400"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v2, v0, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 314
    const-string v0, "mali-450"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 315
    const-string/jumbo v0, "videocore"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 316
    const-string/jumbo v0, "sgx"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_2

    .line 321
    :cond_1
    const-string v0, "gx"

    invoke-static {v1, v0, v4, v5, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 322
    const-string v0, "meson"

    invoke-static {v1, v0, v4, v5, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 323
    const-string v15, "h616"

    const-string v16, "h313"

    const-string v7, "g12a"

    const-string v8, "g12b"

    const-string/jumbo v9, "sm1"

    const-string/jumbo v10, "sc2"

    const-string/jumbo v11, "s4"

    const-string/jumbo v12, "rk322x"

    const-string/jumbo v13, "rk3328"

    const-string v14, "h6"

    filled-new-array/range {v7 .. v16}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    move v3, v4

    .line 324
    :cond_3
    :goto_0
    const-string v0, "mali-g31"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 325
    const-string v0, "ge8"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v2, v0, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    if-nez p3, :cond_6

    if-eqz p2, :cond_5

    const-wide/16 v0, 0x1

    cmp-long v0, v0, p4

    if-gtz v0, :cond_4

    const-wide/16 v0, 0xa29

    cmp-long v0, p4, v0

    if-gez v0, :cond_4

    goto :goto_1

    :cond_4
    if-eqz v3, :cond_5

    goto :goto_1

    .line 332
    :cond_5
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->FULL_PRO:Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    return-object v0

    .line 329
    :cond_6
    :goto_1
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->TV_BALANCED:Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    return-object v0

    .line 318
    :cond_7
    :goto_2
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;->TV_ULTRA_LITE:Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    return-object v0
.end method

.method public final combinePresetWithBoosters$app_release(Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;)Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;
    .locals 15

    move-object/from16 v0, p1

    const-string v1, "base"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "boosters"

    move-object/from16 v2, p2

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 804
    invoke-virtual {v2}, Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;->getActiveCount()I

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 806
    :cond_0
    invoke-virtual {v2}, Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;->getMotionDeblur()Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    const v1, 0x3ee66666    # 0.45f

    move v10, v1

    goto :goto_0

    :cond_1
    move v10, v3

    .line 807
    :goto_0
    invoke-virtual {v2}, Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;->getHdrTone()Z

    move-result v1

    const v4, 0x3ed70a3d    # 0.42f

    if-eqz v1, :cond_2

    move v11, v4

    goto :goto_1

    :cond_2
    move v11, v3

    .line 808
    :goto_1
    invoke-virtual {v2}, Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;->getHdrTone()Z

    move-result v1

    const v5, 0x3d4ccccd    # 0.05f

    if-eqz v1, :cond_4

    .line 809
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getContrastHdr()F

    move-result v1

    cmpg-float v1, v1, v5

    if-gez v1, :cond_3

    move v1, v4

    goto :goto_2

    :cond_3
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getContrastHdr()F

    move-result v1

    const v6, 0x3df5c28f    # 0.12f

    add-float/2addr v1, v6

    const v6, 0x3f570a3d    # 0.84f

    invoke-static {v1, v6}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v1

    goto :goto_2

    .line 810
    :cond_4
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getContrastHdr()F

    move-result v1

    .line 811
    :goto_2
    invoke-virtual {v2}, Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;->getHdrTone()Z

    move-result v6

    const v7, 0x3dcccccd    # 0.1f

    if-eqz v6, :cond_5

    .line 812
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getShadowLift()F

    move-result v6

    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v6

    goto :goto_3

    .line 813
    :cond_5
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getShadowLift()F

    move-result v6

    .line 814
    :goto_3
    invoke-virtual {v2}, Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;->getCrystalHd()Z

    move-result v8

    if-eqz v8, :cond_6

    move v12, v4

    goto :goto_4

    :cond_6
    move v12, v3

    .line 815
    :goto_4
    invoke-virtual {v2}, Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;->getCrystalHd()Z

    move-result v3

    if-eqz v3, :cond_8

    .line 816
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getSuperResSharpness()F

    move-result v3

    cmpg-float v3, v3, v5

    if-gez v3, :cond_7

    const v3, 0x3f051eb8    # 0.52f

    goto :goto_5

    :cond_7
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getSuperResSharpness()F

    move-result v3

    add-float/2addr v3, v7

    const v4, 0x3f666666    # 0.9f

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v3

    goto :goto_5

    .line 817
    :cond_8
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getSuperResSharpness()F

    move-result v3

    .line 818
    :goto_5
    invoke-virtual {v2}, Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;->getQuantumColor()Z

    move-result v2

    if-eqz v2, :cond_a

    .line 819
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getVibrance()F

    move-result v2

    cmpg-float v2, v2, v5

    if-gez v2, :cond_9

    const v2, 0x3e8f5c29    # 0.28f

    goto :goto_6

    :cond_9
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getVibrance()F

    move-result v2

    const v4, 0x3e23d70a    # 0.16f

    add-float/2addr v2, v4

    const v4, 0x3f0a3d71    # 0.54f

    invoke-static {v2, v4}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v2

    goto :goto_6

    .line 820
    :cond_a
    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->getVibrance()F

    move-result v2

    :goto_6
    move v7, v2

    const/16 v13, 0x1a6

    const/4 v14, 0x0

    const/4 v2, 0x0

    move v4, v1

    move v1, v3

    const/4 v3, 0x0

    move v5, v6

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 805
    invoke-static/range {v0 .. v14}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;->copy$default(Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;FFFFFFFFFFFFILjava/lang/Object;)Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;

    move-result-object v0

    return-object v0
.end method

.method public final computeCodecDecodedVideoSize$app_release(Landroidx/media3/common/Format;Landroid/media/MediaFormat;)Landroidx/media3/common/VideoSize;
    .locals 7

    const-string v0, "format"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_5

    .line 365
    const-string v0, "crop-right"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "crop-top"

    const-string v3, "crop-bottom"

    const-string v4, "crop-left"

    const/4 v5, 0x1

    if-eqz v1, :cond_0

    .line 366
    invoke-virtual {p2, v4}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 367
    invoke-virtual {p2, v3}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 368
    invoke-virtual {p2, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v5

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    .line 370
    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v4}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v4

    sub-int/2addr v0, v4

    add-int/2addr v0, v5

    goto :goto_1

    .line 371
    :cond_1
    const-string/jumbo v0, "width"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    goto :goto_1

    .line 372
    :cond_2
    iget v0, p1, Landroidx/media3/common/Format;->width:I

    :goto_1
    if-eqz v1, :cond_3

    .line 375
    invoke-virtual {p2, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p2

    sub-int/2addr v1, p2

    add-int/2addr v1, v5

    goto :goto_2

    .line 376
    :cond_3
    const-string v1, "height"

    invoke-virtual {p2, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {p2, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v1

    goto :goto_2

    .line 377
    :cond_4
    iget v1, p1, Landroidx/media3/common/Format;->height:I

    goto :goto_2

    .line 380
    :cond_5
    iget v0, p1, Landroidx/media3/common/Format;->width:I

    .line 381
    iget v1, p1, Landroidx/media3/common/Format;->height:I

    :goto_2
    if-lez v0, :cond_b

    if-gtz v1, :cond_6

    goto :goto_5

    .line 388
    :cond_6
    iget p2, p1, Landroidx/media3/common/Format;->pixelWidthHeightRatio:F

    const/4 v2, 0x0

    cmpl-float p2, p2, v2

    const/high16 v2, 0x3f800000    # 1.0f

    if-lez p2, :cond_8

    iget p2, p1, Landroidx/media3/common/Format;->pixelWidthHeightRatio:F

    const/high16 v3, -0x40800000    # -1.0f

    cmpg-float p2, p2, v3

    if-nez p2, :cond_7

    goto :goto_3

    .line 389
    :cond_7
    iget p2, p1, Landroidx/media3/common/Format;->pixelWidthHeightRatio:F

    goto :goto_4

    :cond_8
    :goto_3
    move p2, v2

    .line 393
    :goto_4
    iget v3, p1, Landroidx/media3/common/Format;->rotationDegrees:I

    const/16 v4, 0x5a

    if-eq v3, v4, :cond_9

    iget p1, p1, Landroidx/media3/common/Format;->rotationDegrees:I

    const/16 v3, 0x10e

    if-ne p1, v3, :cond_a

    :cond_9
    div-float p2, v2, p2

    move v6, v1

    move v1, v0

    move v0, v6

    .line 399
    :cond_a
    new-instance p1, Landroidx/media3/common/VideoSize;

    invoke-direct {p1, v0, v1, p2}, Landroidx/media3/common/VideoSize;-><init>(IIF)V

    return-object p1

    .line 385
    :cond_b
    :goto_5
    sget-object p1, Landroidx/media3/common/VideoSize;->UNKNOWN:Landroidx/media3/common/VideoSize;

    const-string p2, "UNKNOWN"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final computeTargetUpscaleSize$app_release(III)Landroidx/media3/common/util/Size;
    .locals 4

    const/4 v0, 0x2

    .line 716
    invoke-static {p1, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    .line 717
    invoke-static {p2, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p2

    .line 718
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/16 v2, 0x500

    const/16 v3, 0xa00

    .line 719
    invoke-static {p3, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p3

    if-lt v1, p3, :cond_0

    .line 720
    new-instance p3, Landroidx/media3/common/util/Size;

    invoke-direct {p3, p1, p2}, Landroidx/media3/common/util/Size;-><init>(II)V

    return-object p3

    :cond_0
    int-to-float p3, p3

    int-to-float v1, v1

    div-float/2addr p3, v1

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, 0x40000000    # 2.0f

    .line 721
    invoke-static {p3, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p3

    const v1, 0x3f8f5c29    # 1.12f

    cmpg-float v1, p3, v1

    if-gez v1, :cond_1

    .line 722
    new-instance p3, Landroidx/media3/common/util/Size;

    invoke-direct {p3, p1, p2}, Landroidx/media3/common/util/Size;-><init>(II)V

    return-object p3

    :cond_1
    int-to-float p1, p1

    mul-float/2addr p1, p3

    .line 723
    invoke-static {p1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p1

    invoke-static {p1, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    and-int/lit8 p1, p1, -0x2

    int-to-float p2, p2

    mul-float/2addr p2, p3

    .line 724
    invoke-static {p2}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p2

    invoke-static {p2, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    and-int/lit8 p2, p2, -0x2

    .line 725
    new-instance p3, Landroidx/media3/common/util/Size;

    invoke-direct {p3, p1, p2}, Landroidx/media3/common/util/Size;-><init>(II)V

    return-object p3
.end method

.method public final computeWhiteLineProtectionMask$app_release(FF)F
    .locals 3

    sub-float p1, p2, p1

    const/4 v0, 0x0

    .line 705
    invoke-static {p1, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result p1

    const v1, 0x3de147ae    # 0.11f

    const v2, 0x3e75c28f    # 0.24f

    .line 706
    invoke-static {v1, v2, p1}, Lcom/gunes/tv/GunesVisionProEngine;->computeWhiteLineProtectionMask$glSmoothstep(FFF)F

    move-result p1

    const v1, 0x3eeb851f    # 0.46f

    const v2, 0x3f266666    # 0.65f

    .line 707
    invoke-static {v1, v2, p2}, Lcom/gunes/tv/GunesVisionProEngine;->computeWhiteLineProtectionMask$glSmoothstep(FFF)F

    move-result p2

    mul-float/2addr p1, p2

    const/high16 p2, 0x3f800000    # 1.0f

    .line 708
    invoke-static {p1, v0, p2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p1

    return p1
.end method

.method public final computeWorstCaseCasDenominator$app_release(F)F
    .locals 2

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 689
    invoke-static {p1, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p1

    const v0, -0x3fccccce    # -2.7999997f

    mul-float/2addr p1, v0

    const v0, 0x41033333    # 8.2f

    add-float/2addr p1, v0

    const/high16 v0, -0x40800000    # -1.0f

    div-float/2addr v0, p1

    const/high16 p1, 0x40800000    # 4.0f

    mul-float/2addr v0, p1

    add-float/2addr v0, v1

    const p1, 0x3e99999a    # 0.3f

    .line 692
    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method

.method public final createFastSdrMediaCodecVideoRenderer(Landroid/content/Context;Landroidx/media3/exoplayer/mediacodec/MediaCodecAdapter$Factory;Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;JZLandroid/os/Handler;Landroidx/media3/exoplayer/video/VideoRendererEventListener;)Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer;
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "codecAdapterFactory"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mediaCodecSelector"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "eventHandler"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "eventListener"

    invoke-static {p8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 420
    new-instance v0, Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer$Builder;

    invoke-direct {v0, p1}, Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer$Builder;-><init>(Landroid/content/Context;)V

    .line 421
    invoke-virtual {v0, p2}, Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer$Builder;->setCodecAdapterFactory(Landroidx/media3/exoplayer/mediacodec/MediaCodecAdapter$Factory;)Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer$Builder;

    move-result-object p1

    .line 422
    invoke-virtual {p1, p3}, Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer$Builder;->setMediaCodecSelector(Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;)Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer$Builder;

    move-result-object p1

    .line 423
    invoke-virtual {p1, p4, p5}, Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer$Builder;->setAllowedJoiningTimeMs(J)Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer$Builder;

    move-result-object p1

    .line 424
    invoke-virtual {p1, p6}, Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer$Builder;->setEnableDecoderFallback(Z)Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer$Builder;

    move-result-object p1

    .line 425
    invoke-virtual {p1, p7}, Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer$Builder;->setEventHandler(Landroid/os/Handler;)Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer$Builder;

    move-result-object p1

    .line 426
    invoke-virtual {p1, p8}, Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer$Builder;->setEventListener(Landroidx/media3/exoplayer/video/VideoRendererEventListener;)Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer$Builder;

    move-result-object p1

    const/16 p2, 0x32

    .line 427
    invoke-virtual {p1, p2}, Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer$Builder;->setMaxDroppedFramesToNotify(I)Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer$Builder;

    move-result-object p1

    const-string/jumbo p2, "setMaxDroppedFramesToNotify(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 429
    new-instance p2, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;

    invoke-direct {p2, p1, p7, p8}, Lcom/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1;-><init>(Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer$Builder;Landroid/os/Handler;Landroidx/media3/exoplayer/video/VideoRendererEventListener;)V

    check-cast p2, Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer;

    return-object p2
.end method

.method public final getActiveBoosters()Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;
    .locals 1

    .line 200
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->activeBoosters:Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;

    return-object v0
.end method

.method public final getActiveParams()Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;
    .locals 1

    .line 204
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->activeParams:Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;

    return-object v0
.end method

.method public final getChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/GunesVisionProEngine$Preset;
    .locals 3

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 494
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 495
    :cond_0
    const-string v0, "gunes_vision_channel_memory"

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 496
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "ch_"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    return-object v1

    .line 497
    :cond_1
    invoke-static {}, Lcom/gunes/tv/GunesVisionProEngine$Preset;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object p2

    check-cast p2, Ljava/lang/Iterable;

    .line 1589
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/gunes/tv/GunesVisionProEngine$Preset;

    .line 497
    invoke-virtual {v2}, Lcom/gunes/tv/GunesVisionProEngine$Preset;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    move-object v1, v0

    .line 1590
    :cond_3
    check-cast v1, Lcom/gunes/tv/GunesVisionProEngine$Preset;

    :cond_4
    :goto_0
    return-object v1
.end method

.method public final getDetectedHardwareTier()Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;
    .locals 1

    .line 287
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->detectedHardwareTier:Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    return-object v0
.end method

.method public final getInteractiveWipeEnabled()Z
    .locals 1

    .line 211
    sget-boolean v0, Lcom/gunes/tv/GunesVisionProEngine;->interactiveWipeEnabled:Z

    return v0
.end method

.method public final getInteractiveWipePosition()F
    .locals 1

    .line 214
    sget v0, Lcom/gunes/tv/GunesVisionProEngine;->interactiveWipePosition:F

    return v0
.end method

.method public final getRenderedShaderFrames()J
    .locals 2

    .line 220
    sget-wide v0, Lcom/gunes/tv/GunesVisionProEngine;->renderedShaderFrames:J

    return-wide v0
.end method

.method public final getResolvedEffectivePreset()Lcom/gunes/tv/GunesVisionProEngine$Preset;
    .locals 1

    .line 196
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->resolvedEffectivePreset:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    return-object v0
.end method

.method public final getSelectedPreset()Lcom/gunes/tv/GunesVisionProEngine$Preset;
    .locals 1

    .line 192
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->selectedPreset:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    return-object v0
.end method

.method public final getZoomLoupeEnabled()Z
    .locals 1

    .line 217
    sget-boolean v0, Lcom/gunes/tv/GunesVisionProEngine;->zoomLoupeEnabled:Z

    return v0
.end method

.method public final isProcessingActive()Z
    .locals 2

    .line 208
    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->resolvedEffectivePreset:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    sget-object v1, Lcom/gunes/tv/GunesVisionProEngine$Preset;->OFF:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->activeBoosters:Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;

    invoke-virtual {v0}, Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;->getActiveCount()I

    move-result v0

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public final onChannelSwitchedZeroOverhead(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;Lcom/gunes/tv/Channel;)V
    .locals 11

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "channel"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 847
    invoke-virtual {p3}, Lcom/gunes/tv/Channel;->getId()Ljava/lang/String;

    move-result-object v5

    .line 848
    invoke-virtual {p3}, Lcom/gunes/tv/Channel;->getName()Ljava/lang/String;

    move-result-object v6

    .line 849
    invoke-virtual {p3}, Lcom/gunes/tv/Channel;->getCategory()Ljava/lang/String;

    move-result-object v7

    const/16 v9, 0x40

    const/4 v10, 0x0

    const/4 v4, 0x1

    const/4 v8, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    .line 843
    invoke-static/range {v1 .. v10}, Lcom/gunes/tv/GunesVisionProEngine;->syncAndApply$default(Lcom/gunes/tv/GunesVisionProEngine;Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;ILjava/lang/Object;)V

    return-void
.end method

.method public final onStreamMetadataChanged(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;IIFLandroid/app/Activity;)V
    .locals 10

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-lez p3, :cond_0

    .line 832
    sput p3, Lcom/gunes/tv/GunesVisionProEngine;->streamSourceWidth:I

    :cond_0
    if-lez p4, :cond_1

    .line 833
    sput p4, Lcom/gunes/tv/GunesVisionProEngine;->streamSourceHeight:I

    :cond_1
    const/4 p3, 0x0

    cmpl-float p3, p5, p3

    if-lez p3, :cond_2

    .line 834
    sput p5, Lcom/gunes/tv/GunesVisionProEngine;->streamFrameRate:F

    :cond_2
    const/16 v8, 0x3c

    const/4 v9, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v7, p6

    .line 835
    invoke-static/range {v0 .. v9}, Lcom/gunes/tv/GunesVisionProEngine;->syncAndApply$default(Lcom/gunes/tv/GunesVisionProEngine;Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;ILjava/lang/Object;)V

    return-void
.end method

.method public final paramsForPreset$app_release(Lcom/gunes/tv/GunesVisionProEngine$Preset;IIIII)Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;
    .locals 30

    move/from16 v0, p2

    move/from16 v1, p6

    const-string v2, "preset"

    move-object/from16 v3, p1

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v2, 0x7d0

    const v4, 0x3f6b851f    # 0.92f

    const v5, 0x3f0ccccd    # 0.55f

    if-lt v0, v2, :cond_0

    move v0, v5

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    const/16 v6, 0x259

    if-gt v2, v0, :cond_1

    if-ge v0, v6, :cond_1

    const v0, 0x3f8f5c29    # 1.12f

    goto :goto_0

    :cond_1
    if-gt v6, v0, :cond_2

    const/16 v2, 0x321

    if-ge v0, v2, :cond_2

    const v0, 0x3f851eb8    # 1.04f

    goto :goto_0

    :cond_2
    move v0, v4

    .line 587
    :goto_0
    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v3}, Lcom/gunes/tv/GunesVisionProEngine$Preset;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const v3, 0x3ecccccd    # 0.4f

    const/high16 v6, 0x3f800000    # 1.0f

    packed-switch v2, :pswitch_data_0

    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 674
    :pswitch_0
    new-instance v7, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;

    move/from16 v0, p4

    int-to-float v0, v0

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v0, v2

    const/4 v4, 0x0

    .line 675
    invoke-static {v0, v4, v6}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v8

    move/from16 v0, p3

    int-to-float v0, v0

    div-float v5, v0, v2

    .line 676
    invoke-static {v5, v4, v6}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v9

    move/from16 v5, p5

    int-to-float v5, v5

    div-float/2addr v5, v2

    .line 677
    invoke-static {v5, v4, v6}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v10

    int-to-float v5, v1

    div-float v2, v5, v2

    .line 678
    invoke-static {v2, v4, v6}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v11

    add-int/lit8 v1, v1, -0x32

    const/4 v2, 0x0

    .line 679
    invoke-static {v1, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x43020000    # 130.0f

    div-float/2addr v1, v2

    const v2, 0x3ee66666    # 0.45f

    invoke-static {v1, v4, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v12

    mul-float/2addr v0, v3

    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr v5, v1

    add-float/2addr v0, v5

    const/high16 v1, 0x437a0000    # 250.0f

    div-float/2addr v0, v1

    .line 681
    invoke-static {v0, v4, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v14

    const/16 v20, 0xe00

    const/16 v21, 0x0

    const v13, 0x3eb33333    # 0.35f

    const/4 v15, 0x0

    const v16, 0x3ecccccd    # 0.4f

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    .line 674
    invoke-direct/range {v7 .. v21}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;-><init>(FFFFFFFFFFFFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v7

    .line 662
    :pswitch_1
    new-instance v8, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;

    const/16 v21, 0xe00

    const/16 v22, 0x0

    const v9, 0x3f6b851f    # 0.92f

    const/4 v10, 0x0

    const v11, 0x3f59999a    # 0.85f

    const v12, 0x3f147ae1    # 0.58f

    const v13, 0x3d23d70a    # 0.04f

    const v14, 0x3e99999a    # 0.3f

    const v15, 0x3ecccccd    # 0.4f

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-direct/range {v8 .. v22}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;-><init>(FFFFFFFFFFFFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v8

    .line 650
    :pswitch_2
    new-instance v9, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;

    const v1, 0x3f3d70a4    # 0.74f

    mul-float/2addr v0, v1

    const v1, 0x3f666666    # 0.9f

    .line 651
    invoke-static {v0, v3, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v10

    const/16 v22, 0xe00

    const/16 v23, 0x0

    const v11, 0x3f2e147b    # 0.68f

    const/high16 v12, 0x3f000000    # 0.5f

    const v13, 0x3f2e147b    # 0.68f

    const v14, 0x3e0f5c29    # 0.14f

    const v15, 0x3ecccccd    # 0.4f

    const v16, 0x3ee147ae    # 0.44f

    const v17, 0x3ca3d70a    # 0.02f

    const v18, 0x3ee66666    # 0.45f

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    .line 650
    invoke-direct/range {v9 .. v23}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;-><init>(FFFFFFFFFFFFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v9

    .line 638
    :pswitch_3
    new-instance v10, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;

    const/16 v23, 0xe00

    const/16 v24, 0x0

    const v11, 0x3f6147ae    # 0.88f

    const v12, 0x3ee66666    # 0.45f

    const v13, 0x3f6b851f    # 0.92f

    const v14, 0x3f147ae1    # 0.58f

    const v15, 0x3e0f5c29    # 0.14f

    const v16, 0x3ed70a3d    # 0.42f

    const v17, 0x3e851eb8    # 0.26f

    const/16 v18, 0x0

    const v19, 0x3e99999a    # 0.3f

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-direct/range {v10 .. v24}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;-><init>(FFFFFFFFFFFFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v10

    .line 626
    :pswitch_4
    new-instance v11, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;

    const v1, 0x3f3851ec    # 0.72f

    mul-float/2addr v0, v1

    const v1, 0x3ec28f5c    # 0.38f

    const v2, 0x3f5c28f6    # 0.86f

    .line 627
    invoke-static {v0, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v12

    const/16 v24, 0xe00

    const/16 v25, 0x0

    const v13, 0x3e3851ec    # 0.18f

    const v14, 0x3ee66666    # 0.45f

    const v15, 0x3ee147ae    # 0.44f

    const v16, 0x3d4ccccd    # 0.05f

    const v17, 0x3f47ae14    # 0.78f

    const v18, 0x3e4ccccd    # 0.2f

    const/16 v19, 0x0

    const v20, 0x3ecccccd    # 0.4f

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    .line 626
    invoke-direct/range {v11 .. v25}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;-><init>(FFFFFFFFFFFFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v11

    .line 614
    :pswitch_5
    new-instance v12, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    const v1, 0x3e8f5c29    # 0.28f

    const v2, 0x3f2e147b    # 0.68f

    .line 615
    invoke-static {v0, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v13

    const/16 v25, 0xe00

    const/16 v26, 0x0

    const/4 v14, 0x0

    const v15, 0x3f6147ae    # 0.88f

    const/high16 v16, 0x3f000000    # 0.5f

    const v17, 0x3f51eb85    # 0.82f

    const v18, 0x3f0ccccd    # 0.55f

    const v19, 0x3e4ccccd    # 0.2f

    const v20, 0x3e23d70a    # 0.16f

    const/high16 v21, 0x3f400000    # 0.75f

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    .line 614
    invoke-direct/range {v12 .. v26}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;-><init>(FFFFFFFFFFFFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v12

    .line 602
    :pswitch_6
    new-instance v13, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;

    const v1, 0x3f147ae1    # 0.58f

    mul-float/2addr v0, v1

    const v1, 0x3ea3d70a    # 0.32f

    const v2, 0x3f428f5c    # 0.76f

    .line 603
    invoke-static {v0, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v14

    const/16 v26, 0xe00

    const/16 v27, 0x0

    const v15, 0x3dcccccd    # 0.1f

    const v16, 0x3f4ccccd    # 0.8f

    const v17, 0x3f47ae14    # 0.78f

    const v18, 0x3e3851ec    # 0.18f

    const v19, 0x3eb851ec    # 0.36f

    const v20, 0x3e851eb8    # 0.26f

    const v21, 0x3d23d70a    # 0.04f

    const v22, 0x3f4ccccd    # 0.8f

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    .line 602
    invoke-direct/range {v13 .. v27}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;-><init>(FFFFFFFFFFFFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v13

    .line 590
    :pswitch_7
    new-instance v14, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;

    const v1, 0x3f47ae14    # 0.78f

    mul-float/2addr v1, v0

    const v2, 0x3f70a3d7    # 0.94f

    .line 591
    invoke-static {v1, v3, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v15

    mul-float/2addr v0, v4

    .line 592
    invoke-static {v0, v5, v6}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v16

    const/16 v27, 0xe00

    const/16 v28, 0x0

    const v17, 0x3ee66666    # 0.45f

    const v18, 0x3ef5c28f    # 0.48f

    const v19, 0x3d4ccccd    # 0.05f

    const v20, 0x3ed70a3d    # 0.42f

    const v21, 0x3ea3d70a    # 0.32f

    const v22, -0x42dc28f6    # -0.04f

    const v23, 0x3dcccccd    # 0.1f

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    .line 590
    invoke-direct/range {v14 .. v28}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;-><init>(FFFFFFFFFFFFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v14

    .line 588
    :pswitch_8
    new-instance v15, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;

    const/16 v28, 0xe00

    const/16 v29, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    invoke-direct/range {v15 .. v29}, Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;-><init>(FFFFFFFFFFFFILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v15

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final setChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;Lcom/gunes/tv/GunesVisionProEngine$Preset;)V
    .locals 2

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 501
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_2

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 502
    :cond_0
    const-string v0, "gunes_vision_channel_memory"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 503
    const-string v0, "ch_"

    if-nez p3, :cond_1

    .line 504
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 506
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3}, Lcom/gunes/tv/GunesVisionProEngine$Preset;->getId()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 508
    :goto_0
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_2
    :goto_1
    return-void
.end method

.method public final setInteractiveWipeEnabled(Z)V
    .locals 0

    .line 211
    sput-boolean p1, Lcom/gunes/tv/GunesVisionProEngine;->interactiveWipeEnabled:Z

    return-void
.end method

.method public final setInteractiveWipePosition(F)V
    .locals 0

    .line 214
    sput p1, Lcom/gunes/tv/GunesVisionProEngine;->interactiveWipePosition:F

    return-void
.end method

.method public final setZoomLoupeEnabled(Z)V
    .locals 0

    .line 217
    sput-boolean p1, Lcom/gunes/tv/GunesVisionProEngine;->zoomLoupeEnabled:Z

    return-void
.end method

.method public final snapshotTelemetry(Landroid/content/Context;)Lcom/gunes/tv/GunesVisionProEngine$VisionTelemetry;
    .locals 10

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 854
    new-instance v1, Lcom/gunes/tv/GunesVisionProEngine$VisionTelemetry;

    .line 855
    sget-object v2, Lcom/gunes/tv/GunesVisionProEngine;->selectedPreset:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    .line 856
    sget-object v3, Lcom/gunes/tv/GunesVisionProEngine;->resolvedEffectivePreset:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    .line 857
    sget-object v4, Lcom/gunes/tv/GunesVisionProEngine;->activeBoosters:Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;

    .line 858
    sget v5, Lcom/gunes/tv/GunesVisionProEngine;->streamSourceWidth:I

    .line 859
    sget v6, Lcom/gunes/tv/GunesVisionProEngine;->streamSourceHeight:I

    .line 860
    sget-object v0, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    invoke-virtual {v0, p1}, Lcom/gunes/tv/PlayerSettingsManager;->isVisionAmbilightEnabled(Landroid/content/Context;)Z

    move-result v7

    .line 861
    sget v8, Lcom/gunes/tv/GunesVisionProEngine;->avgGpuFrameCpuSubmitMs:F

    .line 862
    sget-boolean v0, Lcom/gunes/tv/GunesVisionProEngine;->lastContextIsLive:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/gunes/tv/GunesVisionProEngine;->lastChannelId:Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lcom/gunes/tv/GunesVisionProEngine;->getChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/GunesVisionProEngine$Preset;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    move v9, p1

    .line 854
    invoke-direct/range {v1 .. v9}, Lcom/gunes/tv/GunesVisionProEngine$VisionTelemetry;-><init>(Lcom/gunes/tv/GunesVisionProEngine$Preset;Lcom/gunes/tv/GunesVisionProEngine$Preset;Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;IIZFZ)V

    return-object v1
.end method

.method public final syncAndApply(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;)V
    .locals 8

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 737
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 738
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v2, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/16 v2, 0x500

    const/16 v3, 0xf00

    invoke-static {v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    sput v1, Lcom/gunes/tv/GunesVisionProEngine;->screenPhysicalMaxLongPx:I

    .line 739
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v1, 0x2d0

    const/16 v2, 0x870

    invoke-static {v0, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    sput v0, Lcom/gunes/tv/GunesVisionProEngine;->screenPhysicalMaxShortPx:I

    .line 740
    invoke-direct {p0, p1}, Lcom/gunes/tv/GunesVisionProEngine;->resolveDeviceGpuTier(Landroid/content/Context;)Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;

    move-result-object v0

    .line 742
    sput-boolean p3, Lcom/gunes/tv/GunesVisionProEngine;->lastContextIsLive:Z

    .line 743
    sput-object p4, Lcom/gunes/tv/GunesVisionProEngine;->lastChannelId:Ljava/lang/String;

    if-eqz p5, :cond_0

    .line 744
    sput-object p5, Lcom/gunes/tv/GunesVisionProEngine;->lastTitleHint:Ljava/lang/String;

    :cond_0
    if-eqz p6, :cond_1

    .line 745
    sput-object p6, Lcom/gunes/tv/GunesVisionProEngine;->lastCategoryHint:Ljava/lang/String;

    :cond_1
    if-eqz p3, :cond_2

    .line 747
    invoke-virtual {p0, p1, p4}, Lcom/gunes/tv/GunesVisionProEngine;->getChannelPinnedPreset(Landroid/content/Context;Ljava/lang/String;)Lcom/gunes/tv/GunesVisionProEngine$Preset;

    move-result-object p4

    goto :goto_0

    :cond_2
    const/4 p4, 0x0

    .line 748
    :goto_0
    sget-object p5, Lcom/gunes/tv/GunesVisionProEngine$Preset;->Companion:Lcom/gunes/tv/GunesVisionProEngine$Preset$Companion;

    sget-object p6, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    invoke-virtual {p6, p1}, Lcom/gunes/tv/PlayerSettingsManager;->getVisionProMode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p6

    invoke-virtual {p5, p6}, Lcom/gunes/tv/GunesVisionProEngine$Preset$Companion;->fromId(Ljava/lang/String;)Lcom/gunes/tv/GunesVisionProEngine$Preset;

    move-result-object p5

    if-nez p4, :cond_3

    move-object p4, p5

    .line 750
    :cond_3
    sput-object p4, Lcom/gunes/tv/GunesVisionProEngine;->selectedPreset:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    .line 752
    sget-object p5, Lcom/gunes/tv/GunesVisionProEngine$Preset;->AUTO_AI:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    if-ne p4, p5, :cond_4

    .line 755
    sget-object v3, Lcom/gunes/tv/GunesVisionProEngine;->lastTitleHint:Ljava/lang/String;

    .line 756
    sget-object v4, Lcom/gunes/tv/GunesVisionProEngine;->lastCategoryHint:Ljava/lang/String;

    .line 757
    sget v5, Lcom/gunes/tv/GunesVisionProEngine;->streamSourceWidth:I

    .line 758
    sget v6, Lcom/gunes/tv/GunesVisionProEngine;->streamSourceHeight:I

    move-object v1, p0

    move v2, p3

    .line 753
    invoke-virtual/range {v1 .. v6}, Lcom/gunes/tv/GunesVisionProEngine;->classifyAutoScenePreset$app_release(ZLjava/lang/String;Ljava/lang/String;II)Lcom/gunes/tv/GunesVisionProEngine$Preset;

    move-result-object p4

    :cond_4
    move-object v2, p4

    .line 763
    sput-object v2, Lcom/gunes/tv/GunesVisionProEngine;->resolvedEffectivePreset:Lcom/gunes/tv/GunesVisionProEngine$Preset;

    .line 765
    new-instance p3, Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;

    .line 766
    sget-object p4, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    const-string/jumbo p5, "vision_boost_motion_deblur"

    invoke-virtual {p4, p1, p5}, Lcom/gunes/tv/PlayerSettingsManager;->isVisionBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p4

    .line 767
    sget-object p5, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    const-string/jumbo p6, "vision_boost_hdr_tone"

    invoke-virtual {p5, p1, p6}, Lcom/gunes/tv/PlayerSettingsManager;->isVisionBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p5

    .line 768
    sget-object p6, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    const-string/jumbo v1, "vision_boost_crystal_hd"

    invoke-virtual {p6, p1, v1}, Lcom/gunes/tv/PlayerSettingsManager;->isVisionBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p6

    .line 769
    sget-object v1, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    const-string/jumbo v3, "vision_boost_quantum_color"

    invoke-virtual {v1, p1, v3}, Lcom/gunes/tv/PlayerSettingsManager;->isVisionBoosterEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    .line 765
    invoke-direct {p3, p4, p5, p6, v1}, Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;-><init>(ZZZZ)V

    .line 771
    sput-object p3, Lcom/gunes/tv/GunesVisionProEngine;->activeBoosters:Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;

    .line 775
    sget v3, Lcom/gunes/tv/GunesVisionProEngine;->streamSourceHeight:I

    .line 776
    sget-object p4, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    const-string/jumbo p5, "vision_custom_turf"

    const/16 p6, 0x41

    invoke-virtual {p4, p1, p5, p6}, Lcom/gunes/tv/PlayerSettingsManager;->getVisionCustomSlider(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    .line 777
    sget-object p4, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    const-string/jumbo p5, "vision_custom_sharp"

    const/16 p6, 0x44

    invoke-virtual {p4, p1, p5, p6}, Lcom/gunes/tv/PlayerSettingsManager;->getVisionCustomSlider(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    .line 778
    sget-object p4, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    const-string/jumbo p5, "vision_custom_clean"

    const/16 p6, 0x3a

    invoke-virtual {p4, p1, p5, p6}, Lcom/gunes/tv/PlayerSettingsManager;->getVisionCustomSlider(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v6

    .line 779
    sget-object p4, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    const-string/jumbo p5, "vision_custom_hdr"

    const/16 p6, 0x40

    invoke-virtual {p4, p1, p5, p6}, Lcom/gunes/tv/PlayerSettingsManager;->getVisionCustomSlider(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v7

    move-object v1, p0

    .line 773
    invoke-virtual/range {v1 .. v7}, Lcom/gunes/tv/GunesVisionProEngine;->paramsForPreset$app_release(Lcom/gunes/tv/GunesVisionProEngine$Preset;IIIII)Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;

    move-result-object p4

    .line 781
    invoke-virtual {p0, p4, p3}, Lcom/gunes/tv/GunesVisionProEngine;->combinePresetWithBoosters$app_release(Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;)Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;

    move-result-object p3

    sput-object p3, Lcom/gunes/tv/GunesVisionProEngine;->activeParams:Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;

    .line 783
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionProEngine;->isProcessingActive()Z

    move-result p3

    if-nez p3, :cond_5

    const/4 p3, 0x0

    .line 784
    sput-boolean p3, Lcom/gunes/tv/GunesVisionProEngine;->interactiveWipeEnabled:Z

    .line 785
    sput-boolean p3, Lcom/gunes/tv/GunesVisionProEngine;->zoomLoupeEnabled:Z

    :cond_5
    if-eqz p2, :cond_6

    .line 791
    invoke-virtual {p0}, Lcom/gunes/tv/GunesVisionProEngine;->isProcessingActive()Z

    move-result p3

    .line 789
    invoke-direct {p0, p2, p3, v2, v0}, Lcom/gunes/tv/GunesVisionProEngine;->syncPlayerEffectPipeline(Landroidx/media3/exoplayer/ExoPlayer;ZLcom/gunes/tv/GunesVisionProEngine$Preset;Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;)V

    .line 795
    sget-object p3, Lcom/gunes/tv/PlayerSettingsManager;->INSTANCE:Lcom/gunes/tv/PlayerSettingsManager;

    invoke-virtual {p3, p1}, Lcom/gunes/tv/PlayerSettingsManager;->isVisionAfrEnabled(Landroid/content/Context;)Z

    move-result p1

    .line 796
    sget p3, Lcom/gunes/tv/GunesVisionProEngine;->streamFrameRate:F

    invoke-virtual {p0, p7, p2, p1, p3}, Lcom/gunes/tv/GunesVisionProEngine;->applyFrameRateMatching(Landroid/app/Activity;Landroidx/media3/exoplayer/ExoPlayer;ZF)Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;

    :cond_6
    return-void
.end method
