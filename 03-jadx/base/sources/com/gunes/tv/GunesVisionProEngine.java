package com.gunes.tv;

import android.app.Activity;
import android.app.ActivityManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.ConfigurationInfo;
import android.content.pm.PackageManager;
import android.media.MediaFormat;
import android.opengl.GLES20;
import android.os.Build;
import android.os.Handler;
import android.os.SystemClock;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.Display;
import android.view.Window;
import android.view.WindowManager;
import androidx.media3.common.Effect;
import androidx.media3.common.Format;
import androidx.media3.common.VideoFrameProcessingException;
import androidx.media3.common.VideoSize;
import androidx.media3.common.util.GlProgram;
import androidx.media3.common.util.GlUtil;
import androidx.media3.common.util.Size;
import androidx.media3.effect.BaseGlShaderProgram;
import androidx.media3.effect.DefaultVideoFrameProcessor;
import androidx.media3.effect.GlEffect;
import androidx.media3.effect.GlMatrixTransformation;
import androidx.media3.effect.GlShaderProgram;
import androidx.media3.effect.SingleInputVideoGraph;
import androidx.media3.exoplayer.ExoPlaybackException;
import androidx.media3.exoplayer.ExoPlayer;
import androidx.media3.exoplayer.RendererCapabilities;
import androidx.media3.exoplayer.mediacodec.MediaCodecAdapter;
import androidx.media3.exoplayer.mediacodec.MediaCodecSelector;
import androidx.media3.exoplayer.video.MediaCodecVideoRenderer;
import androidx.media3.exoplayer.video.PlaybackVideoGraphWrapper;
import androidx.media3.exoplayer.video.VideoFrameReleaseControl;
import androidx.media3.exoplayer.video.VideoRendererEventListener;
import androidx.media3.extractor.text.ttml.TtmlNode;
import androidx.profileinstaller.ProfileVerifier;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.cast.MediaTrack;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.WeakHashMap;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.SetsKt;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: GunesVisionProEngine.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000Ò\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0006\n\u0002\u0010\u0007\n\u0002\b\u0007\n\u0002\u0010\t\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0017\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\f\bÇ\u0002\u0018\u00002\u00020\u0001:\u0012\u0097\u0001\u0098\u0001\u0099\u0001\u009a\u0001\u009b\u0001\u009c\u0001\u009d\u0001\u009e\u0001\u009f\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0006\u0010\u0016\u001a\u00020\u0017J=\u0010A\u001a\u0002052\u0006\u0010B\u001a\u00020+2\u0006\u0010C\u001a\u00020\u00172\u0006\u0010D\u001a\u00020\u00172\u0006\u0010E\u001a\u00020&2\u0006\u0010F\u001a\u00020\u00052\u0006\u0010G\u001a\u00020\u0005H\u0000¢\u0006\u0002\bHJ\u0010\u0010I\u001a\u0002052\u0006\u0010J\u001a\u00020KH\u0002J\u001f\u0010L\u001a\u00020M2\u0006\u0010N\u001a\u00020O2\b\u0010P\u001a\u0004\u0018\u00010QH\u0000¢\u0006\u0002\bRJ>\u0010S\u001a\u00020T2\u0006\u0010U\u001a\u00020K2\u0006\u0010V\u001a\u00020W2\u0006\u0010X\u001a\u00020Y2\u0006\u0010Z\u001a\u00020&2\u0006\u0010[\u001a\u00020\u00172\u0006\u0010\\\u001a\u00020]2\u0006\u0010^\u001a\u00020_J\u001a\u0010`\u001a\u0004\u0018\u00010\b2\u0006\u0010J\u001a\u00020K2\b\u0010a\u001a\u0004\u0018\u00010\u0005J\"\u0010b\u001a\u00020c2\u0006\u0010J\u001a\u00020K2\b\u0010a\u001a\u0004\u0018\u00010\u00052\b\u0010d\u001a\u0004\u0018\u00010\bJ9\u0010e\u001a\u00020\b2\u0006\u0010f\u001a\u00020\u00172\b\u0010g\u001a\u0004\u0018\u00010\u00052\b\u0010h\u001a\u0004\u0018\u00010\u00052\u0006\u0010i\u001a\u00020+2\u0006\u0010j\u001a\u00020+H\u0000¢\u0006\u0002\bkJG\u0010l\u001a\u00020\u00122\u0006\u0010d\u001a\u00020\b2\b\b\u0002\u0010m\u001a\u00020+2\b\b\u0002\u0010n\u001a\u00020+2\b\b\u0002\u0010o\u001a\u00020+2\b\b\u0002\u0010p\u001a\u00020+2\b\b\u0002\u0010q\u001a\u00020+H\u0000¢\u0006\u0002\brJ\u0015\u0010s\u001a\u00020\u001e2\u0006\u0010t\u001a\u00020\u001eH\u0000¢\u0006\u0002\buJ\u001d\u0010v\u001a\u00020\u001e2\u0006\u0010w\u001a\u00020\u001e2\u0006\u0010x\u001a\u00020\u001eH\u0000¢\u0006\u0002\byJ%\u0010z\u001a\u00020{2\u0006\u0010|\u001a\u00020+2\u0006\u0010}\u001a\u00020+2\u0006\u0010~\u001a\u00020+H\u0000¢\u0006\u0002\b\u007fJV\u0010\u0080\u0001\u001a\u00020c2\u0006\u0010J\u001a\u00020K2\t\u0010\u0081\u0001\u001a\u0004\u0018\u00010<2\b\b\u0002\u0010f\u001a\u00020\u00172\n\b\u0002\u0010a\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010g\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010h\u001a\u0004\u0018\u00010\u00052\f\b\u0002\u0010\u0082\u0001\u001a\u0005\u0018\u00010\u0083\u0001J!\u0010\u0084\u0001\u001a\u00020\u00122\u0007\u0010\u0085\u0001\u001a\u00020\u00122\u0007\u0010\u0086\u0001\u001a\u00020\u000eH\u0000¢\u0006\u0003\b\u0087\u0001J?\u0010\u0088\u0001\u001a\u00020c2\u0006\u0010J\u001a\u00020K2\t\u0010\u0081\u0001\u001a\u0004\u0018\u00010<2\u0006\u0010i\u001a\u00020+2\u0006\u0010j\u001a\u00020+2\u0007\u0010\u0089\u0001\u001a\u00020\u001e2\n\u0010\u0082\u0001\u001a\u0005\u0018\u00010\u0083\u0001J$\u0010\u008a\u0001\u001a\u00020c2\u0006\u0010J\u001a\u00020K2\t\u0010\u0081\u0001\u001a\u0004\u0018\u00010<2\b\u0010\u008b\u0001\u001a\u00030\u008c\u0001J\u0010\u0010\u008d\u0001\u001a\u00030\u008e\u00012\u0006\u0010J\u001a\u00020KJ-\u0010\u008f\u0001\u001a\u00020c2\u0007\u0010\u0081\u0001\u001a\u00020<2\u0007\u0010\u0090\u0001\u001a\u00020\u00172\u0007\u0010\u0091\u0001\u001a\u00020\b2\u0007\u0010\u0092\u0001\u001a\u000205H\u0002J1\u0010\u0093\u0001\u001a\u00030\u0094\u00012\n\u0010\u0082\u0001\u001a\u0005\u0018\u00010\u0083\u00012\u0007\u0010\u0081\u0001\u001a\u00020<2\u0007\u0010\u0095\u0001\u001a\u00020\u00172\t\b\u0002\u0010\u0096\u0001\u001a\u00020\u001eR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000R\u001e\u0010\t\u001a\u00020\b2\u0006\u0010\u0007\u001a\u00020\b@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u001e\u0010\f\u001a\u00020\b2\u0006\u0010\u0007\u001a\u00020\b@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000bR\u001e\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\u0007\u001a\u00020\u000e@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u001e\u0010\u0013\u001a\u00020\u00122\u0006\u0010\u0007\u001a\u00020\u0012@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u001a\u0010\u0018\u001a\u00020\u0017X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0019\u0010\u001a\"\u0004\b\u001b\u0010\u001cR\u001a\u0010\u001d\u001a\u00020\u001eX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001f\u0010 \"\u0004\b!\u0010\"R\u001a\u0010#\u001a\u00020\u0017X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b$\u0010\u001a\"\u0004\b%\u0010\u001cR\u001e\u0010'\u001a\u00020&2\u0006\u0010\u0007\u001a\u00020&@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b(\u0010)R\u000e\u0010*\u001a\u00020+X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010,\u001a\u00020+X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020\u001eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020+X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u00020+X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020\u001eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00101\u001a\u00020\u0017X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00102\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00103\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00104\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u001e\u00106\u001a\u0002052\u0006\u0010\u0007\u001a\u000205@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b7\u00108R\u000e\u00109\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010:\u001a\u000e\u0012\u0004\u0012\u00020<\u0012\u0004\u0012\u00020\u00050;X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020>X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020>X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010@\u001a\u00020>X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006 \u0001"}, d2 = {"Lcom/gunes/tv/GunesVisionProEngine;", "", "<init>", "()V", "TAG", "", "PREFS_CHANNEL_VISION", "value", "Lcom/gunes/tv/GunesVisionProEngine$Preset;", "selectedPreset", "getSelectedPreset", "()Lcom/gunes/tv/GunesVisionProEngine$Preset;", "resolvedEffectivePreset", "getResolvedEffectivePreset", "Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;", "activeBoosters", "getActiveBoosters", "()Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;", "Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;", "activeParams", "getActiveParams", "()Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;", "isProcessingActive", "", "interactiveWipeEnabled", "getInteractiveWipeEnabled", "()Z", "setInteractiveWipeEnabled", "(Z)V", "interactiveWipePosition", "", "getInteractiveWipePosition", "()F", "setInteractiveWipePosition", "(F)V", "zoomLoupeEnabled", "getZoomLoupeEnabled", "setZoomLoupeEnabled", "", "renderedShaderFrames", "getRenderedShaderFrames", "()J", "streamSourceWidth", "", "streamSourceHeight", "streamFrameRate", "screenPhysicalMaxLongPx", "screenPhysicalMaxShortPx", "avgGpuFrameCpuSubmitMs", "lastContextIsLive", "lastChannelId", "lastTitleHint", "lastCategoryHint", "Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;", "detectedHardwareTier", "getDetectedHardwareTier", "()Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;", "glRendererStringCache", "playerEffectState", "", "Landroidx/media3/exoplayer/ExoPlayer;", "LIVE_VISION_EFFECT", "Landroidx/media3/common/Effect;", "LIVE_VISION_EFFECT_TV_LITE", "TV_1080P_CAP_EFFECT", "classifyHardwareGpuTier", "glEsVersionHex", "isTv", "isLowRam", "totalMemMb", "boardPlatform", "glRendererHint", "classifyHardwareGpuTier$app_release", "resolveDeviceGpuTier", "ctx", "Landroid/content/Context;", "computeCodecDecodedVideoSize", "Landroidx/media3/common/VideoSize;", "format", "Landroidx/media3/common/Format;", "mediaFormat", "Landroid/media/MediaFormat;", "computeCodecDecodedVideoSize$app_release", "createFastSdrMediaCodecVideoRenderer", "Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer;", "context", "codecAdapterFactory", "Landroidx/media3/exoplayer/mediacodec/MediaCodecAdapter$Factory;", "mediaCodecSelector", "Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;", "allowedJoiningTimeMs", "enableDecoderFallback", "eventHandler", "Landroid/os/Handler;", "eventListener", "Landroidx/media3/exoplayer/video/VideoRendererEventListener;", "getChannelPinnedPreset", "channelId", "setChannelPinnedPreset", "", "preset", "classifyAutoScenePreset", "isLive", TvContractCompat.ProgramColumns.COLUMN_TITLE, "category", "videoWidth", "videoHeight", "classifyAutoScenePreset$app_release", "paramsForPreset", "sourceHeight", "customTurfPct", "customSharpPct", "customCleanPct", "customHdrPct", "paramsForPreset$app_release", "computeWorstCaseCasDenominator", "sharpness", "computeWorstCaseCasDenominator$app_release", "computeWhiteLineProtectionMask", "minLuma", "maxLuma", "computeWhiteLineProtectionMask$app_release", "computeTargetUpscaleSize", "Landroidx/media3/common/util/Size;", "inputWidth", "inputHeight", "maxTargetLongSide", "computeTargetUpscaleSize$app_release", "syncAndApply", "player", "activity", "Landroid/app/Activity;", "combinePresetWithBoosters", TtmlNode.RUBY_BASE, "boosters", "combinePresetWithBoosters$app_release", "onStreamMetadataChanged", "frameRate", "onChannelSwitchedZeroOverhead", TvContractCompat.PARAM_CHANNEL, "Lcom/gunes/tv/Channel;", "snapshotTelemetry", "Lcom/gunes/tv/GunesVisionProEngine$VisionTelemetry;", "syncPlayerEffectPipeline", "shouldRunShader", "effectivePreset", "gpuTier", "applyFrameRateMatching", "Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;", "enabled", "fps", "Preset", "VisionUniformParams", "ExtraBoosters", "AfrStatusResult", "VisionTelemetry", "HardwareGpuTier", "MaxResolutionCapEffect", "VisionProGlEffect", "VisionProShaderProgram", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class GunesVisionProEngine {
    public static final int $stable;
    public static final GunesVisionProEngine INSTANCE;
    private static final Effect LIVE_VISION_EFFECT;
    private static final Effect LIVE_VISION_EFFECT_TV_LITE;
    private static final String PREFS_CHANNEL_VISION = "gunes_vision_channel_memory";
    private static final String TAG = "GunesVisionPro";
    private static final Effect TV_1080P_CAP_EFFECT;
    private static volatile ExtraBoosters activeBoosters;
    private static volatile VisionUniformParams activeParams;
    private static volatile float avgGpuFrameCpuSubmitMs;
    private static volatile HardwareGpuTier detectedHardwareTier;
    private static volatile String glRendererStringCache;
    private static volatile boolean interactiveWipeEnabled;
    private static volatile float interactiveWipePosition;
    private static volatile String lastCategoryHint;
    private static volatile String lastChannelId;
    private static volatile boolean lastContextIsLive;
    private static volatile String lastTitleHint;
    private static final Map<ExoPlayer, String> playerEffectState;
    private static volatile long renderedShaderFrames;
    private static volatile Preset resolvedEffectivePreset;
    private static volatile int screenPhysicalMaxLongPx;
    private static volatile int screenPhysicalMaxShortPx;
    private static volatile Preset selectedPreset;
    private static volatile float streamFrameRate;
    private static volatile int streamSourceHeight;
    private static volatile int streamSourceWidth;
    private static volatile boolean zoomLoupeEnabled;

    /* JADX INFO: compiled from: GunesVisionProEngine.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;
        public static final /* synthetic */ int[] $EnumSwitchMapping$1;

        static {
            int[] iArr = new int[Preset.values().length];
            try {
                iArr[Preset.OFF.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[Preset.AUTO_AI.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[Preset.STADIUM_ULTRA.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[Preset.CINEMA_OLED_HDR.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[Preset.NIGHT_SHADOW_LIFT.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr[Preset.STUDIO_NEWS_CRYSTAL.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                iArr[Preset.SD_RESTORATION.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                iArr[Preset.DOCUMENTARY_VIVID.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                iArr[Preset.ANIME_LINE_ART.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                iArr[Preset.CUSTOM_STUDIO.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            $EnumSwitchMapping$0 = iArr;
            int[] iArr2 = new int[HardwareGpuTier.values().length];
            try {
                iArr2[HardwareGpuTier.TV_ULTRA_LITE.ordinal()] = 1;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                iArr2[HardwareGpuTier.TV_BALANCED.ordinal()] = 2;
            } catch (NoSuchFieldError unused12) {
            }
            try {
                iArr2[HardwareGpuTier.FULL_PRO.ordinal()] = 3;
            } catch (NoSuchFieldError unused13) {
            }
            $EnumSwitchMapping$1 = iArr2;
        }
    }

    private GunesVisionProEngine() {
    }

    /* JADX INFO: compiled from: GunesVisionProEngine.kt */
    @Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0018\b\u0086\u0081\u0002\u0018\u0000 \u001a2\b\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u001aB1\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003¢\u0006\u0004\b\b\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000bR\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000bj\u0002\b\u0010j\u0002\b\u0011j\u0002\b\u0012j\u0002\b\u0013j\u0002\b\u0014j\u0002\b\u0015j\u0002\b\u0016j\u0002\b\u0017j\u0002\b\u0018j\u0002\b\u0019¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/GunesVisionProEngine$Preset;", "", "id", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "shortChip", MediaTrack.ROLE_SUBTITLE, "badgeIcon", "<init>", "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getId", "()Ljava/lang/String;", "getTitle", "getShortChip", "getSubtitle", "getBadgeIcon", "OFF", "AUTO_AI", "STADIUM_ULTRA", "CINEMA_OLED_HDR", "NIGHT_SHADOW_LIFT", "STUDIO_NEWS_CRYSTAL", "SD_RESTORATION", "DOCUMENTARY_VIVID", "ANIME_LINE_ART", "CUSTOM_STUDIO", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public enum Preset {
        OFF("off", "Kapalı (Ham Yayın)", "⚪ Kapalı", "Orijinal işlenmemiş sinyal", "✨"),
        AUTO_AI("auto_ai", "Akıllı Otomatik (AI Sahne)", "🤖 AI Otomatik", "Maç, Film, Haber ve SD/4K yayını otomatik tanır", "🤖"),
        STADIUM_ULTRA("stadium_ultra", "Stadyum Ultra (Maç & Çim)", "⚽ Stadyum Çim", "Spektral çim dokusu + saha çizgisi ve forma netliği", "⚽"),
        CINEMA_OLED_HDR("cinema_oled_hdr", "OLED Sinema HDR (Film & Dizi)", "🎬 OLED Sinema", "Mürekkep siyahı + HDR ışıltı + bokeh korumalı yüz netliği", "🎬"),
        NIGHT_SHADOW_LIFT("night_shadow", "Gece Sineması (Karanlık Açıcı)", "🌙 Gece Gölge", "Karanlık sahnelerdeki gizli detayları açar + sıcak göz koruması", "🌙"),
        STUDIO_NEWS_CRYSTAL("studio_news", "Haber & Stüdyo Kristal", "📰 Haber/Stüdyo", "Jilet gibi kayan alt yazılar + stüdyo parlama dengesi", "📰"),
        SD_RESTORATION("sd_restore", "SD → HD Kanal Kurtarıcı", "📡 SD Kurtarıcı", "Düşük kaliteli kanallarda pürüz giderici + güçlü netlik", "📡"),
        DOCUMENTARY_VIVID("doc_vivid", "Belgesel & Doğa 4K", "🦁 Belgesel", "Derin doğa/okyanus renk ayrımı + tüy ve kaya mikro-detayı", "🦁"),
        ANIME_LINE_ART("anime_pro", "Anime & Çizgi Süper Netlik", "🎨 Anime Pro", "Düz renk temizliği + keskin siyah kontur çizgileri", "🎨"),
        CUSTOM_STUDIO("custom_studio", "Özel Stüdyo Ayarım", "🎛️ Özel Ayar", "Kendi çim, netlik, parazit ve HDR kontrast karışımınız", "🎛️");

        private final String badgeIcon;
        private final String id;
        private final String shortChip;
        private final String subtitle;
        private final String title;
        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

        /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
        public static final Companion INSTANCE = new Companion(null);

        public static EnumEntries<Preset> getEntries() {
            return $ENTRIES;
        }

        Preset(String str, String str2, String str3, String str4, String str5) {
            this.id = str;
            this.title = str2;
            this.shortChip = str3;
            this.subtitle = str4;
            this.badgeIcon = str5;
        }

        public final String getId() {
            return this.id;
        }

        public final String getTitle() {
            return this.title;
        }

        public final String getShortChip() {
            return this.shortChip;
        }

        public final String getSubtitle() {
            return this.subtitle;
        }

        public final String getBadgeIcon() {
            return this.badgeIcon;
        }

        /* JADX INFO: compiled from: GunesVisionProEngine.kt */
        @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007¨\u0006\b"}, d2 = {"Lcom/gunes/tv/GunesVisionProEngine$Preset$Companion;", "", "<init>", "()V", "fromId", "Lcom/gunes/tv/GunesVisionProEngine$Preset;", "id", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
        public static final class Companion {
            public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
                this();
            }

            private Companion() {
            }

            public final Preset fromId(String id) {
                Preset next;
                Iterator<Preset> it = Preset.getEntries().iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!Intrinsics.areEqual(next.getId(), id));
                Preset preset = next;
                return preset == null ? Preset.OFF : preset;
            }
        }
    }

    /* JADX INFO: compiled from: GunesVisionProEngine.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0002\b(\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001Bm\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\b\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u0012\u0006\u0010\n\u001a\u00020\u0003\u0012\u0006\u0010\u000b\u001a\u00020\u0003\u0012\b\b\u0002\u0010\f\u001a\u00020\u0003\u0012\b\b\u0002\u0010\r\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u000e\u001a\u00020\u0003¢\u0006\u0004\b\u000f\u0010\u0010J\t\u0010\u001e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001f\u001a\u00020\u0003HÆ\u0003J\t\u0010 \u001a\u00020\u0003HÆ\u0003J\t\u0010!\u001a\u00020\u0003HÆ\u0003J\t\u0010\"\u001a\u00020\u0003HÆ\u0003J\t\u0010#\u001a\u00020\u0003HÆ\u0003J\t\u0010$\u001a\u00020\u0003HÆ\u0003J\t\u0010%\u001a\u00020\u0003HÆ\u0003J\t\u0010&\u001a\u00020\u0003HÆ\u0003J\t\u0010'\u001a\u00020\u0003HÆ\u0003J\t\u0010(\u001a\u00020\u0003HÆ\u0003J\t\u0010)\u001a\u00020\u0003HÆ\u0003J\u0081\u0001\u0010*\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u00032\b\b\u0002\u0010\b\u001a\u00020\u00032\b\b\u0002\u0010\t\u001a\u00020\u00032\b\b\u0002\u0010\n\u001a\u00020\u00032\b\b\u0002\u0010\u000b\u001a\u00020\u00032\b\b\u0002\u0010\f\u001a\u00020\u00032\b\b\u0002\u0010\r\u001a\u00020\u00032\b\b\u0002\u0010\u000e\u001a\u00020\u0003HÆ\u0001J\u0013\u0010+\u001a\u00020,2\b\u0010-\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010.\u001a\u00020/HÖ\u0001J\t\u00100\u001a\u000201HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0012R\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0012R\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0012R\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0012R\u0011\u0010\b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0012R\u0011\u0010\t\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0012R\u0011\u0010\n\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u0012R\u0011\u0010\u000b\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0012R\u0011\u0010\f\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0012R\u0011\u0010\r\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u0012R\u0011\u0010\u000e\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u0012¨\u00062"}, d2 = {"Lcom/gunes/tv/GunesVisionProEngine$VisionUniformParams;", "", "superResSharpness", "", "turfClarity", "denoiseDeband", "contrastHdr", "shadowLift", "highlightGuard", "vibrance", "warmth", "bokehProtect", "motionDeblur", "hdrPop", "crystalHd", "<init>", "(FFFFFFFFFFFF)V", "getSuperResSharpness", "()F", "getTurfClarity", "getDenoiseDeband", "getContrastHdr", "getShadowLift", "getHighlightGuard", "getVibrance", "getWarmth", "getBokehProtect", "getMotionDeblur", "getHdrPop", "getCrystalHd", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "component11", "component12", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class VisionUniformParams {
        public static final int $stable = 0;
        private final float bokehProtect;
        private final float contrastHdr;
        private final float crystalHd;
        private final float denoiseDeband;
        private final float hdrPop;
        private final float highlightGuard;
        private final float motionDeblur;
        private final float shadowLift;
        private final float superResSharpness;
        private final float turfClarity;
        private final float vibrance;
        private final float warmth;

        public static /* synthetic */ VisionUniformParams copy$default(VisionUniformParams visionUniformParams, float f, float f2, float f3, float f4, float f5, float f6, float f7, float f8, float f9, float f10, float f11, float f12, int i, Object obj) {
            if ((i & 1) != 0) {
                f = visionUniformParams.superResSharpness;
            }
            if ((i & 2) != 0) {
                f2 = visionUniformParams.turfClarity;
            }
            if ((i & 4) != 0) {
                f3 = visionUniformParams.denoiseDeband;
            }
            if ((i & 8) != 0) {
                f4 = visionUniformParams.contrastHdr;
            }
            if ((i & 16) != 0) {
                f5 = visionUniformParams.shadowLift;
            }
            if ((i & 32) != 0) {
                f6 = visionUniformParams.highlightGuard;
            }
            if ((i & 64) != 0) {
                f7 = visionUniformParams.vibrance;
            }
            if ((i & 128) != 0) {
                f8 = visionUniformParams.warmth;
            }
            if ((i & 256) != 0) {
                f9 = visionUniformParams.bokehProtect;
            }
            if ((i & 512) != 0) {
                f10 = visionUniformParams.motionDeblur;
            }
            if ((i & 1024) != 0) {
                f11 = visionUniformParams.hdrPop;
            }
            if ((i & 2048) != 0) {
                f12 = visionUniformParams.crystalHd;
            }
            float f13 = f11;
            float f14 = f12;
            float f15 = f9;
            float f16 = f10;
            float f17 = f7;
            float f18 = f8;
            float f19 = f5;
            float f20 = f6;
            return visionUniformParams.copy(f, f2, f3, f4, f19, f20, f17, f18, f15, f16, f13, f14);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final float getSuperResSharpness() {
            return this.superResSharpness;
        }

        /* JADX INFO: renamed from: component10, reason: from getter */
        public final float getMotionDeblur() {
            return this.motionDeblur;
        }

        /* JADX INFO: renamed from: component11, reason: from getter */
        public final float getHdrPop() {
            return this.hdrPop;
        }

        /* JADX INFO: renamed from: component12, reason: from getter */
        public final float getCrystalHd() {
            return this.crystalHd;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final float getTurfClarity() {
            return this.turfClarity;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final float getDenoiseDeband() {
            return this.denoiseDeband;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final float getContrastHdr() {
            return this.contrastHdr;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final float getShadowLift() {
            return this.shadowLift;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final float getHighlightGuard() {
            return this.highlightGuard;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final float getVibrance() {
            return this.vibrance;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final float getWarmth() {
            return this.warmth;
        }

        /* JADX INFO: renamed from: component9, reason: from getter */
        public final float getBokehProtect() {
            return this.bokehProtect;
        }

        public final VisionUniformParams copy(float superResSharpness, float turfClarity, float denoiseDeband, float contrastHdr, float shadowLift, float highlightGuard, float vibrance, float warmth, float bokehProtect, float motionDeblur, float hdrPop, float crystalHd) {
            return new VisionUniformParams(superResSharpness, turfClarity, denoiseDeband, contrastHdr, shadowLift, highlightGuard, vibrance, warmth, bokehProtect, motionDeblur, hdrPop, crystalHd);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof VisionUniformParams)) {
                return false;
            }
            VisionUniformParams visionUniformParams = (VisionUniformParams) other;
            return Float.compare(this.superResSharpness, visionUniformParams.superResSharpness) == 0 && Float.compare(this.turfClarity, visionUniformParams.turfClarity) == 0 && Float.compare(this.denoiseDeband, visionUniformParams.denoiseDeband) == 0 && Float.compare(this.contrastHdr, visionUniformParams.contrastHdr) == 0 && Float.compare(this.shadowLift, visionUniformParams.shadowLift) == 0 && Float.compare(this.highlightGuard, visionUniformParams.highlightGuard) == 0 && Float.compare(this.vibrance, visionUniformParams.vibrance) == 0 && Float.compare(this.warmth, visionUniformParams.warmth) == 0 && Float.compare(this.bokehProtect, visionUniformParams.bokehProtect) == 0 && Float.compare(this.motionDeblur, visionUniformParams.motionDeblur) == 0 && Float.compare(this.hdrPop, visionUniformParams.hdrPop) == 0 && Float.compare(this.crystalHd, visionUniformParams.crystalHd) == 0;
        }

        public int hashCode() {
            return (((((((((((((((((((((Float.hashCode(this.superResSharpness) * 31) + Float.hashCode(this.turfClarity)) * 31) + Float.hashCode(this.denoiseDeband)) * 31) + Float.hashCode(this.contrastHdr)) * 31) + Float.hashCode(this.shadowLift)) * 31) + Float.hashCode(this.highlightGuard)) * 31) + Float.hashCode(this.vibrance)) * 31) + Float.hashCode(this.warmth)) * 31) + Float.hashCode(this.bokehProtect)) * 31) + Float.hashCode(this.motionDeblur)) * 31) + Float.hashCode(this.hdrPop)) * 31) + Float.hashCode(this.crystalHd);
        }

        public String toString() {
            return "VisionUniformParams(superResSharpness=" + this.superResSharpness + ", turfClarity=" + this.turfClarity + ", denoiseDeband=" + this.denoiseDeband + ", contrastHdr=" + this.contrastHdr + ", shadowLift=" + this.shadowLift + ", highlightGuard=" + this.highlightGuard + ", vibrance=" + this.vibrance + ", warmth=" + this.warmth + ", bokehProtect=" + this.bokehProtect + ", motionDeblur=" + this.motionDeblur + ", hdrPop=" + this.hdrPop + ", crystalHd=" + this.crystalHd + ")";
        }

        public VisionUniformParams(float f, float f2, float f3, float f4, float f5, float f6, float f7, float f8, float f9, float f10, float f11, float f12) {
            this.superResSharpness = f;
            this.turfClarity = f2;
            this.denoiseDeband = f3;
            this.contrastHdr = f4;
            this.shadowLift = f5;
            this.highlightGuard = f6;
            this.vibrance = f7;
            this.warmth = f8;
            this.bokehProtect = f9;
            this.motionDeblur = f10;
            this.hdrPop = f11;
            this.crystalHd = f12;
        }

        public /* synthetic */ VisionUniformParams(float f, float f2, float f3, float f4, float f5, float f6, float f7, float f8, float f9, float f10, float f11, float f12, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(f, f2, f3, f4, f5, f6, f7, f8, f9, (i & 512) != 0 ? 0.0f : f10, (i & 1024) != 0 ? 0.0f : f11, (i & 2048) != 0 ? 0.0f : f12);
        }

        public final float getSuperResSharpness() {
            return this.superResSharpness;
        }

        public final float getTurfClarity() {
            return this.turfClarity;
        }

        public final float getDenoiseDeband() {
            return this.denoiseDeband;
        }

        public final float getContrastHdr() {
            return this.contrastHdr;
        }

        public final float getShadowLift() {
            return this.shadowLift;
        }

        public final float getHighlightGuard() {
            return this.highlightGuard;
        }

        public final float getVibrance() {
            return this.vibrance;
        }

        public final float getWarmth() {
            return this.warmth;
        }

        public final float getBokehProtect() {
            return this.bokehProtect;
        }

        public final float getMotionDeblur() {
            return this.motionDeblur;
        }

        public final float getHdrPop() {
            return this.hdrPop;
        }

        public final float getCrystalHd() {
            return this.crystalHd;
        }
    }

    /* JADX INFO: compiled from: GunesVisionProEngine.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u000b\n\u0002\u0010\b\n\u0002\b\u000b\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001B/\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0003¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J1\u0010\u0016\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0017\u001a\u00020\u00032\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u000fHÖ\u0001J\t\u0010\u001a\u001a\u00020\u001bHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\nR\u0011\u0010\u000e\u001a\u00020\u000f8F¢\u0006\u0006\u001a\u0004\b\u0010\u0010\u0011¨\u0006\u001c"}, d2 = {"Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;", "", "motionDeblur", "", "hdrTone", "crystalHd", "quantumColor", "<init>", "(ZZZZ)V", "getMotionDeblur", "()Z", "getHdrTone", "getCrystalHd", "getQuantumColor", "activeCount", "", "getActiveCount", "()I", "component1", "component2", "component3", "component4", "copy", "equals", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class ExtraBoosters {
        public static final int $stable = 0;
        private final boolean crystalHd;
        private final boolean hdrTone;
        private final boolean motionDeblur;
        private final boolean quantumColor;

        public ExtraBoosters() {
            this(false, false, false, false, 15, null);
        }

        public static /* synthetic */ ExtraBoosters copy$default(ExtraBoosters extraBoosters, boolean z, boolean z2, boolean z3, boolean z4, int i, Object obj) {
            if ((i & 1) != 0) {
                z = extraBoosters.motionDeblur;
            }
            if ((i & 2) != 0) {
                z2 = extraBoosters.hdrTone;
            }
            if ((i & 4) != 0) {
                z3 = extraBoosters.crystalHd;
            }
            if ((i & 8) != 0) {
                z4 = extraBoosters.quantumColor;
            }
            return extraBoosters.copy(z, z2, z3, z4);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final boolean getMotionDeblur() {
            return this.motionDeblur;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final boolean getHdrTone() {
            return this.hdrTone;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final boolean getCrystalHd() {
            return this.crystalHd;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final boolean getQuantumColor() {
            return this.quantumColor;
        }

        public final ExtraBoosters copy(boolean motionDeblur, boolean hdrTone, boolean crystalHd, boolean quantumColor) {
            return new ExtraBoosters(motionDeblur, hdrTone, crystalHd, quantumColor);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ExtraBoosters)) {
                return false;
            }
            ExtraBoosters extraBoosters = (ExtraBoosters) other;
            return this.motionDeblur == extraBoosters.motionDeblur && this.hdrTone == extraBoosters.hdrTone && this.crystalHd == extraBoosters.crystalHd && this.quantumColor == extraBoosters.quantumColor;
        }

        public int hashCode() {
            return (((((Boolean.hashCode(this.motionDeblur) * 31) + Boolean.hashCode(this.hdrTone)) * 31) + Boolean.hashCode(this.crystalHd)) * 31) + Boolean.hashCode(this.quantumColor);
        }

        public String toString() {
            return "ExtraBoosters(motionDeblur=" + this.motionDeblur + ", hdrTone=" + this.hdrTone + ", crystalHd=" + this.crystalHd + ", quantumColor=" + this.quantumColor + ")";
        }

        public ExtraBoosters(boolean z, boolean z2, boolean z3, boolean z4) {
            this.motionDeblur = z;
            this.hdrTone = z2;
            this.crystalHd = z3;
            this.quantumColor = z4;
        }

        public /* synthetic */ ExtraBoosters(boolean z, boolean z2, boolean z3, boolean z4, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this((i & 1) != 0 ? false : z, (i & 2) != 0 ? false : z2, (i & 4) != 0 ? false : z3, (i & 8) != 0 ? false : z4);
        }

        public final boolean getMotionDeblur() {
            return this.motionDeblur;
        }

        public final boolean getHdrTone() {
            return this.hdrTone;
        }

        public final boolean getCrystalHd() {
            return this.crystalHd;
        }

        public final boolean getQuantumColor() {
            return this.quantumColor;
        }

        public final int getActiveCount() {
            return (this.motionDeblur ? 1 : 0) + (this.hdrTone ? 1 : 0) + (this.crystalHd ? 1 : 0) + (this.quantumColor ? 1 : 0);
        }
    }

    /* JADX INFO: compiled from: GunesVisionProEngine.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0013\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B)\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\b¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\rJ\t\u0010\u0015\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0016\u001a\u00020\bHÆ\u0003J8\u0010\u0017\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00052\b\b\u0002\u0010\u0007\u001a\u00020\bHÆ\u0001¢\u0006\u0002\u0010\u0018J\u0013\u0010\u0019\u001a\u00020\u00032\b\u0010\u001a\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001b\u001a\u00020\u001cHÖ\u0001J\t\u0010\u001d\u001a\u00020\bHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0002\u0010\u000bR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u000e\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012¨\u0006\u001e"}, d2 = {"Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;", "", "isHardwareMultiRateSupported", "", "matchedHz", "", "currentPanelHz", "summaryMessage", "", "<init>", "(ZLjava/lang/Float;FLjava/lang/String;)V", "()Z", "getMatchedHz", "()Ljava/lang/Float;", "Ljava/lang/Float;", "getCurrentPanelHz", "()F", "getSummaryMessage", "()Ljava/lang/String;", "component1", "component2", "component3", "component4", "copy", "(ZLjava/lang/Float;FLjava/lang/String;)Lcom/gunes/tv/GunesVisionProEngine$AfrStatusResult;", "equals", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class AfrStatusResult {
        public static final int $stable = 0;
        private final float currentPanelHz;
        private final boolean isHardwareMultiRateSupported;
        private final Float matchedHz;
        private final String summaryMessage;

        public static /* synthetic */ AfrStatusResult copy$default(AfrStatusResult afrStatusResult, boolean z, Float f, float f2, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                z = afrStatusResult.isHardwareMultiRateSupported;
            }
            if ((i & 2) != 0) {
                f = afrStatusResult.matchedHz;
            }
            if ((i & 4) != 0) {
                f2 = afrStatusResult.currentPanelHz;
            }
            if ((i & 8) != 0) {
                str = afrStatusResult.summaryMessage;
            }
            return afrStatusResult.copy(z, f, f2, str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final boolean getIsHardwareMultiRateSupported() {
            return this.isHardwareMultiRateSupported;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final Float getMatchedHz() {
            return this.matchedHz;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final float getCurrentPanelHz() {
            return this.currentPanelHz;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getSummaryMessage() {
            return this.summaryMessage;
        }

        public final AfrStatusResult copy(boolean isHardwareMultiRateSupported, Float matchedHz, float currentPanelHz, String summaryMessage) {
            Intrinsics.checkNotNullParameter(summaryMessage, "summaryMessage");
            return new AfrStatusResult(isHardwareMultiRateSupported, matchedHz, currentPanelHz, summaryMessage);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof AfrStatusResult)) {
                return false;
            }
            AfrStatusResult afrStatusResult = (AfrStatusResult) other;
            return this.isHardwareMultiRateSupported == afrStatusResult.isHardwareMultiRateSupported && Intrinsics.areEqual((Object) this.matchedHz, (Object) afrStatusResult.matchedHz) && Float.compare(this.currentPanelHz, afrStatusResult.currentPanelHz) == 0 && Intrinsics.areEqual(this.summaryMessage, afrStatusResult.summaryMessage);
        }

        public int hashCode() {
            int iHashCode = Boolean.hashCode(this.isHardwareMultiRateSupported) * 31;
            Float f = this.matchedHz;
            return ((((iHashCode + (f == null ? 0 : f.hashCode())) * 31) + Float.hashCode(this.currentPanelHz)) * 31) + this.summaryMessage.hashCode();
        }

        public String toString() {
            return "AfrStatusResult(isHardwareMultiRateSupported=" + this.isHardwareMultiRateSupported + ", matchedHz=" + this.matchedHz + ", currentPanelHz=" + this.currentPanelHz + ", summaryMessage=" + this.summaryMessage + ")";
        }

        public AfrStatusResult(boolean z, Float f, float f2, String summaryMessage) {
            Intrinsics.checkNotNullParameter(summaryMessage, "summaryMessage");
            this.isHardwareMultiRateSupported = z;
            this.matchedHz = f;
            this.currentPanelHz = f2;
            this.summaryMessage = summaryMessage;
        }

        public final boolean isHardwareMultiRateSupported() {
            return this.isHardwareMultiRateSupported;
        }

        public final Float getMatchedHz() {
            return this.matchedHz;
        }

        public final float getCurrentPanelHz() {
            return this.currentPanelHz;
        }

        public final String getSummaryMessage() {
            return this.summaryMessage;
        }
    }

    /* JADX INFO: compiled from: GunesVisionProEngine.kt */
    @Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u001d\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001BG\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\b\u0012\u0006\u0010\t\u001a\u00020\b\u0012\u0006\u0010\n\u001a\u00020\u000b\u0012\u0006\u0010\f\u001a\u00020\r\u0012\u0006\u0010\u000e\u001a\u00020\u000b¢\u0006\u0004\b\u000f\u0010\u0010J\t\u0010\u001e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001f\u001a\u00020\u0003HÆ\u0003J\t\u0010 \u001a\u00020\u0006HÆ\u0003J\t\u0010!\u001a\u00020\bHÆ\u0003J\t\u0010\"\u001a\u00020\bHÆ\u0003J\t\u0010#\u001a\u00020\u000bHÆ\u0003J\t\u0010$\u001a\u00020\rHÆ\u0003J\t\u0010%\u001a\u00020\u000bHÆ\u0003JY\u0010&\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\b2\b\b\u0002\u0010\t\u001a\u00020\b2\b\b\u0002\u0010\n\u001a\u00020\u000b2\b\b\u0002\u0010\f\u001a\u00020\r2\b\b\u0002\u0010\u000e\u001a\u00020\u000bHÆ\u0001J\u0013\u0010'\u001a\u00020\u000b2\b\u0010(\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010)\u001a\u00020\bHÖ\u0001J\t\u0010*\u001a\u00020+HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0012R\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0011\u0010\t\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0017R\u0011\u0010\n\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u001aR\u0011\u0010\f\u001a\u00020\r¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u001cR\u0011\u0010\u000e\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u001a¨\u0006,"}, d2 = {"Lcom/gunes/tv/GunesVisionProEngine$VisionTelemetry;", "", "selectedPreset", "Lcom/gunes/tv/GunesVisionProEngine$Preset;", "resolvedAutoPreset", "activeBoosters", "Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;", "sourceWidth", "", "sourceHeight", "ambilightActive", "", "avgGpuRenderMs", "", "hasChannelPin", "<init>", "(Lcom/gunes/tv/GunesVisionProEngine$Preset;Lcom/gunes/tv/GunesVisionProEngine$Preset;Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;IIZFZ)V", "getSelectedPreset", "()Lcom/gunes/tv/GunesVisionProEngine$Preset;", "getResolvedAutoPreset", "getActiveBoosters", "()Lcom/gunes/tv/GunesVisionProEngine$ExtraBoosters;", "getSourceWidth", "()I", "getSourceHeight", "getAmbilightActive", "()Z", "getAvgGpuRenderMs", "()F", "getHasChannelPin", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "equals", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class VisionTelemetry {
        public static final int $stable = 0;
        private final ExtraBoosters activeBoosters;
        private final boolean ambilightActive;
        private final float avgGpuRenderMs;
        private final boolean hasChannelPin;
        private final Preset resolvedAutoPreset;
        private final Preset selectedPreset;
        private final int sourceHeight;
        private final int sourceWidth;

        public static /* synthetic */ VisionTelemetry copy$default(VisionTelemetry visionTelemetry, Preset preset, Preset preset2, ExtraBoosters extraBoosters, int i, int i2, boolean z, float f, boolean z2, int i3, Object obj) {
            if ((i3 & 1) != 0) {
                preset = visionTelemetry.selectedPreset;
            }
            if ((i3 & 2) != 0) {
                preset2 = visionTelemetry.resolvedAutoPreset;
            }
            if ((i3 & 4) != 0) {
                extraBoosters = visionTelemetry.activeBoosters;
            }
            if ((i3 & 8) != 0) {
                i = visionTelemetry.sourceWidth;
            }
            if ((i3 & 16) != 0) {
                i2 = visionTelemetry.sourceHeight;
            }
            if ((i3 & 32) != 0) {
                z = visionTelemetry.ambilightActive;
            }
            if ((i3 & 64) != 0) {
                f = visionTelemetry.avgGpuRenderMs;
            }
            if ((i3 & 128) != 0) {
                z2 = visionTelemetry.hasChannelPin;
            }
            float f2 = f;
            boolean z3 = z2;
            int i4 = i2;
            boolean z4 = z;
            return visionTelemetry.copy(preset, preset2, extraBoosters, i, i4, z4, f2, z3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final Preset getSelectedPreset() {
            return this.selectedPreset;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final Preset getResolvedAutoPreset() {
            return this.resolvedAutoPreset;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final ExtraBoosters getActiveBoosters() {
            return this.activeBoosters;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final int getSourceWidth() {
            return this.sourceWidth;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final int getSourceHeight() {
            return this.sourceHeight;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final boolean getAmbilightActive() {
            return this.ambilightActive;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final float getAvgGpuRenderMs() {
            return this.avgGpuRenderMs;
        }

        /* JADX INFO: renamed from: component8, reason: from getter */
        public final boolean getHasChannelPin() {
            return this.hasChannelPin;
        }

        public final VisionTelemetry copy(Preset selectedPreset, Preset resolvedAutoPreset, ExtraBoosters activeBoosters, int sourceWidth, int sourceHeight, boolean ambilightActive, float avgGpuRenderMs, boolean hasChannelPin) {
            Intrinsics.checkNotNullParameter(selectedPreset, "selectedPreset");
            Intrinsics.checkNotNullParameter(resolvedAutoPreset, "resolvedAutoPreset");
            Intrinsics.checkNotNullParameter(activeBoosters, "activeBoosters");
            return new VisionTelemetry(selectedPreset, resolvedAutoPreset, activeBoosters, sourceWidth, sourceHeight, ambilightActive, avgGpuRenderMs, hasChannelPin);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof VisionTelemetry)) {
                return false;
            }
            VisionTelemetry visionTelemetry = (VisionTelemetry) other;
            return this.selectedPreset == visionTelemetry.selectedPreset && this.resolvedAutoPreset == visionTelemetry.resolvedAutoPreset && Intrinsics.areEqual(this.activeBoosters, visionTelemetry.activeBoosters) && this.sourceWidth == visionTelemetry.sourceWidth && this.sourceHeight == visionTelemetry.sourceHeight && this.ambilightActive == visionTelemetry.ambilightActive && Float.compare(this.avgGpuRenderMs, visionTelemetry.avgGpuRenderMs) == 0 && this.hasChannelPin == visionTelemetry.hasChannelPin;
        }

        public int hashCode() {
            return (((((((((((((this.selectedPreset.hashCode() * 31) + this.resolvedAutoPreset.hashCode()) * 31) + this.activeBoosters.hashCode()) * 31) + Integer.hashCode(this.sourceWidth)) * 31) + Integer.hashCode(this.sourceHeight)) * 31) + Boolean.hashCode(this.ambilightActive)) * 31) + Float.hashCode(this.avgGpuRenderMs)) * 31) + Boolean.hashCode(this.hasChannelPin);
        }

        public String toString() {
            return "VisionTelemetry(selectedPreset=" + this.selectedPreset + ", resolvedAutoPreset=" + this.resolvedAutoPreset + ", activeBoosters=" + this.activeBoosters + ", sourceWidth=" + this.sourceWidth + ", sourceHeight=" + this.sourceHeight + ", ambilightActive=" + this.ambilightActive + ", avgGpuRenderMs=" + this.avgGpuRenderMs + ", hasChannelPin=" + this.hasChannelPin + ")";
        }

        public VisionTelemetry(Preset selectedPreset, Preset resolvedAutoPreset, ExtraBoosters activeBoosters, int i, int i2, boolean z, float f, boolean z2) {
            Intrinsics.checkNotNullParameter(selectedPreset, "selectedPreset");
            Intrinsics.checkNotNullParameter(resolvedAutoPreset, "resolvedAutoPreset");
            Intrinsics.checkNotNullParameter(activeBoosters, "activeBoosters");
            this.selectedPreset = selectedPreset;
            this.resolvedAutoPreset = resolvedAutoPreset;
            this.activeBoosters = activeBoosters;
            this.sourceWidth = i;
            this.sourceHeight = i2;
            this.ambilightActive = z;
            this.avgGpuRenderMs = f;
            this.hasChannelPin = z2;
        }

        public final Preset getSelectedPreset() {
            return this.selectedPreset;
        }

        public final Preset getResolvedAutoPreset() {
            return this.resolvedAutoPreset;
        }

        public final ExtraBoosters getActiveBoosters() {
            return this.activeBoosters;
        }

        public final int getSourceWidth() {
            return this.sourceWidth;
        }

        public final int getSourceHeight() {
            return this.sourceHeight;
        }

        public final boolean getAmbilightActive() {
            return this.ambilightActive;
        }

        public final float getAvgGpuRenderMs() {
            return this.avgGpuRenderMs;
        }

        public final boolean getHasChannelPin() {
            return this.hasChannelPin;
        }
    }

    static {
        GunesVisionProEngine gunesVisionProEngine = new GunesVisionProEngine();
        INSTANCE = gunesVisionProEngine;
        selectedPreset = Preset.OFF;
        resolvedEffectivePreset = Preset.OFF;
        activeBoosters = new ExtraBoosters(false, false, false, false, 15, null);
        activeParams = paramsForPreset$app_release$default(gunesVisionProEngine, Preset.OFF, 0, 0, 0, 0, 0, 62, null);
        interactiveWipePosition = 0.5f;
        screenPhysicalMaxLongPx = 1920;
        screenPhysicalMaxShortPx = 1080;
        avgGpuFrameCpuSubmitMs = 0.18f;
        lastContextIsLive = true;
        lastTitleHint = "";
        lastCategoryHint = "";
        detectedHardwareTier = HardwareGpuTier.FULL_PRO;
        glRendererStringCache = "";
        Map<ExoPlayer, String> mapSynchronizedMap = Collections.synchronizedMap(new WeakHashMap());
        Intrinsics.checkNotNullExpressionValue(mapSynchronizedMap, "synchronizedMap(...)");
        playerEffectState = mapSynchronizedMap;
        LIVE_VISION_EFFECT = new VisionProGlEffect(false, 4);
        LIVE_VISION_EFFECT_TV_LITE = new VisionProGlEffect(true, 3);
        TV_1080P_CAP_EFFECT = new MaxResolutionCapEffect(1920, 1080);
        $stable = 8;
    }

    public final Preset getSelectedPreset() {
        return selectedPreset;
    }

    public final Preset getResolvedEffectivePreset() {
        return resolvedEffectivePreset;
    }

    public final ExtraBoosters getActiveBoosters() {
        return activeBoosters;
    }

    public final VisionUniformParams getActiveParams() {
        return activeParams;
    }

    public final boolean isProcessingActive() {
        return resolvedEffectivePreset != Preset.OFF || activeBoosters.getActiveCount() > 0;
    }

    public final boolean getInteractiveWipeEnabled() {
        return interactiveWipeEnabled;
    }

    public final void setInteractiveWipeEnabled(boolean z) {
        interactiveWipeEnabled = z;
    }

    public final float getInteractiveWipePosition() {
        return interactiveWipePosition;
    }

    public final void setInteractiveWipePosition(float f) {
        interactiveWipePosition = f;
    }

    public final boolean getZoomLoupeEnabled() {
        return zoomLoupeEnabled;
    }

    public final void setZoomLoupeEnabled(boolean z) {
        zoomLoupeEnabled = z;
    }

    public final long getRenderedShaderFrames() {
        return renderedShaderFrames;
    }

    /* JADX INFO: compiled from: GunesVisionProEngine.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0002\b\u000e\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B1\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\b\u001a\u00020\t¢\u0006\u0004\b\n\u0010\u000bR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\rR\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013j\u0002\b\u0014j\u0002\b\u0015j\u0002\b\u0016¨\u0006\u0017"}, d2 = {"Lcom/gunes/tv/GunesVisionProEngine$HardwareGpuTier;", "", "maxProcessLongPx", "", "maxProcessShortPx", "useLiteShader", "", "fboPoolCapacity", "sharpnessScaleCompensation", "", "<init>", "(Ljava/lang/String;IIIZIF)V", "getMaxProcessLongPx", "()I", "getMaxProcessShortPx", "getUseLiteShader", "()Z", "getFboPoolCapacity", "getSharpnessScaleCompensation", "()F", "TV_ULTRA_LITE", "TV_BALANCED", "FULL_PRO", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public enum HardwareGpuTier {
        TV_ULTRA_LITE(1920, 1080, true, 3, 1.0f),
        TV_BALANCED(1920, 1080, true, 3, 1.0f),
        FULL_PRO(1920, 1080, false, 4, 1.0f);

        private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());
        private final int fboPoolCapacity;
        private final int maxProcessLongPx;
        private final int maxProcessShortPx;
        private final float sharpnessScaleCompensation;
        private final boolean useLiteShader;

        public static EnumEntries<HardwareGpuTier> getEntries() {
            return $ENTRIES;
        }

        HardwareGpuTier(int i, int i2, boolean z, int i3, float f) {
            this.maxProcessLongPx = i;
            this.maxProcessShortPx = i2;
            this.useLiteShader = z;
            this.fboPoolCapacity = i3;
            this.sharpnessScaleCompensation = f;
        }

        public final int getMaxProcessLongPx() {
            return this.maxProcessLongPx;
        }

        public final int getMaxProcessShortPx() {
            return this.maxProcessShortPx;
        }

        public final boolean getUseLiteShader() {
            return this.useLiteShader;
        }

        public final int getFboPoolCapacity() {
            return this.fboPoolCapacity;
        }

        public final float getSharpnessScaleCompensation() {
            return this.sharpnessScaleCompensation;
        }
    }

    public final HardwareGpuTier getDetectedHardwareTier() {
        return detectedHardwareTier;
    }

    public final HardwareGpuTier classifyHardwareGpuTier$app_release(int glEsVersionHex, boolean isTv, boolean isLowRam, long totalMemMb, String boardPlatform, String glRendererHint) {
        Intrinsics.checkNotNullParameter(boardPlatform, "boardPlatform");
        Intrinsics.checkNotNullParameter(glRendererHint, "glRendererHint");
        Locale US = Locale.US;
        Intrinsics.checkNotNullExpressionValue(US, "US");
        String lowerCase = glRendererHint.toLowerCase(US);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        Locale US2 = Locale.US;
        Intrinsics.checkNotNullExpressionValue(US2, "US");
        String lowerCase2 = boardPlatform.toLowerCase(US2);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        boolean z = true;
        if (1 > glEsVersionHex || glEsVersionHex >= 196608) {
            String str = lowerCase;
            if (!StringsKt.contains$default((CharSequence) str, (CharSequence) "mali-400", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "mali-450", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "videocore", false, 2, (Object) null) && !StringsKt.contains$default((CharSequence) str, (CharSequence) "sgx", false, 2, (Object) null)) {
                if (!StringsKt.startsWith$default(lowerCase2, "gx", false, 2, (Object) null) && !StringsKt.startsWith$default(lowerCase2, "meson", false, 2, (Object) null) && !SetsKt.setOf((Object[]) new String[]{"g12a", "g12b", "sm1", "sc2", "s4", "rk322x", "rk3328", "h6", "h616", "h313"}).contains(lowerCase2)) {
                    z = false;
                }
                if (StringsKt.contains$default((CharSequence) str, (CharSequence) "mali-g31", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "ge8", false, 2, (Object) null) || isLowRam || (isTv && ((1 <= totalMemMb && totalMemMb < 2601) || z))) {
                    return HardwareGpuTier.TV_BALANCED;
                }
                return HardwareGpuTier.FULL_PRO;
            }
        }
        return HardwareGpuTier.TV_ULTRA_LITE;
    }

    private final HardwareGpuTier resolveDeviceGpuTier(Context ctx) {
        ConfigurationInfo deviceConfigurationInfo;
        Object systemService = ctx.getSystemService("activity");
        Unit unit = null;
        ActivityManager activityManager = systemService instanceof ActivityManager ? (ActivityManager) systemService : null;
        int i = (activityManager == null || (deviceConfigurationInfo = activityManager.getDeviceConfigurationInfo()) == null) ? ProfileVerifier.CompilationStatus.RESULT_CODE_ERROR_CANT_WRITE_PROFILE_VERIFICATION_RESULT_CACHE_FILE : deviceConfigurationInfo.reqGlEsVersion;
        boolean z = activityManager != null && activityManager.isLowRamDevice();
        ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
        try {
            Result.Companion companion = Result.INSTANCE;
            GunesVisionProEngine gunesVisionProEngine = this;
            if (activityManager != null) {
                activityManager.getMemoryInfo(memoryInfo);
                unit = Unit.INSTANCE;
            }
            Result.m11376constructorimpl(unit);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        long j = memoryInfo.totalMem > 0 ? memoryInfo.totalMem / 1048576 : 4096L;
        PackageManager packageManager = ctx.getPackageManager();
        boolean z2 = packageManager.hasSystemFeature("android.software.leanback") || packageManager.hasSystemFeature("android.hardware.type.television");
        String str = Build.BOARD;
        if (str == null) {
            str = "";
        }
        String str2 = str;
        if (StringsKt.isBlank(str2)) {
            String str3 = Build.HARDWARE;
            str2 = str3 != null ? str3 : "";
        }
        HardwareGpuTier hardwareGpuTierClassifyHardwareGpuTier$app_release = classifyHardwareGpuTier$app_release(i, z2, z, j, str2, glRendererStringCache);
        detectedHardwareTier = hardwareGpuTierClassifyHardwareGpuTier$app_release;
        return hardwareGpuTierClassifyHardwareGpuTier$app_release;
    }

    public final VideoSize computeCodecDecodedVideoSize$app_release(Format format, MediaFormat mediaFormat) {
        int integer;
        int integer2;
        Intrinsics.checkNotNullParameter(format, "format");
        if (mediaFormat != null) {
            boolean z = mediaFormat.containsKey("crop-right") && mediaFormat.containsKey("crop-left") && mediaFormat.containsKey("crop-bottom") && mediaFormat.containsKey("crop-top");
            if (z) {
                integer = (mediaFormat.getInteger("crop-right") - mediaFormat.getInteger("crop-left")) + 1;
            } else if (mediaFormat.containsKey("width")) {
                integer = mediaFormat.getInteger("width");
            } else {
                integer = format.width;
            }
            if (z) {
                integer2 = (mediaFormat.getInteger("crop-bottom") - mediaFormat.getInteger("crop-top")) + 1;
            } else if (mediaFormat.containsKey("height")) {
                integer2 = mediaFormat.getInteger("height");
            } else {
                integer2 = format.height;
            }
        } else {
            integer = format.width;
            integer2 = format.height;
        }
        if (integer <= 0 || integer2 <= 0) {
            VideoSize UNKNOWN = VideoSize.UNKNOWN;
            Intrinsics.checkNotNullExpressionValue(UNKNOWN, "UNKNOWN");
            return UNKNOWN;
        }
        float f = (format.pixelWidthHeightRatio <= 0.0f || format.pixelWidthHeightRatio == -1.0f) ? 1.0f : format.pixelWidthHeightRatio;
        if (format.rotationDegrees == 90 || format.rotationDegrees == 270) {
            f = 1.0f / f;
            int i = integer2;
            integer2 = integer;
            integer = i;
        }
        return new VideoSize(integer, integer2, f);
    }

    public final MediaCodecVideoRenderer createFastSdrMediaCodecVideoRenderer(Context context, MediaCodecAdapter.Factory codecAdapterFactory, MediaCodecSelector mediaCodecSelector, long allowedJoiningTimeMs, boolean enableDecoderFallback, Handler eventHandler, VideoRendererEventListener eventListener) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(codecAdapterFactory, "codecAdapterFactory");
        Intrinsics.checkNotNullParameter(mediaCodecSelector, "mediaCodecSelector");
        Intrinsics.checkNotNullParameter(eventHandler, "eventHandler");
        Intrinsics.checkNotNullParameter(eventListener, "eventListener");
        MediaCodecVideoRenderer.Builder maxDroppedFramesToNotify = new MediaCodecVideoRenderer.Builder(context).setCodecAdapterFactory(codecAdapterFactory).setMediaCodecSelector(mediaCodecSelector).setAllowedJoiningTimeMs(allowedJoiningTimeMs).setEnableDecoderFallback(enableDecoderFallback).setEventHandler(eventHandler).setEventListener(eventListener).setMaxDroppedFramesToNotify(50);
        Intrinsics.checkNotNullExpressionValue(maxDroppedFramesToNotify, "setMaxDroppedFramesToNotify(...)");
        return new AnonymousClass1(maxDroppedFramesToNotify, eventHandler, eventListener);
    }

    /* JADX INFO: renamed from: com.gunes.tv.GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1, reason: invalid class name */
    /* JADX INFO: compiled from: GunesVisionProEngine.kt */
    @Metadata(d1 = {"\u0000Q\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0002*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u001a\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00032\b\b\u0002\u0010\b\u001a\u00020\tH\u0002J\u0018\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fH\u0014J\u001a\u0010\u0010\u001a\u00020\u00062\u0006\u0010\u0011\u001a\u00020\u00122\b\u0010\u0013\u001a\u0004\u0018\u00010\u0014H\u0014J\u001a\u0010\u0015\u001a\u00020\u00062\u0006\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u0019H\u0016J\b\u0010\u001a\u001a\u00020\u0006H\u0014R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u001b"}, d2 = {"com/gunes/tv/GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1", "Landroidx/media3/exoplayer/video/MediaCodecVideoRenderer;", "codecDecodedSize", "Landroidx/media3/common/VideoSize;", "lastReportedCustomSize", "dispatchSizeToExoPlayer", "", "size", "force", "", "createPlaybackVideoGraphWrapper", "Landroidx/media3/exoplayer/video/PlaybackVideoGraphWrapper;", "ctx", "Landroid/content/Context;", "videoFrameReleaseControl", "Landroidx/media3/exoplayer/video/VideoFrameReleaseControl;", "onOutputFormatChanged", "format", "Landroidx/media3/common/Format;", "mediaFormat", "Landroid/media/MediaFormat;", "handleMessage", "messageType", "", "message", "", "onDisabled", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class AnonymousClass1 extends MediaCodecVideoRenderer {
        final /* synthetic */ Handler $eventHandler;
        final /* synthetic */ VideoRendererEventListener $eventListener;
        private VideoSize codecDecodedSize;
        private VideoSize lastReportedCustomSize;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(MediaCodecVideoRenderer.Builder builder, Handler handler, VideoRendererEventListener videoRendererEventListener) {
            super(builder);
            this.$eventHandler = handler;
            this.$eventListener = videoRendererEventListener;
            VideoSize UNKNOWN = VideoSize.UNKNOWN;
            Intrinsics.checkNotNullExpressionValue(UNKNOWN, "UNKNOWN");
            this.codecDecodedSize = UNKNOWN;
            VideoSize UNKNOWN2 = VideoSize.UNKNOWN;
            Intrinsics.checkNotNullExpressionValue(UNKNOWN2, "UNKNOWN");
            this.lastReportedCustomSize = UNKNOWN2;
        }

        static /* synthetic */ void dispatchSizeToExoPlayer$default(AnonymousClass1 anonymousClass1, VideoSize videoSize, boolean z, int i, Object obj) {
            if ((i & 2) != 0) {
                z = false;
            }
            anonymousClass1.dispatchSizeToExoPlayer(videoSize, z);
        }

        private final void dispatchSizeToExoPlayer(final VideoSize size, boolean force) {
            if (Intrinsics.areEqual(size, VideoSize.UNKNOWN) || size.width <= 0 || size.height <= 0) {
                return;
            }
            if (force || !Intrinsics.areEqual(size, this.lastReportedCustomSize)) {
                this.lastReportedCustomSize = size;
                Handler handler = this.$eventHandler;
                final VideoRendererEventListener videoRendererEventListener = this.$eventListener;
                handler.post(new Runnable() { // from class: com.gunes.tv.GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        videoRendererEventListener.onVideoSizeChanged(size);
                    }
                });
            }
        }

        @Override // androidx.media3.exoplayer.video.MediaCodecVideoRenderer
        protected PlaybackVideoGraphWrapper createPlaybackVideoGraphWrapper(Context ctx, VideoFrameReleaseControl videoFrameReleaseControl) {
            Intrinsics.checkNotNullParameter(ctx, "ctx");
            Intrinsics.checkNotNullParameter(videoFrameReleaseControl, "videoFrameReleaseControl");
            DefaultVideoFrameProcessor.Factory factoryBuild = new DefaultVideoFrameProcessor.Factory.Builder().setSdrWorkingColorSpace(1).build();
            Intrinsics.checkNotNullExpressionValue(factoryBuild, "build(...)");
            PlaybackVideoGraphWrapper playbackVideoGraphWrapperBuild = new PlaybackVideoGraphWrapper.Builder(ctx, videoFrameReleaseControl).setVideoGraphFactory(new SingleInputVideoGraph.Factory(factoryBuild)).setEnablePlaylistMode(true).setClock(getClock()).build();
            Intrinsics.checkNotNullExpressionValue(playbackVideoGraphWrapperBuild, "build(...)");
            playbackVideoGraphWrapperBuild.addListener(new PlaybackVideoGraphWrapper.Listener() { // from class: com.gunes.tv.GunesVisionProEngine$createFastSdrMediaCodecVideoRenderer$1$createPlaybackVideoGraphWrapper$1$1
                @Override // androidx.media3.exoplayer.video.PlaybackVideoGraphWrapper.Listener
                public void onVideoSizeChanged(VideoSize videoSize) {
                    Intrinsics.checkNotNullParameter(videoSize, "videoSize");
                    if (Intrinsics.areEqual(this.this$0.codecDecodedSize, VideoSize.UNKNOWN)) {
                        GunesVisionProEngine.AnonymousClass1.dispatchSizeToExoPlayer$default(this.this$0, videoSize, false, 2, null);
                    }
                }
            });
            return playbackVideoGraphWrapperBuild;
        }

        @Override // androidx.media3.exoplayer.video.MediaCodecVideoRenderer, androidx.media3.exoplayer.mediacodec.MediaCodecRenderer
        protected void onOutputFormatChanged(Format format, MediaFormat mediaFormat) {
            Intrinsics.checkNotNullParameter(format, "format");
            super.onOutputFormatChanged(format, mediaFormat);
            VideoSize videoSizeComputeCodecDecodedVideoSize$app_release = GunesVisionProEngine.INSTANCE.computeCodecDecodedVideoSize$app_release(format, mediaFormat);
            if (Intrinsics.areEqual(videoSizeComputeCodecDecodedVideoSize$app_release, VideoSize.UNKNOWN)) {
                return;
            }
            this.codecDecodedSize = videoSizeComputeCodecDecodedVideoSize$app_release;
            dispatchSizeToExoPlayer$default(this, videoSizeComputeCodecDecodedVideoSize$app_release, false, 2, null);
        }

        @Override // androidx.media3.exoplayer.video.MediaCodecVideoRenderer, androidx.media3.exoplayer.mediacodec.MediaCodecRenderer, androidx.media3.exoplayer.BaseRenderer, androidx.media3.exoplayer.PlayerMessage.Target
        public void handleMessage(int messageType, Object message) throws ExoPlaybackException {
            super.handleMessage(messageType, message);
            if (messageType != 1 || message == null) {
                return;
            }
            VideoSize videoSize = !Intrinsics.areEqual(this.codecDecodedSize, VideoSize.UNKNOWN) ? this.codecDecodedSize : this.lastReportedCustomSize;
            if (Intrinsics.areEqual(videoSize, VideoSize.UNKNOWN)) {
                return;
            }
            dispatchSizeToExoPlayer(videoSize, true);
        }

        @Override // androidx.media3.exoplayer.video.MediaCodecVideoRenderer, androidx.media3.exoplayer.mediacodec.MediaCodecRenderer, androidx.media3.exoplayer.BaseRenderer
        protected void onDisabled() {
            VideoSize UNKNOWN = VideoSize.UNKNOWN;
            Intrinsics.checkNotNullExpressionValue(UNKNOWN, "UNKNOWN");
            this.codecDecodedSize = UNKNOWN;
            VideoSize UNKNOWN2 = VideoSize.UNKNOWN;
            Intrinsics.checkNotNullExpressionValue(UNKNOWN2, "UNKNOWN");
            this.lastReportedCustomSize = UNKNOWN2;
            super.onDisabled();
        }
    }

    public final Preset getChannelPinnedPreset(Context ctx, String channelId) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        String str = channelId;
        Preset preset = null;
        if (str == null || StringsKt.isBlank(str)) {
            return null;
        }
        String string = ctx.getSharedPreferences(PREFS_CHANNEL_VISION, 0).getString("ch_" + channelId, null);
        if (string == null) {
            return null;
        }
        for (Preset preset2 : Preset.getEntries()) {
            if (Intrinsics.areEqual(preset2.getId(), string)) {
                preset = preset2;
                break;
            }
        }
        return preset;
    }

    public final void setChannelPinnedPreset(Context ctx, String channelId, Preset preset) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        String str = channelId;
        if (str == null || StringsKt.isBlank(str)) {
            return;
        }
        SharedPreferences.Editor editorEdit = ctx.getSharedPreferences(PREFS_CHANNEL_VISION, 0).edit();
        if (preset == null) {
            editorEdit.remove("ch_" + channelId);
        } else {
            editorEdit.putString("ch_" + channelId, preset.getId());
        }
        editorEdit.apply();
    }

    public final Preset classifyAutoScenePreset$app_release(boolean isLive, String title, String category, int videoWidth, int videoHeight) {
        if (title == null) {
            title = "";
        }
        if (category == null) {
            category = "";
        }
        String str = title + " " + category;
        Locale localeForLanguageTag = Locale.forLanguageTag("tr");
        Intrinsics.checkNotNullExpressionValue(localeForLanguageTag, "forLanguageTag(...)");
        String lowerCase = str.toLowerCase(localeForLanguageTag);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str2 = lowerCase;
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "anime", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "çizgi", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "cizgi", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "cartoon", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "çocuk", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "cocuk", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "minika", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "disney", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "nick", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "animation", false, 2, (Object) null)) {
            return Preset.ANIME_LINE_ART;
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "spor", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "sport", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "bein", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "s sport", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "ssport", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "tivibu spor", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "smart spor", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "futbol", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "maç", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "mac ", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "eurosport", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "nba", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "f1", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "stadyum", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "fb tv", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "gs tv", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "bjk", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "ht spor", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "a spor", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "exxen spor", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "tabii spor", false, 2, (Object) null)) {
            return Preset.STADIUM_ULTRA;
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "belgesel", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "nat geo", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "national geographic", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "discovery", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "animal", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "bbc earth", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "history", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "yaban", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "doğa", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "doga", false, 2, (Object) null)) {
            return Preset.DOCUMENTARY_VIVID;
        }
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "haber", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "cnn", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "ntv", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "sözcü", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "sozcu", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "halk tv", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "ulke", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "ülke", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "24 tv", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "tv100", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "habertürk", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "haberturk", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "a para", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "bloomberg", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "ekotürk", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) YouTubeLibraryManager.CATEGORY_NEWS, false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "cnbc", false, 2, (Object) null)) {
            return Preset.STUDIO_NEWS_CRYSTAL;
        }
        if (1 <= videoHeight && videoHeight < 581) {
            return Preset.SD_RESTORATION;
        }
        if (!isLive || StringsKt.contains$default((CharSequence) str2, (CharSequence) "sinema", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "film", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "movie", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "dizi", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "cinema", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "box office", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "fx", false, 2, (Object) null)) {
            return Preset.CINEMA_OLED_HDR;
        }
        return Preset.STUDIO_NEWS_CRYSTAL;
    }

    public static /* synthetic */ VisionUniformParams paramsForPreset$app_release$default(GunesVisionProEngine gunesVisionProEngine, Preset preset, int i, int i2, int i3, int i4, int i5, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            i = 0;
        }
        int i7 = i;
        if ((i6 & 4) != 0) {
            i2 = 65;
        }
        int i8 = i2;
        if ((i6 & 8) != 0) {
            i3 = 68;
        }
        int i9 = i3;
        if ((i6 & 16) != 0) {
            i4 = 58;
        }
        int i10 = i4;
        if ((i6 & 32) != 0) {
            i5 = 64;
        }
        return gunesVisionProEngine.paramsForPreset$app_release(preset, i7, i8, i9, i10, i5);
    }

    public final VisionUniformParams paramsForPreset$app_release(Preset preset, int sourceHeight, int customTurfPct, int customSharpPct, int customCleanPct, int customHdrPct) {
        float f;
        Intrinsics.checkNotNullParameter(preset, "preset");
        if (sourceHeight >= 2000) {
            f = 0.55f;
        } else if (1 > sourceHeight || sourceHeight >= 601) {
            f = (601 > sourceHeight || sourceHeight >= 801) ? 0.92f : 1.04f;
        } else {
            f = 1.12f;
        }
        switch (WhenMappings.$EnumSwitchMapping$0[preset.ordinal()]) {
            case 1:
            case 2:
                return new VisionUniformParams(0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, RendererCapabilities.AUDIO_OFFLOAD_SUPPORT_MASK, null);
            case 3:
                return new VisionUniformParams(RangesKt.coerceIn(0.78f * f, 0.4f, 0.94f), RangesKt.coerceIn(f * 0.92f, 0.55f, 1.0f), 0.45f, 0.48f, 0.05f, 0.42f, 0.32f, -0.04f, 0.1f, 0.0f, 0.0f, 0.0f, RendererCapabilities.AUDIO_OFFLOAD_SUPPORT_MASK, null);
            case 4:
                return new VisionUniformParams(RangesKt.coerceIn(f * 0.58f, 0.32f, 0.76f), 0.1f, 0.8f, 0.78f, 0.18f, 0.36f, 0.26f, 0.04f, 0.8f, 0.0f, 0.0f, 0.0f, RendererCapabilities.AUDIO_OFFLOAD_SUPPORT_MASK, null);
            case 5:
                return new VisionUniformParams(RangesKt.coerceIn(f * 0.5f, 0.28f, 0.68f), 0.0f, 0.88f, 0.5f, 0.82f, 0.55f, 0.2f, 0.16f, 0.75f, 0.0f, 0.0f, 0.0f, RendererCapabilities.AUDIO_OFFLOAD_SUPPORT_MASK, null);
            case 6:
                return new VisionUniformParams(RangesKt.coerceIn(f * 0.72f, 0.38f, 0.86f), 0.18f, 0.45f, 0.44f, 0.05f, 0.78f, 0.2f, 0.0f, 0.4f, 0.0f, 0.0f, 0.0f, RendererCapabilities.AUDIO_OFFLOAD_SUPPORT_MASK, null);
            case 7:
                return new VisionUniformParams(0.88f, 0.45f, 0.92f, 0.58f, 0.14f, 0.42f, 0.26f, 0.0f, 0.3f, 0.0f, 0.0f, 0.0f, RendererCapabilities.AUDIO_OFFLOAD_SUPPORT_MASK, null);
            case 8:
                return new VisionUniformParams(RangesKt.coerceIn(f * 0.74f, 0.4f, 0.9f), 0.68f, 0.5f, 0.68f, 0.14f, 0.4f, 0.44f, 0.02f, 0.45f, 0.0f, 0.0f, 0.0f, RendererCapabilities.AUDIO_OFFLOAD_SUPPORT_MASK, null);
            case 9:
                return new VisionUniformParams(0.92f, 0.0f, 0.85f, 0.58f, 0.04f, 0.3f, 0.4f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, RendererCapabilities.AUDIO_OFFLOAD_SUPPORT_MASK, null);
            case 10:
                float f2 = customTurfPct;
                float f3 = customHdrPct;
                return new VisionUniformParams(RangesKt.coerceIn(customSharpPct / 100.0f, 0.0f, 1.0f), RangesKt.coerceIn(f2 / 100.0f, 0.0f, 1.0f), RangesKt.coerceIn(customCleanPct / 100.0f, 0.0f, 1.0f), RangesKt.coerceIn(f3 / 100.0f, 0.0f, 1.0f), RangesKt.coerceIn(RangesKt.coerceAtLeast(customHdrPct - 50, 0) / 130.0f, 0.0f, 0.45f), 0.35f, RangesKt.coerceIn(((f2 * 0.4f) + (f3 * 0.6f)) / 250.0f, 0.0f, 0.45f), 0.0f, 0.4f, 0.0f, 0.0f, 0.0f, RendererCapabilities.AUDIO_OFFLOAD_SUPPORT_MASK, null);
            default:
                throw new NoWhenBranchMatchedException();
        }
    }

    public final float computeWorstCaseCasDenominator$app_release(float sharpness) {
        return Math.max((((-1.0f) / ((RangesKt.coerceIn(sharpness, 0.0f, 1.0f) * (-2.7999997f)) + 8.2f)) * 4.0f) + 1.0f, 0.3f);
    }

    private static final float computeWhiteLineProtectionMask$glSmoothstep(float f, float f2, float f3) {
        float fCoerceIn = RangesKt.coerceIn((f3 - f) / (f2 - f), 0.0f, 1.0f);
        return fCoerceIn * fCoerceIn * (3.0f - (fCoerceIn * 2.0f));
    }

    public final float computeWhiteLineProtectionMask$app_release(float minLuma, float maxLuma) {
        return RangesKt.coerceIn(computeWhiteLineProtectionMask$glSmoothstep(0.11f, 0.24f, RangesKt.coerceAtLeast(maxLuma - minLuma, 0.0f)) * computeWhiteLineProtectionMask$glSmoothstep(0.46f, 0.65f, maxLuma), 0.0f, 1.0f);
    }

    public final Size computeTargetUpscaleSize$app_release(int inputWidth, int inputHeight, int maxTargetLongSide) {
        int iCoerceAtLeast = RangesKt.coerceAtLeast(inputWidth, 2);
        int iCoerceAtLeast2 = RangesKt.coerceAtLeast(inputHeight, 2);
        int iMax = Math.max(iCoerceAtLeast, iCoerceAtLeast2);
        int iCoerceIn = RangesKt.coerceIn(maxTargetLongSide, 1280, 2560);
        if (iMax >= iCoerceIn) {
            return new Size(iCoerceAtLeast, iCoerceAtLeast2);
        }
        float fCoerceIn = RangesKt.coerceIn(iCoerceIn / iMax, 1.0f, 2.0f);
        if (fCoerceIn < 1.12f) {
            return new Size(iCoerceAtLeast, iCoerceAtLeast2);
        }
        return new Size((RangesKt.coerceAtLeast(MathKt.roundToInt(iCoerceAtLeast * fCoerceIn), 2) + 1) & (-2), (RangesKt.coerceAtLeast(MathKt.roundToInt(iCoerceAtLeast2 * fCoerceIn), 2) + 1) & (-2));
    }

    public static /* synthetic */ void syncAndApply$default(GunesVisionProEngine gunesVisionProEngine, Context context, ExoPlayer exoPlayer, boolean z, String str, String str2, String str3, Activity activity, int i, Object obj) {
        if ((i & 4) != 0) {
            z = lastContextIsLive;
        }
        boolean z2 = z;
        if ((i & 8) != 0) {
            str = lastChannelId;
        }
        String str4 = str;
        if ((i & 16) != 0) {
            str2 = lastTitleHint;
        }
        String str5 = str2;
        if ((i & 32) != 0) {
            str3 = lastCategoryHint;
        }
        gunesVisionProEngine.syncAndApply(context, exoPlayer, z2, str4, str5, str3, (i & 64) != 0 ? null : activity);
    }

    public final void syncAndApply(Context ctx, ExoPlayer player, boolean isLive, String channelId, String title, String category, Activity activity) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        DisplayMetrics displayMetrics = ctx.getResources().getDisplayMetrics();
        screenPhysicalMaxLongPx = RangesKt.coerceIn(Math.max(displayMetrics.widthPixels, displayMetrics.heightPixels), 1280, 3840);
        screenPhysicalMaxShortPx = RangesKt.coerceIn(Math.min(displayMetrics.widthPixels, displayMetrics.heightPixels), 720, 2160);
        HardwareGpuTier hardwareGpuTierResolveDeviceGpuTier = resolveDeviceGpuTier(ctx);
        lastContextIsLive = isLive;
        lastChannelId = channelId;
        if (title != null) {
            lastTitleHint = title;
        }
        if (category != null) {
            lastCategoryHint = category;
        }
        Preset channelPinnedPreset = isLive ? getChannelPinnedPreset(ctx, channelId) : null;
        Preset presetFromId = Preset.INSTANCE.fromId(PlayerSettingsManager.INSTANCE.getVisionProMode(ctx));
        if (channelPinnedPreset == null) {
            channelPinnedPreset = presetFromId;
        }
        selectedPreset = channelPinnedPreset;
        if (channelPinnedPreset == Preset.AUTO_AI) {
            channelPinnedPreset = classifyAutoScenePreset$app_release(isLive, lastTitleHint, lastCategoryHint, streamSourceWidth, streamSourceHeight);
        }
        Preset preset = channelPinnedPreset;
        resolvedEffectivePreset = preset;
        ExtraBoosters extraBoosters = new ExtraBoosters(PlayerSettingsManager.INSTANCE.isVisionBoosterEnabled(ctx, PlayerSettingsManager.KEY_VISION_BOOST_MOTION), PlayerSettingsManager.INSTANCE.isVisionBoosterEnabled(ctx, PlayerSettingsManager.KEY_VISION_BOOST_HDR), PlayerSettingsManager.INSTANCE.isVisionBoosterEnabled(ctx, PlayerSettingsManager.KEY_VISION_BOOST_CRYSTAL_HD), PlayerSettingsManager.INSTANCE.isVisionBoosterEnabled(ctx, PlayerSettingsManager.KEY_VISION_BOOST_QUANTUM_COLOR));
        activeBoosters = extraBoosters;
        activeParams = combinePresetWithBoosters$app_release(paramsForPreset$app_release(preset, streamSourceHeight, PlayerSettingsManager.INSTANCE.getVisionCustomSlider(ctx, PlayerSettingsManager.KEY_VISION_CUSTOM_TURF, 65), PlayerSettingsManager.INSTANCE.getVisionCustomSlider(ctx, PlayerSettingsManager.KEY_VISION_CUSTOM_SHARP, 68), PlayerSettingsManager.INSTANCE.getVisionCustomSlider(ctx, PlayerSettingsManager.KEY_VISION_CUSTOM_CLEAN, 58), PlayerSettingsManager.INSTANCE.getVisionCustomSlider(ctx, PlayerSettingsManager.KEY_VISION_CUSTOM_HDR, 64)), extraBoosters);
        if (!isProcessingActive()) {
            interactiveWipeEnabled = false;
            zoomLoupeEnabled = false;
        }
        if (player != null) {
            syncPlayerEffectPipeline(player, isProcessingActive(), preset, hardwareGpuTierResolveDeviceGpuTier);
            applyFrameRateMatching(activity, player, PlayerSettingsManager.INSTANCE.isVisionAfrEnabled(ctx), streamFrameRate);
        }
    }

    public final VisionUniformParams combinePresetWithBoosters$app_release(VisionUniformParams base, ExtraBoosters boosters) {
        float contrastHdr;
        float shadowLift;
        float superResSharpness;
        float vibrance;
        Intrinsics.checkNotNullParameter(base, "base");
        Intrinsics.checkNotNullParameter(boosters, "boosters");
        if (boosters.getActiveCount() == 0) {
            return base;
        }
        float f = boosters.getMotionDeblur() ? 0.45f : 0.0f;
        float f2 = boosters.getHdrTone() ? 0.42f : 0.0f;
        if (boosters.getHdrTone()) {
            contrastHdr = base.getContrastHdr() < 0.05f ? 0.42f : RangesKt.coerceAtMost(base.getContrastHdr() + 0.12f, 0.84f);
        } else {
            contrastHdr = base.getContrastHdr();
        }
        if (boosters.getHdrTone()) {
            shadowLift = Math.max(base.getShadowLift(), 0.1f);
        } else {
            shadowLift = base.getShadowLift();
        }
        float f3 = boosters.getCrystalHd() ? 0.42f : 0.0f;
        if (boosters.getCrystalHd()) {
            superResSharpness = base.getSuperResSharpness() < 0.05f ? 0.52f : RangesKt.coerceAtMost(base.getSuperResSharpness() + 0.1f, 0.9f);
        } else {
            superResSharpness = base.getSuperResSharpness();
        }
        if (boosters.getQuantumColor()) {
            vibrance = base.getVibrance() < 0.05f ? 0.28f : RangesKt.coerceAtMost(base.getVibrance() + 0.16f, 0.54f);
        } else {
            vibrance = base.getVibrance();
        }
        return VisionUniformParams.copy$default(base, superResSharpness, 0.0f, 0.0f, contrastHdr, shadowLift, 0.0f, vibrance, 0.0f, 0.0f, f, f2, f3, 422, null);
    }

    public final void onStreamMetadataChanged(Context ctx, ExoPlayer player, int videoWidth, int videoHeight, float frameRate, Activity activity) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        if (videoWidth > 0) {
            streamSourceWidth = videoWidth;
        }
        if (videoHeight > 0) {
            streamSourceHeight = videoHeight;
        }
        if (frameRate > 0.0f) {
            streamFrameRate = frameRate;
        }
        syncAndApply$default(this, ctx, player, false, null, null, null, activity, 60, null);
    }

    public final void onChannelSwitchedZeroOverhead(Context ctx, ExoPlayer player, Channel channel) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(channel, "channel");
        syncAndApply$default(this, ctx, player, true, channel.getId(), channel.getName(), channel.getCategory(), null, 64, null);
    }

    public final VisionTelemetry snapshotTelemetry(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return new VisionTelemetry(selectedPreset, resolvedEffectivePreset, activeBoosters, streamSourceWidth, streamSourceHeight, PlayerSettingsManager.INSTANCE.isVisionAmbilightEnabled(ctx), avgGpuFrameCpuSubmitMs, lastContextIsLive && getChannelPinnedPreset(ctx, lastChannelId) != null);
    }

    private final void syncPlayerEffectPipeline(ExoPlayer player, boolean shouldRunShader, Preset effectivePreset, HardwareGpuTier gpuTier) {
        List<Effect> listListOf;
        try {
            Map<ExoPlayer, String> map = playerEffectState;
            String str = map.get(player);
            if (!shouldRunShader) {
                if (str == null || Intrinsics.areEqual(str, "OFF")) {
                    return;
                }
                player.setVideoEffects(CollectionsKt.emptyList());
                map.put(player, "OFF");
                Log.i(TAG, "⚡ Güneş Vision Pro sıfır-FBO geçiş moduna alındı (0 ek GPU yükü)");
                return;
            }
            String strName = gpuTier.name();
            if (Intrinsics.areEqual(str, strName)) {
                return;
            }
            int i = WhenMappings.$EnumSwitchMapping$1[gpuTier.ordinal()];
            if (i == 1 || i == 2) {
                listListOf = CollectionsKt.listOf((Object[]) new Effect[]{TV_1080P_CAP_EFFECT, LIVE_VISION_EFFECT_TV_LITE});
            } else {
                if (i != 3) {
                    throw new NoWhenBranchMatchedException();
                }
                listListOf = CollectionsKt.listOf(LIVE_VISION_EFFECT);
            }
            player.setVideoEffects(listListOf);
            map.put(player, strName);
            Log.i(TAG, "✨ Güneş Vision Pro GPU aktif (mod=" + effectivePreset.getId() + ", profil=" + strName + ")");
        } catch (Throwable th) {
            Log.w(TAG, "Güneş Vision Pro GPU efekti güncellenemedi: " + th.getMessage());
            playerEffectState.remove(player);
        }
    }

    public static /* synthetic */ AfrStatusResult applyFrameRateMatching$default(GunesVisionProEngine gunesVisionProEngine, Activity activity, ExoPlayer exoPlayer, boolean z, float f, int i, Object obj) {
        if ((i & 8) != 0) {
            f = streamFrameRate;
        }
        return gunesVisionProEngine.applyFrameRateMatching(activity, exoPlayer, z, f);
    }

    public final AfrStatusResult applyFrameRateMatching(Activity activity, ExoPlayer player, boolean enabled, float fps) {
        Object objM11376constructorimpl;
        ArrayList arrayListEmptyList;
        Object next;
        Display defaultDisplay;
        Intrinsics.checkNotNullParameter(player, "player");
        try {
            Result.Companion companion = Result.INSTANCE;
            GunesVisionProEngine gunesVisionProEngine = this;
            player.setVideoChangeFrameRateStrategy(enabled ? 0 : Integer.MIN_VALUE);
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (activity == null) {
            return new AfrStatusResult(false, null, 60.0f, "Bu Android sürümü ekran yenileme hızı geçişini desteklemiyor.");
        }
        Window window = activity.getWindow();
        if (window == null) {
            return new AfrStatusResult(false, null, 60.0f, "Pencere hazır değil.");
        }
        try {
            Result.Companion companion3 = Result.INSTANCE;
            GunesVisionProEngine gunesVisionProEngine2 = this;
            if (Build.VERSION.SDK_INT < 30 || (defaultDisplay = activity.getDisplay()) == null) {
                defaultDisplay = window.getWindowManager().getDefaultDisplay();
            }
            objM11376constructorimpl = Result.m11376constructorimpl(defaultDisplay);
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th2));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        Display display = (Display) objM11376constructorimpl;
        Display.Mode mode = display != null ? display.getMode() : null;
        float refreshRate = mode != null ? mode.getRefreshRate() : 60.0f;
        if (display != null && mode != null) {
            Display.Mode[] supportedModes = display.getSupportedModes();
            Intrinsics.checkNotNullExpressionValue(supportedModes, "getSupportedModes(...)");
            ArrayList arrayList = new ArrayList();
            for (Display.Mode mode2 : supportedModes) {
                Display.Mode mode3 = mode2;
                if (mode3.getPhysicalWidth() == mode.getPhysicalWidth() && mode3.getPhysicalHeight() == mode.getPhysicalHeight()) {
                    arrayList.add(mode2);
                }
            }
            arrayListEmptyList = arrayList;
        } else {
            arrayListEmptyList = CollectionsKt.emptyList();
        }
        List list = arrayListEmptyList;
        ArrayList arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list, 10));
        Iterator it = list.iterator();
        while (it.hasNext()) {
            arrayList2.add(Float.valueOf(MathKt.roundToInt(((Display.Mode) it.next()).getRefreshRate() * 10.0f) / 10.0f));
        }
        List listSorted = CollectionsKt.sorted(CollectionsKt.distinct(arrayList2));
        boolean z = listSorted.size() > 1;
        if (!enabled) {
            try {
                Result.Companion companion5 = Result.INSTANCE;
                GunesVisionProEngine gunesVisionProEngine3 = this;
                WindowManager.LayoutParams attributes = window.getAttributes();
                if (attributes.preferredDisplayModeId != 0) {
                    attributes.preferredDisplayModeId = 0;
                    window.setAttributes(attributes);
                }
                Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th3) {
                Result.Companion companion6 = Result.INSTANCE;
                Result.m11376constructorimpl(ResultKt.createFailure(th3));
            }
            return new AfrStatusResult(z, null, refreshRate, "🎞️ Kare hızı eşleme kapatıldı (" + MathKt.roundToInt(refreshRate) + "Hz)");
        }
        if (!z) {
            return new AfrStatusResult(false, null, refreshRate, "ℹ️ Bu cihazın ekranı sabit " + MathKt.roundToInt(refreshRate) + "Hz (" + (fps > 10.0f ? MathKt.roundToInt(fps) + "fps yayın • " : "") + "50/24Hz geçişi Android TV ekranlarında çalışır)");
        }
        float f = fps > 10.0f ? fps : 50.0f;
        Iterator it2 = list.iterator();
        if (it2.hasNext()) {
            next = it2.next();
            if (it2.hasNext()) {
                float refreshRate2 = ((Display.Mode) next).getRefreshRate();
                float fCoerceAtLeast = RangesKt.coerceAtLeast((float) Math.rint(refreshRate2 / f), 1.0f);
                float fAbs = Math.abs(refreshRate2 - (f * fCoerceAtLeast));
                float f2 = 0.01f;
                float f3 = 100.0f;
                float f4 = fAbs < 0.12f ? fAbs + ((fCoerceAtLeast - 1.0f) * 0.01f) : fAbs + 100.0f;
                while (true) {
                    Object next2 = it2.next();
                    float refreshRate3 = ((Display.Mode) next2).getRefreshRate();
                    float f5 = f2;
                    float f6 = f3;
                    float fCoerceAtLeast2 = RangesKt.coerceAtLeast((float) Math.rint(refreshRate3 / f), 1.0f);
                    float fAbs2 = Math.abs(refreshRate3 - (f * fCoerceAtLeast2));
                    float f7 = fAbs2 < 0.12f ? fAbs2 + ((fCoerceAtLeast2 - 1.0f) * f5) : fAbs2 + f6;
                    if (Float.compare(f4, f7) > 0) {
                        next = next2;
                        f4 = f7;
                    }
                    if (!it2.hasNext()) {
                        break;
                    }
                    f2 = f5;
                    f3 = f6;
                }
            }
        } else {
            next = null;
        }
        Display.Mode mode4 = (Display.Mode) next;
        if (mode4 != null) {
            if (Math.abs(mode4.getRefreshRate() - (RangesKt.coerceAtLeast((float) Math.rint(mode4.getRefreshRate() / f), 1.0f) * f)) < 0.12f) {
                try {
                    Result.Companion companion7 = Result.INSTANCE;
                    GunesVisionProEngine gunesVisionProEngine4 = this;
                    if (window.getAttributes().preferredDisplayModeId != mode4.getModeId()) {
                        WindowManager.LayoutParams attributes2 = window.getAttributes();
                        attributes2.preferredDisplayModeId = mode4.getModeId();
                        window.setAttributes(attributes2);
                    }
                    Result.m11376constructorimpl(Unit.INSTANCE);
                } catch (Throwable th4) {
                    Result.Companion companion8 = Result.INSTANCE;
                    Result.m11376constructorimpl(ResultKt.createFailure(th4));
                }
                return new AfrStatusResult(true, Float.valueOf(mode4.getRefreshRate()), mode4.getRefreshRate(), "✅ Ekran " + MathKt.roundToInt(mode4.getRefreshRate()) + "Hz moduna kilitlendi (" + MathKt.roundToInt(f) + "fps akış ile 1:1 sıfır titreme!)");
            }
        }
        return new AfrStatusResult(true, null, refreshRate, "🎞️ AFR Açık (Desteklenen ekran hızları: " + CollectionsKt.joinToString$default(listSorted, "/", null, null, 0, null, new Function1() { // from class: com.gunes.tv.GunesVisionProEngine$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return GunesVisionProEngine.applyFrameRateMatching$lambda$7(((Float) obj).floatValue());
            }
        }, 30, null) + ")");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence applyFrameRateMatching$lambda$7(float f) {
        return MathKt.roundToInt(f) + "Hz";
    }

    /* JADX INFO: compiled from: GunesVisionProEngine.kt */
    @Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0010\u0014\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\t\n\u0000\b\u0002\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\u0018\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00032\u0006\u0010\f\u001a\u00020\u0003H\u0016J\u0018\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000b\u001a\u00020\u00032\u0006\u0010\f\u001a\u00020\u0003H\u0016J\u0010\u0010\u000f\u001a\u00020\b2\u0006\u0010\u0010\u001a\u00020\u0011H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0012"}, d2 = {"Lcom/gunes/tv/GunesVisionProEngine$MaxResolutionCapEffect;", "Landroidx/media3/effect/GlMatrixTransformation;", "maxLongSide", "", "maxShortSide", "<init>", "(II)V", "identityMatrix", "", "isNoOp", "", "inputWidth", "inputHeight", "configure", "Landroidx/media3/common/util/Size;", "getGlMatrixArray", "presentationTimeUs", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final class MaxResolutionCapEffect implements GlMatrixTransformation {
        private final float[] identityMatrix;
        private final int maxLongSide;
        private final int maxShortSide;

        public MaxResolutionCapEffect(int i, int i2) {
            this.maxLongSide = i;
            this.maxShortSide = i2;
            float[] fArrCreate4x4IdentityMatrix = GlUtil.create4x4IdentityMatrix();
            Intrinsics.checkNotNullExpressionValue(fArrCreate4x4IdentityMatrix, "create4x4IdentityMatrix(...)");
            this.identityMatrix = fArrCreate4x4IdentityMatrix;
        }

        @Override // androidx.media3.effect.GlEffect
        public boolean isNoOp(int inputWidth, int inputHeight) {
            if (inputWidth > 0 && inputHeight > 0) {
                int iMax = Math.max(inputWidth, inputHeight);
                int iMin = Math.min(inputWidth, inputHeight);
                if (iMax <= this.maxLongSide && iMin <= this.maxShortSide) {
                    return true;
                }
            }
            return false;
        }

        @Override // androidx.media3.effect.GlMatrixTransformation
        public Size configure(int inputWidth, int inputHeight) {
            int iCoerceAtLeast = RangesKt.coerceAtLeast(inputWidth, 2);
            int iCoerceAtLeast2 = RangesKt.coerceAtLeast(inputHeight, 2);
            float fMin = Math.min(1.0f, Math.min(this.maxLongSide / Math.max(iCoerceAtLeast, iCoerceAtLeast2), this.maxShortSide / Math.min(iCoerceAtLeast, iCoerceAtLeast2)));
            if (fMin >= 0.98f) {
                return new Size(iCoerceAtLeast, iCoerceAtLeast2);
            }
            return new Size((RangesKt.coerceAtLeast(MathKt.roundToInt(iCoerceAtLeast * fMin), 2) + 1) & (-2), (RangesKt.coerceAtLeast(MathKt.roundToInt(iCoerceAtLeast2 * fMin), 2) + 1) & (-2));
        }

        @Override // androidx.media3.effect.GlMatrixTransformation
        public float[] getGlMatrixArray(long presentationTimeUs) {
            return this.identityMatrix;
        }
    }

    /* JADX INFO: compiled from: GunesVisionProEngine.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\u0018\u0010\b\u001a\u00020\u00032\u0006\u0010\t\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u0005H\u0016J\u0018\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0003H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0010"}, d2 = {"Lcom/gunes/tv/GunesVisionProEngine$VisionProGlEffect;", "Landroidx/media3/effect/GlEffect;", "useLiteShader", "", "poolCapacity", "", "<init>", "(ZI)V", "isNoOp", "inputWidth", "inputHeight", "toGlShaderProgram", "Landroidx/media3/effect/GlShaderProgram;", "context", "Landroid/content/Context;", "useHdr", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final class VisionProGlEffect implements GlEffect {
        private final int poolCapacity;
        private final boolean useLiteShader;

        @Override // androidx.media3.effect.GlEffect
        public boolean isNoOp(int inputWidth, int inputHeight) {
            return false;
        }

        public VisionProGlEffect(boolean z, int i) {
            this.useLiteShader = z;
            this.poolCapacity = i;
        }

        @Override // androidx.media3.effect.GlEffect
        public GlShaderProgram toGlShaderProgram(Context context, boolean useHdr) {
            Intrinsics.checkNotNullParameter(context, "context");
            return new VisionProShaderProgram(useHdr, this.useLiteShader, this.poolCapacity);
        }
    }

    /* JADX INFO: compiled from: GunesVisionProEngine.kt */
    @Metadata(d1 = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0014\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0003\b\u0002\u0018\u0000 \u001a2\u00020\u0001:\u0001\u001aB\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ\u0018\u0010\u0012\u001a\u00020\u00132\u0006\u0010\f\u001a\u00020\u00062\u0006\u0010\r\u001a\u00020\u0006H\u0016J\u0018\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00062\u0006\u0010\u0017\u001a\u00020\u0018H\u0016J\b\u0010\u0019\u001a\u00020\u0015H\u0016R\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0003X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0006X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0006X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000fX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u000fX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001b"}, d2 = {"Lcom/gunes/tv/GunesVisionProEngine$VisionProShaderProgram;", "Landroidx/media3/effect/BaseGlShaderProgram;", "useHdr", "", "preferLiteShader", "poolCapacity", "", "<init>", "(ZZI)V", "glProgram", "Landroidx/media3/common/util/GlProgram;", "compiledLiteMode", "inputWidth", "inputHeight", "halfDiagBuf", "", "widePanBuf", "warmthShiftBuf", "configure", "Landroidx/media3/common/util/Size;", "drawFrame", "", "inputTexId", "presentationTimeUs", "", "release", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final class VisionProShaderProgram extends BaseGlShaderProgram {
        private static final String FRAGMENT_SHADER = "\n                precision mediump float;\n                uniform sampler2D uTexSampler;\n                uniform highp vec2 uHalfDiagTexel;\n                uniform highp vec2 uWidePanTexel;\n                uniform float uSharpness;\n                uniform float uTurfClarity;\n                uniform float uDenoiseDeband;\n                uniform float uContrastHdr;\n                uniform float uShadowLift;\n                uniform float uHighlightGuard;\n                uniform float uVibrance;\n                uniform float uWarmth;\n                uniform float uBokehProtect;\n                uniform float uMotionDeblur;\n                uniform float uHdrPop;\n                uniform float uCrystalHd;\n                uniform int uUseWideBand;\n                uniform highp float uWipePos;\n                uniform int uSplitActive;\n                uniform int uZoomLoupe;\n                varying highp vec2 vTexSamplingCoord;\n                varying highp vec2 vTapFineA;\n                varying highp vec2 vTapFineB;\n                varying highp vec4 vTapWide;\n\n                float luma(vec3 c) {\n                    return dot(c, vec3(0.299, 0.587, 0.114));\n                }\n\n                vec3 applyColorPipeline(\n                    vec3 orig,\n                    vec3 tapA,\n                    vec3 tapB,\n                    highp vec2 wCoordA,\n                    highp vec2 wCoordB\n                ) {\n                    vec3 avg = 0.5 * (tapA + tapB);\n                    float lOrig = luma(orig);\n                    float lA = luma(tapA);\n                    float lB = luma(tapB);\n                    float lAvg = 0.5 * (lA + lB);\n                    float lDiff = lOrig - lAvg;\n                    float absDiff = abs(lDiff);\n\n                    float lMin = min(lOrig, min(lA, lB));\n                    float lMax = max(lOrig, max(lA, lB));\n                    float edgeSpan = lMax - lMin;\n\n                    // Uzak çekim beyaz saha çizgisi koruyucu & siyah-kalem/titreme önleyici (±0.50px 3-tap kalibreli)\n                    float highStep = smoothstep(0.11, 0.24, edgeSpan);\n                    float brightLine = smoothstep(0.46, 0.65, lMax);\n                    float lineProtectMask = highStep * brightLine;\n                    float sharpEdgeGuard = 1.0 - lineProtectMask * 0.96;\n\n                    // 1. Düz Gradyan Yumuşatma + İnce Beyaz Çizgi Kırıklık/Titreme Birleştirici (Sub-pixel AA)\n                    float flatMask = clamp(1.0 - absDiff * 55.0, 0.0, 1.0) * uDenoiseDeband * (1.0 - lineProtectMask);\n                    vec3 color = mix(orig, avg, max(flatMask * 0.50, lineProtectMask * 0.30));\n\n                    // 2. Siyah-Kalem Aşımı Korumalı (Undershoot-Damped) Hızlı Süper Netlik\n                    vec3 diffVec = orig - avg;\n                    float darkHaloDamp = (lDiff < 0.0) ? 0.45 : 1.0;\n                    float bokehGate = mix(1.0, clamp(absDiff * 48.0, 0.0, 1.0), uBokehProtect * 0.75);\n                    vec3 softDetail = diffVec / (vec3(1.0) + abs(diffVec) * 7.0);\n                    color += softDetail * (2.25 * uSharpness * bokehGate * sharpEdgeGuard * darkHaloDamp);\n\n                    if (uUseWideBand == 1) {\n                        vec3 wideAvg = 0.5 * (texture2D(uTexSampler, wCoordA).rgb + texture2D(uTexSampler, wCoordB).rgb);\n                        vec3 wideDiff = orig - wideAvg;\n                        float absWide = abs(lOrig - luma(wideAvg));\n                        vec3 gentleMid = wideDiff / (vec3(1.0) + abs(wideDiff) * 8.0);\n                        float smearMask = clamp((absWide - absDiff * 0.75) * 24.0, 0.0, 1.0);\n                        color += gentleMid * ((0.60 * uMotionDeblur * (0.35 + 0.65 * smearMask) + 0.42 * uCrystalHd * bokehGate) * sharpEdgeGuard * darkHaloDamp);\n                    }\n\n                    // Komşuluk Sınır Kilidi (Sıfır siyah kalem izi / sıfır beyaz patlama!)\n                    vec3 minRgb = min(orig, min(tapA, tapB));\n                    vec3 maxRgb = max(orig, max(tapA, tapB));\n                    vec3 pad = vec3(0.035 * (1.0 - lineProtectMask));\n                    color = clamp(color, minRgb - pad, maxRgb + pad);\n\n                    // 3. Spektral Stadyum Çim Mikro-Doku Motoru (Beyaz çizgi kenarında kapalı, saf çimde tam aktif!)\n                    float gDom = min(color.g - color.r * 1.02, color.g - color.b * 0.88);\n                    float greenMask = clamp((gDom - 0.010) * 16.0, 0.0, 1.0)\n                        * clamp((lOrig - 0.03) * 10.0, 0.0, 1.0)\n                        * clamp((0.88 - lOrig) * 6.0, 0.0, 1.0)\n                        * sharpEdgeGuard;\n\n                    float turfMicro = (lDiff / (absDiff + 0.024)) * (0.18 * uTurfClarity * greenMask * darkHaloDamp);\n                    color += vec3(turfMicro * 0.78, turfMicro * 1.18, turfMicro * 0.70);\n                    color.r -= 0.018 * uTurfClarity * greenMask;\n                    color.g += 0.022 * uTurfClarity * greenMask * (1.0 - color.g * 0.65);\n\n                    // 4. Gece Gölge Açıcı, Dallanmasız Parlama Koruyucu & OLED Siyah Kontrast\n                    float sMask = clamp((lOrig - 0.005) * 20.0, 0.0, 1.0) * clamp((0.42 - lOrig) * 3.2, 0.0, 1.0);\n                    color += (color * 1.05 + vec3(0.024)) * (uShadowLift * sMask);\n\n                    vec3 softHi = (color / (vec3(1.0) + color * (0.24 * uHighlightGuard))) * (1.0 + 0.20 * uHighlightGuard);\n                    float hiGate = clamp((lOrig - 0.70) * 3.8, 0.0, 1.0) * 0.65 * clamp(uHighlightGuard * 12.0, 0.0, 1.0);\n                    color = mix(color, softHi, hiGate);\n\n                    float blackToe = 0.026 * uContrastHdr;\n                    vec3 grounded = max(vec3(0.0), (color - vec3(blackToe)) / (1.0 - blackToe));\n                    vec3 sCurve = (grounded - 0.5) * (1.0 + 0.26 * uContrastHdr) + 0.5;\n                    color = mix(color, sCurve, 0.85 * clamp(uContrastHdr * 2.0, 0.0, 1.0));\n\n                    float lumC = luma(color);\n                    float specMask = clamp((lumC - 0.58) * 2.2, 0.0, 1.0);\n                    color += color * (0.12 * uHdrPop * specMask * (1.0 - lumC * 0.55));\n\n                    // 5. Ten Rengi Korumalı Canlılık & Gece Sıcaklığı\n                    float sat = max(color.r, max(color.g, color.b)) - min(color.r, min(color.g, color.b));\n                    float skinShield = 1.0 - 0.52 * clamp((color.r - color.g) * 2.8, 0.0, 1.0);\n                    color = mix(vec3(lumC), color, 1.0 + uVibrance * (1.0 - sat) * skinShield);\n\n                    color.r += uWarmth * 0.055;\n                    color.b -= uWarmth * 0.065;\n\n                    return clamp(color, 0.0, 1.0);\n                }\n\n                void main() {\n                    highp vec2 uv = vTexSamplingCoord;\n                    vec3 baseOrig = texture2D(uTexSampler, uv).rgb;\n\n                    if (uSplitActive == 1 && uv.x < uWipePos) {\n                        gl_FragColor = vec4(baseOrig, 1.0);\n                        return;\n                    }\n\n                    if (uZoomLoupe == 1) {\n                        highp vec2 d = abs(uv - vec2(0.5, 0.5));\n                        if (d.x < 0.334 && d.y < 0.294) {\n                            if (d.x >= 0.33 || d.y >= 0.29 || abs(uv.x - 0.5) < 0.0022) {\n                                gl_FragColor = vec4(0.96, 0.68, 0.12, 1.0);\n                                return;\n                            }\n                            highp vec2 zUv = clamp(vec2(0.5) + (uv - vec2(0.5)) / 2.5, vec2(0.01), vec2(0.99));\n                            vec3 zOrig = texture2D(uTexSampler, zUv).rgb;\n                            if (uv.x < 0.5) {\n                                gl_FragColor = vec4(zOrig, 1.0);\n                            } else {\n                                vec3 zA = texture2D(uTexSampler, zUv + uHalfDiagTexel).rgb;\n                                vec3 zB = texture2D(uTexSampler, zUv - uHalfDiagTexel).rgb;\n                                gl_FragColor = vec4(applyColorPipeline(zOrig, zA, zB, zUv + uWidePanTexel, zUv - uWidePanTexel), 1.0);\n                            }\n                            return;\n                        }\n                    }\n\n                    // Yalnızca 2 ek ön-yüklemeli donanım-bilinear okuma (toplam 3 tap -> tam 60 FPS akıcılık!)\n                    vec3 fineA = texture2D(uTexSampler, vTapFineA).rgb;\n                    vec3 fineB = texture2D(uTexSampler, vTapFineB).rgb;\n                    gl_FragColor = vec4(applyColorPipeline(baseOrig, fineA, fineB, vTapWide.xy, vTapWide.zw), 1.0);\n                }\n            ";
        private static final String FRAGMENT_SHADER_TV_LITE = "\n                precision mediump float;\n                uniform sampler2D uTexSampler;\n                uniform highp vec2 uHalfDiagTexel;\n                uniform float uSharpness;\n                uniform float uTurfClarity;\n                uniform float uDenoiseDeband;\n                uniform float uBokehProtect;\n                uniform float uShadowLift;\n                uniform float uBlackToe;\n                uniform float uInvOneMinusToe;\n                uniform float uContrastGain;\n                uniform float uContrastMix;\n                uniform float uHiK;\n                uniform float uHiGain;\n                uniform float uHiGateScale;\n                uniform float uHdrPop;\n                uniform float uVibrance;\n                uniform vec2 uWarmthShift;\n                uniform highp float uWipePos;\n                uniform int uSplitActive;\n                uniform int uZoomLoupe;\n                varying highp vec2 vTexSamplingCoord;\n                varying highp vec2 vTapFineA;\n                varying highp vec2 vTapFineB;\n\n                float lumaLite(vec3 c) {\n                    return dot(c, vec3(0.299, 0.587, 0.114));\n                }\n\n                vec3 applyProQualityZeroDiv(vec3 orig, vec3 tapA, vec3 tapB) {\n                    vec3 avg = 0.5 * (tapA + tapB);\n                    float lOrig = lumaLite(orig);\n                    float lA = lumaLite(tapA);\n                    float lB = lumaLite(tapB);\n                    float lAvg = 0.5 * (lA + lB);\n                    float lDiff = lOrig - lAvg;\n                    float absDiff = abs(lDiff);\n\n                    float lMin = min(lOrig, min(lA, lB));\n                    float lMax = max(lOrig, max(lA, lB));\n                    float edgeSpan = lMax - lMin;\n\n                    // Bölmesiz birebir smoothstep(0.11, 0.24, edgeSpan) * smoothstep(0.46, 0.65, lMax)\n                    float tEdge = clamp((edgeSpan - 0.11) * 7.692, 0.0, 1.0);\n                    float highStep = tEdge * tEdge * (3.0 - 2.0 * tEdge);\n                    float tBright = clamp((lMax - 0.46) * 5.263, 0.0, 1.0);\n                    float brightLine = tBright * tBright * (3.0 - 2.0 * tBright);\n                    float lineProtectMask = highStep * brightLine;\n                    float sharpEdgeGuard = 1.0 - lineProtectMask * 0.96;\n\n                    // 1. Yüz/Ten Pürüz & MPEG Blok Yumuşatıcı (OLED Sinema'da yüzdeki piksellenmeyi ipek gibi temizler!)\n                    float flatMask = clamp(1.0 - absDiff * 55.0, 0.0, 1.0) * uDenoiseDeband * (1.0 - lineProtectMask);\n                    vec3 color = mix(orig, avg, max(flatMask * 0.50, lineProtectMask * 0.30));\n\n                    // 2. Bokeh/Yüz Korumalı (`bokehGate`) + Siyah Aşım Korumalı Bölmesiz Süper Netlik\n                    vec3 diffVec = orig - avg;\n                    float darkHaloDamp = (lDiff < 0.0) ? 0.45 : 1.0;\n                    float bokehGate = mix(1.0, clamp(absDiff * 48.0, 0.0, 1.0), uBokehProtect * 0.75);\n                    vec3 softDetail = diffVec * (vec3(1.0) - clamp(abs(diffVec) * 3.6, vec3(0.0), vec3(0.52)));\n                    softDetail = clamp(softDetail, vec3(-0.085), vec3(0.085));\n                    color += softDetail * (2.25 * uSharpness * bokehGate * sharpEdgeGuard * darkHaloDamp);\n\n                    // Komşuluk Sınır Kilidi (Sıfır piksellenme / sıfır hale!)\n                    vec3 minRgb = min(orig, min(tapA, tapB));\n                    vec3 maxRgb = max(orig, max(tapA, tapB));\n                    vec3 pad = vec3(0.035 * (1.0 - lineProtectMask));\n                    color = clamp(color, minRgb - pad, maxRgb + pad);\n\n                    // 3. Stadyum Çim Spektral Doku Motoru (Bölmesiz)\n                    float gDom = min(color.g - color.r * 1.02, color.g - color.b * 0.88);\n                    float greenMask = clamp((gDom - 0.010) * 16.0, 0.0, 1.0)\n                        * clamp((lOrig - 0.03) * 10.0, 0.0, 1.0)\n                        * clamp((0.88 - lOrig) * 6.0, 0.0, 1.0)\n                        * sharpEdgeGuard;\n                    float turfMicro = clamp(lDiff * 24.0, -1.0, 1.0) * (0.14 * uTurfClarity * greenMask * darkHaloDamp);\n                    color += vec3(turfMicro * 0.78, turfMicro * 1.18, turfMicro * 0.70);\n                    color.r -= 0.018 * uTurfClarity * greenMask;\n                    color.g += 0.022 * uTurfClarity * greenMask * (1.0 - color.g * 0.65);\n\n                    // 4. Gece Gölge Açıcı + Parlama Koruyucu + Gerçek OLED Mürekkep Siyahı S-Eğrisi (CPU ön-hesaplı, 0 bölme!)\n                    float sMask = clamp((lOrig - 0.005) * 20.0, 0.0, 1.0) * clamp((0.42 - lOrig) * 3.2, 0.0, 1.0);\n                    color += (color * 1.05 + vec3(0.024)) * (uShadowLift * sMask);\n\n                    vec3 softHi = color * (vec3(1.0) - color * uHiK) * uHiGain;\n                    float hiGate = clamp((lOrig - 0.70) * 3.8, 0.0, 1.0) * uHiGateScale;\n                    color = mix(color, softHi, hiGate);\n\n                    vec3 grounded = max(vec3(0.0), (color - vec3(uBlackToe)) * uInvOneMinusToe);\n                    vec3 sCurve = (grounded - vec3(0.5)) * uContrastGain + vec3(0.5);\n                    color = mix(color, sCurve, uContrastMix);\n\n                    float lumC = lumaLite(color);\n                    float specMask = clamp((lumC - 0.58) * 2.2, 0.0, 1.0);\n                    color += color * (0.12 * uHdrPop * specMask * (1.0 - lumC * 0.55));\n\n                    // 5. Ten Rengi Korumalı Canlılık & Sıcaklık (Yüz kızarmasını önler!)\n                    float sat = max(color.r, max(color.g, color.b)) - min(color.r, min(color.g, color.b));\n                    float skinShield = 1.0 - 0.52 * clamp((color.r - color.g) * 2.8, 0.0, 1.0);\n                    color = mix(vec3(lumC), color, 1.0 + uVibrance * (1.0 - sat) * skinShield);\n                    color.r += uWarmthShift.x;\n                    color.b += uWarmthShift.y;\n\n                    return clamp(color, 0.0, 1.0);\n                }\n\n                void main() {\n                    // KRİTİK MALI-450 HASSASİYET KURALI: Doğrudan varying üzerinden oku, yerel FP16 değişkene kopyalama!\n                    vec3 baseOrig = texture2D(uTexSampler, vTexSamplingCoord).rgb;\n\n                    if (uSplitActive == 1 && vTexSamplingCoord.x < uWipePos) {\n                        gl_FragColor = vec4(baseOrig, 1.0);\n                        return;\n                    }\n\n                    if (uZoomLoupe == 1) {\n                        highp vec2 d = abs(vTexSamplingCoord - vec2(0.5, 0.5));\n                        if (d.x < 0.334 && d.y < 0.294) {\n                            if (d.x >= 0.33 || d.y >= 0.29 || abs(vTexSamplingCoord.x - 0.5) < 0.0022) {\n                                gl_FragColor = vec4(0.96, 0.68, 0.12, 1.0);\n                                return;\n                            }\n                            highp vec2 zUv = clamp(vec2(0.5) + (vTexSamplingCoord - vec2(0.5)) * 0.4, vec2(0.01), vec2(0.99));\n                            vec3 zOrig = texture2D(uTexSampler, zUv).rgb;\n                            if (vTexSamplingCoord.x < 0.5) {\n                                gl_FragColor = vec4(zOrig, 1.0);\n                            } else {\n                                vec3 zA = texture2D(uTexSampler, zUv + uHalfDiagTexel).rgb;\n                                vec3 zB = texture2D(uTexSampler, zUv - uHalfDiagTexel).rgb;\n                                gl_FragColor = vec4(applyProQualityZeroDiv(zOrig, zA, zB), 1.0);\n                            }\n                            return;\n                        }\n                    }\n\n                    vec3 fineA = texture2D(uTexSampler, vTapFineA).rgb;\n                    vec3 fineB = texture2D(uTexSampler, vTapFineB).rgb;\n                    gl_FragColor = vec4(applyProQualityZeroDiv(baseOrig, fineA, fineB), 1.0);\n                }\n            ";
        private static final String VERTEX_SHADER = "\n                attribute vec4 aFramePosition;\n                uniform highp vec2 uHalfDiagTexel;\n                uniform highp vec2 uWidePanTexel;\n                varying highp vec2 vTexSamplingCoord;\n                varying highp vec2 vTapFineA;\n                varying highp vec2 vTapFineB;\n                varying highp vec4 vTapWide;\n                void main() {\n                    gl_Position = aFramePosition;\n                    highp vec2 uv = vec2(aFramePosition.x * 0.5 + 0.5, aFramePosition.y * 0.5 + 0.5);\n                    vTexSamplingCoord = uv;\n                    vTapFineA = uv + uHalfDiagTexel;\n                    vTapFineB = uv - uHalfDiagTexel;\n                    vTapWide = vec4(uv + uWidePanTexel, uv - uWidePanTexel);\n                }\n            ";
        private static final String VERTEX_SHADER_TV_LITE = "\n                attribute vec4 aFramePosition;\n                uniform highp vec2 uHalfDiagTexel;\n                varying highp vec2 vTexSamplingCoord;\n                varying highp vec2 vTapFineA;\n                varying highp vec2 vTapFineB;\n                void main() {\n                    gl_Position = aFramePosition;\n                    highp vec2 uv = vec2(aFramePosition.x * 0.5 + 0.5, aFramePosition.y * 0.5 + 0.5);\n                    vTexSamplingCoord = uv;\n                    vTapFineA = uv + uHalfDiagTexel;\n                    vTapFineB = uv - uHalfDiagTexel;\n                }\n            ";
        private boolean compiledLiteMode;
        private GlProgram glProgram;
        private final float[] halfDiagBuf;
        private int inputHeight;
        private int inputWidth;
        private final boolean preferLiteShader;
        private final float[] warmthShiftBuf;
        private final float[] widePanBuf;

        public VisionProShaderProgram(boolean z, boolean z2, int i) {
            super(z, i);
            this.preferLiteShader = z2;
            this.compiledLiteMode = z2;
            this.inputWidth = 1;
            this.inputHeight = 1;
            this.halfDiagBuf = new float[2];
            this.widePanBuf = new float[2];
            this.warmthShiftBuf = new float[2];
        }

        /* JADX WARN: Code duplicated, block: B:33:0x00ba  */
        @Override // androidx.media3.effect.BaseGlShaderProgram
        public Size configure(int inputWidth, int inputHeight) throws VideoFrameProcessingException {
            Object objM11376constructorimpl;
            boolean z;
            Size size;
            this.inputWidth = RangesKt.coerceAtLeast(inputWidth, 2);
            this.inputHeight = RangesKt.coerceAtLeast(inputHeight, 2);
            if (GunesVisionProEngine.glRendererStringCache.length() == 0) {
                try {
                    Result.Companion companion = Result.INSTANCE;
                    VisionProShaderProgram visionProShaderProgram = this;
                    objM11376constructorimpl = Result.m11376constructorimpl(GLES20.glGetString(7937));
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    objM11376constructorimpl = null;
                }
                String str = (String) objM11376constructorimpl;
                if (str != null) {
                    if (StringsKt.isBlank(str)) {
                        str = null;
                    }
                    if (str != null) {
                        GunesVisionProEngine gunesVisionProEngine = GunesVisionProEngine.INSTANCE;
                        GunesVisionProEngine.glRendererStringCache = str;
                        Log.i(GunesVisionProEngine.TAG, "🔍 Algılanan OpenGL GPU: " + str);
                    }
                }
            }
            String str2 = GunesVisionProEngine.glRendererStringCache;
            Locale US = Locale.US;
            Intrinsics.checkNotNullExpressionValue(US, "US");
            String lowerCase = str2.toLowerCase(US);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            if (this.preferLiteShader) {
                z = true;
            } else {
                String str3 = lowerCase;
                if (StringsKt.contains$default((CharSequence) str3, (CharSequence) "mali-400", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "mali-450", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "mali-g31", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "videocore", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "sgx", false, 2, (Object) null)) {
                    z = true;
                } else {
                    z = false;
                }
            }
            float[] fArr = this.halfDiagBuf;
            int i = this.inputWidth;
            fArr[0] = 0.5f / i;
            int i2 = this.inputHeight;
            fArr[1] = 0.5f / i2;
            float[] fArr2 = this.widePanBuf;
            fArr2[0] = 2.15f / i;
            fArr2[1] = (-1.05f) / i2;
            HardwareGpuTier detectedHardwareTier = GunesVisionProEngine.INSTANCE.getDetectedHardwareTier();
            float fMin = Math.min(1.0f, Math.min((z ? RangesKt.coerceIn(Math.min(GunesVisionProEngine.screenPhysicalMaxLongPx, detectedHardwareTier.getMaxProcessLongPx()), 960, 1920) : RangesKt.coerceIn(GunesVisionProEngine.screenPhysicalMaxLongPx, 1280, 3840)) / Math.max(this.inputWidth, this.inputHeight), (z ? RangesKt.coerceIn(Math.min(GunesVisionProEngine.screenPhysicalMaxShortPx, detectedHardwareTier.getMaxProcessShortPx()), 540, 1080) : RangesKt.coerceIn(GunesVisionProEngine.screenPhysicalMaxShortPx, 720, 2160)) / Math.min(this.inputWidth, this.inputHeight)));
            if (fMin < 0.98f) {
                size = new Size((RangesKt.coerceAtLeast(MathKt.roundToInt(this.inputWidth * fMin), 2) + 1) & (-2), (RangesKt.coerceAtLeast(MathKt.roundToInt(this.inputHeight * fMin), 2) + 1) & (-2));
            } else {
                size = new Size(this.inputWidth, this.inputHeight);
            }
            GlProgram glProgram = this.glProgram;
            if (glProgram == null || this.compiledLiteMode != z) {
                if (glProgram != null) {
                    try {
                        glProgram.delete();
                    } catch (GlUtil.GlException e) {
                        throw new VideoFrameProcessingException(e);
                    }
                }
                this.compiledLiteMode = z;
                GlProgram glProgram2 = new GlProgram(StringsKt.trimIndent(z ? VERTEX_SHADER_TV_LITE : VERTEX_SHADER), StringsKt.trimIndent(z ? FRAGMENT_SHADER_TV_LITE : FRAGMENT_SHADER));
                glProgram2.setBufferAttribute("aFramePosition", GlUtil.getNormalizedCoordinateBounds(), 4);
                this.glProgram = glProgram2;
            }
            return size;
        }

        /* JADX WARN: Type inference fix 'apply assigned field type' failed
        java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
        	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
        	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
        	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
         */
        @Override // androidx.media3.effect.BaseGlShaderProgram
        public void drawFrame(int inputTexId, long presentationTimeUs) throws VideoFrameProcessingException {
            int i;
            GlProgram glProgram = this.glProgram;
            if (glProgram == null) {
                return;
            }
            long jElapsedRealtimeNanos = SystemClock.elapsedRealtimeNanos();
            VisionUniformParams activeParams = GunesVisionProEngine.INSTANCE.getActiveParams();
            boolean interactiveWipeEnabled = GunesVisionProEngine.INSTANCE.getInteractiveWipeEnabled();
            boolean zoomLoupeEnabled = GunesVisionProEngine.INSTANCE.getZoomLoupeEnabled();
            try {
                glProgram.use();
                glProgram.setSamplerTexIdUniform("uTexSampler", inputTexId, 0);
                glProgram.setFloatsUniform("uHalfDiagTexel", this.halfDiagBuf);
                glProgram.setIntUniform("uSplitActive", interactiveWipeEnabled ? 1 : 0);
                glProgram.setIntUniform("uZoomLoupe", zoomLoupeEnabled ? 1 : 0);
                glProgram.setFloatUniform("uWipePos", RangesKt.coerceIn(GunesVisionProEngine.INSTANCE.getInteractiveWipePosition(), 0.03f, 0.97f));
                if (this.compiledLiteMode) {
                    float fCoerceIn = RangesKt.coerceIn(activeParams.getSuperResSharpness() + (activeParams.getCrystalHd() * 0.28f) + (activeParams.getMotionDeblur() * 0.22f), 0.0f, 0.96f);
                    i = 0;
                    float fCoerceIn2 = RangesKt.coerceIn(activeParams.getContrastHdr() * 0.026f, 0.0f, 0.05f);
                    float contrastHdr = (activeParams.getContrastHdr() * 0.26f) + 1.0f;
                    float fCoerceIn3 = RangesKt.coerceIn(activeParams.getContrastHdr() * 2.0f, 0.0f, 1.0f) * 0.85f;
                    float highlightGuard = activeParams.getHighlightGuard() * 0.24f;
                    float highlightGuard2 = (activeParams.getHighlightGuard() * 0.2f) + 1.0f;
                    float fCoerceIn4 = RangesKt.coerceIn(activeParams.getHighlightGuard() * 12.0f, 0.0f, 1.0f) * 0.65f;
                    this.warmthShiftBuf[0] = activeParams.getWarmth() * 0.055f;
                    this.warmthShiftBuf[1] = (-activeParams.getWarmth()) * 0.065f;
                    glProgram.setFloatUniform("uSharpness", fCoerceIn);
                    glProgram.setFloatUniform("uTurfClarity", activeParams.getTurfClarity());
                    glProgram.setFloatUniform("uDenoiseDeband", activeParams.getDenoiseDeband());
                    glProgram.setFloatUniform("uBokehProtect", activeParams.getBokehProtect());
                    glProgram.setFloatUniform("uShadowLift", activeParams.getShadowLift());
                    glProgram.setFloatUniform("uBlackToe", fCoerceIn2);
                    glProgram.setFloatUniform("uInvOneMinusToe", 1.0f / (1.0f - fCoerceIn2));
                    glProgram.setFloatUniform("uContrastGain", contrastHdr);
                    glProgram.setFloatUniform("uContrastMix", fCoerceIn3);
                    glProgram.setFloatUniform("uHiK", highlightGuard);
                    glProgram.setFloatUniform("uHiGain", highlightGuard2);
                    glProgram.setFloatUniform("uHiGateScale", fCoerceIn4);
                    glProgram.setFloatUniform("uHdrPop", activeParams.getHdrPop());
                    glProgram.setFloatUniform("uVibrance", activeParams.getVibrance());
                    glProgram.setFloatsUniform("uWarmthShift", this.warmthShiftBuf);
                } else {
                    i = 0;
                    int i2 = (activeParams.getMotionDeblur() > 0.01f || activeParams.getCrystalHd() > 0.01f) ? 1 : 0;
                    glProgram.setFloatsUniform("uWidePanTexel", this.widePanBuf);
                    glProgram.setIntUniform("uUseWideBand", i2);
                    glProgram.setFloatUniform("uSharpness", activeParams.getSuperResSharpness());
                    glProgram.setFloatUniform("uTurfClarity", activeParams.getTurfClarity());
                    glProgram.setFloatUniform("uDenoiseDeband", activeParams.getDenoiseDeband());
                    glProgram.setFloatUniform("uContrastHdr", activeParams.getContrastHdr());
                    glProgram.setFloatUniform("uShadowLift", activeParams.getShadowLift());
                    glProgram.setFloatUniform("uHighlightGuard", activeParams.getHighlightGuard());
                    glProgram.setFloatUniform("uVibrance", activeParams.getVibrance());
                    glProgram.setFloatUniform("uWarmth", activeParams.getWarmth());
                    glProgram.setFloatUniform("uBokehProtect", activeParams.getBokehProtect());
                    glProgram.setFloatUniform("uMotionDeblur", activeParams.getMotionDeblur());
                    glProgram.setFloatUniform("uHdrPop", activeParams.getHdrPop());
                    glProgram.setFloatUniform("uCrystalHd", activeParams.getCrystalHd());
                }
                glProgram.bindAttributesAndUniforms();
                GLES20.glDrawArrays(5, i, 4);
                long renderedShaderFrames = GunesVisionProEngine.INSTANCE.getRenderedShaderFrames();
                GunesVisionProEngine gunesVisionProEngine = GunesVisionProEngine.INSTANCE;
                GunesVisionProEngine.renderedShaderFrames = renderedShaderFrames + 1;
                float fCoerceIn5 = RangesKt.coerceIn((SystemClock.elapsedRealtimeNanos() - jElapsedRealtimeNanos) / 1000000.0f, 0.03f, 16.0f);
                GunesVisionProEngine gunesVisionProEngine2 = GunesVisionProEngine.INSTANCE;
                GunesVisionProEngine.avgGpuFrameCpuSubmitMs = (GunesVisionProEngine.avgGpuFrameCpuSubmitMs * 0.92f) + (fCoerceIn5 * 0.08f);
            } catch (GlUtil.GlException e) {
                throw new VideoFrameProcessingException(e, presentationTimeUs);
            }
        }

        @Override // androidx.media3.effect.BaseGlShaderProgram, androidx.media3.effect.GlShaderProgram
        public void release() throws VideoFrameProcessingException {
            super.release();
            try {
                GlProgram glProgram = this.glProgram;
                if (glProgram != null) {
                    glProgram.delete();
                }
                this.glProgram = null;
            } catch (GlUtil.GlException e) {
                throw new VideoFrameProcessingException(e);
            }
        }
    }
}
