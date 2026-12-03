package com.gunes.tv;

import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Color;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;
import android.view.View;
import android.widget.ProgressBar;
import androidx.appcompat.app.AlertDialog;
import androidx.collection.SieveCacheKt;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentActivity;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.common.Format;
import androidx.media3.common.MediaItem;
import androidx.media3.common.MimeTypes;
import androidx.media3.common.ParserException;
import androidx.media3.common.PlaybackException;
import androidx.media3.common.Player;
import androidx.media3.common.TrackSelectionParameters;
import androidx.media3.common.Tracks;
import androidx.media3.common.VideoSize;
import androidx.media3.common.audio.AudioProcessor;
import androidx.media3.datasource.HttpDataSource;
import androidx.media3.exoplayer.DefaultLoadControl;
import androidx.media3.exoplayer.ExoPlayer;
import androidx.media3.exoplayer.Renderer;
import androidx.media3.exoplayer.analytics.AnalyticsListener;
import androidx.media3.exoplayer.audio.AudioSink;
import androidx.media3.exoplayer.audio.DefaultAudioSink;
import androidx.media3.exoplayer.dash.DashMediaSource;
import androidx.media3.exoplayer.hls.DefaultHlsExtractorFactory;
import androidx.media3.exoplayer.hls.HlsMediaSource;
import androidx.media3.exoplayer.mediacodec.MediaCodecAdapter;
import androidx.media3.exoplayer.mediacodec.MediaCodecInfo;
import androidx.media3.exoplayer.mediacodec.MediaCodecSelector;
import androidx.media3.exoplayer.mediacodec.MediaCodecUtil;
import androidx.media3.exoplayer.source.BehindLiveWindowException;
import androidx.media3.exoplayer.source.ProgressiveMediaSource;
import androidx.media3.exoplayer.source.UnrecognizedInputFormatException;
import androidx.media3.exoplayer.text.TextOutput;
import androidx.media3.exoplayer.text.TextRenderer;
import androidx.media3.exoplayer.trackselection.DefaultTrackSelector;
import androidx.media3.exoplayer.upstream.DefaultBandwidthMeter;
import androidx.media3.exoplayer.upstream.DefaultLoadErrorHandlingPolicy;
import androidx.media3.exoplayer.upstream.LoadErrorHandlingPolicy;
import androidx.media3.exoplayer.video.MediaCodecVideoRenderer;
import androidx.media3.exoplayer.video.VideoRendererEventListener;
import androidx.media3.extractor.DefaultExtractorsFactory;
import androidx.media3.extractor.MpegAudioUtil;
import androidx.media3.ui.DefaultTimeBar;
import androidx.media3.ui.PlayerView;
import androidx.mediarouter.media.GlobalMediaRouter;
import androidx.window.core.layout.WindowSizeClass;
import com.google.android.gms.ads.AdError;
import com.google.android.gms.cast.CastStatusCodes;
import com.google.android.gms.cast.MediaError;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.collect.ImmutableList;
import com.google.common.net.HttpHeaders;
import com.google.mlkit.nl.translate.TranslateLanguage;
import io.github.anilbeesetti.nextlib.media3ext.ffdecoder.NextRenderersFactory;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.collections.MapsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.ranges.RangesKt;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;

/* JADX INFO: compiled from: PlayerFragmentSetup.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0092\u0001\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0002\b\f\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0011\n\u0002\u0010\u0003\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u000f\n\u0002\u0018\u0002\n\u0002\b\u0006\u001a\u0014\u0010\u0011\u001a\u00020\u0012*\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015H\u0001\u001a0\u0010\u0016\u001a\u00020\u0012*\u00020\u00132\u0006\u0010\u0017\u001a\u00020\u00182\n\b\u0002\u0010\u0019\u001a\u0004\u0018\u00010\u001a2\u000e\b\u0002\u0010\u001b\u001a\b\u0012\u0004\u0012\u00020\u001d0\u001cH\u0000\u001aL\u0010\u001e\u001a\u00020\u0012*\u00020\u00132\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u001f\u001a\u00020 2\u0014\u0010!\u001a\u0010\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020\u0018\u0018\u00010\"2\b\u0010\u0019\u001a\u0004\u0018\u00010\u001a2\u000e\b\u0002\u0010\u001b\u001a\b\u0012\u0004\u0012\u00020\u001d0\u001cH\u0000\u001a\f\u0010#\u001a\u00020\u0012*\u00020\u0013H\u0000\u001a\f\u0010$\u001a\u00020\u0012*\u00020\u0013H\u0000\u001a\f\u0010%\u001a\u00020\u0012*\u00020\u0013H\u0002\u001a\f\u0010&\u001a\u00020'*\u00020\u0013H\u0002\u001a\u0014\u0010(\u001a\u00020\u0018*\u00020\u00132\u0006\u0010)\u001a\u00020\u0018H\u0002\u001a\u0014\u0010*\u001a\u00020'*\u00020\u00132\u0006\u0010+\u001a\u00020,H\u0002\u001a\u0014\u0010-\u001a\u00020'*\u00020\u00132\u0006\u0010+\u001a\u00020,H\u0002\u001a\f\u0010.\u001a\u00020\u0012*\u00020\u0013H\u0000\u001a\f\u0010/\u001a\u00020\u0012*\u00020\u0013H\u0000\u001a\f\u00100\u001a\u00020\u0012*\u00020\u0013H\u0000\u001a\f\u00101\u001a\u00020\u0012*\u00020\u0013H\u0000\u001a \u00102\u001a\u00020\u0012*\u00020\u00132\b\b\u0002\u00103\u001a\u00020'2\b\b\u0002\u00104\u001a\u00020'H\u0000\u001a\u001e\u00105\u001a\u00020\u0012*\u00020\u00132\u0006\u00106\u001a\u00020\u00182\b\b\u0002\u00107\u001a\u00020'H\u0000\u001a\f\u00108\u001a\u00020'*\u00020\u0013H\u0000\u001a\u0018\u00109\u001a\u00020\u0012*\u00020\u00132\n\u0010+\u001a\u00060:j\u0002`;H\u0002\u001a\f\u0010<\u001a\u00020\u0012*\u00020\u0013H\u0002\u001a\u0014\u0010=\u001a\u00020'*\u00020\u00132\u0006\u0010+\u001a\u00020,H\u0002\u001a\u0016\u0010>\u001a\u00020\u0012*\u00020\u00132\b\b\u0002\u00103\u001a\u00020'H\u0002\u001a$\u0010?\u001a\u00020'*\u00020\u00132\u0006\u0010@\u001a\u00020\u00032\u0006\u0010A\u001a\u00020\u00032\u0006\u0010B\u001a\u00020\u0003H\u0002\u001a\u001c\u0010C\u001a\u00020'*\u00020\u00132\u0006\u0010D\u001a\u00020\u00032\u0006\u0010E\u001a\u00020\u0003H\u0002\u001a\u001c\u0010F\u001a\u00020'*\u00020\u00132\u0006\u0010A\u001a\u00020\u00032\u0006\u0010B\u001a\u00020\u0003H\u0002\u001a\f\u0010G\u001a\u00020\u0012*\u00020\u0013H\u0000\u001a\f\u0010H\u001a\u00020'*\u00020\u0013H\u0002\u001a\f\u0010I\u001a\u00020'*\u00020\u0013H\u0002\u001a\u0014\u0010J\u001a\u00020'*\u00020\u00132\u0006\u0010+\u001a\u00020,H\u0002\u001a\u001b\u0010K\u001a\u00020'\"\n\b\u0000\u0010L\u0018\u0001*\u00020M*\u0004\u0018\u00010MH\u0082\b\u001a\f\u0010N\u001a\u00020\u0012*\u00020\u0013H\u0002\u001a\u0014\u0010O\u001a\u00020\u0012*\u00020\u00132\u0006\u0010P\u001a\u00020QH\u0002\u001a\f\u0010R\u001a\u00020\u0012*\u00020\u0013H\u0002\u001a\f\u0010S\u001a\u00020\u0012*\u00020\u0013H\u0002\u001a\u0016\u0010T\u001a\u00020\u0012*\u00020\u00132\b\b\u0002\u0010U\u001a\u00020'H\u0002\u001a\f\u0010V\u001a\u00020\u0003*\u00020\u0013H\u0002\u001a\u0016\u0010W\u001a\u0004\u0018\u00010X*\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015H\u0002\u001a\u0018\u0010Y\u001a\u00020\u00012\u0006\u0010Z\u001a\u00020\u00032\u0006\u0010[\u001a\u00020\u0001H\u0002\u001a\f\u0010\\\u001a\u00020'*\u00020\u0013H\u0002\u001a\u0010\u0010]\u001a\u00020'2\u0006\u0010^\u001a\u00020\u0015H\u0002\u001a\u0010\u0010_\u001a\u00020'2\u0006\u0010^\u001a\u00020\u0015H\u0002\u001a\u0018\u0010`\u001a\u00020\u00182\u0006\u0010^\u001a\u00020\u00152\u0006\u0010a\u001a\u00020\u0018H\u0002\u001a\b\u0010b\u001a\u00020cH\u0002\u001a\b\u0010d\u001a\u00020'H\u0002\u001a\u0014\u0010e\u001a\u00020'*\u00020\u00132\u0006\u0010+\u001a\u00020,H\u0000\u001a\f\u0010f\u001a\u00020\u0012*\u00020\u0013H\u0000\u001a\u0010\u0010g\u001a\u00020'2\u0006\u0010\u0017\u001a\u00020\u0018H\u0000\u001a\u0010\u0010h\u001a\u00020'2\u0006\u0010\u0017\u001a\u00020\u0018H\u0000\u001a\u0010\u0010i\u001a\u00020\u00182\u0006\u0010\u0017\u001a\u00020\u0018H\u0000\u001a\u0010\u0010j\u001a\u00020\u00182\u0006\u0010\u0017\u001a\u00020\u0018H\u0000\u001a\u0010\u0010k\u001a\u00020'2\u0006\u0010\u0017\u001a\u00020\u0018H\u0000\u001a\u0012\u0010l\u001a\u0004\u0018\u00010\u00182\u0006\u0010\u0017\u001a\u00020\u0018H\u0000\u001a\u0012\u0010m\u001a\u0004\u0018\u00010\u00182\u0006\u0010\u0017\u001a\u00020\u0018H\u0000\u001a\u0018\u0010n\u001a\u00020'2\u0006\u0010o\u001a\u00020\u00182\u0006\u0010p\u001a\u00020\u0018H\u0000\u001a\u0012\u0010q\u001a\u00020'2\b\u0010^\u001a\u0004\u0018\u00010\u0015H\u0000\u001a\"\u0010r\u001a\u0004\u0018\u00010s*\u00020\u00132\u0012\u0010!\u001a\u000e\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020\u00180\"H\u0000\u001a\f\u0010t\u001a\u00020\u0012*\u00020\u0013H\u0000\u001a:\u0010u\u001a\u00020\u0012*\u00020\u00132\u0006\u0010v\u001a\u00020\u00182\u0014\u0010!\u001a\u0010\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020\u0018\u0018\u00010\"2\u000e\b\u0002\u0010w\u001a\b\u0012\u0004\u0012\u00020\u001d0\u001cH\u0000\u001a\f\u0010x\u001a\u00020\u0018*\u00020\u0013H\u0000\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0005\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0006\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u0007\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\b\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\t\u001a\u00020\u0001X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\n\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u000b\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\f\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\r\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u000e\u001a\u00020\u0003X\u0082T¢\u0006\u0002\n\u0000\"\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006y"}, d2 = {"MAX_BEHIND_LIVE_WINDOW_RECOVERIES", "", "LIVE_PLAYBACK_RESTART_DELAY_MS", "", "LIVE_PLAYBACK_PROGRESS_TOLERANCE_MS", "LIVE_BUFFERING_MIN_STALL_MS", "LIVE_BUFFERING_NETWORK_GRACE_MS", "LIVE_AUDIO_SINK_ERROR_BURST_WINDOW_MS", "LIVE_AUDIO_SINK_ERROR_RESTART_THRESHOLD", "MAX_TRANSIENT_HTTP_PLAYBACK_RECOVERIES", "TRANSIENT_HTTP_PLAYBACK_RETRY_BASE_DELAY_MS", "MEDIAHUBMX_RESOLVER_RECOVERY_COOLDOWN_MS", "FAST_INITIAL_STALL_BACKUP_SWITCH_MS", "FAST_INITIAL_STALL_HARD_CAP_MS", "LIVE_QUALITY_MONITOR_TICK_MS", "MEDIAHUBMX_CACHE_REFRESH_HTTP_CODES", "", "setupExoPlayer", "", "Lcom/gunes/tv/PlayerFragment;", "ctx", "Landroid/content/Context;", "setupPlayer", ImagesContract.URL, "", "subtitleUri", "Landroid/net/Uri;", "externalSubtitles", "", "Lcom/gunes/tv/IframeVideoExtractor$ExtractedSubtitle;", "setupPlayerWithFormat", "format", "Lcom/gunes/tv/MediaSourceType;", "headers", "", "setupAnimationPlayer", "setupPlayerListener", "notifyAdCounterPlaybackReady", "shouldCountAdForCurrentPlayback", "", "buildMediaHubMxResolverCacheKey", "sourceUrl", "maybeRefreshMediaHubMxResolvedUrlAfterPlaybackError", "error", "Landroidx/media3/common/PlaybackException;", "isMediaHubMxResolvedUrlRefreshError", "cancelFastInitialStallWatchdog", "scheduleFastInitialStallWatchdog", "startLiveQualityMonitorTicker", "stopLiveQualityMonitorTicker", "cancelPendingLivePlaybackRestart", "resetAttempts", "resetBufferingState", "scheduleLivePlaybackRestart", "reason", "requireBufferedProgressStall", "shouldAutoRestartLivePlayback", "handleLiveAudioSinkError", "Ljava/lang/Exception;", "Lkotlin/Exception;", "resetLiveAudioSinkErrorTracking", "maybeRecoverFromTransientHttpPlaybackError", "cancelPendingTransientHttpPlaybackRetry", "shouldRestartBufferedPlayback", "scheduledRequestId", "baselinePosition", "baselineBufferedPosition", "hasRecentLiveNetworkActivity", "requestId", "nowMs", "hasPlaybackProgressed", "restartLivePlayback", "attemptDetectedFormatRecovery", "tryNextKnownFormat", "maybeRecoverFromBehindLiveWindow", "hasCause", "T", "", "rememberResolvedPlaybackFormat", "saveCurrentAudioTrackSelection", "tracks", "Landroidx/media3/common/Tracks;", "applySavedOrPreferredAudioLanguage", "applySavedOrPreferredSubtitles", "maybeAutoEnableReadyTextTrack", "forceSelection", "getConfiguredLiveOffsetMs", "buildConfiguredLoadControl", "Landroidx/media3/exoplayer/DefaultLoadControl;", "resolveBufferOverride", "overrideMs", "defaultMs", "shouldUseHostFormatCache", "shouldUseConservativeCodecPipeline", "context", "shouldPreferSoftwareDecoders", "resolveDecoderPreference", "decoderMode", "buildHardwareFirstMediaCodecSelector", "Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;", "isProbablyEmulator", "maybeFallbackToBrowserSnifferAfterPlaybackError", "showWebStreamExpiredDialog", "isWatchtivoOrStalkerLiveUrl", "isXtreamLiveUrl", "normalizeLiveStreamUrl", "normalizeStalkerLiveUrl", "isDynamicTokenHlsUrl", "toRawTsLiveUrl", "toHlsLiveUrl", "canTryAlternateLiveTransport", "rawUrl", "effectiveUrl", "isDeviceNetworkAvailable", "ensureLiveStreamProxyServer", "Lcom/gunes/tv/HlsProxyServer;", "stopLiveStreamProxyServer", "handleDownloadInterception", "streamUrl", "subtitles", "getDownloadItemTitle", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class PlayerFragmentSetupKt {
    private static final long FAST_INITIAL_STALL_BACKUP_SWITCH_MS = 4200;
    private static final long FAST_INITIAL_STALL_HARD_CAP_MS = 8500;
    private static final long LIVE_AUDIO_SINK_ERROR_BURST_WINDOW_MS = 8000;
    private static final int LIVE_AUDIO_SINK_ERROR_RESTART_THRESHOLD = 2;
    private static final long LIVE_BUFFERING_MIN_STALL_MS = 14000;
    private static final long LIVE_BUFFERING_NETWORK_GRACE_MS = 8000;
    private static final long LIVE_PLAYBACK_PROGRESS_TOLERANCE_MS = 250;
    private static final long LIVE_PLAYBACK_RESTART_DELAY_MS = 2000;
    private static final long LIVE_QUALITY_MONITOR_TICK_MS = 2000;
    private static final int MAX_BEHIND_LIVE_WINDOW_RECOVERIES = 5;
    private static final int MAX_TRANSIENT_HTTP_PLAYBACK_RECOVERIES = 3;
    private static final int[] MEDIAHUBMX_CACHE_REFRESH_HTTP_CODES = {MediaError.DetailedErrorCode.MANIFEST_UNKNOWN, TypedValues.CycleType.TYPE_CURVE_FIT, TypedValues.CycleType.TYPE_ALPHA, 404, 410, 451, 500, TypedValues.PositionType.TYPE_DRAWPATH, TypedValues.PositionType.TYPE_PERCENT_WIDTH, TypedValues.PositionType.TYPE_PERCENT_HEIGHT};
    private static final long MEDIAHUBMX_RESOLVER_RECOVERY_COOLDOWN_MS = 20000;
    private static final long TRANSIENT_HTTP_PLAYBACK_RETRY_BASE_DELAY_MS = 2000;

    /* JADX INFO: compiled from: PlayerFragmentSetup.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[MediaSourceType.values().length];
            try {
                iArr[MediaSourceType.HLS.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[MediaSourceType.DASH.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[MediaSourceType.PROGRESSIVE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[MediaSourceType.UNKNOWN.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[MediaSourceType.IFRAME.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    private static final boolean shouldUseConservativeCodecPipeline(Context context) {
        return false;
    }

    public static final void setupExoPlayer(PlayerFragment playerFragment, final Context ctx) {
        String currentChannelName;
        String currentChannelName2;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        try {
            String strResolveDecoderPreference = resolveDecoderPreference(ctx, PlayerSettingsManager.INSTANCE.getDecoderMode(ctx));
            NextRenderersFactory nextRenderersFactory = new NextRenderersFactory(ctx) { // from class: com.gunes.tv.PlayerFragmentSetupKt$setupExoPlayer$renderersFactory$1
                @Override // io.github.anilbeesetti.nextlib.media3ext.ffdecoder.NextRenderersFactory, androidx.media3.exoplayer.DefaultRenderersFactory
                protected void buildVideoRenderers(Context context, int extensionRendererMode, MediaCodecSelector mediaCodecSelector, boolean enableDecoderFallback, Handler eventHandler, VideoRendererEventListener eventListener, long allowedVideoJoiningTimeMs, ArrayList<Renderer> out) {
                    Intrinsics.checkNotNullParameter(context, "context");
                    Intrinsics.checkNotNullParameter(mediaCodecSelector, "mediaCodecSelector");
                    Intrinsics.checkNotNullParameter(eventHandler, "eventHandler");
                    Intrinsics.checkNotNullParameter(eventListener, "eventListener");
                    Intrinsics.checkNotNullParameter(out, "out");
                    super.buildVideoRenderers(context, extensionRendererMode, mediaCodecSelector, enableDecoderFallback, eventHandler, eventListener, allowedVideoJoiningTimeMs, out);
                    Iterator<Renderer> it = out.iterator();
                    int i = 0;
                    while (true) {
                        if (!it.hasNext()) {
                            i = -1;
                            break;
                        } else if (it.next() instanceof MediaCodecVideoRenderer) {
                            break;
                        } else {
                            i++;
                        }
                    }
                    int i2 = i;
                    if (i2 >= 0) {
                        GunesVisionProEngine gunesVisionProEngine = GunesVisionProEngine.INSTANCE;
                        MediaCodecAdapter.Factory codecAdapterFactory = getCodecAdapterFactory();
                        Intrinsics.checkNotNullExpressionValue(codecAdapterFactory, "getCodecAdapterFactory(...)");
                        out.set(i2, gunesVisionProEngine.createFastSdrMediaCodecVideoRenderer(context, codecAdapterFactory, mediaCodecSelector, allowedVideoJoiningTimeMs, enableDecoderFallback, eventHandler, eventListener));
                    }
                }

                @Override // androidx.media3.exoplayer.DefaultRenderersFactory
                protected AudioSink buildAudioSink(Context context, boolean enableFloatOutput, boolean enableAudioTrackPlaybackParams) {
                    Intrinsics.checkNotNullParameter(context, "context");
                    DefaultAudioSink defaultAudioSinkBuild = new DefaultAudioSink.Builder(context).setEnableFloatOutput(enableFloatOutput).setEnableAudioTrackPlaybackParams(enableAudioTrackPlaybackParams).setAudioProcessors(new AudioProcessor[]{GunesAudioProEngine.INSTANCE.createRealtimeDspProcessor()}).build();
                    Intrinsics.checkNotNullExpressionValue(defaultAudioSinkBuild, "build(...)");
                    return defaultAudioSinkBuild;
                }

                @Override // io.github.anilbeesetti.nextlib.media3ext.ffdecoder.NextRenderersFactory, androidx.media3.exoplayer.DefaultRenderersFactory
                protected void buildTextRenderers(Context context, TextOutput output, Looper outputLooper, int extensionRendererMode, ArrayList<Renderer> out) {
                    Intrinsics.checkNotNullParameter(context, "context");
                    Intrinsics.checkNotNullParameter(output, "output");
                    Intrinsics.checkNotNullParameter(outputLooper, "outputLooper");
                    Intrinsics.checkNotNullParameter(out, "out");
                    TextRenderer textRenderer = new TextRenderer(output, outputLooper);
                    textRenderer.experimentalSetLegacyDecodingEnabled(true);
                    out.add(textRenderer);
                }
            };
            nextRenderersFactory.setExtensionRendererMode(Intrinsics.areEqual(strResolveDecoderPreference, PlayerSettingsManager.DECODER_MODE_SOFTWARE) ? 2 : 1);
            nextRenderersFactory.setEnableDecoderFallback(true);
            if (shouldUseConservativeCodecPipeline(ctx)) {
                nextRenderersFactory.forceDisableMediaCodecAsynchronousQueueing();
                Log.w(playerFragment.getTAG_PLAYER(), "TV icin senkron MediaCodec queueing etkinlestirildi");
            }
            if (Intrinsics.areEqual(strResolveDecoderPreference, PlayerSettingsManager.DECODER_MODE_SOFTWARE)) {
                nextRenderersFactory.setMediaCodecSelector(MediaCodecSelector.PREFER_SOFTWARE);
                Log.w(playerFragment.getTAG_PLAYER(), "Yazilim decoder onceligi etkinlestirildi");
            } else {
                nextRenderersFactory.setMediaCodecSelector(buildHardwareFirstMediaCodecSelector());
                Log.d(playerFragment.getTAG_PLAYER(), "Donanim decoder onceligi etkinlestirildi");
            }
            DefaultTrackSelector defaultTrackSelector = new DefaultTrackSelector(ctx);
            playerFragment.setDefaultTrackSelector$app_release(defaultTrackSelector);
            defaultTrackSelector.setParameters(defaultTrackSelector.buildUponParameters().setSelectUndeterminedTextLanguage(false).setPreferredTextLanguage("tr").setPreferredAudioLanguage("tr").setRendererDisabled(3, false).build());
            DefaultBandwidthMeter defaultBandwidthMeterBuild = new DefaultBandwidthMeter.Builder(ctx).build();
            Intrinsics.checkNotNullExpressionValue(defaultBandwidthMeterBuild, "build(...)");
            ExoPlayer.Builder bandwidthMeter = new ExoPlayer.Builder(ctx).setRenderersFactory(nextRenderersFactory).setTrackSelector(defaultTrackSelector).setBandwidthMeter(defaultBandwidthMeterBuild);
            Intrinsics.checkNotNullExpressionValue(bandwidthMeter, "setBandwidthMeter(...)");
            DefaultLoadControl defaultLoadControlBuildConfiguredLoadControl = buildConfiguredLoadControl(playerFragment, ctx);
            if (defaultLoadControlBuildConfiguredLoadControl != null) {
                bandwidthMeter.setLoadControl(defaultLoadControlBuildConfiguredLoadControl);
            }
            ExoPlayer exoPlayerBuild = bandwidthMeter.build();
            Intrinsics.checkNotNullExpressionValue(exoPlayerBuild, "build(...)");
            playerFragment.setPlayer$app_release(exoPlayerBuild);
            if (!playerFragment.getIsRadioMode()) {
                GunesVisionProEngine gunesVisionProEngine = GunesVisionProEngine.INSTANCE;
                ExoPlayer player$app_release = playerFragment.getPlayer$app_release();
                boolean zAreEqual = Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live");
                Channel currentChannel = playerFragment.getCurrentChannel();
                String id = currentChannel != null ? currentChannel.getId() : null;
                Channel currentChannel2 = playerFragment.getCurrentChannel();
                if (currentChannel2 == null || (currentChannelName2 = currentChannel2.getName()) == null) {
                    currentChannelName2 = playerFragment.getCurrentChannelName();
                }
                String str = currentChannelName2;
                Channel currentChannel3 = playerFragment.getCurrentChannel();
                gunesVisionProEngine.syncAndApply(ctx, player$app_release, zAreEqual, id, str, currentChannel3 != null ? currentChannel3.getCategory() : null, playerFragment.getActivity());
            }
            GunesAudioProEngine gunesAudioProEngine = GunesAudioProEngine.INSTANCE;
            boolean zAreEqual2 = Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live");
            boolean isRadioMode = playerFragment.getIsRadioMode();
            Channel currentChannel4 = playerFragment.getCurrentChannel();
            String id2 = currentChannel4 != null ? currentChannel4.getId() : null;
            Channel currentChannel5 = playerFragment.getCurrentChannel();
            if (currentChannel5 == null || (currentChannelName = currentChannel5.getName()) == null) {
                currentChannelName = playerFragment.getCurrentChannelName();
            }
            String str2 = currentChannelName;
            Channel currentChannel6 = playerFragment.getCurrentChannel();
            gunesAudioProEngine.syncAndApply(ctx, zAreEqual2, isRadioMode, id2, str2, currentChannel6 != null ? currentChannel6.getCategory() : null);
            playerFragment.getPlayerView$app_release().setPlayer(playerFragment.getPlayer$app_release());
            if (playerFragment.getIsRadioMode()) {
                ExoPlayer exoPlayerBuild2 = new ExoPlayer.Builder(ctx).setRenderersFactory(nextRenderersFactory).build();
                Intrinsics.checkNotNullExpressionValue(exoPlayerBuild2, "build(...)");
                exoPlayerBuild2.setVolume(0.0f);
                exoPlayerBuild2.setRepeatMode(0);
                playerFragment.setAnimationPlayer$app_release(exoPlayerBuild2);
                playerFragment.getAnimationPlayerView$app_release().setPlayer(playerFragment.getAnimationPlayer$app_release());
            }
            PlayerService.INSTANCE.setPlayer(playerFragment.getPlayer$app_release());
        } catch (Exception e) {
            Log.e(playerFragment.getTAG_PLAYER(), "ExoPlayer kurulumunda hata: " + e.getMessage());
            PlayerFragmentPlaybackStateKt.showErrorToast(playerFragment, "OynatÃ„Â±cÃ„Â± baÃ…Å¸latÃ„Â±lamadÃ„Â±");
        }
    }

    public static /* synthetic */ void setupPlayer$default(PlayerFragment playerFragment, String str, Uri uri, List list, int i, Object obj) {
        if ((i & 2) != 0) {
            uri = null;
        }
        if ((i & 4) != 0) {
            list = CollectionsKt.emptyList();
        }
        setupPlayer(playerFragment, str, uri, list);
    }

    public static final void setupPlayer(PlayerFragment playerFragment, String url, Uri uri, List<IframeVideoExtractor.ExtractedSubtitle> externalSubtitles) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(externalSubtitles, "externalSubtitles");
        playerFragment.setFirstTimeReady$app_release(true);
        playerFragment.setInitialMediaInfoPending$app_release(true);
        playerFragment.setHasShownInitialMediaInfo$app_release(false);
        ProgressBar loadingProgressBar = playerFragment.getLoadingProgressBar();
        if (loadingProgressBar != null) {
            loadingProgressBar.setVisibility(0);
        }
        playerFragment.setLiveBufferingStartedAtMs$app_release(0L);
        cancelPendingLivePlaybackRestart$default(playerFragment, false, false, 3, null);
        Job playbackSetupJob = playerFragment.getPlaybackSetupJob();
        if (playbackSetupJob != null) {
            Job.DefaultImpls.cancel$default(playbackSetupJob, (CancellationException) null, 1, (Object) null);
        }
        long jBeginPlaybackRequest$app_release$default = PlayerFragment.beginPlaybackRequest$app_release$default(playerFragment, false, 1, null);
        playerFragment.setActiveMediaHubMxSourceUrl$app_release(null);
        playerFragment.setActiveMediaHubMxResolverCacheKey$app_release(null);
        playerFragment.setActiveMediaHubMxResolvedFromCache$app_release(false);
        playerFragment.setPlaybackSetupJob$app_release(BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(playerFragment), null, null, new C06501(url, playerFragment, jBeginPlaybackRequest$app_release$default, uri, externalSubtitles, null), 3, null));
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentSetupKt$setupPlayer$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PlayerFragmentSetup.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentSetupKt$setupPlayer$1", f = "PlayerFragmentSetup.kt", i = {0, 0, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 8, 8, 8}, l = {252, GlobalMediaRouter.CallbackHandler.MSG_ROUTE_DISCONNECTED, 351, 367, 382, TypedValues.CycleType.TYPE_CURVE_FIT, TypedValues.CycleType.TYPE_PATH_ROTATE, WindowSizeClass.HEIGHT_DP_MEDIUM_LOWER_BOUND, TypedValues.PositionType.TYPE_PERCENT_X}, m = "invokeSuspend", n = {"preparedUrl", "headersMap", "preparedUrl", "headersMap", "macResolved", "koolExtraHeaders", "resolverCacheKey", "cachedKool", "preparedUrl", "headersMap", "macResolved", "koolExtraHeaders", "resolvedUrl", "currentChannelHeaders", "cachedFormat", "guessedFormat", "lower", "isDynamicLive", "useHostFormatCache", "isHtmlContent", "isLocalMedia", "isKnownDirectMedia", "isMacPlayUrl", "hasVideoExtension", "preparedUrl", "headersMap", "macResolved", "koolExtraHeaders", "resolvedUrl", "currentChannelHeaders", "cachedFormat", "guessedFormat", "cachedIframe", "isDynamicLive", "useHostFormatCache", "isHtmlContent", "isLocalMedia", "isKnownDirectMedia", "preparedUrl", "headersMap", "macResolved", "koolExtraHeaders", "resolvedUrl", "currentChannelHeaders", "cachedFormat", "guessedFormat", "cachedIframe", "isDynamicLive", "useHostFormatCache", "isHtmlContent", "isLocalMedia", "isKnownDirectMedia", "resolveStartedAtMs", "preparedUrl", "headersMap", "macResolved", "koolExtraHeaders", "resolvedUrl", "currentChannelHeaders", "cachedFormat", "guessedFormat", "cachedIframe", "directCandidate", "isDynamicLive", "useHostFormatCache", "isHtmlContent", "isLocalMedia", "isKnownDirectMedia", "resolveStartedAtMs", "resolveElapsedMs", "preparedUrl", "headersMap", "macResolved", "koolExtraHeaders", "resolvedUrl", "currentChannelHeaders", "cachedFormat", "guessedFormat", "cachedIframe", "directCandidate", "isDynamicLive", "useHostFormatCache", "isHtmlContent", "isLocalMedia", "isKnownDirectMedia", "resolveStartedAtMs", "preparedUrl", "headersMap", "macResolved", "koolExtraHeaders", "resolvedUrl", "currentChannelHeaders", "cachedFormat", "guessedFormat", "initialFormat", "isDynamicLive", "useHostFormatCache", "isHtmlContent", "isLocalMedia", "isKnownDirectMedia", "preparedUrl", "headersMap", "e"}, s = {"L$0", "L$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "I$0", "Z$0", "I$1", "I$2", "I$3", "I$4", "I$5", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "I$0", "Z$0", "I$1", "I$2", "I$3", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "I$0", "Z$0", "I$1", "I$2", "I$3", "J$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "I$0", "Z$0", "I$1", "I$2", "I$3", "J$0", "J$1", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "I$0", "Z$0", "I$1", "I$2", "I$3", "J$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "I$0", "Z$0", "I$1", "I$2", "I$3", "L$0", "L$1", "L$2"}, v = 1)
    static final class C06501 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ List<IframeVideoExtractor.ExtractedSubtitle> $externalSubtitles;
        final /* synthetic */ long $requestId;
        final /* synthetic */ Uri $subtitleUri;
        final /* synthetic */ PlayerFragment $this_setupPlayer;
        final /* synthetic */ String $url;
        int I$0;
        int I$1;
        int I$2;
        int I$3;
        int I$4;
        int I$5;
        long J$0;
        long J$1;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        boolean Z$0;
        int label;

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentSetupKt$setupPlayer$1$WhenMappings */
        /* JADX INFO: compiled from: PlayerFragmentSetup.kt */
        @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
        public static final /* synthetic */ class WhenMappings {
            public static final /* synthetic */ int[] $EnumSwitchMapping$0;

            static {
                int[] iArr = new int[LiveTransportOverride.values().length];
                try {
                    iArr[LiveTransportOverride.FORCE_RAW_TS.ordinal()] = 1;
                } catch (NoSuchFieldError unused) {
                }
                try {
                    iArr[LiveTransportOverride.FORCE_HLS.ordinal()] = 2;
                } catch (NoSuchFieldError unused2) {
                }
                try {
                    iArr[LiveTransportOverride.AUTO.ordinal()] = 3;
                } catch (NoSuchFieldError unused3) {
                }
                $EnumSwitchMapping$0 = iArr;
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C06501(String str, PlayerFragment playerFragment, long j, Uri uri, List<IframeVideoExtractor.ExtractedSubtitle> list, Continuation<? super C06501> continuation) {
            super(2, continuation);
            this.$url = str;
            this.$this_setupPlayer = playerFragment;
            this.$requestId = j;
            this.$subtitleUri = uri;
            this.$externalSubtitles = list;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C06501(this.$url, this.$this_setupPlayer, this.$requestId, this.$subtitleUri, this.$externalSubtitles, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C06501) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:118:0x0472 A[Catch: Exception -> 0x0d20, TRY_ENTER, TryCatch #6 {Exception -> 0x0d20, blocks: (B:88:0x03bb, B:119:0x0476, B:131:0x04b1, B:147:0x04f3, B:154:0x051c, B:163:0x0534, B:176:0x0565, B:153:0x0512, B:118:0x0472), top: B:475:0x03bb }] */
        /* JADX WARN: Code duplicated, block: B:121:0x0488 A[Catch: Exception -> 0x0346, TRY_ENTER, TryCatch #26 {Exception -> 0x0346, blocks: (B:72:0x0342, B:91:0x03ce, B:93:0x03d6, B:95:0x03dc, B:97:0x03e2, B:102:0x03f8, B:104:0x0402, B:106:0x041c, B:121:0x0488, B:123:0x0490, B:125:0x049a, B:127:0x04a4, B:134:0x04bb, B:136:0x04c3, B:138:0x04cd, B:140:0x04d6, B:142:0x04dc, B:144:0x04e5, B:149:0x04ff, B:151:0x0507, B:156:0x0528, B:158:0x052c, B:165:0x0545, B:172:0x055d, B:174:0x0561, B:178:0x0569, B:105:0x041a, B:107:0x041f, B:108:0x0424, B:109:0x0425, B:111:0x042b, B:112:0x042f, B:113:0x044d, B:116:0x0454, B:65:0x02fc, B:67:0x0308, B:69:0x0310), top: B:511:0x02fc }] */
        /* JADX WARN: Code duplicated, block: B:130:0x04b0  */
        /* JADX WARN: Code duplicated, block: B:133:0x04b9 A[ADDED_TO_REGION] */
        /* JADX WARN: Code duplicated, block: B:146:0x04f2  */
        /* JADX WARN: Code duplicated, block: B:149:0x04ff A[Catch: Exception -> 0x0346, TRY_ENTER, TryCatch #26 {Exception -> 0x0346, blocks: (B:72:0x0342, B:91:0x03ce, B:93:0x03d6, B:95:0x03dc, B:97:0x03e2, B:102:0x03f8, B:104:0x0402, B:106:0x041c, B:121:0x0488, B:123:0x0490, B:125:0x049a, B:127:0x04a4, B:134:0x04bb, B:136:0x04c3, B:138:0x04cd, B:140:0x04d6, B:142:0x04dc, B:144:0x04e5, B:149:0x04ff, B:151:0x0507, B:156:0x0528, B:158:0x052c, B:165:0x0545, B:172:0x055d, B:174:0x0561, B:178:0x0569, B:105:0x041a, B:107:0x041f, B:108:0x0424, B:109:0x0425, B:111:0x042b, B:112:0x042f, B:113:0x044d, B:116:0x0454, B:65:0x02fc, B:67:0x0308, B:69:0x0310), top: B:511:0x02fc }] */
        /* JADX WARN: Code duplicated, block: B:153:0x0512 A[Catch: Exception -> 0x0d20, TRY_ENTER, TryCatch #6 {Exception -> 0x0d20, blocks: (B:88:0x03bb, B:119:0x0476, B:131:0x04b1, B:147:0x04f3, B:154:0x051c, B:163:0x0534, B:176:0x0565, B:153:0x0512, B:118:0x0472), top: B:475:0x03bb }] */
        /* JADX WARN: Code duplicated, block: B:156:0x0528 A[Catch: Exception -> 0x0346, TRY_ENTER, TryCatch #26 {Exception -> 0x0346, blocks: (B:72:0x0342, B:91:0x03ce, B:93:0x03d6, B:95:0x03dc, B:97:0x03e2, B:102:0x03f8, B:104:0x0402, B:106:0x041c, B:121:0x0488, B:123:0x0490, B:125:0x049a, B:127:0x04a4, B:134:0x04bb, B:136:0x04c3, B:138:0x04cd, B:140:0x04d6, B:142:0x04dc, B:144:0x04e5, B:149:0x04ff, B:151:0x0507, B:156:0x0528, B:158:0x052c, B:165:0x0545, B:172:0x055d, B:174:0x0561, B:178:0x0569, B:105:0x041a, B:107:0x041f, B:108:0x0424, B:109:0x0425, B:111:0x042b, B:112:0x042f, B:113:0x044d, B:116:0x0454, B:65:0x02fc, B:67:0x0308, B:69:0x0310), top: B:511:0x02fc }] */
        /* JADX WARN: Code duplicated, block: B:162:0x0533  */
        /* JADX WARN: Code duplicated, block: B:165:0x0545 A[Catch: Exception -> 0x0346, TRY_ENTER, TryCatch #26 {Exception -> 0x0346, blocks: (B:72:0x0342, B:91:0x03ce, B:93:0x03d6, B:95:0x03dc, B:97:0x03e2, B:102:0x03f8, B:104:0x0402, B:106:0x041c, B:121:0x0488, B:123:0x0490, B:125:0x049a, B:127:0x04a4, B:134:0x04bb, B:136:0x04c3, B:138:0x04cd, B:140:0x04d6, B:142:0x04dc, B:144:0x04e5, B:149:0x04ff, B:151:0x0507, B:156:0x0528, B:158:0x052c, B:165:0x0545, B:172:0x055d, B:174:0x0561, B:178:0x0569, B:105:0x041a, B:107:0x041f, B:108:0x0424, B:109:0x0425, B:111:0x042b, B:112:0x042f, B:113:0x044d, B:116:0x0454, B:65:0x02fc, B:67:0x0308, B:69:0x0310), top: B:511:0x02fc }] */
        /* JADX WARN: Code duplicated, block: B:167:0x0553  */
        /* JADX WARN: Code duplicated, block: B:168:0x0554  */
        /* JADX WARN: Code duplicated, block: B:169:0x0556  */
        /* JADX WARN: Code duplicated, block: B:172:0x055d A[Catch: Exception -> 0x0346, TryCatch #26 {Exception -> 0x0346, blocks: (B:72:0x0342, B:91:0x03ce, B:93:0x03d6, B:95:0x03dc, B:97:0x03e2, B:102:0x03f8, B:104:0x0402, B:106:0x041c, B:121:0x0488, B:123:0x0490, B:125:0x049a, B:127:0x04a4, B:134:0x04bb, B:136:0x04c3, B:138:0x04cd, B:140:0x04d6, B:142:0x04dc, B:144:0x04e5, B:149:0x04ff, B:151:0x0507, B:156:0x0528, B:158:0x052c, B:165:0x0545, B:172:0x055d, B:174:0x0561, B:178:0x0569, B:105:0x041a, B:107:0x041f, B:108:0x0424, B:109:0x0425, B:111:0x042b, B:112:0x042f, B:113:0x044d, B:116:0x0454, B:65:0x02fc, B:67:0x0308, B:69:0x0310), top: B:511:0x02fc }] */
        /* JADX WARN: Code duplicated, block: B:176:0x0565 A[Catch: Exception -> 0x0d20, TRY_ENTER, TRY_LEAVE, TryCatch #6 {Exception -> 0x0d20, blocks: (B:88:0x03bb, B:119:0x0476, B:131:0x04b1, B:147:0x04f3, B:154:0x051c, B:163:0x0534, B:176:0x0565, B:153:0x0512, B:118:0x0472), top: B:475:0x03bb }] */
        /* JADX WARN: Code duplicated, block: B:183:0x0572  */
        /* JADX WARN: Code duplicated, block: B:186:0x057c A[ADDED_TO_REGION] */
        /* JADX WARN: Code duplicated, block: B:199:0x05cf  */
        /* JADX WARN: Code duplicated, block: B:203:0x05db  */
        /* JADX WARN: Code duplicated, block: B:206:0x05e5 A[Catch: Exception -> 0x05c9, TryCatch #18 {Exception -> 0x05c9, blocks: (B:192:0x05ac, B:194:0x05b9, B:204:0x05df, B:206:0x05e5, B:208:0x05ef, B:210:0x05f9, B:212:0x0608, B:214:0x0616), top: B:497:0x05ac }] */
        /* JADX WARN: Code duplicated, block: B:208:0x05ef A[Catch: Exception -> 0x05c9, TryCatch #18 {Exception -> 0x05c9, blocks: (B:192:0x05ac, B:194:0x05b9, B:204:0x05df, B:206:0x05e5, B:208:0x05ef, B:210:0x05f9, B:212:0x0608, B:214:0x0616), top: B:497:0x05ac }] */
        /* JADX WARN: Code duplicated, block: B:210:0x05f9 A[Catch: Exception -> 0x05c9, TryCatch #18 {Exception -> 0x05c9, blocks: (B:192:0x05ac, B:194:0x05b9, B:204:0x05df, B:206:0x05e5, B:208:0x05ef, B:210:0x05f9, B:212:0x0608, B:214:0x0616), top: B:497:0x05ac }] */
        /* JADX WARN: Code duplicated, block: B:217:0x0628  */
        /* JADX WARN: Code duplicated, block: B:218:0x062b  */
        /* JADX WARN: Code duplicated, block: B:219:0x0630  */
        /* JADX WARN: Code duplicated, block: B:220:0x0635  */
        /* JADX WARN: Code duplicated, block: B:223:0x063c A[ADDED_TO_REGION] */
        /* JADX WARN: Code duplicated, block: B:242:0x06df A[Catch: Exception -> 0x070a, TRY_LEAVE, TryCatch #17 {Exception -> 0x070a, blocks: (B:302:0x0964, B:272:0x07f9, B:240:0x06d5, B:242:0x06df, B:267:0x0774, B:269:0x0780), top: B:496:0x06d5 }] */
        /* JADX WARN: Code duplicated, block: B:245:0x0701  */
        /* JADX WARN: Code duplicated, block: B:251:0x0718  */
        /* JADX WARN: Code duplicated, block: B:260:0x0735  */
        /* JADX WARN: Code duplicated, block: B:264:0x074d A[ADDED_TO_REGION] */
        /* JADX WARN: Code duplicated, block: B:309:0x097d A[Catch: Exception -> 0x0a0d, TRY_LEAVE, TryCatch #16 {Exception -> 0x0a0d, blocks: (B:283:0x0863, B:285:0x0869, B:287:0x0875, B:307:0x096f, B:309:0x097d), top: B:495:0x0863 }] */
        /* JADX WARN: Code duplicated, block: B:315:0x09e9  */
        /* JADX WARN: Code duplicated, block: B:322:0x09f8  */
        /* JADX WARN: Code duplicated, block: B:338:0x0a46 A[Catch: Exception -> 0x0d1b, TryCatch #9 {Exception -> 0x0d1b, blocks: (B:336:0x0a36, B:338:0x0a46, B:340:0x0a4e, B:342:0x0a58, B:437:0x0ca3, B:443:0x0cd3, B:344:0x0a6e, B:347:0x0a7a, B:350:0x0a8a, B:352:0x0a92, B:354:0x0a9c, B:356:0x0aa6, B:405:0x0baa, B:357:0x0ab0, B:359:0x0abf, B:362:0x0acd, B:364:0x0ad1, B:366:0x0ad5, B:369:0x0adb, B:371:0x0aea, B:373:0x0af9, B:375:0x0b07, B:377:0x0b16, B:380:0x0b25, B:382:0x0b34, B:383:0x0b38, B:385:0x0b47, B:387:0x0b55, B:389:0x0b63, B:391:0x0b6f, B:394:0x0b7c, B:395:0x0b7f, B:396:0x0b82, B:398:0x0b87, B:400:0x0b96, B:403:0x0ba5, B:404:0x0ba8, B:408:0x0bca, B:410:0x0bce, B:412:0x0bd2, B:413:0x0bed, B:415:0x0bfa, B:417:0x0c08, B:419:0x0c14, B:421:0x0c23, B:424:0x0c32, B:426:0x0c36, B:427:0x0c4e, B:429:0x0c5d, B:432:0x0c66, B:433:0x0c74, B:434:0x0c82, B:435:0x0c91), top: B:481:0x0a36 }] */
        /* JADX WARN: Code duplicated, block: B:343:0x0a6c A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:344:0x0a6e A[Catch: Exception -> 0x0d1b, TryCatch #9 {Exception -> 0x0d1b, blocks: (B:336:0x0a36, B:338:0x0a46, B:340:0x0a4e, B:342:0x0a58, B:437:0x0ca3, B:443:0x0cd3, B:344:0x0a6e, B:347:0x0a7a, B:350:0x0a8a, B:352:0x0a92, B:354:0x0a9c, B:356:0x0aa6, B:405:0x0baa, B:357:0x0ab0, B:359:0x0abf, B:362:0x0acd, B:364:0x0ad1, B:366:0x0ad5, B:369:0x0adb, B:371:0x0aea, B:373:0x0af9, B:375:0x0b07, B:377:0x0b16, B:380:0x0b25, B:382:0x0b34, B:383:0x0b38, B:385:0x0b47, B:387:0x0b55, B:389:0x0b63, B:391:0x0b6f, B:394:0x0b7c, B:395:0x0b7f, B:396:0x0b82, B:398:0x0b87, B:400:0x0b96, B:403:0x0ba5, B:404:0x0ba8, B:408:0x0bca, B:410:0x0bce, B:412:0x0bd2, B:413:0x0bed, B:415:0x0bfa, B:417:0x0c08, B:419:0x0c14, B:421:0x0c23, B:424:0x0c32, B:426:0x0c36, B:427:0x0c4e, B:429:0x0c5d, B:432:0x0c66, B:433:0x0c74, B:434:0x0c82, B:435:0x0c91), top: B:481:0x0a36 }] */
        /* JADX WARN: Code duplicated, block: B:435:0x0c91 A[Catch: Exception -> 0x0d1b, TryCatch #9 {Exception -> 0x0d1b, blocks: (B:336:0x0a36, B:338:0x0a46, B:340:0x0a4e, B:342:0x0a58, B:437:0x0ca3, B:443:0x0cd3, B:344:0x0a6e, B:347:0x0a7a, B:350:0x0a8a, B:352:0x0a92, B:354:0x0a9c, B:356:0x0aa6, B:405:0x0baa, B:357:0x0ab0, B:359:0x0abf, B:362:0x0acd, B:364:0x0ad1, B:366:0x0ad5, B:369:0x0adb, B:371:0x0aea, B:373:0x0af9, B:375:0x0b07, B:377:0x0b16, B:380:0x0b25, B:382:0x0b34, B:383:0x0b38, B:385:0x0b47, B:387:0x0b55, B:389:0x0b63, B:391:0x0b6f, B:394:0x0b7c, B:395:0x0b7f, B:396:0x0b82, B:398:0x0b87, B:400:0x0b96, B:403:0x0ba5, B:404:0x0ba8, B:408:0x0bca, B:410:0x0bce, B:412:0x0bd2, B:413:0x0bed, B:415:0x0bfa, B:417:0x0c08, B:419:0x0c14, B:421:0x0c23, B:424:0x0c32, B:426:0x0c36, B:427:0x0c4e, B:429:0x0c5d, B:432:0x0c66, B:433:0x0c74, B:434:0x0c82, B:435:0x0c91), top: B:481:0x0a36 }] */
        /* JADX WARN: Code duplicated, block: B:491:0x034e A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:511:0x02fc A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:513:? A[RETURN, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:514:? A[RETURN, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:515:? A[RETURN, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:67:0x0308 A[Catch: Exception -> 0x0346, TryCatch #26 {Exception -> 0x0346, blocks: (B:72:0x0342, B:91:0x03ce, B:93:0x03d6, B:95:0x03dc, B:97:0x03e2, B:102:0x03f8, B:104:0x0402, B:106:0x041c, B:121:0x0488, B:123:0x0490, B:125:0x049a, B:127:0x04a4, B:134:0x04bb, B:136:0x04c3, B:138:0x04cd, B:140:0x04d6, B:142:0x04dc, B:144:0x04e5, B:149:0x04ff, B:151:0x0507, B:156:0x0528, B:158:0x052c, B:165:0x0545, B:172:0x055d, B:174:0x0561, B:178:0x0569, B:105:0x041a, B:107:0x041f, B:108:0x0424, B:109:0x0425, B:111:0x042b, B:112:0x042f, B:113:0x044d, B:116:0x0454, B:65:0x02fc, B:67:0x0308, B:69:0x0310), top: B:511:0x02fc }] */
        /* JADX WARN: Code duplicated, block: B:69:0x0310 A[Catch: Exception -> 0x0346, TryCatch #26 {Exception -> 0x0346, blocks: (B:72:0x0342, B:91:0x03ce, B:93:0x03d6, B:95:0x03dc, B:97:0x03e2, B:102:0x03f8, B:104:0x0402, B:106:0x041c, B:121:0x0488, B:123:0x0490, B:125:0x049a, B:127:0x04a4, B:134:0x04bb, B:136:0x04c3, B:138:0x04cd, B:140:0x04d6, B:142:0x04dc, B:144:0x04e5, B:149:0x04ff, B:151:0x0507, B:156:0x0528, B:158:0x052c, B:165:0x0545, B:172:0x055d, B:174:0x0561, B:178:0x0569, B:105:0x041a, B:107:0x041f, B:108:0x0424, B:109:0x0425, B:111:0x042b, B:112:0x042f, B:113:0x044d, B:116:0x0454, B:65:0x02fc, B:67:0x0308, B:69:0x0310), top: B:511:0x02fc }] */
        /* JADX WARN: Code duplicated, block: B:71:0x0340  */
        /* JADX WARN: Code duplicated, block: B:76:0x034a  */
        /* JADX WARN: Code duplicated, block: B:83:0x03a5 A[Catch: Exception -> 0x03b5, TRY_LEAVE, TryCatch #4 {Exception -> 0x03b5, blocks: (B:80:0x0379, B:83:0x03a5), top: B:472:0x034c }] */
        /* JADX WARN: Code duplicated, block: B:87:0x03ba A[PHI: r2 r5 r11 r12 r26 r27 r28 r29 r30 r31
          0x03ba: PHI (r2v33 kotlin.jvm.internal.Ref$ObjectRef) = (r2v17 kotlin.jvm.internal.Ref$ObjectRef), (r2v41 kotlin.jvm.internal.Ref$ObjectRef) binds: [B:64:0x02fa, B:84:0x03b2] A[DONT_GENERATE, DONT_INLINE]
          0x03ba: PHI (r5v33 java.util.Map<java.lang.String, java.lang.String>) = (r5v6 java.util.Map<java.lang.String, java.lang.String>), (r5v34 java.util.Map<java.lang.String, java.lang.String>) binds: [B:64:0x02fa, B:84:0x03b2] A[DONT_GENERATE, DONT_INLINE]
          0x03ba: PHI (r11v17 kotlin.jvm.internal.Ref$ObjectRef) = (r11v6 kotlin.jvm.internal.Ref$ObjectRef), (r11v18 kotlin.jvm.internal.Ref$ObjectRef) binds: [B:64:0x02fa, B:84:0x03b2] A[DONT_GENERATE, DONT_INLINE]
          0x03ba: PHI (r12v21 java.lang.String) = (r12v44 java.lang.String), (r12v45 java.lang.String) binds: [B:64:0x02fa, B:84:0x03b2] A[DONT_GENERATE, DONT_INLINE]
          0x03ba: PHI (r26v10 java.lang.Object) = (r26v1 java.lang.Object), (r26v11 java.lang.Object) binds: [B:64:0x02fa, B:84:0x03b2] A[DONT_GENERATE, DONT_INLINE]
          0x03ba: PHI (r27v11 java.lang.String) = (r27v1 java.lang.String), (r27v12 java.lang.String) binds: [B:64:0x02fa, B:84:0x03b2] A[DONT_GENERATE, DONT_INLINE]
          0x03ba: PHI (r28v10 java.lang.String) = (r28v1 java.lang.String), (r28v11 java.lang.String) binds: [B:64:0x02fa, B:84:0x03b2] A[DONT_GENERATE, DONT_INLINE]
          0x03ba: PHI (r29v10 java.lang.String) = (r29v1 java.lang.String), (r29v11 java.lang.String) binds: [B:64:0x02fa, B:84:0x03b2] A[DONT_GENERATE, DONT_INLINE]
          0x03ba: PHI (r30v10 java.lang.String) = (r30v2 java.lang.String), (r30v11 java.lang.String) binds: [B:64:0x02fa, B:84:0x03b2] A[DONT_GENERATE, DONT_INLINE]
          0x03ba: PHI (r31v6 java.lang.String) = (r31v1 java.lang.String), (r31v7 java.lang.String) binds: [B:64:0x02fa, B:84:0x03b2] A[DONT_GENERATE, DONT_INLINE]] */
        /* JADX WARN: Code duplicated, block: B:91:0x03ce A[Catch: Exception -> 0x0346, TRY_ENTER, TryCatch #26 {Exception -> 0x0346, blocks: (B:72:0x0342, B:91:0x03ce, B:93:0x03d6, B:95:0x03dc, B:97:0x03e2, B:102:0x03f8, B:104:0x0402, B:106:0x041c, B:121:0x0488, B:123:0x0490, B:125:0x049a, B:127:0x04a4, B:134:0x04bb, B:136:0x04c3, B:138:0x04cd, B:140:0x04d6, B:142:0x04dc, B:144:0x04e5, B:149:0x04ff, B:151:0x0507, B:156:0x0528, B:158:0x052c, B:165:0x0545, B:172:0x055d, B:174:0x0561, B:178:0x0569, B:105:0x041a, B:107:0x041f, B:108:0x0424, B:109:0x0425, B:111:0x042b, B:112:0x042f, B:113:0x044d, B:116:0x0454, B:65:0x02fc, B:67:0x0308, B:69:0x0310), top: B:511:0x02fc }] */
        /* JADX WARN: Code restructure failed: missing block: B:50:0x02b6, code lost:
        
            if (r2 == r13) goto L51;
         */
        /* JADX WARN: Instruction removed from duplicated block: B:242:0x06df, please report this as an issue */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Not initialized variable reg: 30, insn: 0x01f0: MOVE (r16 I:??[OBJECT, ARRAY]) = (r30 I:??[OBJECT, ARRAY]), block:B:30:0x01ee */
        /* JADX WARN: Type inference failed for: r12v23 */
        /* JADX WARN: Type inference failed for: r12v3, types: [T, java.lang.Object, java.lang.String] */
        /* JADX WARN: Type inference failed for: r12v46 */
        /* JADX WARN: Type inference failed for: r15v13 */
        /* JADX WARN: Type inference failed for: r15v15 */
        /* JADX WARN: Type inference failed for: r15v2 */
        /* JADX WARN: Type inference failed for: r15v4, types: [java.lang.Object, kotlin.jvm.internal.Ref$ObjectRef] */
        /* JADX WARN: Type inference failed for: r15v43 */
        /* JADX WARN: Type inference failed for: r15v45 */
        /* JADX WARN: Type inference failed for: r15v49 */
        /* JADX WARN: Type inference failed for: r15v51 */
        /* JADX WARN: Type inference failed for: r15v6, types: [T, java.util.Map] */
        /* JADX WARN: Type inference failed for: r15v60 */
        /* JADX WARN: Type inference failed for: r15v66 */
        /* JADX WARN: Type inference failed for: r15v67 */
        /* JADX WARN: Type inference failed for: r15v68 */
        /* JADX WARN: Type inference failed for: r15v9 */
        /* JADX WARN: Type inference failed for: r16v10 */
        /* JADX WARN: Type inference failed for: r16v12 */
        /* JADX WARN: Type inference failed for: r16v15 */
        /* JADX WARN: Type inference failed for: r16v16 */
        /* JADX WARN: Type inference failed for: r16v17 */
        /* JADX WARN: Type inference failed for: r16v18 */
        /* JADX WARN: Type inference failed for: r16v2 */
        /* JADX WARN: Type inference failed for: r16v20 */
        /* JADX WARN: Type inference failed for: r16v23 */
        /* JADX WARN: Type inference failed for: r16v24 */
        /* JADX WARN: Type inference failed for: r16v25 */
        /* JADX WARN: Type inference failed for: r16v26 */
        /* JADX WARN: Type inference failed for: r16v4, types: [java.lang.Object, kotlin.jvm.internal.Ref$ObjectRef] */
        /* JADX WARN: Type inference failed for: r2v57, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r30v14, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r30v15 */
        /* JADX WARN: Type inference failed for: r30v16 */
        /* JADX WARN: Type inference failed for: r30v18 */
        /* JADX WARN: Type inference failed for: r30v19 */
        /* JADX WARN: Type inference failed for: r30v25, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r30v27 */
        /* JADX WARN: Type inference failed for: r30v28 */
        /* JADX WARN: Type inference failed for: r30v29 */
        /* JADX WARN: Type inference failed for: r30v30 */
        /* JADX WARN: Type inference failed for: r30v31 */
        /* JADX WARN: Type inference failed for: r30v32 */
        /* JADX WARN: Type inference failed for: r30v33 */
        /* JADX WARN: Type inference failed for: r30v34 */
        /* JADX WARN: Type inference failed for: r30v35 */
        /* JADX WARN: Type inference failed for: r30v36 */
        /* JADX WARN: Type inference failed for: r30v37 */
        /* JADX WARN: Type inference failed for: r30v38 */
        /* JADX WARN: Type inference failed for: r30v39 */
        /* JADX WARN: Type inference failed for: r30v6 */
        /* JADX WARN: Type inference failed for: r30v7 */
        /* JADX WARN: Type inference failed for: r30v8 */
        /* JADX WARN: Type inference failed for: r30v9, types: [java.lang.Object] */
        /* JADX WARN: Type inference failed for: r3v29, types: [T] */
        /* JADX WARN: Type inference failed for: r3v33 */
        /* JADX WARN: Type inference failed for: r3v36, types: [T, java.lang.Object, java.lang.String] */
        /* JADX WARN: Type inference failed for: r3v7, types: [T, java.util.Map] */
        /* JADX WARN: Type inference failed for: r3v92 */
        /* JADX WARN: Type inference failed for: r4v16, types: [T] */
        /* JADX WARN: Type inference failed for: r4v48 */
        /* JADX WARN: Type inference failed for: r4v49 */
        /* JADX WARN: Type inference failed for: r6v2, types: [T, java.lang.String] */
        /* JADX WARN: Type inference failed for: r9v16, types: [java.lang.StringBuilder] */
        /* JADX WARN: Type inference fix 'apply assigned field type' failed
        java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
        	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
        	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
        	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r63) {
            /*
                Method dump skipped, instruction units count: 3506
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.PlayerFragmentSetupKt.C06501.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentSetupKt$setupPlayer$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: PlayerFragmentSetup.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentSetupKt$setupPlayer$1$1", f = "PlayerFragmentSetup.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01541 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ IframeVideoExtractor.ExtractionResult.Success $cachedIframe;
            final /* synthetic */ long $requestId;
            final /* synthetic */ PlayerFragment $this_setupPlayer;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01541(PlayerFragment playerFragment, long j, IframeVideoExtractor.ExtractionResult.Success success, Continuation<? super C01541> continuation) {
                super(2, continuation);
                this.$this_setupPlayer = playerFragment;
                this.$requestId = j;
                this.$cachedIframe = success;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01541(this.$this_setupPlayer, this.$requestId, this.$cachedIframe, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01541) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (!this.$this_setupPlayer.isPlaybackRequestActive$app_release(this.$requestId)) {
                    return Unit.INSTANCE;
                }
                PlayerFragment playerFragment = this.$this_setupPlayer;
                String currentChannelName = playerFragment.getCurrentChannelName();
                if (currentChannelName == null) {
                    currentChannelName = "";
                }
                PlayerFragmentUIKt.setChannelNameWithEffect(playerFragment, currentChannelName);
                PlayerFragmentIframeKt.setupPlayerWithIframeHeaders(this.$this_setupPlayer, this.$cachedIframe.getVideoUrl(), this.$cachedIframe.getHeaders(), this.$cachedIframe.getSubtitles(), this.$cachedIframe.getDetectedFormat());
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentSetupKt$setupPlayer$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: PlayerFragmentSetup.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentSetupKt$setupPlayer$1$2", f = "PlayerFragmentSetup.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ ResolvedStreamCandidate $directCandidate;
            final /* synthetic */ long $requestId;
            final /* synthetic */ PlayerFragment $this_setupPlayer;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(PlayerFragment playerFragment, long j, ResolvedStreamCandidate resolvedStreamCandidate, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.$this_setupPlayer = playerFragment;
                this.$requestId = j;
                this.$directCandidate = resolvedStreamCandidate;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.$this_setupPlayer, this.$requestId, this.$directCandidate, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (!this.$this_setupPlayer.isPlaybackRequestActive$app_release(this.$requestId)) {
                    return Unit.INSTANCE;
                }
                PlayerFragment playerFragment = this.$this_setupPlayer;
                String currentChannelName = playerFragment.getCurrentChannelName();
                if (currentChannelName == null) {
                    currentChannelName = "";
                }
                PlayerFragmentUIKt.setChannelNameWithEffect(playerFragment, currentChannelName);
                PlayerFragmentIframeKt.setupPlayerWithIframeHeaders(this.$this_setupPlayer, this.$directCandidate.getStreamUrl(), this.$directCandidate.getHeaders(), this.$directCandidate.getSubtitles(), this.$directCandidate.getDetectedFormat());
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentSetupKt$setupPlayer$1$3, reason: invalid class name */
        /* JADX INFO: compiled from: PlayerFragmentSetup.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentSetupKt$setupPlayer$1$3", f = "PlayerFragmentSetup.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Ref.ObjectRef<Map<String, String>> $headersMap;
            final /* synthetic */ Ref.ObjectRef<String> $preparedUrl;
            final /* synthetic */ long $requestId;
            final /* synthetic */ PlayerFragment $this_setupPlayer;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass3(PlayerFragment playerFragment, long j, Ref.ObjectRef<String> objectRef, Ref.ObjectRef<Map<String, String>> objectRef2, Continuation<? super AnonymousClass3> continuation) {
                super(2, continuation);
                this.$this_setupPlayer = playerFragment;
                this.$requestId = j;
                this.$preparedUrl = objectRef;
                this.$headersMap = objectRef2;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass3(this.$this_setupPlayer, this.$requestId, this.$preparedUrl, this.$headersMap, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (!this.$this_setupPlayer.isPlaybackRequestActive$app_release(this.$requestId)) {
                    return Unit.INSTANCE;
                }
                Log.d(this.$this_setupPlayer.getTAG_PLAYER(), "🔄 [Canlı TV Fallback] WebBrowserFragment Otomatik Devir Modu başlatılıyor: " + ((Object) this.$preparedUrl.element));
                this.$this_setupPlayer.setIframeUrl$app_release(this.$preparedUrl.element);
                PlayerFragment playerFragment = this.$this_setupPlayer;
                playerFragment.setIframeTitle$app_release(playerFragment.getCurrentChannelName());
                this.$this_setupPlayer.setIframeHeaders$app_release(this.$headersMap.element);
                PlayerFragmentVodPlaybackKt.startAutoDispatchSniffer$default(this.$this_setupPlayer, this.$preparedUrl.element, false, 2, null);
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentSetupKt$setupPlayer$1$4, reason: invalid class name */
        /* JADX INFO: compiled from: PlayerFragmentSetup.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentSetupKt$setupPlayer$1$4", f = "PlayerFragmentSetup.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ List<IframeVideoExtractor.ExtractedSubtitle> $externalSubtitles;
            final /* synthetic */ Ref.ObjectRef<Map<String, String>> $headersMap;
            final /* synthetic */ MediaSourceType $initialFormat;
            final /* synthetic */ Ref.ObjectRef<String> $preparedUrl;
            final /* synthetic */ long $requestId;
            final /* synthetic */ Uri $subtitleUri;
            final /* synthetic */ PlayerFragment $this_setupPlayer;
            final /* synthetic */ boolean $useHostFormatCache;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass4(PlayerFragment playerFragment, long j, MediaSourceType mediaSourceType, Ref.ObjectRef<String> objectRef, boolean z, Ref.ObjectRef<Map<String, String>> objectRef2, Uri uri, List<IframeVideoExtractor.ExtractedSubtitle> list, Continuation<? super AnonymousClass4> continuation) {
                super(2, continuation);
                this.$this_setupPlayer = playerFragment;
                this.$requestId = j;
                this.$initialFormat = mediaSourceType;
                this.$preparedUrl = objectRef;
                this.$useHostFormatCache = z;
                this.$headersMap = objectRef2;
                this.$subtitleUri = uri;
                this.$externalSubtitles = list;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass4(this.$this_setupPlayer, this.$requestId, this.$initialFormat, this.$preparedUrl, this.$useHostFormatCache, this.$headersMap, this.$subtitleUri, this.$externalSubtitles, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) throws IOException {
                Context context;
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (!this.$this_setupPlayer.isPlaybackRequestActive$app_release(this.$requestId)) {
                    return Unit.INSTANCE;
                }
                if (this.$initialFormat == MediaSourceType.IFRAME && !Intrinsics.areEqual(this.$this_setupPlayer.getPlaybackMode(), "direct")) {
                    Log.d(this.$this_setupPlayer.getTAG_PLAYER(), "Cache/URL tahmini IFRAME döndü → WebView modu: " + ((Object) this.$preparedUrl.element));
                    ProgressBar loadingProgressBar = this.$this_setupPlayer.getLoadingProgressBar();
                    if (loadingProgressBar != null) {
                        loadingProgressBar.setVisibility(8);
                    }
                    if (this.$useHostFormatCache && (context = this.$this_setupPlayer.getContext()) != null) {
                        PlayerFragment playerFragment = this.$this_setupPlayer;
                        Ref.ObjectRef<String> objectRef = this.$preparedUrl;
                        PlaybackFormatStore playbackFormatStore = PlaybackFormatStore.INSTANCE;
                        PlayerViewModel playerViewModel = playerFragment.getPlayerViewModel();
                        String providerId = playerViewModel != null ? playerViewModel.getProviderId() : null;
                        Channel currentChannel = playerFragment.getCurrentChannel();
                        playbackFormatStore.rememberFormat(context, providerId, currentChannel != null ? currentChannel.getId() : null, objectRef.element, MediaSourceType.IFRAME, true);
                    }
                    this.$this_setupPlayer.setPlaybackMode$app_release("iframe");
                    this.$this_setupPlayer.setIframeUrl$app_release(this.$preparedUrl.element);
                    PlayerFragment playerFragment2 = this.$this_setupPlayer;
                    playerFragment2.setIframeTitle$app_release(playerFragment2.getCurrentChannelName());
                    this.$this_setupPlayer.setIframeHeaders$app_release(this.$headersMap.element);
                    PlayerFragmentIframeKt.setupIframePlayback$default(this.$this_setupPlayer, false, 1, null);
                } else {
                    PlayerFragmentSetupKt.setupPlayerWithFormat(this.$this_setupPlayer, this.$preparedUrl.element, this.$initialFormat, this.$headersMap.element, this.$subtitleUri, this.$externalSubtitles);
                }
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentSetupKt$setupPlayer$1$5, reason: invalid class name */
        /* JADX INFO: compiled from: PlayerFragmentSetup.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentSetupKt$setupPlayer$1$5", f = "PlayerFragmentSetup.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass5 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ List<IframeVideoExtractor.ExtractedSubtitle> $externalSubtitles;
            final /* synthetic */ Ref.ObjectRef<Map<String, String>> $headersMap;
            final /* synthetic */ Ref.ObjectRef<String> $preparedUrl;
            final /* synthetic */ long $requestId;
            final /* synthetic */ Uri $subtitleUri;
            final /* synthetic */ PlayerFragment $this_setupPlayer;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass5(PlayerFragment playerFragment, long j, Ref.ObjectRef<String> objectRef, Ref.ObjectRef<Map<String, String>> objectRef2, Uri uri, List<IframeVideoExtractor.ExtractedSubtitle> list, Continuation<? super AnonymousClass5> continuation) {
                super(2, continuation);
                this.$this_setupPlayer = playerFragment;
                this.$requestId = j;
                this.$preparedUrl = objectRef;
                this.$headersMap = objectRef2;
                this.$subtitleUri = uri;
                this.$externalSubtitles = list;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass5(this.$this_setupPlayer, this.$requestId, this.$preparedUrl, this.$headersMap, this.$subtitleUri, this.$externalSubtitles, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass5) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) throws IOException {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (!this.$this_setupPlayer.isPlaybackRequestActive$app_release(this.$requestId)) {
                    return Unit.INSTANCE;
                }
                MediaSourceType mediaSourceType = (Intrinsics.areEqual(this.$this_setupPlayer.getPlaybackMode(), "vod") || Intrinsics.areEqual(this.$this_setupPlayer.getPlaybackMode(), "direct") || this.$this_setupPlayer.getIsRadioMode()) ? MediaSourceType.PROGRESSIVE : MediaSourceType.HLS;
                Log.d(this.$this_setupPlayer.getTAG_PLAYER(), "Ã¢Å¡Â Ã¯Â¸Â  Fallback format: " + mediaSourceType);
                PlayerFragment playerFragment = this.$this_setupPlayer;
                String str = this.$preparedUrl.element;
                Map<String, String> headersForCurrentChannel = this.$headersMap.element;
                PlayerFragment playerFragment2 = this.$this_setupPlayer;
                if (headersForCurrentChannel.isEmpty()) {
                    headersForCurrentChannel = PlayerFragmentChannelsKt.getHeadersForCurrentChannel(playerFragment2);
                }
                PlayerFragmentSetupKt.setupPlayerWithFormat(playerFragment, str, mediaSourceType, headersForCurrentChannel, this.$subtitleUri, this.$externalSubtitles);
                return Unit.INSTANCE;
            }
        }
    }

    public static /* synthetic */ void setupPlayerWithFormat$default(PlayerFragment playerFragment, String str, MediaSourceType mediaSourceType, Map map, Uri uri, List list, int i, Object obj) throws IOException {
        if ((i & 16) != 0) {
            list = CollectionsKt.emptyList();
        }
        setupPlayerWithFormat(playerFragment, str, mediaSourceType, map, uri, list);
    }

    /* JADX WARN: Code duplicated, block: B:101:0x0212  */
    /* JADX WARN: Code duplicated, block: B:102:0x0215  */
    /* JADX WARN: Code duplicated, block: B:105:0x021b  */
    /* JADX WARN: Code duplicated, block: B:106:0x021d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:107:0x021f  */
    /* JADX WARN: Code duplicated, block: B:108:0x0221  */
    /* JADX WARN: Code duplicated, block: B:113:0x023a  */
    /* JADX WARN: Code duplicated, block: B:119:0x0262  */
    /* JADX WARN: Code duplicated, block: B:122:0x0270 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:123:0x0272  */
    /* JADX WARN: Code duplicated, block: B:125:0x0278  */
    /* JADX WARN: Code duplicated, block: B:127:0x027b  */
    /* JADX WARN: Code duplicated, block: B:129:0x027e  */
    /* JADX WARN: Code duplicated, block: B:131:0x029b  */
    /* JADX WARN: Code duplicated, block: B:133:0x02a9  */
    /* JADX WARN: Code duplicated, block: B:135:0x02af  */
    /* JADX WARN: Code duplicated, block: B:137:0x02cb  */
    /* JADX WARN: Code duplicated, block: B:139:0x02d9  */
    /* JADX WARN: Code duplicated, block: B:141:0x02f5  */
    /* JADX WARN: Code duplicated, block: B:143:0x0302  */
    /* JADX WARN: Code duplicated, block: B:144:0x0324  */
    /* JADX WARN: Code duplicated, block: B:147:0x0374  */
    /* JADX WARN: Code duplicated, block: B:154:0x039c  */
    /* JADX WARN: Code duplicated, block: B:156:0x03a0  */
    /* JADX WARN: Code duplicated, block: B:157:0x03a6  */
    /* JADX WARN: Code duplicated, block: B:160:0x03b9  */
    /* JADX WARN: Code duplicated, block: B:161:0x03be  */
    /* JADX WARN: Code duplicated, block: B:164:0x03cc  */
    /* JADX WARN: Code duplicated, block: B:170:0x03dd  */
    /* JADX WARN: Code duplicated, block: B:172:0x03e0  */
    /* JADX WARN: Code duplicated, block: B:175:0x03f2  */
    /* JADX WARN: Code duplicated, block: B:181:0x0403  */
    /* JADX WARN: Code duplicated, block: B:183:0x0406  */
    /* JADX WARN: Code duplicated, block: B:186:0x0418  */
    /* JADX WARN: Code duplicated, block: B:192:0x0429  */
    /* JADX WARN: Code duplicated, block: B:194:0x042c  */
    /* JADX WARN: Code duplicated, block: B:197:0x043f  */
    /* JADX WARN: Code duplicated, block: B:198:0x0471 A[PHI: r8
      0x0471: PHI (r8v15 java.lang.String) = (r8v14 java.lang.String), (r8v22 java.lang.String) binds: [B:146:0x0372, B:196:0x043d] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:201:0x0490  */
    /* JADX WARN: Code duplicated, block: B:202:0x0494  */
    /* JADX WARN: Code duplicated, block: B:204:0x049a  */
    /* JADX WARN: Code duplicated, block: B:206:0x04a0  */
    /* JADX WARN: Code duplicated, block: B:210:0x04b1  */
    /* JADX WARN: Code duplicated, block: B:221:0x04f9  */
    /* JADX WARN: Code duplicated, block: B:224:0x04fe  */
    /* JADX WARN: Code duplicated, block: B:229:0x050d  */
    /* JADX WARN: Code duplicated, block: B:234:0x0524  */
    /* JADX WARN: Code duplicated, block: B:237:0x0548  */
    /* JADX WARN: Code duplicated, block: B:238:0x0572  */
    /* JADX WARN: Code duplicated, block: B:241:0x05ad A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:242:0x05af  */
    /* JADX WARN: Code duplicated, block: B:243:0x05b4  */
    /* JADX WARN: Code duplicated, block: B:252:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:73:0x017f  */
    /* JADX WARN: Code duplicated, block: B:75:0x0188  */
    /* JADX WARN: Code duplicated, block: B:76:0x0199  */
    /* JADX WARN: Code duplicated, block: B:79:0x01b2  */
    /* JADX WARN: Code duplicated, block: B:82:0x01d1  */
    /* JADX WARN: Code duplicated, block: B:83:0x01dc  */
    /* JADX WARN: Code duplicated, block: B:86:0x01e7  */
    /* JADX WARN: Code duplicated, block: B:88:0x01ed  */
    /* JADX WARN: Code duplicated, block: B:90:0x01f3  */
    /* JADX WARN: Code duplicated, block: B:91:0x01f8  */
    /* JADX WARN: Code duplicated, block: B:94:0x01fe  */
    /* JADX WARN: Code duplicated, block: B:99:0x020f  */
    /* JADX WARN: Instruction removed from duplicated block: B:197:0x043f, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:210:0x04b1, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    public static final void setupPlayerWithFormat(PlayerFragment playerFragment, String url, MediaSourceType mediaSourceType, Map<String, String> map, Uri uri, List<IframeVideoExtractor.ExtractedSubtitle> list) throws IOException {
        Object objM11376constructorimpl;
        String proxyUrl$default;
        MediaItem.Builder uri2;
        String str;
        String lowerCase;
        MediaItem mediaItemBuild;
        boolean zAreEqual;
        SeekThumbnailProvider seekThumbnailProvider;
        String str2;
        List<IframeVideoExtractor.ExtractedSubtitle> list2;
        int i;
        SmartSeekManager smartSeekManager;
        int i2;
        DefaultLoadErrorHandlingPolicy defaultLoadErrorHandlingPolicy;
        int i3;
        boolean z;
        DefaultExtractorsFactory constantBitrateSeekingEnabled;
        ConfiguredDataSourceFactory factory;
        int i4;
        int i5;
        HlsMediaSource hlsMediaSource;
        String str3;
        boolean z2;
        Channel currentChannel;
        String vodPosterUrl;
        Channel currentChannel2;
        String currentChannelName;
        int i6;
        boolean zIsSubtitleEnabledPreference$app_release;
        DefaultTrackSelector defaultTrackSelector;
        DlnaDevice selectedDlnaDevice;
        int iHashCode;
        boolean z3;
        Map<String, String> mapEmptyMap;
        Map<String, String> mapEmptyMap2;
        Map<String, String> mutableMap;
        String webPageUrl;
        boolean z4;
        String iframeUrl;
        boolean z5;
        String iframeUrl2;
        boolean z6;
        ProgressiveMediaSource.Factory loadErrorHandlingPolicy;
        ProgressiveMediaSource.Factory loadErrorHandlingPolicy2;
        ProgressiveMediaSource.Factory loadErrorHandlingPolicy3;
        Channel currentChannel3;
        int size;
        List<ChannelStreamSource> listAllStreamSources;
        String vodPosterUrl2;
        Channel currentChannel4;
        long configuredLiveOffsetMs;
        MediaSourceType format = mediaSourceType;
        List<IframeVideoExtractor.ExtractedSubtitle> externalSubtitles = list;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(format, "format");
        Intrinsics.checkNotNullParameter(externalSubtitles, "externalSubtitles");
        if (playerFragment.getIsDownloadOnly()) {
            handleDownloadInterception(playerFragment, url, map, externalSubtitles);
            return;
        }
        playerFragment.setLastAttemptedFormat$app_release(format);
        List<IframeVideoExtractor.ExtractedSubtitle> list3 = externalSubtitles;
        if (!list3.isEmpty()) {
            playerFragment.setDirectSubtitles$app_release(externalSubtitles);
        }
        if (list3.isEmpty()) {
            List<IframeVideoExtractor.ExtractedSubtitle> directSubtitles$app_release = playerFragment.getDirectSubtitles$app_release();
            if (directSubtitles$app_release.isEmpty()) {
                directSubtitles$app_release = playerFragment.isSubtitleManagerInitialized$app_release() ? playerFragment.getSubtitleManager$app_release().getAvailableExternalSubtitles() : CollectionsKt.emptyList();
            }
            externalSubtitles = directSubtitles$app_release;
        }
        List<IframeVideoExtractor.ExtractedSubtitle> list4 = externalSubtitles;
        playerFragment.setActiveResolvedPlaybackUrl$app_release(url);
        playerFragment.setActivePlaybackHeaders$app_release(map == null ? MapsKt.emptyMap() : map);
        try {
            Result.Companion companion = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(playerFragment.getPlayerView$app_release());
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = null;
        }
        PlayerView playerView = (PlayerView) objM11376constructorimpl;
        if (playerView != null) {
            DefaultTimeBar defaultTimeBar = (DefaultTimeBar) playerView.findViewById(androidx.media3.ui.R.id.exo_progress);
            boolean z7 = StringsKt.startsWith(url, "file://", true) || StringsKt.startsWith(url, "content://", true);
            int iArgb = Color.argb(230, 255, 175, 50);
            if (defaultTimeBar != null) {
                if (!z7) {
                    iArgb = Color.argb(70, 255, 255, 255);
                }
                defaultTimeBar.setUnplayedColor(iArgb);
            }
        }
        SeekThumbnailProvider seekThumbnailProvider2 = playerFragment.getSeekThumbnailProvider();
        if (seekThumbnailProvider2 != null) {
            seekThumbnailProvider2.setRequestHeaders(map);
        }
        Long lValueOf = Long.valueOf(playerFragment.getActivePlaybackRequestId());
        lValueOf.longValue();
        Long l = Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") ? lValueOf : null;
        if (l != null) {
            PlaybackNetworkTracker.INSTANCE.clear(l.longValue());
        }
        Context contextRequireContext = playerFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        ConfiguredDataSourceFactory configuredDataSourceFactory = new ConfiguredDataSourceFactory(contextRequireContext, map, l, false, 8, null);
        if (format == MediaSourceType.HLS && Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && isDynamicTokenHlsUrl(url)) {
            HlsProxyServer hlsProxyServerEnsureLiveStreamProxyServer = ensureLiveStreamProxyServer(playerFragment, map == null ? MapsKt.emptyMap() : map);
            if (hlsProxyServerEnsureLiveStreamProxyServer != null) {
                proxyUrl$default = HlsProxyServer.getProxyUrl$default(hlsProxyServerEnsureLiveStreamProxyServer, url, null, 2, null);
                Log.d(playerFragment.getTAG_PLAYER(), "🛰️ Dinamik tokenli canlı HLS akışı HlsProxyServer üzerinden yönlendirildi: " + proxyUrl$default);
            }
            uri2 = new MediaItem.Builder().setUri(proxyUrl$default);
            Intrinsics.checkNotNullExpressionValue(uri2, "setUri(...)");
            if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live")) {
                str = proxyUrl$default;
                configuredLiveOffsetMs = getConfiguredLiveOffsetMs(playerFragment);
                if (configuredLiveOffsetMs > 0) {
                    uri2.setLiveConfiguration(new MediaItem.LiveConfiguration.Builder().setTargetOffsetMs(configuredLiveOffsetMs).build());
                }
            } else {
                str = proxyUrl$default;
            }
            lowerCase = url.toLowerCase(Locale.ROOT);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
            if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".ts", false, 2, (Object) null)) {
                uri2.setMimeType(MimeTypes.VIDEO_MP2T);
            }
            mediaItemBuild = uri2.build();
            Intrinsics.checkNotNullExpressionValue(mediaItemBuild, "build(...)");
            zAreEqual = Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live");
            seekThumbnailProvider = playerFragment.getSeekThumbnailProvider();
            if (seekThumbnailProvider != null) {
                str2 = str;
                list2 = list4;
                i = 1;
                seekThumbnailProvider.prepareForMedia(str2, format, map, zAreEqual, list2);
                format = format;
            } else {
                str2 = str;
                list2 = list4;
                i = 1;
            }
            smartSeekManager = playerFragment.getSmartSeekManager();
            if (smartSeekManager != null) {
                vodPosterUrl2 = playerFragment.getVodPosterUrl();
                if (vodPosterUrl2 == null) {
                    currentChannel4 = playerFragment.getCurrentChannel();
                    if (currentChannel4 != null) {
                        vodPosterUrl2 = currentChannel4.getLogo();
                    } else {
                        vodPosterUrl2 = null;
                    }
                }
                smartSeekManager.setPosterUrl(vodPosterUrl2);
            }
            if (zAreEqual) {
                currentChannel3 = playerFragment.getCurrentChannel();
                if (currentChannel3 != null || (listAllStreamSources = MainActivityKt.allStreamSources(currentChannel3)) == null) {
                    size = 0;
                } else {
                    size = listAllStreamSources.size();
                }
                if (size > i) {
                    i2 = i;
                } else {
                    i2 = 0;
                }
            } else {
                i2 = 0;
            }
            if (i2 != 0) {
                i3 = i;
            } else if (zAreEqual) {
                i3 = 5;
            } else {
                i3 = 3;
            }
            defaultLoadErrorHandlingPolicy = new DefaultLoadErrorHandlingPolicy(i3);
            DefaultExtractorsFactory tsExtractorFlags = new DefaultExtractorsFactory().setTsExtractorFlags(9);
            if (!playerFragment.getIsRadioMode() || zAreEqual) {
                z = 0;
            } else {
                z = i;
            }
            constantBitrateSeekingEnabled = tsExtractorFlags.setConstantBitrateSeekingEnabled(z);
            Intrinsics.checkNotNullExpressionValue(constantBitrateSeekingEnabled, "setConstantBitrateSeekingEnabled(...)");
            playerFragment.setLastAttemptedFormat$app_release(format);
            playerFragment.getTriedFormats$app_release().add(format);
            if (!zAreEqual && !playerFragment.getIsRadioMode()) {
                factory = new ContinuousLiveTsDataSource.Factory(configuredDataSourceFactory, 0, 2, null);
            } else {
                factory = configuredDataSourceFactory;
            }
            i4 = WhenMappings.$EnumSwitchMapping$0[format.ordinal()];
            if (i4 != 1) {
                i5 = 3;
                Log.d(playerFragment.getTAG_PLAYER(), "MediaSource: HlsMediaSource");
                HlsMediaSource hlsMediaSourceCreateMediaSource = new HlsMediaSource.Factory(configuredDataSourceFactory).setExtractorFactory(new DefaultHlsExtractorFactory(9, true)).setPlaylistParserFactory(new SanitizedHlsPlaylistParserFactory(null, false, false, 7, null)).setAllowChunklessPreparation(false).setLoadErrorHandlingPolicy((LoadErrorHandlingPolicy) defaultLoadErrorHandlingPolicy).createMediaSource(mediaItemBuild);
                Intrinsics.checkNotNull(hlsMediaSourceCreateMediaSource);
                hlsMediaSource = hlsMediaSourceCreateMediaSource;
            } else if (i4 != 2) {
                i5 = 3;
                if (i4 != 3) {
                    Log.d(playerFragment.getTAG_PLAYER(), "MediaSource: ProgressiveMediaSource");
                    loadErrorHandlingPolicy = new ProgressiveMediaSource.Factory(factory, constantBitrateSeekingEnabled).setLoadErrorHandlingPolicy((LoadErrorHandlingPolicy) defaultLoadErrorHandlingPolicy);
                    if (playerFragment.getIsRadioMode()) {
                        loadErrorHandlingPolicy.setContinueLoadingCheckIntervalBytes(32768);
                    }
                    ProgressiveMediaSource progressiveMediaSourceCreateMediaSource = loadErrorHandlingPolicy.createMediaSource(mediaItemBuild);
                    Intrinsics.checkNotNull(progressiveMediaSourceCreateMediaSource);
                    hlsMediaSource = progressiveMediaSourceCreateMediaSource;
                } else if (i4 != 4) {
                    Log.w(playerFragment.getTAG_PLAYER(), "Format UNKNOWN, varsayılan olarak PROGRESSIVE deneniyor");
                    loadErrorHandlingPolicy2 = new ProgressiveMediaSource.Factory(factory, constantBitrateSeekingEnabled).setLoadErrorHandlingPolicy((LoadErrorHandlingPolicy) defaultLoadErrorHandlingPolicy);
                    if (playerFragment.getIsRadioMode()) {
                        loadErrorHandlingPolicy2.setContinueLoadingCheckIntervalBytes(32768);
                    }
                    ProgressiveMediaSource progressiveMediaSourceCreateMediaSource2 = loadErrorHandlingPolicy2.createMediaSource(mediaItemBuild);
                    Intrinsics.checkNotNull(progressiveMediaSourceCreateMediaSource2);
                    hlsMediaSource = progressiveMediaSourceCreateMediaSource2;
                } else {
                    if (i4 == 5) {
                        throw new NoWhenBranchMatchedException();
                    }
                    Log.w(playerFragment.getTAG_PLAYER(), "setupPlayerWithFormat IFRAME aldı, PROGRESSIVE deneniyor");
                    loadErrorHandlingPolicy3 = new ProgressiveMediaSource.Factory(factory, constantBitrateSeekingEnabled).setLoadErrorHandlingPolicy((LoadErrorHandlingPolicy) defaultLoadErrorHandlingPolicy);
                    if (playerFragment.getIsRadioMode()) {
                        loadErrorHandlingPolicy3.setContinueLoadingCheckIntervalBytes(32768);
                    }
                    ProgressiveMediaSource progressiveMediaSourceCreateMediaSource3 = loadErrorHandlingPolicy3.createMediaSource(mediaItemBuild);
                    Intrinsics.checkNotNull(progressiveMediaSourceCreateMediaSource3);
                    hlsMediaSource = progressiveMediaSourceCreateMediaSource3;
                }
            } else {
                i5 = 3;
                Log.d(playerFragment.getTAG_PLAYER(), "MediaSource: DashMediaSource");
                DashMediaSource dashMediaSourceCreateMediaSource = new DashMediaSource.Factory(configuredDataSourceFactory).setLoadErrorHandlingPolicy((LoadErrorHandlingPolicy) defaultLoadErrorHandlingPolicy).createMediaSource(mediaItemBuild);
                Intrinsics.checkNotNull(dashMediaSourceCreateMediaSource);
                hlsMediaSource = dashMediaSourceCreateMediaSource;
            }
            if (playerFragment.isSubtitleManagerInitialized$app_release()) {
                List<IframeVideoExtractor.ExtractedSubtitle> list5 = list2;
                String currentContentKey$app_release = playerFragment.getCurrentContentKey$app_release();
                playerFragment.getSubtitleManager$app_release().resetForNewPlayback();
                playerFragment.getSubtitleManager$app_release().setContentKey(currentContentKey$app_release);
                SubtitleManager subtitleManager$app_release = playerFragment.getSubtitleManager$app_release();
                if (!zAreEqual || playerFragment.getIsRadioMode() || playerFragment.getIsDownloadOnly()) {
                    z3 = false;
                } else {
                    z3 = true;
                }
                if (map == null) {
                    mapEmptyMap = MapsKt.emptyMap();
                } else {
                    mapEmptyMap = map;
                }
                subtitleManager$app_release.configureVodAiContext(z3, str2, format, mapEmptyMap, currentContentKey$app_release);
                str2 = str2;
                playerFragment.getSubtitleManager$app_release().setMediaMetadata(playerFragment.resolveMediaSubtitleMetadata$app_release());
                if (map == null) {
                    mapEmptyMap2 = MapsKt.emptyMap();
                } else {
                    mapEmptyMap2 = map;
                }
                mutableMap = MapsKt.toMutableMap(mapEmptyMap2);
                if (!mutableMap.containsKey(HttpHeaders.REFERER)) {
                    iframeUrl2 = playerFragment.getIframeUrl();
                    if (iframeUrl2 != null || StringsKt.isBlank(iframeUrl2)) {
                        z6 = true;
                    } else {
                        z6 = false;
                    }
                    if (!z6) {
                        String iframeUrl3 = playerFragment.getIframeUrl();
                        Intrinsics.checkNotNull(iframeUrl3);
                        mutableMap.put(HttpHeaders.REFERER, iframeUrl3);
                    }
                }
                if (!mutableMap.containsKey("IframeUrl")) {
                    iframeUrl = playerFragment.getIframeUrl();
                    if (iframeUrl != null || StringsKt.isBlank(iframeUrl)) {
                        z5 = true;
                    } else {
                        z5 = false;
                    }
                    if (!z5) {
                        String iframeUrl4 = playerFragment.getIframeUrl();
                        Intrinsics.checkNotNull(iframeUrl4);
                        mutableMap.put("IframeUrl", iframeUrl4);
                    }
                }
                if (!mutableMap.containsKey("WebPageUrl")) {
                    webPageUrl = playerFragment.getWebPageUrl();
                    if (webPageUrl != null || StringsKt.isBlank(webPageUrl)) {
                        z4 = true;
                    } else {
                        z4 = false;
                    }
                    if (!z4) {
                        String webPageUrl2 = playerFragment.getWebPageUrl();
                        Intrinsics.checkNotNull(webPageUrl2);
                        mutableMap.put("WebPageUrl", webPageUrl2);
                    }
                }
                playerFragment.getSubtitleManager$app_release().setAvailableExternalSubtitles(list5, mutableMap);
                if (uri != null) {
                    Log.d(playerFragment.getTAG_PLAYER(), "Yerel altyazı in-memory yükleniyor: " + uri);
                    str3 = str2;
                    SubtitleManager.loadExternalSubtitle$default(playerFragment.getSubtitleManager$app_release(), uri, false, playerFragment.getCurrentSubtitleLanguageCode(), playerFragment.getCurrentSubtitleLanguageName(), false, null, 32, null);
                } else {
                    str3 = str2;
                }
            } else {
                str3 = str2;
            }
            playerFragment.getPlayer$app_release().setMediaSource(hlsMediaSource);
            playerFragment.getPlayer$app_release().prepare();
            if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live")) {
                PlayerFragmentUIKt.applyPlaybackSpeed(playerFragment, 1.0f, false);
            } else if (!playerFragment.getIsRadioMode()) {
                Context context = playerFragment.getContext();
                PlayerFragmentUIKt.applyPlaybackSpeed(playerFragment, context != null ? PlayerSettingsManager.INSTANCE.getPlaybackSpeed(context) : 1.0f, false);
            }
            if (playerFragment.getVodStartPositionMs() > 0) {
                Log.d(playerFragment.getTAG_PLAYER(), "VOD resume seek uygulanıyor: " + playerFragment.getVodStartPositionMs() + TranslateLanguage.MALAY);
                playerFragment.getPlayer$app_release().seekTo(playerFragment.getVodStartPositionMs());
            }
            playerFragment.getPlayer$app_release().setPlayWhenReady(true);
            if (zAreEqual || playerFragment.getIsRadioMode()) {
                z2 = false;
            } else {
                String playUrl = playerFragment.getPlayUrl();
                if (playUrl == null) {
                    playUrl = url;
                }
                if (canTryAlternateLiveTransport(playUrl, str3)) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            }
            if (i2 == 0 || z2) {
                scheduleFastInitialStallWatchdog(playerFragment);
            }
            currentChannel = playerFragment.getCurrentChannel();
            if (currentChannel != null || (vodPosterUrl = currentChannel.getLogo()) == null) {
                vodPosterUrl = playerFragment.getVodPosterUrl();
            }
            String str4 = vodPosterUrl;
            PlayerService.Companion companion3 = PlayerService.INSTANCE;
            Context contextRequireContext2 = playerFragment.requireContext();
            currentChannel2 = playerFragment.getCurrentChannel();
            if (currentChannel2 != null || (currentChannelName = currentChannel2.getName()) == null) {
                currentChannelName = playerFragment.getCurrentChannelName();
            }
            i6 = i5;
            companion3.controlPlayer(contextRequireContext2, PlayerService.ACTION_UPDATE_CHANNEL_INFO, currentChannelName, url, str4);
            SubtitleManager.Companion companion4 = SubtitleManager.INSTANCE;
            Context contextRequireContext3 = playerFragment.requireContext();
            Intrinsics.checkNotNullExpressionValue(contextRequireContext3, "requireContext(...)");
            zIsSubtitleEnabledPreference$app_release = companion4.isSubtitleEnabledPreference$app_release(contextRequireContext3);
            defaultTrackSelector = playerFragment.getDefaultTrackSelector();
            if (defaultTrackSelector != null) {
                defaultTrackSelector.setParameters(defaultTrackSelector.buildUponParameters().setTrackTypeDisabled(i6, !zIsSubtitleEnabledPreference$app_release).setPreferredTextLanguage(playerFragment.getCurrentSubtitleLanguageCode()).build());
                DefaultTrackSelector.Parameters parameters = defaultTrackSelector.getParameters();
                Intrinsics.checkNotNullExpressionValue(parameters, "getParameters(...)");
                PlayerFragmentPlaybackStateKt.syncRemoteTrackSelectionParameters(playerFragment, parameters);
            } else {
                playerFragment.getPlayer$app_release().setTrackSelectionParameters(playerFragment.getPlayer$app_release().getTrackSelectionParameters().buildUpon().setTrackTypeDisabled(i6, !zIsSubtitleEnabledPreference$app_release).setPreferredTextLanguage(playerFragment.getCurrentSubtitleLanguageCode()).build());
                TrackSelectionParameters trackSelectionParameters = playerFragment.getPlayer$app_release().getTrackSelectionParameters();
                Intrinsics.checkNotNullExpressionValue(trackSelectionParameters, "getTrackSelectionParameters(...)");
                PlayerFragmentPlaybackStateKt.syncRemoteTrackSelectionParameters(playerFragment, trackSelectionParameters);
            }
            selectedDlnaDevice = playerFragment.getSelectedDlnaDevice();
            if (selectedDlnaDevice != null) {
                if (map != null) {
                    iHashCode = map.hashCode();
                } else {
                    iHashCode = 0;
                }
                if (Intrinsics.areEqual(playerFragment.getDlnaLastSentUrl(), url) || playerFragment.getDlnaLastSentHeadersHash() != iHashCode) {
                    PlayerFragmentDlnaKt.sendCurrentPlaybackToDlna(playerFragment, selectedDlnaDevice, url, map, false);
                }
                return;
            }
        }
        if (!Intrinsics.areEqual(playerFragment.getPlaybackMode(), "iframe")) {
            stopLiveStreamProxyServer(playerFragment);
        }
        proxyUrl$default = url;
        uri2 = new MediaItem.Builder().setUri(proxyUrl$default);
        Intrinsics.checkNotNullExpressionValue(uri2, "setUri(...)");
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live")) {
            str = proxyUrl$default;
            configuredLiveOffsetMs = getConfiguredLiveOffsetMs(playerFragment);
            if (configuredLiveOffsetMs > 0) {
                uri2.setLiveConfiguration(new MediaItem.LiveConfiguration.Builder().setTargetOffsetMs(configuredLiveOffsetMs).build());
            }
        } else {
            str = proxyUrl$default;
        }
        lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".ts", false, 2, (Object) null)) {
            uri2.setMimeType(MimeTypes.VIDEO_MP2T);
        }
        mediaItemBuild = uri2.build();
        Intrinsics.checkNotNullExpressionValue(mediaItemBuild, "build(...)");
        zAreEqual = Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live");
        seekThumbnailProvider = playerFragment.getSeekThumbnailProvider();
        if (seekThumbnailProvider != null) {
            str2 = str;
            list2 = list4;
            i = 1;
            seekThumbnailProvider.prepareForMedia(str2, format, map, zAreEqual, list2);
            format = format;
        } else {
            str2 = str;
            list2 = list4;
            i = 1;
        }
        smartSeekManager = playerFragment.getSmartSeekManager();
        if (smartSeekManager != null) {
            vodPosterUrl2 = playerFragment.getVodPosterUrl();
            if (vodPosterUrl2 == null) {
                currentChannel4 = playerFragment.getCurrentChannel();
                if (currentChannel4 != null) {
                    vodPosterUrl2 = currentChannel4.getLogo();
                } else {
                    vodPosterUrl2 = null;
                }
            }
            smartSeekManager.setPosterUrl(vodPosterUrl2);
        }
        if (zAreEqual) {
            i2 = 0;
        } else {
            currentChannel3 = playerFragment.getCurrentChannel();
            if (currentChannel3 != null) {
                size = 0;
            } else {
                size = 0;
            }
            if (size > i) {
                i2 = i;
            } else {
                i2 = 0;
            }
        }
        if (i2 != 0) {
            i3 = i;
        } else if (zAreEqual) {
            i3 = 5;
        } else {
            i3 = 3;
        }
        defaultLoadErrorHandlingPolicy = new DefaultLoadErrorHandlingPolicy(i3);
        DefaultExtractorsFactory tsExtractorFlags2 = new DefaultExtractorsFactory().setTsExtractorFlags(9);
        if (playerFragment.getIsRadioMode()) {
            z = 0;
        } else {
            z = 0;
        }
        constantBitrateSeekingEnabled = tsExtractorFlags2.setConstantBitrateSeekingEnabled(z);
        Intrinsics.checkNotNullExpressionValue(constantBitrateSeekingEnabled, "setConstantBitrateSeekingEnabled(...)");
        playerFragment.setLastAttemptedFormat$app_release(format);
        playerFragment.getTriedFormats$app_release().add(format);
        if (!zAreEqual) {
            factory = configuredDataSourceFactory;
        } else {
            factory = configuredDataSourceFactory;
        }
        i4 = WhenMappings.$EnumSwitchMapping$0[format.ordinal()];
        if (i4 != 1) {
            i5 = 3;
            Log.d(playerFragment.getTAG_PLAYER(), "MediaSource: HlsMediaSource");
            HlsMediaSource hlsMediaSourceCreateMediaSource2 = new HlsMediaSource.Factory(configuredDataSourceFactory).setExtractorFactory(new DefaultHlsExtractorFactory(9, true)).setPlaylistParserFactory(new SanitizedHlsPlaylistParserFactory(null, false, false, 7, null)).setAllowChunklessPreparation(false).setLoadErrorHandlingPolicy((LoadErrorHandlingPolicy) defaultLoadErrorHandlingPolicy).createMediaSource(mediaItemBuild);
            Intrinsics.checkNotNull(hlsMediaSourceCreateMediaSource2);
            hlsMediaSource = hlsMediaSourceCreateMediaSource2;
        } else if (i4 != 2) {
            i5 = 3;
            if (i4 != 3) {
                Log.d(playerFragment.getTAG_PLAYER(), "MediaSource: ProgressiveMediaSource");
                loadErrorHandlingPolicy = new ProgressiveMediaSource.Factory(factory, constantBitrateSeekingEnabled).setLoadErrorHandlingPolicy((LoadErrorHandlingPolicy) defaultLoadErrorHandlingPolicy);
                if (playerFragment.getIsRadioMode()) {
                    loadErrorHandlingPolicy.setContinueLoadingCheckIntervalBytes(32768);
                }
                ProgressiveMediaSource progressiveMediaSourceCreateMediaSource4 = loadErrorHandlingPolicy.createMediaSource(mediaItemBuild);
                Intrinsics.checkNotNull(progressiveMediaSourceCreateMediaSource4);
                hlsMediaSource = progressiveMediaSourceCreateMediaSource4;
            } else if (i4 != 4) {
                Log.w(playerFragment.getTAG_PLAYER(), "Format UNKNOWN, varsayılan olarak PROGRESSIVE deneniyor");
                loadErrorHandlingPolicy2 = new ProgressiveMediaSource.Factory(factory, constantBitrateSeekingEnabled).setLoadErrorHandlingPolicy((LoadErrorHandlingPolicy) defaultLoadErrorHandlingPolicy);
                if (playerFragment.getIsRadioMode()) {
                    loadErrorHandlingPolicy2.setContinueLoadingCheckIntervalBytes(32768);
                }
                ProgressiveMediaSource progressiveMediaSourceCreateMediaSource5 = loadErrorHandlingPolicy2.createMediaSource(mediaItemBuild);
                Intrinsics.checkNotNull(progressiveMediaSourceCreateMediaSource5);
                hlsMediaSource = progressiveMediaSourceCreateMediaSource5;
            } else {
                if (i4 == 5) {
                    throw new NoWhenBranchMatchedException();
                }
                Log.w(playerFragment.getTAG_PLAYER(), "setupPlayerWithFormat IFRAME aldı, PROGRESSIVE deneniyor");
                loadErrorHandlingPolicy3 = new ProgressiveMediaSource.Factory(factory, constantBitrateSeekingEnabled).setLoadErrorHandlingPolicy((LoadErrorHandlingPolicy) defaultLoadErrorHandlingPolicy);
                if (playerFragment.getIsRadioMode()) {
                    loadErrorHandlingPolicy3.setContinueLoadingCheckIntervalBytes(32768);
                }
                ProgressiveMediaSource progressiveMediaSourceCreateMediaSource6 = loadErrorHandlingPolicy3.createMediaSource(mediaItemBuild);
                Intrinsics.checkNotNull(progressiveMediaSourceCreateMediaSource6);
                hlsMediaSource = progressiveMediaSourceCreateMediaSource6;
            }
        } else {
            i5 = 3;
            Log.d(playerFragment.getTAG_PLAYER(), "MediaSource: DashMediaSource");
            DashMediaSource dashMediaSourceCreateMediaSource2 = new DashMediaSource.Factory(configuredDataSourceFactory).setLoadErrorHandlingPolicy((LoadErrorHandlingPolicy) defaultLoadErrorHandlingPolicy).createMediaSource(mediaItemBuild);
            Intrinsics.checkNotNull(dashMediaSourceCreateMediaSource2);
            hlsMediaSource = dashMediaSourceCreateMediaSource2;
        }
        if (playerFragment.isSubtitleManagerInitialized$app_release()) {
            List<IframeVideoExtractor.ExtractedSubtitle> list6 = list2;
            String currentContentKey$app_release2 = playerFragment.getCurrentContentKey$app_release();
            playerFragment.getSubtitleManager$app_release().resetForNewPlayback();
            playerFragment.getSubtitleManager$app_release().setContentKey(currentContentKey$app_release2);
            SubtitleManager subtitleManager$app_release2 = playerFragment.getSubtitleManager$app_release();
            if (zAreEqual) {
                z3 = false;
            } else {
                z3 = false;
            }
            if (map == null) {
                mapEmptyMap = MapsKt.emptyMap();
            } else {
                mapEmptyMap = map;
            }
            subtitleManager$app_release2.configureVodAiContext(z3, str2, format, mapEmptyMap, currentContentKey$app_release2);
            str2 = str2;
            playerFragment.getSubtitleManager$app_release().setMediaMetadata(playerFragment.resolveMediaSubtitleMetadata$app_release());
            if (map == null) {
                mapEmptyMap2 = MapsKt.emptyMap();
            } else {
                mapEmptyMap2 = map;
            }
            mutableMap = MapsKt.toMutableMap(mapEmptyMap2);
            if (!mutableMap.containsKey(HttpHeaders.REFERER)) {
                iframeUrl2 = playerFragment.getIframeUrl();
                if (iframeUrl2 != null) {
                    z6 = true;
                } else {
                    z6 = true;
                }
                if (!z6) {
                    String iframeUrl5 = playerFragment.getIframeUrl();
                    Intrinsics.checkNotNull(iframeUrl5);
                    mutableMap.put(HttpHeaders.REFERER, iframeUrl5);
                }
            }
            if (!mutableMap.containsKey("IframeUrl")) {
                iframeUrl = playerFragment.getIframeUrl();
                if (iframeUrl != null) {
                    z5 = true;
                } else {
                    z5 = true;
                }
                if (!z5) {
                    String iframeUrl6 = playerFragment.getIframeUrl();
                    Intrinsics.checkNotNull(iframeUrl6);
                    mutableMap.put("IframeUrl", iframeUrl6);
                }
            }
            if (!mutableMap.containsKey("WebPageUrl")) {
                webPageUrl = playerFragment.getWebPageUrl();
                if (webPageUrl != null) {
                    z4 = true;
                } else {
                    z4 = true;
                }
                if (!z4) {
                    String webPageUrl3 = playerFragment.getWebPageUrl();
                    Intrinsics.checkNotNull(webPageUrl3);
                    mutableMap.put("WebPageUrl", webPageUrl3);
                }
            }
            playerFragment.getSubtitleManager$app_release().setAvailableExternalSubtitles(list6, mutableMap);
            if (uri != null) {
                Log.d(playerFragment.getTAG_PLAYER(), "Yerel altyazı in-memory yükleniyor: " + uri);
                str3 = str2;
                SubtitleManager.loadExternalSubtitle$default(playerFragment.getSubtitleManager$app_release(), uri, false, playerFragment.getCurrentSubtitleLanguageCode(), playerFragment.getCurrentSubtitleLanguageName(), false, null, 32, null);
            } else {
                str3 = str2;
            }
        } else {
            str3 = str2;
        }
        playerFragment.getPlayer$app_release().setMediaSource(hlsMediaSource);
        playerFragment.getPlayer$app_release().prepare();
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live")) {
            PlayerFragmentUIKt.applyPlaybackSpeed(playerFragment, 1.0f, false);
        } else if (!playerFragment.getIsRadioMode()) {
            Context context2 = playerFragment.getContext();
            PlayerFragmentUIKt.applyPlaybackSpeed(playerFragment, context2 != null ? PlayerSettingsManager.INSTANCE.getPlaybackSpeed(context2) : 1.0f, false);
        }
        if (playerFragment.getVodStartPositionMs() > 0) {
            Log.d(playerFragment.getTAG_PLAYER(), "VOD resume seek uygulanıyor: " + playerFragment.getVodStartPositionMs() + TranslateLanguage.MALAY);
            playerFragment.getPlayer$app_release().seekTo(playerFragment.getVodStartPositionMs());
        }
        playerFragment.getPlayer$app_release().setPlayWhenReady(true);
        if (zAreEqual) {
            z2 = false;
        } else {
            z2 = false;
        }
        if (i2 == 0) {
            scheduleFastInitialStallWatchdog(playerFragment);
        } else {
            scheduleFastInitialStallWatchdog(playerFragment);
        }
        currentChannel = playerFragment.getCurrentChannel();
        if (currentChannel != null) {
            vodPosterUrl = playerFragment.getVodPosterUrl();
        } else {
            vodPosterUrl = playerFragment.getVodPosterUrl();
        }
        String str5 = vodPosterUrl;
        PlayerService.Companion companion5 = PlayerService.INSTANCE;
        Context contextRequireContext4 = playerFragment.requireContext();
        currentChannel2 = playerFragment.getCurrentChannel();
        if (currentChannel2 != null) {
            currentChannelName = playerFragment.getCurrentChannelName();
        } else {
            currentChannelName = playerFragment.getCurrentChannelName();
        }
        i6 = i5;
        companion5.controlPlayer(contextRequireContext4, PlayerService.ACTION_UPDATE_CHANNEL_INFO, currentChannelName, url, str5);
        SubtitleManager.Companion companion6 = SubtitleManager.INSTANCE;
        Context contextRequireContext5 = playerFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext5, "requireContext(...)");
        zIsSubtitleEnabledPreference$app_release = companion6.isSubtitleEnabledPreference$app_release(contextRequireContext5);
        defaultTrackSelector = playerFragment.getDefaultTrackSelector();
        if (defaultTrackSelector != null) {
            defaultTrackSelector.setParameters(defaultTrackSelector.buildUponParameters().setTrackTypeDisabled(i6, !zIsSubtitleEnabledPreference$app_release).setPreferredTextLanguage(playerFragment.getCurrentSubtitleLanguageCode()).build());
            DefaultTrackSelector.Parameters parameters2 = defaultTrackSelector.getParameters();
            Intrinsics.checkNotNullExpressionValue(parameters2, "getParameters(...)");
            PlayerFragmentPlaybackStateKt.syncRemoteTrackSelectionParameters(playerFragment, parameters2);
        } else {
            playerFragment.getPlayer$app_release().setTrackSelectionParameters(playerFragment.getPlayer$app_release().getTrackSelectionParameters().buildUpon().setTrackTypeDisabled(i6, !zIsSubtitleEnabledPreference$app_release).setPreferredTextLanguage(playerFragment.getCurrentSubtitleLanguageCode()).build());
            TrackSelectionParameters trackSelectionParameters2 = playerFragment.getPlayer$app_release().getTrackSelectionParameters();
            Intrinsics.checkNotNullExpressionValue(trackSelectionParameters2, "getTrackSelectionParameters(...)");
            PlayerFragmentPlaybackStateKt.syncRemoteTrackSelectionParameters(playerFragment, trackSelectionParameters2);
        }
        selectedDlnaDevice = playerFragment.getSelectedDlnaDevice();
        if (selectedDlnaDevice != null) {
            if (map != null) {
                iHashCode = map.hashCode();
            } else {
                iHashCode = 0;
            }
            if (Intrinsics.areEqual(playerFragment.getDlnaLastSentUrl(), url)) {
            }
            PlayerFragmentDlnaKt.sendCurrentPlaybackToDlna(playerFragment, selectedDlnaDevice, url, map, false);
        }
    }

    public static final void setupAnimationPlayer(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        int iIntValue = playerFragment.getActiveAnimationFiles$app_release().get(playerFragment.getCurrentMp4Index() % playerFragment.getActiveAnimationFiles$app_release().size()).intValue();
        playerFragment.getAnimationPlayer$app_release().setMediaItem(MediaItem.fromUri(Uri.parse("android.resource://" + playerFragment.requireContext().getPackageName() + "/" + iIntValue)));
        playerFragment.getAnimationPlayer$app_release().prepare();
        playerFragment.getAnimationPlayer$app_release().setPlayWhenReady(true);
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentSetupKt$setupPlayerListener$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: PlayerFragmentSetup.kt */
    @Metadata(d1 = {"\u00007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0002\b\u0005*\u0001\u0000\b\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\bH\u0016J\u0010\u0010\t\u001a\u00020\u00032\u0006\u0010\n\u001a\u00020\u000bH\u0016J\u0018\u0010\f\u001a\u00020\u00032\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010H\u0016J\u0010\u0010\u0011\u001a\u00020\u00032\u0006\u0010\u0012\u001a\u00020\u000eH\u0016J\u0010\u0010\u0013\u001a\u00020\u00032\u0006\u0010\u0014\u001a\u00020\u0010H\u0016¨\u0006\u0015"}, d2 = {"com/gunes/tv/PlayerFragmentSetupKt$setupPlayerListener$1", "Landroidx/media3/common/Player$Listener;", "onTracksChanged", "", "tracks", "Landroidx/media3/common/Tracks;", "onVideoSizeChanged", "videoSize", "Landroidx/media3/common/VideoSize;", "onPlayerError", "error", "Landroidx/media3/common/PlaybackException;", "onPlayWhenReadyChanged", "playWhenReady", "", "reason", "", "onIsPlayingChanged", "isPlaying", "onPlaybackStateChanged", "playbackState", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class C06511 implements Player.Listener {
        final /* synthetic */ PlayerFragment $this_setupPlayerListener;

        C06511(PlayerFragment playerFragment) {
            this.$this_setupPlayerListener = playerFragment;
        }

        @Override // androidx.media3.common.Player.Listener
        public void onTracksChanged(Tracks tracks) {
            Context context;
            Intrinsics.checkNotNullParameter(tracks, "tracks");
            PlayerView playerView$app_release = this.$this_setupPlayerListener.getPlayerView$app_release();
            final PlayerFragment playerFragment = this.$this_setupPlayerListener;
            playerView$app_release.post(new Runnable() { // from class: com.gunes.tv.PlayerFragmentSetupKt$setupPlayerListener$1$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    PlayerFragmentSetupKt.C06511.onTracksChanged$lambda$0(playerFragment);
                }
            });
            PlayerFragmentSetupKt.saveCurrentAudioTrackSelection(this.$this_setupPlayerListener, tracks);
            Context context2 = this.$this_setupPlayerListener.getContext();
            if (context2 != null) {
                PlayerFragment playerFragment2 = this.$this_setupPlayerListener;
                if (!playerFragment2.getIsRadioMode()) {
                    Format videoFormat = playerFragment2.getPlayer$app_release().getVideoFormat();
                    GunesVisionProEngine.INSTANCE.onStreamMetadataChanged(context2, playerFragment2.getPlayer$app_release(), videoFormat != null ? videoFormat.width : 0, videoFormat != null ? videoFormat.height : 0, videoFormat != null ? videoFormat.frameRate : 0.0f, playerFragment2.getActivity());
                }
            }
            ImmutableList<Tracks.Group> groups = tracks.getGroups();
            Intrinsics.checkNotNullExpressionValue(groups, "getGroups(...)");
            ImmutableList<Tracks.Group> immutableList = groups;
            if (!(immutableList instanceof Collection) || !immutableList.isEmpty()) {
                for (Tracks.Group group : immutableList) {
                    if (group.getType() == 3 && group.isSupported()) {
                        Iterable iterableUntil = RangesKt.until(0, group.getMediaTrackGroup().length);
                        if (!(iterableUntil instanceof Collection) || !((Collection) iterableUntil).isEmpty()) {
                            Iterator it = iterableUntil.iterator();
                            while (it.hasNext()) {
                                if (group.isTrackSelected(((IntIterator) it).nextInt())) {
                                    return;
                                }
                            }
                        }
                    }
                }
            }
            if (!this.$this_setupPlayerListener.isSubtitleManagerInitialized$app_release() || this.$this_setupPlayerListener.getSubtitleManager$app_release().isExternalSubtitleActive() || (context = this.$this_setupPlayerListener.getContext()) == null || !SubtitleManager.INSTANCE.isSubtitleEnabledPreference$app_release(context)) {
                return;
            }
            PlayerFragmentSetupKt.applySavedOrPreferredSubtitles(this.$this_setupPlayerListener);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onTracksChanged$lambda$0(PlayerFragment playerFragment) {
            PlayerFragmentUIKt.forceSubtitleButtonVisibility(playerFragment);
            PlayerFragmentUIKt.updateOverlayVisibility(playerFragment, playerFragment.getIsControllerVisible());
            PlayerFragmentUIKt.updateMediaInfoOverlay(playerFragment);
            View btnQuality = playerFragment.getBtnQuality();
            if (btnQuality != null) {
                btnQuality.setVisibility((playerFragment.getIsControllerVisible() && PlayerFragmentUIKt.shouldShowQualityButton(playerFragment)) ? 0 : 8);
            }
        }

        /* JADX WARN: Code duplicated, block: B:14:0x0041  */
        /* JADX WARN: Code duplicated, block: B:21:0x005c  */
        @Override // androidx.media3.common.Player.Listener
        public void onVideoSizeChanged(VideoSize videoSize) {
            int iIntValue;
            int iIntValue2;
            Intrinsics.checkNotNullParameter(videoSize, "videoSize");
            Context context = this.$this_setupPlayerListener.getContext();
            if (context != null) {
                PlayerFragment playerFragment = this.$this_setupPlayerListener;
                if (!playerFragment.getIsRadioMode()) {
                    Format videoFormat = playerFragment.getPlayer$app_release().getVideoFormat();
                    GunesVisionProEngine gunesVisionProEngine = GunesVisionProEngine.INSTANCE;
                    ExoPlayer player$app_release = playerFragment.getPlayer$app_release();
                    if (videoFormat != null) {
                        Integer numValueOf = Integer.valueOf(videoFormat.width);
                        if (numValueOf.intValue() <= 0) {
                            numValueOf = null;
                        }
                        if (numValueOf != null) {
                            iIntValue = numValueOf.intValue();
                        } else {
                            iIntValue = videoSize.width;
                        }
                    } else {
                        iIntValue = videoSize.width;
                    }
                    if (videoFormat != null) {
                        Integer numValueOf2 = Integer.valueOf(videoFormat.height);
                        Integer num = numValueOf2.intValue() > 0 ? numValueOf2 : null;
                        if (num != null) {
                            iIntValue2 = num.intValue();
                        } else {
                            iIntValue2 = videoSize.height;
                        }
                    } else {
                        iIntValue2 = videoSize.height;
                    }
                    gunesVisionProEngine.onStreamMetadataChanged(context, player$app_release, iIntValue, iIntValue2, videoFormat != null ? videoFormat.frameRate : 0.0f, playerFragment.getActivity());
                }
            }
            PlayerView playerView$app_release = this.$this_setupPlayerListener.getPlayerView$app_release();
            final PlayerFragment playerFragment2 = this.$this_setupPlayerListener;
            playerView$app_release.post(new Runnable() { // from class: com.gunes.tv.PlayerFragmentSetupKt$setupPlayerListener$1$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    PlayerFragmentSetupKt.C06511.onVideoSizeChanged$lambda$5(playerFragment2);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onVideoSizeChanged$lambda$5(PlayerFragment playerFragment) {
            PlayerFragmentUIKt.updateOsdBadges(playerFragment);
            PlayerFragmentUIKt.updateVisionProButtonUI(playerFragment);
            PlayerFragmentUIKt.updateMediaInfoOverlay(playerFragment);
        }

        @Override // androidx.media3.common.Player.Listener
        public void onPlayerError(PlaybackException error) {
            View view;
            Intrinsics.checkNotNullParameter(error, "error");
            if (this.$this_setupPlayerListener.getContext() == null) {
                return;
            }
            ProgressBar loadingProgressBar = this.$this_setupPlayerListener.getLoadingProgressBar();
            if (loadingProgressBar != null) {
                loadingProgressBar.setVisibility(8);
            }
            PlayerFragmentUIKt.hideZapOverlay(this.$this_setupPlayerListener);
            Context context = this.$this_setupPlayerListener.getContext();
            if (context != null) {
                PlayerFragment playerFragment = this.$this_setupPlayerListener;
                if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && VpnHelperKt.isTvDevice(context) && !playerFragment.getIsControllerVisible() && (view = this.$this_setupPlayerListener.getView()) != null) {
                    view.requestFocus();
                }
            }
            if (PlayerFragmentSetupKt.maybeRecoverFromBehindLiveWindow(this.$this_setupPlayerListener, error) || PlayerFragmentIframeKt.maybeRefreshExpiredIframeTokenAfterPlaybackError(this.$this_setupPlayerListener, error) || PlayerFragmentSetupKt.maybeRefreshMediaHubMxResolvedUrlAfterPlaybackError(this.$this_setupPlayerListener, error) || PlayerFragmentSetupKt.maybeRecoverFromTransientHttpPlaybackError(this.$this_setupPlayerListener, error)) {
                return;
            }
            if (PlayerFragmentChannelsKt.tryNextBackupSource(this.$this_setupPlayerListener, "player_error_" + error.getErrorCodeName())) {
                return;
            }
            Throwable cause = error.getCause();
            if ((cause instanceof ParserException) || (cause instanceof UnrecognizedInputFormatException)) {
                if (PlayerFragmentSetupKt.attemptDetectedFormatRecovery(this.$this_setupPlayerListener) || PlayerFragmentSetupKt.tryNextKnownFormat(this.$this_setupPlayerListener)) {
                    return;
                }
                Log.w(this.$this_setupPlayerListener.getTAG_PLAYER(), "Tum formatlar denendi (" + this.$this_setupPlayerListener.getTriedFormats$app_release() + "), ExoPlayer varsayilan hata akisina donuluyor");
            }
            if (PlayerFragmentSetupKt.maybeFallbackToBrowserSnifferAfterPlaybackError(this.$this_setupPlayerListener, error)) {
                return;
            }
            if (this.$this_setupPlayerListener.getWebPageUrl() != null) {
                PlayerFragmentSetupKt.showWebStreamExpiredDialog(this.$this_setupPlayerListener);
            } else {
                PlayerFragmentSetupKt.scheduleLivePlaybackRestart$default(this.$this_setupPlayerListener, "player_error", false, 2, null);
            }
        }

        @Override // androidx.media3.common.Player.Listener
        public void onPlayWhenReadyChanged(boolean playWhenReady, int reason) {
            if (this.$this_setupPlayerListener.getIsRadioMode() && this.$this_setupPlayerListener.isAnimationPlayerInitialized$app_release()) {
                this.$this_setupPlayerListener.getAnimationPlayer$app_release().setPlayWhenReady(playWhenReady);
            }
        }

        @Override // androidx.media3.common.Player.Listener
        public void onIsPlayingChanged(boolean isPlaying) {
            if (isPlaying) {
                return;
            }
            PlayerFragmentNextEpisodeKt.maybeHandleEpisodeCompletion(this.$this_setupPlayerListener, false);
        }

        @Override // androidx.media3.common.Player.Listener
        public void onPlaybackStateChanged(int playbackState) {
            int i;
            ProgressBar loadingProgressBar;
            PlayerFragment playerFragment;
            String playUrl;
            boolean z;
            Context context;
            if (!Intrinsics.areEqual(this.$this_setupPlayerListener.getPlaybackMode(), "live") || this.$this_setupPlayerListener.getIsRadioMode()) {
                i = playbackState;
            } else {
                i = playbackState;
                LiveStreamQualityMonitor.onPlaybackStateChanged$default(this.$this_setupPlayerListener.getLiveStreamQualityMonitor(), i, this.$this_setupPlayerListener.getPlayer$app_release().isPlaying(), 0L, 4, null);
            }
            if (i == 1) {
                this.$this_setupPlayerListener.setLiveBufferingStartedAtMs$app_release(0L);
                ProgressBar loadingProgressBar2 = this.$this_setupPlayerListener.getLoadingProgressBar();
                if (loadingProgressBar2 != null) {
                    loadingProgressBar2.setVisibility(0);
                }
                PlayerFragmentSetupKt.scheduleLivePlaybackRestart$default(this.$this_setupPlayerListener, "state_idle", false, 2, null);
                return;
            }
            if (i == 2) {
                if (Intrinsics.areEqual(this.$this_setupPlayerListener.getPlaybackMode(), "live") && (this.$this_setupPlayerListener.getIsSpeedBoostActive() || this.$this_setupPlayerListener.getCurrentPlaybackSpeed() > 1.05f)) {
                    PlayerFragmentUIKt.cancelPendingLiveSpeedBoostBufferingCheck(this.$this_setupPlayerListener);
                    final PlayerFragment playerFragment2 = this.$this_setupPlayerListener;
                    Runnable runnable = new Runnable() { // from class: com.gunes.tv.PlayerFragmentSetupKt$setupPlayerListener$1$$ExternalSyntheticLambda2
                        @Override // java.lang.Runnable
                        public final void run() {
                            PlayerFragmentSetupKt.C06511.onPlaybackStateChanged$lambda$7(playerFragment2);
                        }
                    };
                    this.$this_setupPlayerListener.setLiveSpeedBoostBufferingRunnable$app_release(runnable);
                    this.$this_setupPlayerListener.getPlaybackUpdateHandler().postDelayed(runnable, 800L);
                }
                if (this.$this_setupPlayerListener.getLiveBufferingStartedAtMs() == 0) {
                    this.$this_setupPlayerListener.setLiveBufferingStartedAtMs$app_release(SystemClock.elapsedRealtime());
                }
                if (!this.$this_setupPlayerListener.getIsInPictureInPictureModeCompat() && (loadingProgressBar = this.$this_setupPlayerListener.getLoadingProgressBar()) != null) {
                    loadingProgressBar.setVisibility(0);
                }
                PlayerFragmentSetupKt.scheduleLivePlaybackRestart(this.$this_setupPlayerListener, "buffering_stall", true);
                return;
            }
            if (i != 3) {
                if (i != 4) {
                    return;
                }
                this.$this_setupPlayerListener.setLiveBufferingStartedAtMs$app_release(0L);
                ProgressBar loadingProgressBar3 = this.$this_setupPlayerListener.getLoadingProgressBar();
                if (loadingProgressBar3 != null) {
                    loadingProgressBar3.setVisibility(8);
                }
                PlayerFragmentUIKt.hideZapOverlay(this.$this_setupPlayerListener);
                this.$this_setupPlayerListener.getTriedFormats$app_release().clear();
                PlayerFragmentSetupKt.scheduleLivePlaybackRestart$default(this.$this_setupPlayerListener, "state_ended", false, 2, null);
                PlayerFragmentNextEpisodeKt.maybeHandleEpisodeCompletion(this.$this_setupPlayerListener, true);
                return;
            }
            PlayerFragmentUIKt.cancelPendingLiveSpeedBoostBufferingCheck(this.$this_setupPlayerListener);
            PlayerFragmentSetupKt.cancelFastInitialStallWatchdog(this.$this_setupPlayerListener);
            PlayerFragmentSetupKt.cancelPendingLivePlaybackRestart(this.$this_setupPlayerListener, true, true);
            PlayerFragmentSetupKt.cancelPendingTransientHttpPlaybackRetry(this.$this_setupPlayerListener, true);
            ChannelStreamHealthManager channelStreamHealthManager = ChannelStreamHealthManager.INSTANCE;
            Channel currentChannel = this.$this_setupPlayerListener.getCurrentChannel();
            channelStreamHealthManager.cancelActiveRace(currentChannel != null ? currentChannel.getId() : null);
            ProgressBar loadingProgressBar4 = this.$this_setupPlayerListener.getLoadingProgressBar();
            if (loadingProgressBar4 != null) {
                loadingProgressBar4.setVisibility(8);
            }
            PlayerFragmentUIKt.hideZapOverlay(this.$this_setupPlayerListener);
            PlayerFragmentUIKt.showStreamStabilityBriefly(this.$this_setupPlayerListener);
            this.$this_setupPlayerListener.getTriedFormats$app_release().clear();
            if (Intrinsics.areEqual(this.$this_setupPlayerListener.getPlaybackMode(), "live") && !this.$this_setupPlayerListener.getIsRadioMode()) {
                PlayerFragmentSetupKt.startLiveQualityMonitorTicker(this.$this_setupPlayerListener);
                if (this.$this_setupPlayerListener.getIsFirstTimeReady()) {
                    PlayerFragmentChannelsKt.schedulePostTuneBackupAudit(this.$this_setupPlayerListener);
                }
                PlayerFragmentUIKt.updateStreamSourceButtonUI(this.$this_setupPlayerListener);
            } else if (Intrinsics.areEqual(this.$this_setupPlayerListener.getPlaybackMode(), "live")) {
                this.$this_setupPlayerListener.setBehindLiveWindowRecoveryAttempts$app_release(0);
                Channel currentChannel2 = this.$this_setupPlayerListener.getCurrentChannel();
                if (currentChannel2 != null && (playUrl = (playerFragment = this.$this_setupPlayerListener).getPlayUrl()) != null) {
                    if (StringsKt.isBlank(playUrl)) {
                        playUrl = null;
                    }
                    if (playUrl != null) {
                        ChannelStreamHealthManager channelStreamHealthManager2 = ChannelStreamHealthManager.INSTANCE;
                        Context context2 = playerFragment.getContext();
                        PlayerViewModel playerViewModel = playerFragment.getPlayerViewModel();
                        channelStreamHealthManager2.markPlaybackSuccess(context2, playerViewModel != null ? playerViewModel.getProviderId() : null, currentChannel2, playUrl);
                    }
                }
                PlayerFragmentUIKt.updateStreamSourceButtonUI(this.$this_setupPlayerListener);
            } else {
                this.$this_setupPlayerListener.setBehindLiveWindowRecoveryAttempts$app_release(0);
            }
            PlayerFragmentSetupKt.notifyAdCounterPlaybackReady(this.$this_setupPlayerListener);
            PlayerFragmentUIKt.updateMediaInfoOverlay(this.$this_setupPlayerListener);
            if (Intrinsics.areEqual(this.$this_setupPlayerListener.getPlaybackMode(), "live") && this.$this_setupPlayerListener.getIsChannelListUserActive() && (context = this.$this_setupPlayerListener.getContext()) != null && VpnHelperKt.isTvDevice(context)) {
                PlayerFragmentUIKt.restoreChannelListFocusIfNeeded(this.$this_setupPlayerListener);
                PlayerFragmentUIKt.scheduleChannelListAutoHide(this.$this_setupPlayerListener);
            } else if (Intrinsics.areEqual(this.$this_setupPlayerListener.getPlaybackMode(), "live") && this.$this_setupPlayerListener.getIsChannelListUserActive()) {
                PlayerFragmentUIKt.scheduleChannelListAutoHide(this.$this_setupPlayerListener);
            }
            if ((Intrinsics.areEqual(this.$this_setupPlayerListener.getPlaybackMode(), "vod") || Intrinsics.areEqual(this.$this_setupPlayerListener.getPlaybackMode(), "direct") || Intrinsics.areEqual(this.$this_setupPlayerListener.getPlaybackMode(), "iframe")) && this.$this_setupPlayerListener.getVodStartPositionMs() > 0) {
                Log.d(this.$this_setupPlayerListener.getTAG_PLAYER(), "Resume seek tamamlandı, bekleyen pozisyon temizleniyor");
                this.$this_setupPlayerListener.setVodStartPositionMs$app_release(0L);
            }
            this.$this_setupPlayerListener.setHandledEpisodeCompletionStreamId$app_release(null);
            PlayerFragmentNextEpisodeKt.cancelNextEpisodeCountdown(this.$this_setupPlayerListener);
            PlayerFragmentSetupKt.applySavedOrPreferredAudioLanguage(this.$this_setupPlayerListener);
            ImmutableList<Tracks.Group> groups = this.$this_setupPlayerListener.getPlayer$app_release().getCurrentTracks().getGroups();
            Intrinsics.checkNotNullExpressionValue(groups, "getGroups(...)");
            ImmutableList<Tracks.Group> immutableList = groups;
            if (!(immutableList instanceof Collection) || !immutableList.isEmpty()) {
                Iterator<Tracks.Group> it = immutableList.iterator();
                loop0: while (true) {
                    if (!it.hasNext()) {
                        z = false;
                        break;
                    }
                    Tracks.Group next = it.next();
                    if (next.getType() == 3 && next.isSupported()) {
                        Iterable iterableUntil = RangesKt.until(0, next.getMediaTrackGroup().length);
                        if (!(iterableUntil instanceof Collection) || !((Collection) iterableUntil).isEmpty()) {
                            Iterator it2 = iterableUntil.iterator();
                            while (it2.hasNext()) {
                                if (next.isTrackSelected(((IntIterator) it2).nextInt())) {
                                    z = true;
                                    break loop0;
                                }
                            }
                        }
                    }
                }
            } else {
                z = false;
                break;
            }
            boolean z2 = this.$this_setupPlayerListener.isSubtitleManagerInitialized$app_release() && this.$this_setupPlayerListener.getSubtitleManager$app_release().isExternalSubtitleActive();
            if (this.$this_setupPlayerListener.getIsFirstTimeReady() || (!z2 && !z)) {
                PlayerFragmentSetupKt.applySavedOrPreferredSubtitles(this.$this_setupPlayerListener);
            }
            if (Intrinsics.areEqual(this.$this_setupPlayerListener.getPlaybackMode(), "live")) {
                if (this.$this_setupPlayerListener.getIsFirstTimeReady() && !this.$this_setupPlayerListener.getIsSpeedBoostActive()) {
                    PlayerFragmentUIKt.applyPlaybackSpeed(this.$this_setupPlayerListener, 1.0f, false);
                }
            } else if (!this.$this_setupPlayerListener.getIsRadioMode()) {
                Context context3 = this.$this_setupPlayerListener.getContext();
                PlayerFragmentUIKt.applyPlaybackSpeed(this.$this_setupPlayerListener, context3 != null ? PlayerSettingsManager.INSTANCE.getPlaybackSpeed(context3) : this.$this_setupPlayerListener.getCurrentPlaybackSpeed(), false);
            }
            PlayerFragmentSetupKt.rememberResolvedPlaybackFormat(this.$this_setupPlayerListener);
            if (this.$this_setupPlayerListener.getIsFirstTimeReady()) {
                if (this.$this_setupPlayerListener.getIsRadioMode()) {
                    this.$this_setupPlayerListener.getAnimationPlayerView$app_release().showController();
                    this.$this_setupPlayerListener.setControllerVisible$app_release(true);
                    PlayerFragmentUIKt.updateOverlayVisibility(this.$this_setupPlayerListener, true);
                    PlayerFragmentUIKt.postFocusPlayPause(this.$this_setupPlayerListener);
                } else {
                    PlayerFragmentUIKt.hideControls(this.$this_setupPlayerListener);
                }
                this.$this_setupPlayerListener.setFirstTimeReady$app_release(false);
                if (this.$this_setupPlayerListener.getIsRadioMode()) {
                    return;
                }
                PlayerFragmentChannelsKt.tryLoadThumbnailTrack(this.$this_setupPlayerListener);
                SeekThumbnailProvider seekThumbnailProvider = this.$this_setupPlayerListener.getSeekThumbnailProvider();
                if (seekThumbnailProvider != null) {
                    seekThumbnailProvider.schedulePreWarm(this.$this_setupPlayerListener.getPlayer$app_release().getCurrentPosition());
                }
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void onPlaybackStateChanged$lambda$7(PlayerFragment playerFragment) {
            playerFragment.setLiveSpeedBoostBufferingRunnable$app_release(null);
            if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && playerFragment.getPlayer$app_release().getPlaybackState() == 2) {
                if (playerFragment.getIsSpeedBoostActive()) {
                    PlayerFragmentUIKt.stopSpeedBoost(playerFragment);
                    PlayerFragmentUIKt.showLiveEdgeReachedPill(playerFragment);
                } else if (playerFragment.getCurrentPlaybackSpeed() > 1.05f) {
                    PlayerFragmentUIKt.applyPlaybackSpeed(playerFragment, 1.0f, false);
                    PlayerFragmentUIKt.showLiveEdgeReachedPill(playerFragment);
                }
            }
        }
    }

    public static final void setupPlayerListener(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        playerFragment.getPlayer$app_release().addListener(new C06511(playerFragment));
        playerFragment.getPlayer$app_release().addAnalyticsListener(new AnalyticsListener() { // from class: com.gunes.tv.PlayerFragmentSetupKt.setupPlayerListener.2
            @Override // androidx.media3.exoplayer.analytics.AnalyticsListener
            public void onAudioSinkError(AnalyticsListener.EventTime eventTime, Exception audioSinkError) {
                Intrinsics.checkNotNullParameter(eventTime, "eventTime");
                Intrinsics.checkNotNullParameter(audioSinkError, "audioSinkError");
                PlayerFragmentSetupKt.handleLiveAudioSinkError(playerFragment, audioSinkError);
            }
        });
        if (playerFragment.isAnimationPlayerInitialized$app_release()) {
            playerFragment.getAnimationPlayer$app_release().addListener(new Player.Listener() { // from class: com.gunes.tv.PlayerFragmentSetupKt.setupPlayerListener.3
                @Override // androidx.media3.common.Player.Listener
                public void onPlaybackStateChanged(int playbackState) {
                    if (playbackState == 4) {
                        PlayerFragment playerFragment2 = playerFragment;
                        playerFragment2.setCurrentMp4Index$app_release((playerFragment2.getCurrentMp4Index() + 1) % playerFragment.getActiveAnimationFiles$app_release().size());
                        playerFragment.getAnimationPlayer$app_release().setMediaItem(MediaItem.fromUri(Uri.parse("android.resource://" + playerFragment.requireContext().getPackageName() + "/" + playerFragment.getActiveAnimationFiles$app_release().get(playerFragment.getCurrentMp4Index()))));
                        playerFragment.getAnimationPlayer$app_release().prepare();
                        playerFragment.getAnimationPlayer$app_release().setPlayWhenReady(true);
                        playerFragment.getAnimationPlayerView$app_release().setPlayer(playerFragment.getAnimationPlayer$app_release());
                    }
                }

                @Override // androidx.media3.common.Player.Listener
                public void onPlayWhenReadyChanged(boolean playWhenReady, int reason) {
                    playerFragment.getPlayer$app_release().setPlayWhenReady(playWhenReady);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void notifyAdCounterPlaybackReady(PlayerFragment playerFragment) {
        if (shouldCountAdForCurrentPlayback(playerFragment)) {
            long activePlaybackRequestId = playerFragment.getActivePlaybackRequestId();
            if (activePlaybackRequestId > 0 && playerFragment.getAdCountedPlaybackRequestId() != activePlaybackRequestId) {
                playerFragment.setAdCountedPlaybackRequestId$app_release(activePlaybackRequestId);
                FragmentActivity activity = playerFragment.getActivity();
                MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
                if (mainActivity != null) {
                    MainActivityAdsKt.onChannelPlayed(mainActivity);
                }
            }
        }
    }

    private static final boolean shouldCountAdForCurrentPlayback(PlayerFragment playerFragment) {
        return Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") || Intrinsics.areEqual(playerFragment.getPlaybackMode(), "vod") || Intrinsics.areEqual(playerFragment.getPlaybackMode(), "direct") || Intrinsics.areEqual(playerFragment.getPlaybackMode(), "iframe");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String buildMediaHubMxResolverCacheKey(PlayerFragment playerFragment, String str) {
        PlayerViewModel playerViewModel = playerFragment.getPlayerViewModel();
        String providerId = playerViewModel != null ? playerViewModel.getProviderId() : null;
        Channel currentChannel = playerFragment.getCurrentChannel();
        return KoolResolverKt.buildMediaHubMxResolverCacheKey(providerId, currentChannel != null ? currentChannel.getId() : null, str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean maybeRefreshMediaHubMxResolvedUrlAfterPlaybackError(PlayerFragment playerFragment, PlaybackException playbackException) {
        Object objM11376constructorimpl;
        if (!Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") || !playerFragment.isAdded() || playerFragment.getView() == null || !playerFragment.isPlayerInitialized$app_release() || !isMediaHubMxResolvedUrlRefreshError(playerFragment, playbackException)) {
            return false;
        }
        String activeMediaHubMxSourceUrl = playerFragment.getActiveMediaHubMxSourceUrl();
        if (activeMediaHubMxSourceUrl == null) {
            activeMediaHubMxSourceUrl = playerFragment.getPlayUrl();
            if (activeMediaHubMxSourceUrl == null || !KoolResolverKt.isMediaHubMxUrl(activeMediaHubMxSourceUrl)) {
                activeMediaHubMxSourceUrl = null;
            }
            if (activeMediaHubMxSourceUrl == null) {
                return false;
            }
        }
        String str = activeMediaHubMxSourceUrl;
        String activeMediaHubMxResolverCacheKey = playerFragment.getActiveMediaHubMxResolverCacheKey();
        if (activeMediaHubMxResolverCacheKey == null) {
            activeMediaHubMxResolverCacheKey = buildMediaHubMxResolverCacheKey(playerFragment, str);
        }
        KoolResolverKt.invalidateResolvedKoolUrl(str, activeMediaHubMxResolverCacheKey, "playback_error");
        if (!playerFragment.getActiveMediaHubMxResolvedFromCache()) {
            Log.w(playerFragment.getTAG_PLAYER(), "MediaHubMX taze resolved URL hata verdi, cache temizlendi; mevcut restart akisi devam edecek: " + str);
            return false;
        }
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        if (Intrinsics.areEqual(playerFragment.getLastMediaHubMxResolverRecoveryKey(), activeMediaHubMxResolverCacheKey) && jElapsedRealtime - playerFragment.getLastMediaHubMxResolverRecoveryAtMs() < 20000) {
            Log.w(playerFragment.getTAG_PLAYER(), "MediaHubMX cache refresh cooldown aktif, varsayilan hata akisina donuluyor: " + str);
            return false;
        }
        playerFragment.setLastMediaHubMxResolverRecoveryKey$app_release(activeMediaHubMxResolverCacheKey);
        playerFragment.setLastMediaHubMxResolverRecoveryAtMs$app_release(jElapsedRealtime);
        Log.w(playerFragment.getTAG_PLAYER(), "MediaHubMX cached resolved URL hata verdi; cache temizlenip yeniden resolve ediliyor: " + str);
        playerFragment.getTriedFormats$app_release().clear();
        playerFragment.setBehindLiveWindowRecoveryAttempts$app_release(0);
        PlayerFragment.invalidatePlaybackRequests$app_release$default(playerFragment, false, 1, null);
        ProgressBar loadingProgressBar = playerFragment.getLoadingProgressBar();
        if (loadingProgressBar != null) {
            loadingProgressBar.setVisibility(0);
        }
        PlayerFragmentUIKt.hideZapOverlay(playerFragment);
        try {
            Result.Companion companion = Result.INSTANCE;
            playerFragment.getPlayer$app_release().stop();
            objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.w(playerFragment.getTAG_PLAYER(), "MediaHubMX cache refresh oncesi player stop hatasi", thM11379exceptionOrNullimpl);
        }
        playerFragment.setFirstTimeReady$app_release(true);
        setupPlayer$default(playerFragment, str, null, null, 6, null);
        return true;
    }

    private static final boolean isMediaHubMxResolvedUrlRefreshError(PlayerFragment playerFragment, PlaybackException playbackException) {
        if (PlayerFragmentVodPlaybackKt.isHttpRateLimitedError(playerFragment, playbackException)) {
            return false;
        }
        Throwable cause = playbackException.getCause();
        if ((cause instanceof ParserException) || (cause instanceof UnrecognizedInputFormatException)) {
            return true;
        }
        for (int i : MEDIAHUBMX_CACHE_REFRESH_HTTP_CODES) {
            if (PlayerFragmentVodPlaybackKt.hasHttpResponseCodeError(playerFragment, playbackException, i)) {
                return true;
            }
        }
        return false;
    }

    public static final void cancelFastInitialStallWatchdog(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Runnable fastInitialStallWatchdogRunnable = playerFragment.getFastInitialStallWatchdogRunnable();
        if (fastInitialStallWatchdogRunnable != null) {
            playerFragment.getPlaybackUpdateHandler().removeCallbacks(fastInitialStallWatchdogRunnable);
        }
        playerFragment.setFastInitialStallWatchdogRunnable$app_release(null);
        playerFragment.setInitialStallWatchdogStartedAtMs$app_release(0L);
    }

    public static final void scheduleFastInitialStallWatchdog(final PlayerFragment playerFragment) {
        final Channel currentChannel;
        final String playUrl;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        cancelFastInitialStallWatchdog(playerFragment);
        if (!Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") || playerFragment.getIsRadioMode() || (currentChannel = playerFragment.getCurrentChannel()) == null || (playUrl = playerFragment.getPlayUrl()) == null) {
            return;
        }
        if (MainActivityKt.allStreamSources(currentChannel).size() <= 1) {
            String activeResolvedPlaybackUrl = playerFragment.getActiveResolvedPlaybackUrl();
            if (activeResolvedPlaybackUrl == null) {
                activeResolvedPlaybackUrl = playUrl;
            }
            if (!canTryAlternateLiveTransport(playUrl, activeResolvedPlaybackUrl)) {
                return;
            }
        }
        final long activePlaybackRequestId = playerFragment.getActivePlaybackRequestId();
        playerFragment.setInitialStallWatchdogStartedAtMs$app_release(SystemClock.elapsedRealtime());
        Runnable runnable = new Runnable() { // from class: com.gunes.tv.PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1
            @Override // java.lang.Runnable
            public void run() {
                playerFragment.setFastInitialStallWatchdogRunnable$app_release(null);
                if (PlayerFragmentSetupKt.shouldAutoRestartLivePlayback(playerFragment) && playerFragment.getActivePlaybackRequestId() == activePlaybackRequestId && Intrinsics.areEqual(playerFragment.getPlayUrl(), playUrl) && playerFragment.getIsFirstTimeReady() && playerFragment.getPlayer$app_release().getPlaybackState() != 3 && !playerFragment.getPlayer$app_release().isPlaying()) {
                    PlaybackNetworkTracker.Snapshot snapshot = PlaybackNetworkTracker.INSTANCE.snapshot(activePlaybackRequestId);
                    long jElapsedRealtime = SystemClock.elapsedRealtime();
                    long initialStallWatchdogStartedAtMs = playerFragment.getInitialStallWatchdogStartedAtMs() > 0 ? jElapsedRealtime - playerFragment.getInitialStallWatchdogStartedAtMs() : 4200L;
                    long jMax = Math.max(snapshot != null ? snapshot.getLastAnyByteAtMs() : 0L, snapshot != null ? snapshot.getLastSegmentByteAtMs() : 0L);
                    boolean z = jMax > 0 && jElapsedRealtime - jMax < 2500;
                    boolean z2 = playerFragment.getPlayer$app_release().getBufferedPosition() > 0;
                    if ((z || z2) && initialStallWatchdogStartedAtMs < 8500) {
                        PlayerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1 playerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1 = this;
                        playerFragment.setFastInitialStallWatchdogRunnable$app_release(playerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1);
                        playerFragment.getPlaybackUpdateHandler().postDelayed(playerFragmentSetupKt$scheduleFastInitialStallWatchdog$runnable$1, 2200L);
                        return;
                    }
                    Log.w(playerFragment.getTAG_PLAYER(), "⏱️ [" + currentChannel.getName() + "] İlk açılışta zaman aşımı (" + initialStallWatchdogStartedAtMs + "ms), alternatif kaynak/taşıma değerlendiriliyor: " + playUrl);
                    PlayerFragmentChannelsKt.handleInitialStallTimeout(playerFragment, playUrl);
                }
            }
        };
        playerFragment.setFastInitialStallWatchdogRunnable$app_release(runnable);
        playerFragment.getPlaybackUpdateHandler().postDelayed(runnable, FAST_INITIAL_STALL_BACKUP_SWITCH_MS);
    }

    public static final void startLiveQualityMonitorTicker(final PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        stopLiveQualityMonitorTicker(playerFragment);
        if (!Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") || playerFragment.getIsRadioMode()) {
            return;
        }
        Runnable runnable = new Runnable() { // from class: com.gunes.tv.PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1

            /* JADX INFO: compiled from: PlayerFragmentSetup.kt */
            @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
            public static final /* synthetic */ class WhenMappings {
                public static final /* synthetic */ int[] $EnumSwitchMapping$0;

                static {
                    int[] iArr = new int[QualityVerdict.values().length];
                    try {
                        iArr[QualityVerdict.SEVERE_STALL.ordinal()] = 1;
                    } catch (NoSuchFieldError unused) {
                    }
                    try {
                        iArr[QualityVerdict.MILD_DEGRADATION.ordinal()] = 2;
                    } catch (NoSuchFieldError unused2) {
                    }
                    try {
                        iArr[QualityVerdict.HEALTHY.ordinal()] = 3;
                    } catch (NoSuchFieldError unused3) {
                    }
                    $EnumSwitchMapping$0 = iArr;
                }
            }

            @Override // java.lang.Runnable
            public void run() {
                FragmentActivity activity;
                String str;
                playerFragment.setLiveQualityMonitorRunnable$app_release(null);
                if (playerFragment.isAdded() && playerFragment.getView() != null && playerFragment.isPlayerInitialized$app_release() && Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && !playerFragment.getIsRadioMode()) {
                    if (!playerFragment.getIsInPictureInPictureModeCompat() && ((activity = playerFragment.getActivity()) == null || !activity.isInPictureInPictureMode())) {
                        Channel currentChannel = playerFragment.getCurrentChannel();
                        String playUrl = playerFragment.getPlayUrl();
                        String string = playUrl != null ? StringsKt.trim((CharSequence) playUrl).toString() : null;
                        if (currentChannel != null && (str = string) != null && !StringsKt.isBlank(str) && LiveStreamQualityMonitor.shouldPromoteAsHealthy$default(playerFragment.getLiveStreamQualityMonitor(), 0L, 1, null)) {
                            ChannelStreamHealthManager channelStreamHealthManager = ChannelStreamHealthManager.INSTANCE;
                            Context context = playerFragment.getContext();
                            PlayerViewModel playerViewModel = playerFragment.getPlayerViewModel();
                            channelStreamHealthManager.markPlaybackSuccess(context, playerViewModel != null ? playerViewModel.getProviderId() : null, currentChannel, string);
                            playerFragment.setBehindLiveWindowRecoveryAttempts$app_release(0);
                            PlayerFragmentUIKt.updateStreamSourceButtonUI(playerFragment);
                        }
                        QualityAssessment qualityAssessmentEvaluate$default = LiveStreamQualityMonitor.evaluate$default(playerFragment.getLiveStreamQualityMonitor(), 0L, 1, null);
                        int i = WhenMappings.$EnumSwitchMapping$0[qualityAssessmentEvaluate$default.getVerdict().ordinal()];
                        if (i == 1) {
                            PlayerFragmentChannelsKt.handleSevereLiveStreamIssue(playerFragment, qualityAssessmentEvaluate$default.getReason());
                        } else if (i == 2) {
                            PlayerFragmentChannelsKt.handleMildLiveStreamDegradation(playerFragment, qualityAssessmentEvaluate$default.getReason());
                        } else if (i != 3) {
                            throw new NoWhenBranchMatchedException();
                        }
                    }
                    PlayerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1 playerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1 = this;
                    playerFragment.setLiveQualityMonitorRunnable$app_release(playerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1);
                    playerFragment.getPlaybackUpdateHandler().postDelayed(playerFragmentSetupKt$startLiveQualityMonitorTicker$runnable$1, 2000L);
                }
            }
        };
        playerFragment.setLiveQualityMonitorRunnable$app_release(runnable);
        playerFragment.getPlaybackUpdateHandler().postDelayed(runnable, 2000L);
    }

    public static final void stopLiveQualityMonitorTicker(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Runnable liveQualityMonitorRunnable = playerFragment.getLiveQualityMonitorRunnable();
        if (liveQualityMonitorRunnable != null) {
            playerFragment.getPlaybackUpdateHandler().removeCallbacks(liveQualityMonitorRunnable);
        }
        playerFragment.setLiveQualityMonitorRunnable$app_release(null);
    }

    public static /* synthetic */ void cancelPendingLivePlaybackRestart$default(PlayerFragment playerFragment, boolean z, boolean z2, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        if ((i & 2) != 0) {
            z2 = false;
        }
        cancelPendingLivePlaybackRestart(playerFragment, z, z2);
    }

    public static final void cancelPendingLivePlaybackRestart(PlayerFragment playerFragment, boolean z, boolean z2) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Runnable livePlaybackRestartRunnable = playerFragment.getLivePlaybackRestartRunnable();
        if (livePlaybackRestartRunnable != null) {
            playerFragment.getPlaybackUpdateHandler().removeCallbacks(livePlaybackRestartRunnable);
        }
        playerFragment.setLivePlaybackRestartRunnable$app_release(null);
        if (z) {
            playerFragment.setLivePlaybackRestartAttempts$app_release(0);
        }
        if (z2) {
            playerFragment.setLiveBufferingStartedAtMs$app_release(0L);
        }
        resetLiveAudioSinkErrorTracking(playerFragment);
    }

    public static /* synthetic */ void scheduleLivePlaybackRestart$default(PlayerFragment playerFragment, String str, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        scheduleLivePlaybackRestart(playerFragment, str, z);
    }

    public static final void scheduleLivePlaybackRestart(final PlayerFragment playerFragment, final String reason, final boolean z) {
        final String playUrl;
        ProgressBar loadingProgressBar;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(reason, "reason");
        if (shouldAutoRestartLivePlayback(playerFragment) && (playUrl = playerFragment.getPlayUrl()) != null) {
            final long activePlaybackRequestId = playerFragment.getActivePlaybackRequestId();
            final long currentPosition = playerFragment.getPlayer$app_release().getCurrentPosition();
            final long bufferedPosition = playerFragment.getPlayer$app_release().getBufferedPosition();
            cancelPendingLivePlaybackRestart$default(playerFragment, false, false, 3, null);
            if (!playerFragment.getIsInPictureInPictureModeCompat() && (loadingProgressBar = playerFragment.getLoadingProgressBar()) != null) {
                loadingProgressBar.setVisibility(0);
            }
            playerFragment.setLivePlaybackRestartRunnable$app_release(new Runnable() { // from class: com.gunes.tv.PlayerFragmentSetupKt$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    PlayerFragmentSetupKt.scheduleLivePlaybackRestart$lambda$0(playerFragment, activePlaybackRequestId, playUrl, z, currentPosition, bufferedPosition, reason);
                }
            });
            Handler playbackUpdateHandler = playerFragment.getPlaybackUpdateHandler();
            Runnable livePlaybackRestartRunnable = playerFragment.getLivePlaybackRestartRunnable();
            Intrinsics.checkNotNull(livePlaybackRestartRunnable);
            playbackUpdateHandler.postDelayed(livePlaybackRestartRunnable, 2000L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void scheduleLivePlaybackRestart$lambda$0(PlayerFragment playerFragment, long j, String str, boolean z, long j2, long j3, String str2) {
        boolean zShouldRestartBufferedPlayback;
        playerFragment.setLivePlaybackRestartRunnable$app_release(null);
        if (shouldAutoRestartLivePlayback(playerFragment) && playerFragment.getActivePlaybackRequestId() == j && Intrinsics.areEqual(playerFragment.getPlayUrl(), str)) {
            int playbackState = playerFragment.getPlayer$app_release().getPlaybackState();
            if (playerFragment.getPlayer$app_release().getPlayerError() != null || playbackState == 1 || playbackState == 4) {
                zShouldRestartBufferedPlayback = true;
            } else {
                zShouldRestartBufferedPlayback = (z && playbackState == 2) ? shouldRestartBufferedPlayback(playerFragment, j, j2, j3) : false;
            }
            if (!zShouldRestartBufferedPlayback) {
                if (z && playbackState == 2 && !playerFragment.getPlayer$app_release().isPlaying()) {
                    scheduleLivePlaybackRestart(playerFragment, str2, true);
                    return;
                }
                return;
            }
            if (PlayerFragmentChannelsKt.tryNextBackupSource(playerFragment, "watchdog_" + str2)) {
                return;
            }
            playerFragment.setLivePlaybackRestartAttempts$app_release(playerFragment.getLivePlaybackRestartAttempts() + 1);
            Log.w(playerFragment.getTAG_PLAYER(), "Canli yayin 2sn watchdog ile yeniden baslatiliyor [" + str2 + "] deneme=" + playerFragment.getLivePlaybackRestartAttempts() + " url=" + str);
            restartLivePlayback(playerFragment);
        }
    }

    public static final boolean shouldAutoRestartLivePlayback(PlayerFragment playerFragment) {
        String playUrl;
        Object objM11376constructorimpl;
        FragmentActivity activity;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && playerFragment.isAdded() && playerFragment.getView() != null && playerFragment.isPlayerInitialized$app_release() && (playUrl = playerFragment.getPlayUrl()) != null && !StringsKt.isBlank(playUrl)) {
            try {
                Result.Companion companion = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(Boolean.valueOf(playerFragment.getPlayerView$app_release().getPlayer() == playerFragment.getPlayer$app_release()));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = false;
            }
            if (((Boolean) objM11376constructorimpl).booleanValue() && !playerFragment.getIsInPictureInPictureModeCompat() && ((activity = playerFragment.getActivity()) == null || !activity.isInPictureInPictureMode())) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void handleLiveAudioSinkError(PlayerFragment playerFragment, Exception exc) {
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && playerFragment.isAdded() && playerFragment.getView() != null && playerFragment.isPlayerInitialized$app_release()) {
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            boolean z = true;
            playerFragment.setLiveAudioSinkErrorBurstCount$app_release((playerFragment.getLastLiveAudioSinkErrorAtMs() <= 0 || jElapsedRealtime - playerFragment.getLastLiveAudioSinkErrorAtMs() > 8000) ? 1 : playerFragment.getLiveAudioSinkErrorBurstCount() + 1);
            playerFragment.setLastLiveAudioSinkErrorAtMs$app_release(jElapsedRealtime);
            boolean z2 = exc instanceof AudioSink.UnexpectedDiscontinuityException;
            int playbackState = playerFragment.getPlayer$app_release().getPlaybackState();
            if (playerFragment.getLiveAudioSinkErrorBurstCount() < 2 || (playbackState != 2 && playbackState != 1 && playerFragment.getPlayer$app_release().isPlaying())) {
                z = false;
            }
            String tag_player = playerFragment.getTAG_PLAYER();
            int liveAudioSinkErrorBurstCount = playerFragment.getLiveAudioSinkErrorBurstCount();
            boolean zIsPlaying = playerFragment.getPlayer$app_release().isPlaying();
            String playUrl = playerFragment.getPlayUrl();
            if (playUrl == null) {
                playUrl = playerFragment.getActiveResolvedPlaybackUrl();
            }
            Log.w(tag_player, "Audio sink sorunu algilandi [burst=" + liveAudioSinkErrorBurstCount + " state=" + playbackState + " playing=" + zIsPlaying + " discontinuity=" + z2 + "] url=" + playUrl, exc);
            if (z2 && playerFragment.getLastAttemptedFormat() == MediaSourceType.PROGRESSIVE) {
                Log.w(playerFragment.getTAG_PLAYER(), "⚠️ Canlı MPEG-TS akışında beklenmeyen zaman damgası (PTS) geriye sıçraması algılandı! Format HLS'e dönüştürülüyor...");
                if (tryNextKnownFormat(playerFragment)) {
                    return;
                }
            }
            if (z) {
                Log.w(playerFragment.getTAG_PLAYER(), "Tekrarlayan audio sink sorunu nedeniyle canli yayin yeniden baslatiliyor");
                restartLivePlayback(playerFragment);
            }
        }
    }

    private static final void resetLiveAudioSinkErrorTracking(PlayerFragment playerFragment) {
        playerFragment.setLastLiveAudioSinkErrorAtMs$app_release(0L);
        playerFragment.setLiveAudioSinkErrorBurstCount$app_release(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean maybeRecoverFromTransientHttpPlaybackError(final PlayerFragment playerFragment, PlaybackException playbackException) {
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") || !PlayerFragmentVodPlaybackKt.isHttpRateLimitedError(playerFragment, playbackException) || !playerFragment.isAdded() || playerFragment.getView() == null || !playerFragment.isPlayerInitialized$app_release()) {
            return false;
        }
        String activeResolvedPlaybackUrl = playerFragment.getActiveResolvedPlaybackUrl();
        if (activeResolvedPlaybackUrl == null && (activeResolvedPlaybackUrl = playerFragment.getPlayUrl()) == null) {
            return false;
        }
        final String str = activeResolvedPlaybackUrl;
        if (playerFragment.getTransientHttpPlaybackRetryAttempts() >= 3) {
            Log.w(playerFragment.getTAG_PLAYER(), "HTTP 429 oynatma retry limiti asildi, varsayilan hata akisina donuluyor: " + StringsKt.take(str, 160));
            return false;
        }
        playerFragment.setTransientHttpPlaybackRetryAttempts$app_release(playerFragment.getTransientHttpPlaybackRetryAttempts() + 1);
        final int transientHttpPlaybackRetryAttempts = playerFragment.getTransientHttpPlaybackRetryAttempts();
        final long activePlaybackRequestId = playerFragment.getActivePlaybackRequestId();
        final long j = ((long) transientHttpPlaybackRetryAttempts) * 2000;
        Runnable transientHttpPlaybackRetryRunnable = playerFragment.getTransientHttpPlaybackRetryRunnable();
        if (transientHttpPlaybackRetryRunnable != null) {
            playerFragment.getPlaybackUpdateHandler().removeCallbacks(transientHttpPlaybackRetryRunnable);
        }
        ProgressBar loadingProgressBar = playerFragment.getLoadingProgressBar();
        if (loadingProgressBar != null) {
            loadingProgressBar.setVisibility(0);
        }
        playerFragment.getPlayer$app_release().setPlayWhenReady(true);
        playerFragment.setTransientHttpPlaybackRetryRunnable$app_release(new Runnable() { // from class: com.gunes.tv.PlayerFragmentSetupKt$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                PlayerFragmentSetupKt.maybeRecoverFromTransientHttpPlaybackError$lambda$1(playerFragment, activePlaybackRequestId, transientHttpPlaybackRetryAttempts, j, str);
            }
        });
        Handler playbackUpdateHandler = playerFragment.getPlaybackUpdateHandler();
        Runnable transientHttpPlaybackRetryRunnable2 = playerFragment.getTransientHttpPlaybackRetryRunnable();
        Intrinsics.checkNotNull(transientHttpPlaybackRetryRunnable2);
        playbackUpdateHandler.postDelayed(transientHttpPlaybackRetryRunnable2, j);
        Log.w(playerFragment.getTAG_PLAYER(), "HTTP 429 gecici oynatma hatasi alindi, otomatik retry planlandi (deneme=" + transientHttpPlaybackRetryAttempts + "/3, delayMs=" + j + "): " + StringsKt.take(str, 160));
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void maybeRecoverFromTransientHttpPlaybackError$lambda$1(PlayerFragment playerFragment, long j, int i, long j2, String str) {
        Object objM11376constructorimpl;
        playerFragment.setTransientHttpPlaybackRetryRunnable$app_release(null);
        if (playerFragment.isPlaybackRequestActive$app_release(j) && playerFragment.isPlayerInitialized$app_release()) {
            Log.w(playerFragment.getTAG_PLAYER(), "HTTP 429 gecici oynatma hatasi sonrasi player yeniden hazirlaniyor (deneme=" + i + "/3, delayMs=" + j2 + "): " + StringsKt.take(str, 160));
            ProgressBar loadingProgressBar = playerFragment.getLoadingProgressBar();
            if (loadingProgressBar != null) {
                loadingProgressBar.setVisibility(0);
            }
            try {
                Result.Companion companion = Result.INSTANCE;
                playerFragment.getPlayer$app_release().prepare();
                playerFragment.getPlayer$app_release().setPlayWhenReady(true);
                playerFragment.getPlayer$app_release().play();
                objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
            if (thM11379exceptionOrNullimpl != null) {
                Log.w(playerFragment.getTAG_PLAYER(), "HTTP 429 otomatik playback retry basarisiz: " + thM11379exceptionOrNullimpl.getMessage(), thM11379exceptionOrNullimpl);
            }
        }
    }

    static /* synthetic */ void cancelPendingTransientHttpPlaybackRetry$default(PlayerFragment playerFragment, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        cancelPendingTransientHttpPlaybackRetry(playerFragment, z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void cancelPendingTransientHttpPlaybackRetry(PlayerFragment playerFragment, boolean z) {
        Runnable transientHttpPlaybackRetryRunnable = playerFragment.getTransientHttpPlaybackRetryRunnable();
        if (transientHttpPlaybackRetryRunnable != null) {
            playerFragment.getPlaybackUpdateHandler().removeCallbacks(transientHttpPlaybackRetryRunnable);
        }
        playerFragment.setTransientHttpPlaybackRetryRunnable$app_release(null);
        if (z) {
            playerFragment.setTransientHttpPlaybackRetryAttempts$app_release(0);
        }
    }

    private static final boolean shouldRestartBufferedPlayback(PlayerFragment playerFragment, long j, long j2, long j3) {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        Long lValueOf = Long.valueOf(playerFragment.getLiveBufferingStartedAtMs());
        if (lValueOf.longValue() <= 0) {
            lValueOf = null;
        }
        return (jElapsedRealtime - (lValueOf != null ? lValueOf.longValue() : jElapsedRealtime) < LIVE_BUFFERING_MIN_STALL_MS || hasPlaybackProgressed(playerFragment, j2, j3) || hasRecentLiveNetworkActivity(playerFragment, j, jElapsedRealtime)) ? false : true;
    }

    private static final boolean hasRecentLiveNetworkActivity(PlayerFragment playerFragment, long j, long j2) {
        long lastSegmentByteAtMs;
        PlaybackNetworkTracker.Snapshot snapshot = PlaybackNetworkTracker.INSTANCE.snapshot(j);
        if (snapshot == null) {
            return false;
        }
        if (snapshot.getLastPlaylistByteAtMs() > 0 || snapshot.getLastPlaylistOpenAtMs() > 0) {
            lastSegmentByteAtMs = snapshot.getLastSegmentByteAtMs();
        } else {
            lastSegmentByteAtMs = Math.max(snapshot.getLastSegmentByteAtMs(), snapshot.getLastAnyByteAtMs());
        }
        return lastSegmentByteAtMs > 0 && j2 - lastSegmentByteAtMs <= 8000;
    }

    private static final boolean hasPlaybackProgressed(PlayerFragment playerFragment, long j, long j2) {
        return ((playerFragment.getPlayer$app_release().getCurrentPosition() > (j + LIVE_PLAYBACK_PROGRESS_TOLERANCE_MS) ? 1 : (playerFragment.getPlayer$app_release().getCurrentPosition() == (j + LIVE_PLAYBACK_PROGRESS_TOLERANCE_MS) ? 0 : -1)) > 0) || ((playerFragment.getPlayer$app_release().getBufferedPosition() > (j2 + LIVE_PLAYBACK_PROGRESS_TOLERANCE_MS) ? 1 : (playerFragment.getPlayer$app_release().getBufferedPosition() == (j2 + LIVE_PLAYBACK_PROGRESS_TOLERANCE_MS) ? 0 : -1)) > 0);
    }

    public static final void restartLivePlayback(PlayerFragment playerFragment) {
        Object objM11376constructorimpl;
        View view;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        String playUrl = playerFragment.getPlayUrl();
        if (playUrl == null) {
            return;
        }
        playerFragment.setLiveBufferingStartedAtMs$app_release(0L);
        resetLiveAudioSinkErrorTracking(playerFragment);
        playerFragment.getTriedFormats$app_release().clear();
        playerFragment.setBehindLiveWindowRecoveryAttempts$app_release(0);
        PlayerFragment.invalidatePlaybackRequests$app_release$default(playerFragment, false, 1, null);
        ProgressBar loadingProgressBar = playerFragment.getLoadingProgressBar();
        if (loadingProgressBar != null) {
            loadingProgressBar.setVisibility(0);
        }
        PlayerFragmentUIKt.hideZapOverlay(playerFragment);
        Context context = playerFragment.getContext();
        if (context != null && VpnHelperKt.isTvDevice(context) && !playerFragment.getIsControllerVisible() && (view = playerFragment.getView()) != null) {
            view.requestFocus();
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            playerFragment.getPlayer$app_release().stop();
            objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        Throwable thM11379exceptionOrNullimpl = Result.m11379exceptionOrNullimpl(objM11376constructorimpl);
        if (thM11379exceptionOrNullimpl != null) {
            Log.w(playerFragment.getTAG_PLAYER(), "Canli yayin stop sirasinda otomatik restart devam ediyor", thM11379exceptionOrNullimpl);
        }
        playerFragment.setFirstTimeReady$app_release(true);
        setupPlayer$default(playerFragment, playUrl, null, null, 6, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean attemptDetectedFormatRecovery(PlayerFragment playerFragment) {
        if (playerFragment.getHasAttemptedErrorFormatDetection()) {
            return false;
        }
        String activeResolvedPlaybackUrl = playerFragment.getActiveResolvedPlaybackUrl();
        if (activeResolvedPlaybackUrl == null && (activeResolvedPlaybackUrl = playerFragment.getPlayUrl()) == null) {
            return false;
        }
        String str = activeResolvedPlaybackUrl;
        Map<String, String> activePlaybackHeaders$app_release = playerFragment.getActivePlaybackHeaders$app_release();
        if (activePlaybackHeaders$app_release.isEmpty()) {
            activePlaybackHeaders$app_release = PlayerFragmentChannelsKt.getHeadersForCurrentChannel(playerFragment);
        }
        Map<String, String> map = activePlaybackHeaders$app_release;
        long activePlaybackRequestId = playerFragment.getActivePlaybackRequestId();
        playerFragment.setHasAttemptedErrorFormatDetection$app_release(true);
        ProgressBar loadingProgressBar = playerFragment.getLoadingProgressBar();
        if (loadingProgressBar != null) {
            loadingProgressBar.setVisibility(0);
        }
        Log.w(playerFragment.getTAG_PLAYER(), "Format hatasÄ± alÄ±ndÄ±, gerÃ§ek format tespiti deneniyor");
        Job playbackSetupJob = playerFragment.getPlaybackSetupJob();
        if (playbackSetupJob != null) {
            Job.DefaultImpls.cancel$default(playbackSetupJob, (CancellationException) null, 1, (Object) null);
        }
        playerFragment.setPlaybackSetupJob$app_release(BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(playerFragment), null, null, new AnonymousClass1(str, map, playerFragment, activePlaybackRequestId, null), 3, null));
        return true;
    }

    /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1, reason: invalid class name */
    /* JADX INFO: compiled from: PlayerFragmentSetup.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1", f = "PlayerFragmentSetup.kt", i = {0, 0, 0, 1, 1}, l = {1528, 1534}, m = "invokeSuspend", n = {"$this$launch", "$this$invokeSuspend_u24lambda_u240", "$i$a$-runCatching-PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$detectedFormat$1", "$this$launch", "detectedFormat"}, s = {"L$0", "L$1", "I$0", "L$0", "L$1"}, v = 1)
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Map<String, String> $headers;
        final /* synthetic */ long $requestId;
        final /* synthetic */ String $sourceUrl;
        final /* synthetic */ PlayerFragment $this_attemptDetectedFormatRecovery;
        int I$0;
        private /* synthetic */ Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(String str, Map<String, String> map, PlayerFragment playerFragment, long j, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$sourceUrl = str;
            this.$headers = map;
            this.$this_attemptDetectedFormatRecovery = playerFragment;
            this.$requestId = j;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.$sourceUrl, this.$headers, this.$this_attemptDetectedFormatRecovery, this.$requestId, continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:25:0x00c0, code lost:
        
            if (kotlinx.coroutines.BuildersKt.withContext(kotlinx.coroutines.Dispatchers.getMain(), new com.gunes.tv.PlayerFragmentSetupKt.AnonymousClass1.C01531(r12.$this_attemptDetectedFormatRecovery, r12.$requestId, r8, r12.$sourceUrl, r12.$headers, null), r12) == r2) goto L26;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r13) {
            /*
                r12 = this;
                java.lang.Object r0 = r12.L$0
                r1 = r0
                kotlinx.coroutines.CoroutineScope r1 = (kotlinx.coroutines.CoroutineScope) r1
                java.lang.Object r2 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r0 = r12.label
                r3 = 2
                r4 = 1
                if (r0 == 0) goto L2c
                if (r0 == r4) goto L24
                if (r0 != r3) goto L1c
                java.lang.Object r0 = r12.L$1
                com.gunes.tv.MediaSourceType r0 = (com.gunes.tv.MediaSourceType) r0
                kotlin.ResultKt.throwOnFailure(r13)
                goto Lc3
            L1c:
                java.lang.IllegalStateException r13 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r13.<init>(r0)
                throw r13
            L24:
                java.lang.Object r0 = r12.L$1
                kotlinx.coroutines.CoroutineScope r0 = (kotlinx.coroutines.CoroutineScope) r0
                kotlin.ResultKt.throwOnFailure(r13)     // Catch: java.lang.Throwable -> L62
                goto L5b
            L2c:
                kotlin.ResultKt.throwOnFailure(r13)
                java.lang.String r13 = r12.$sourceUrl
                java.util.Map<java.lang.String, java.lang.String> r0 = r12.$headers
                kotlin.Result$Companion r5 = kotlin.Result.INSTANCE     // Catch: java.lang.Throwable -> L62
                kotlinx.coroutines.CoroutineDispatcher r5 = kotlinx.coroutines.Dispatchers.getIO()     // Catch: java.lang.Throwable -> L62
                kotlin.coroutines.CoroutineContext r5 = (kotlin.coroutines.CoroutineContext) r5     // Catch: java.lang.Throwable -> L62
                com.gunes.tv.PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$detectedFormat$1$1 r6 = new com.gunes.tv.PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$detectedFormat$1$1     // Catch: java.lang.Throwable -> L62
                r7 = 0
                r6.<init>(r13, r0, r7)     // Catch: java.lang.Throwable -> L62
                kotlin.jvm.functions.Function2 r6 = (kotlin.jvm.functions.Function2) r6     // Catch: java.lang.Throwable -> L62
                java.lang.Object r13 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r1)     // Catch: java.lang.Throwable -> L62
                r12.L$0 = r13     // Catch: java.lang.Throwable -> L62
                java.lang.Object r13 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r1)     // Catch: java.lang.Throwable -> L62
                r12.L$1 = r13     // Catch: java.lang.Throwable -> L62
                r13 = 0
                r12.I$0 = r13     // Catch: java.lang.Throwable -> L62
                r12.label = r4     // Catch: java.lang.Throwable -> L62
                java.lang.Object r13 = kotlinx.coroutines.BuildersKt.withContext(r5, r6, r12)     // Catch: java.lang.Throwable -> L62
                if (r13 != r2) goto L5b
                goto Lc2
            L5b:
                com.gunes.tv.MediaSourceType r13 = (com.gunes.tv.MediaSourceType) r13     // Catch: java.lang.Throwable -> L62
                java.lang.Object r13 = kotlin.Result.m11376constructorimpl(r13)     // Catch: java.lang.Throwable -> L62
                goto L6e
            L62:
                r0 = move-exception
                r13 = r0
                kotlin.Result$Companion r0 = kotlin.Result.INSTANCE
                java.lang.Object r13 = kotlin.ResultKt.createFailure(r13)
                java.lang.Object r13 = kotlin.Result.m11376constructorimpl(r13)
            L6e:
                com.gunes.tv.PlayerFragment r0 = r12.$this_attemptDetectedFormatRecovery
                java.lang.Throwable r4 = kotlin.Result.m11379exceptionOrNullimpl(r13)
                if (r4 != 0) goto L77
                goto L92
            L77:
                java.lang.String r13 = r0.getTAG_PLAYER()
                java.lang.String r0 = r4.getMessage()
                java.lang.StringBuilder r4 = new java.lang.StringBuilder
                java.lang.String r5 = "Format tespiti hata sonrasÄ± baÅŸarÄ±sÄ±z: "
                r4.<init>(r5)
                r4.append(r0)
                java.lang.String r0 = r4.toString()
                android.util.Log.w(r13, r0)
                com.gunes.tv.MediaSourceType r13 = com.gunes.tv.MediaSourceType.UNKNOWN
            L92:
                r8 = r13
                com.gunes.tv.MediaSourceType r8 = (com.gunes.tv.MediaSourceType) r8
                kotlinx.coroutines.MainCoroutineDispatcher r13 = kotlinx.coroutines.Dispatchers.getMain()
                kotlin.coroutines.CoroutineContext r13 = (kotlin.coroutines.CoroutineContext) r13
                com.gunes.tv.PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1 r4 = new com.gunes.tv.PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1
                com.gunes.tv.PlayerFragment r5 = r12.$this_attemptDetectedFormatRecovery
                long r6 = r12.$requestId
                java.lang.String r9 = r12.$sourceUrl
                java.util.Map<java.lang.String, java.lang.String> r10 = r12.$headers
                r11 = 0
                r4.<init>(r5, r6, r8, r9, r10, r11)
                kotlin.jvm.functions.Function2 r4 = (kotlin.jvm.functions.Function2) r4
                r0 = r12
                kotlin.coroutines.Continuation r0 = (kotlin.coroutines.Continuation) r0
                java.lang.Object r1 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r1)
                r12.L$0 = r1
                java.lang.Object r1 = kotlin.coroutines.jvm.internal.SpillingKt.nullOutSpilledVariable(r8)
                r12.L$1 = r1
                r12.label = r3
                java.lang.Object r13 = kotlinx.coroutines.BuildersKt.withContext(r13, r4, r0)
                if (r13 != r2) goto Lc3
            Lc2:
                return r2
            Lc3:
                kotlin.Unit r13 = kotlin.Unit.INSTANCE
                return r13
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.PlayerFragmentSetupKt.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: PlayerFragmentSetup.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.PlayerFragmentSetupKt$attemptDetectedFormatRecovery$1$1", f = "PlayerFragmentSetup.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01531 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ MediaSourceType $detectedFormat;
            final /* synthetic */ Map<String, String> $headers;
            final /* synthetic */ long $requestId;
            final /* synthetic */ String $sourceUrl;
            final /* synthetic */ PlayerFragment $this_attemptDetectedFormatRecovery;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01531(PlayerFragment playerFragment, long j, MediaSourceType mediaSourceType, String str, Map<String, String> map, Continuation<? super C01531> continuation) {
                super(2, continuation);
                this.$this_attemptDetectedFormatRecovery = playerFragment;
                this.$requestId = j;
                this.$detectedFormat = mediaSourceType;
                this.$sourceUrl = str;
                this.$headers = map;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01531(this.$this_attemptDetectedFormatRecovery, this.$requestId, this.$detectedFormat, this.$sourceUrl, this.$headers, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01531) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) throws IOException {
                Context context;
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (!this.$this_attemptDetectedFormatRecovery.isPlaybackRequestActive$app_release(this.$requestId)) {
                    return Unit.INSTANCE;
                }
                if (this.$detectedFormat == MediaSourceType.UNKNOWN || this.$detectedFormat == this.$this_attemptDetectedFormatRecovery.getLastAttemptedFormat()) {
                    if (!PlayerFragmentSetupKt.tryNextKnownFormat(this.$this_attemptDetectedFormatRecovery)) {
                        Log.w(this.$this_attemptDetectedFormatRecovery.getTAG_PLAYER(), "Format tespiti sonrasi alternatif bulunamadi");
                    }
                    return Unit.INSTANCE;
                }
                Log.d(this.$this_attemptDetectedFormatRecovery.getTAG_PLAYER(), "Hata sonrasÄ± tespit edilen format: " + this.$detectedFormat);
                if (this.$detectedFormat == MediaSourceType.IFRAME) {
                    ProgressBar loadingProgressBar = this.$this_attemptDetectedFormatRecovery.getLoadingProgressBar();
                    if (loadingProgressBar != null) {
                        loadingProgressBar.setVisibility(8);
                    }
                    if (PlayerFragmentSetupKt.shouldUseHostFormatCache(this.$this_attemptDetectedFormatRecovery) && (context = this.$this_attemptDetectedFormatRecovery.getContext()) != null) {
                        PlayerFragment playerFragment = this.$this_attemptDetectedFormatRecovery;
                        String str = this.$sourceUrl;
                        PlaybackFormatStore playbackFormatStore = PlaybackFormatStore.INSTANCE;
                        PlayerViewModel playerViewModel = playerFragment.getPlayerViewModel();
                        String providerId = playerViewModel != null ? playerViewModel.getProviderId() : null;
                        Channel currentChannel = playerFragment.getCurrentChannel();
                        playbackFormatStore.rememberFormat(context, providerId, currentChannel != null ? currentChannel.getId() : null, str, MediaSourceType.IFRAME, true);
                    }
                    this.$this_attemptDetectedFormatRecovery.setIframeUrl$app_release(this.$sourceUrl);
                    PlayerFragment playerFragment2 = this.$this_attemptDetectedFormatRecovery;
                    playerFragment2.setIframeTitle$app_release(playerFragment2.getCurrentChannelName());
                    PlayerFragment playerFragment3 = this.$this_attemptDetectedFormatRecovery;
                    Map<String, String> headersForCurrentChannel = this.$headers;
                    if (headersForCurrentChannel == null) {
                        headersForCurrentChannel = playerFragment3.getActivePlaybackHeaders$app_release();
                    }
                    PlayerFragment playerFragment4 = this.$this_attemptDetectedFormatRecovery;
                    if (headersForCurrentChannel.isEmpty()) {
                        headersForCurrentChannel = PlayerFragmentChannelsKt.getHeadersForCurrentChannel(playerFragment4);
                    }
                    playerFragment3.setIframeHeaders$app_release(headersForCurrentChannel);
                    PlayerFragmentIframeKt.setupIframePlayback$default(this.$this_attemptDetectedFormatRecovery, false, 1, null);
                    return Unit.INSTANCE;
                }
                Map<String, String> activePlaybackHeaders$app_release = this.$this_attemptDetectedFormatRecovery.getActivePlaybackHeaders$app_release();
                Map<String, String> map = this.$headers;
                PlayerFragment playerFragment5 = this.$this_attemptDetectedFormatRecovery;
                if (activePlaybackHeaders$app_release.isEmpty()) {
                    activePlaybackHeaders$app_release = map == null ? PlayerFragmentChannelsKt.getHeadersForCurrentChannel(playerFragment5) : map;
                }
                Map<String, String> map2 = activePlaybackHeaders$app_release;
                List<IframeVideoExtractor.ExtractedSubtitle> directSubtitles$app_release = this.$this_attemptDetectedFormatRecovery.getDirectSubtitles$app_release();
                PlayerFragment playerFragment6 = this.$this_attemptDetectedFormatRecovery;
                if (directSubtitles$app_release.isEmpty()) {
                    directSubtitles$app_release = playerFragment6.isSubtitleManagerInitialized$app_release() ? playerFragment6.getSubtitleManager$app_release().getAvailableExternalSubtitles() : CollectionsKt.emptyList();
                }
                PlayerFragment playerFragment7 = this.$this_attemptDetectedFormatRecovery;
                PlayerFragmentSetupKt.setupPlayerWithFormat(playerFragment7, this.$sourceUrl, this.$detectedFormat, map2, playerFragment7.getSubtitleManager$app_release().getCurrentSubtitleUri(), directSubtitles$app_release);
                return Unit.INSTANCE;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean tryNextKnownFormat(PlayerFragment playerFragment) throws IOException {
        MediaSourceType mediaSourceType;
        String activeResolvedPlaybackUrl = playerFragment.getActiveResolvedPlaybackUrl();
        if (activeResolvedPlaybackUrl == null && (activeResolvedPlaybackUrl = playerFragment.getPlayUrl()) == null) {
            return false;
        }
        String str = activeResolvedPlaybackUrl;
        Object obj = null;
        if (StringsKt.contains((CharSequence) str, (CharSequence) "extension=ts", true) && !playerFragment.getTriedFormats$app_release().contains(MediaSourceType.HLS)) {
            activeResolvedPlaybackUrl = StringsKt.replace(activeResolvedPlaybackUrl, "extension=ts", "extension=m3u8", true);
        } else if (StringsKt.contains((CharSequence) str, (CharSequence) "extension=m3u8", true) && !playerFragment.getTriedFormats$app_release().contains(MediaSourceType.PROGRESSIVE)) {
            activeResolvedPlaybackUrl = StringsKt.replace(activeResolvedPlaybackUrl, "extension=m3u8", "extension=ts", true);
        } else if (StringsKt.contains$default((CharSequence) str, (CharSequence) "/live/", false, 2, (Object) null) && StringsKt.endsWith(activeResolvedPlaybackUrl, ".m3u8", true) && !playerFragment.getTriedFormats$app_release().contains(MediaSourceType.PROGRESSIVE)) {
            String strSubstring = activeResolvedPlaybackUrl.substring(0, activeResolvedPlaybackUrl.length() - 5);
            Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
            activeResolvedPlaybackUrl = strSubstring + ".ts";
        } else if (StringsKt.contains$default((CharSequence) str, (CharSequence) "/live/", false, 2, (Object) null) && StringsKt.endsWith(activeResolvedPlaybackUrl, ".ts", true) && !playerFragment.getTriedFormats$app_release().contains(MediaSourceType.HLS)) {
            String strSubstring2 = activeResolvedPlaybackUrl.substring(0, activeResolvedPlaybackUrl.length() - 3);
            Intrinsics.checkNotNullExpressionValue(strSubstring2, "substring(...)");
            activeResolvedPlaybackUrl = strSubstring2 + ".m3u8";
        }
        String str2 = activeResolvedPlaybackUrl;
        if ((StringsKt.endsWith(str2, ".ts", true) || StringsKt.contains((CharSequence) str2, (CharSequence) "extension=ts", true)) && !playerFragment.getTriedFormats$app_release().contains(MediaSourceType.PROGRESSIVE)) {
            mediaSourceType = MediaSourceType.PROGRESSIVE;
        } else if ((StringsKt.endsWith(str2, ".m3u8", true) || StringsKt.contains((CharSequence) str2, (CharSequence) "extension=m3u8", true)) && !playerFragment.getTriedFormats$app_release().contains(MediaSourceType.HLS)) {
            mediaSourceType = MediaSourceType.HLS;
        } else {
            for (Object obj2 : CollectionsKt.listOf((Object[]) new MediaSourceType[]{MediaSourceType.PROGRESSIVE, MediaSourceType.HLS, MediaSourceType.DASH})) {
                if (!playerFragment.getTriedFormats$app_release().contains((MediaSourceType) obj2)) {
                    obj = obj2;
                    break;
                }
            }
            mediaSourceType = (MediaSourceType) obj;
        }
        MediaSourceType mediaSourceType2 = mediaSourceType;
        if (mediaSourceType2 == null) {
            return false;
        }
        Log.w(playerFragment.getTAG_PLAYER(), "Sonraki format deneniyor: " + mediaSourceType2 + " (Denenmiş: " + playerFragment.getTriedFormats$app_release() + ") | URL: " + str2);
        playerFragment.getTriedFormats$app_release().add(mediaSourceType2);
        List<IframeVideoExtractor.ExtractedSubtitle> directSubtitles$app_release = playerFragment.getDirectSubtitles$app_release();
        if (directSubtitles$app_release.isEmpty()) {
            directSubtitles$app_release = playerFragment.isSubtitleManagerInitialized$app_release() ? playerFragment.getSubtitleManager$app_release().getAvailableExternalSubtitles() : CollectionsKt.emptyList();
        }
        List<IframeVideoExtractor.ExtractedSubtitle> list = directSubtitles$app_release;
        Map<String, String> activePlaybackHeaders$app_release = playerFragment.getActivePlaybackHeaders$app_release();
        if (activePlaybackHeaders$app_release.isEmpty()) {
            activePlaybackHeaders$app_release = PlayerFragmentChannelsKt.getHeadersForCurrentChannel(playerFragment);
        }
        setupPlayerWithFormat(playerFragment, str2, mediaSourceType2, activePlaybackHeaders$app_release, playerFragment.getSubtitleManager$app_release().getCurrentSubtitleUri(), list);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:30:0x0056  */
    public static final boolean maybeRecoverFromBehindLiveWindow(PlayerFragment playerFragment, PlaybackException playbackException) {
        BehindLiveAction behindLiveActionOnBehindLiveWindow$default;
        boolean z;
        Object objM11376constructorimpl;
        List<ChannelStreamSource> listAllStreamSources;
        if (!Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live")) {
            return false;
        }
        for (PlaybackException cause = playbackException; cause != null; cause = cause.getCause()) {
            if (cause instanceof BehindLiveWindowException) {
                String playUrl = playerFragment.getPlayUrl();
                if (playUrl == null) {
                    return false;
                }
                if (!playerFragment.getIsRadioMode()) {
                    behindLiveActionOnBehindLiveWindow$default = LiveStreamQualityMonitor.onBehindLiveWindow$default(playerFragment.getLiveStreamQualityMonitor(), 0L, 1, null);
                } else {
                    behindLiveActionOnBehindLiveWindow$default = BehindLiveAction.SEEK_TO_LIVE_EDGE;
                }
                Channel currentChannel = playerFragment.getCurrentChannel();
                if (((currentChannel == null || (listAllStreamSources = MainActivityKt.allStreamSources(currentChannel)) == null) ? 0 : listAllStreamSources.size()) > 1) {
                    z = true;
                } else {
                    String activeResolvedPlaybackUrl = playerFragment.getActiveResolvedPlaybackUrl();
                    if (activeResolvedPlaybackUrl == null) {
                        activeResolvedPlaybackUrl = playUrl;
                    }
                    if (canTryAlternateLiveTransport(playUrl, activeResolvedPlaybackUrl)) {
                        z = true;
                    } else {
                        z = false;
                    }
                }
                if (behindLiveActionOnBehindLiveWindow$default == BehindLiveAction.TRIGGER_SEVERE_FAILOVER && z) {
                    Log.w(playerFragment.getTAG_PLAYER(), "BehindLiveWindowException kısa sürede tekrar etti, alternatif kaynak / taşıma modu devreye alınıyor: " + playUrl);
                    PlayerFragmentChannelsKt.handleSevereLiveStreamIssue(playerFragment, "repeated_behind_live_window");
                    return true;
                }
                if (playerFragment.getBehindLiveWindowRecoveryAttempts() >= 5) {
                    Log.w(playerFragment.getTAG_PLAYER(), "BehindLiveWindowException tekrar etti, otomatik yeniden baslatma limiti asildi: " + playUrl);
                    return false;
                }
                playerFragment.setBehindLiveWindowRecoveryAttempts$app_release(playerFragment.getBehindLiveWindowRecoveryAttempts() + 1);
                Log.w(playerFragment.getTAG_PLAYER(), "BehindLiveWindowException alindi, seekToDefaultPosition ile canli uca atlanıyor (" + playerFragment.getBehindLiveWindowRecoveryAttempts() + "/5): " + playUrl);
                cancelPendingLivePlaybackRestart(playerFragment, true, true);
                ProgressBar loadingProgressBar = playerFragment.getLoadingProgressBar();
                if (loadingProgressBar != null) {
                    loadingProgressBar.setVisibility(0);
                }
                try {
                    Result.Companion companion = Result.INSTANCE;
                    playerFragment.getPlayer$app_release().seekToDefaultPosition();
                    playerFragment.getPlayer$app_release().prepare();
                    playerFragment.getPlayer$app_release().setPlayWhenReady(true);
                    objM11376constructorimpl = Result.m11376constructorimpl(true);
                } catch (Throwable th) {
                    Result.Companion companion2 = Result.INSTANCE;
                    objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
                }
                if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                    objM11376constructorimpl = false;
                }
                if (!((Boolean) objM11376constructorimpl).booleanValue()) {
                    Log.w(playerFragment.getTAG_PLAYER(), "seekToDefaultPosition başarısız, tam setupPlayer ile yeniden başlatılıyor");
                    playerFragment.getTriedFormats$app_release().clear();
                    PlayerFragment.invalidatePlaybackRequests$app_release$default(playerFragment, false, 1, null);
                    playerFragment.getPlayer$app_release().stop();
                    playerFragment.setFirstTimeReady$app_release(true);
                    setupPlayer$default(playerFragment, playUrl, null, null, 6, null);
                }
                return true;
            }
        }
        return false;
    }

    private static final /* synthetic */ <T extends Throwable> boolean hasCause(Throwable th) {
        while (th != null) {
            Intrinsics.reifiedOperationMarker(3, "T");
            if (th instanceof Throwable) {
                return true;
            }
            th = th.getCause();
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void rememberResolvedPlaybackFormat(PlayerFragment playerFragment) {
        Context context;
        MediaSourceType lastAttemptedFormat;
        if (!shouldUseHostFormatCache(playerFragment) || (context = playerFragment.getContext()) == null || (lastAttemptedFormat = playerFragment.getLastAttemptedFormat()) == null) {
            return;
        }
        String activeResolvedPlaybackUrl = playerFragment.getActiveResolvedPlaybackUrl();
        if (activeResolvedPlaybackUrl == null && (activeResolvedPlaybackUrl = playerFragment.getPlayUrl()) == null) {
            return;
        }
        String str = activeResolvedPlaybackUrl;
        PlaybackFormatStore playbackFormatStore = PlaybackFormatStore.INSTANCE;
        PlayerViewModel playerViewModel = playerFragment.getPlayerViewModel();
        String providerId = playerViewModel != null ? playerViewModel.getProviderId() : null;
        Channel currentChannel = playerFragment.getCurrentChannel();
        playbackFormatStore.rememberFormat(context, providerId, currentChannel != null ? currentChannel.getId() : null, str, lastAttemptedFormat, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void saveCurrentAudioTrackSelection(PlayerFragment playerFragment, Tracks tracks) {
        Object next;
        Context context = playerFragment.getContext();
        if (context == null) {
            return;
        }
        ImmutableList<Tracks.Group> groups = tracks.getGroups();
        Intrinsics.checkNotNullExpressionValue(groups, "getGroups(...)");
        ArrayList arrayList = new ArrayList();
        for (Tracks.Group group : groups) {
            Tracks.Group group2 = group;
            if (group2.getType() == 1 && group2.isSupported()) {
                arrayList.add(group);
            }
        }
        Iterator it = arrayList.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!((Tracks.Group) next).isSelected());
        Tracks.Group group3 = (Tracks.Group) next;
        if (group3 == null) {
            return;
        }
        Format format = group3.getMediaTrackGroup().getFormat(0);
        Intrinsics.checkNotNullExpressionValue(format, "getFormat(...)");
        String str = format.language;
        String string = str != null ? StringsKt.trim((CharSequence) str).toString() : null;
        if (string == null) {
            string = "";
        }
        if (StringsKt.isBlank(string) || StringsKt.equals(string, "und", true) || StringsKt.equals(string, AdError.UNDEFINED_DOMAIN, true) || StringsKt.equals(string, "qaa", true)) {
            return;
        }
        String currentContentKey$app_release = playerFragment.getCurrentContentKey$app_release();
        MediaTrackMemoryManager.INSTANCE.saveContentAudio(context, currentContentKey$app_release, string, format.label);
        Log.d(playerFragment.getTAG_PLAYER(), "Seslendirme dili hafızaya kaydedildi: " + string + " (" + currentContentKey$app_release + ")");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void applySavedOrPreferredAudioLanguage(PlayerFragment playerFragment) {
        Context context = playerFragment.getContext();
        if (context == null) {
            return;
        }
        String currentContentKey$app_release = playerFragment.getCurrentContentKey$app_release();
        String contentAudioLanguage = MediaTrackMemoryManager.INSTANCE.getContentAudioLanguage(context, currentContentKey$app_release);
        if (contentAudioLanguage == null) {
            contentAudioLanguage = MediaTrackMemoryManager.INSTANCE.getGlobalAudioLanguage(context);
        }
        if (StringsKt.isBlank(contentAudioLanguage)) {
            return;
        }
        ImmutableList<String> preferredAudioLanguages = playerFragment.getPlayer$app_release().getTrackSelectionParameters().preferredAudioLanguages;
        Intrinsics.checkNotNullExpressionValue(preferredAudioLanguages, "preferredAudioLanguages");
        if (Intrinsics.areEqual((String) CollectionsKt.firstOrNull((List) preferredAudioLanguages), contentAudioLanguage)) {
            return;
        }
        playerFragment.getPlayer$app_release().setTrackSelectionParameters(playerFragment.getPlayer$app_release().getTrackSelectionParameters().buildUpon().setPreferredAudioLanguage(contentAudioLanguage).build());
        Log.d(playerFragment.getTAG_PLAYER(), "Tercih edilen ses dili uygulandı: " + contentAudioLanguage + " (" + currentContentKey$app_release + ")");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void applySavedOrPreferredSubtitles(PlayerFragment playerFragment) {
        Context context = playerFragment.getContext();
        if (context != null && playerFragment.isSubtitleManagerInitialized$app_release()) {
            String currentContentKey$app_release = playerFragment.getCurrentContentKey$app_release();
            playerFragment.getSubtitleManager$app_release().setContentKey(currentContentKey$app_release);
            if (!SubtitleManager.INSTANCE.isSubtitleEnabledPreference$app_release(context)) {
                playerFragment.getSubtitleManager$app_release().applyDisabledStateSilent();
                Log.d(playerFragment.getTAG_PLAYER(), "Altyazı tercihi kapalı (veya henüz seçim yok), altyazılar devre dışı tutuldu (" + currentContentKey$app_release + ")");
                return;
            }
            if (playerFragment.getSubtitleManager$app_release().restoreContentSubtitle(currentContentKey$app_release)) {
                Log.d(playerFragment.getTAG_PLAYER(), "Hafızadaki altyazı tercihi geri yüklendi (" + currentContentKey$app_release + ")");
                return;
            }
            String globalSubtitleLanguageOrNull = MediaTrackMemoryManager.INSTANCE.getGlobalSubtitleLanguageOrNull(context);
            String str = globalSubtitleLanguageOrNull;
            if (str == null || StringsKt.isBlank(str)) {
                playerFragment.getSubtitleManager$app_release().applyDisabledStateSilent();
                return;
            }
            if (playerFragment.getSubtitleManager$app_release().selectPreferredEmbeddedSubtitle(globalSubtitleLanguageOrNull)) {
                Log.d(playerFragment.getTAG_PLAYER(), "Tercih edilen dil (" + globalSubtitleLanguageOrNull + ") için gömülü text track etkinleştirildi (" + currentContentKey$app_release + ")");
                return;
            }
            if (playerFragment.getSubtitleManager$app_release().maybeAutoSelectExternalSubtitle()) {
                Log.d(playerFragment.getTAG_PLAYER(), "Tercih edilen dil (" + globalSubtitleLanguageOrNull + ") için harici altyazı otomatik seçildi (" + currentContentKey$app_release + ")");
                return;
            }
            playerFragment.getSubtitleManager$app_release().applyDisabledStateSilent();
            Log.d(playerFragment.getTAG_PLAYER(), "Tercih edilen dil (" + globalSubtitleLanguageOrNull + ") bu içerikte bulunamadı, altyazı kapalı bırakıldı (" + currentContentKey$app_release + ")");
        }
    }

    static /* synthetic */ void maybeAutoEnableReadyTextTrack$default(PlayerFragment playerFragment, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        maybeAutoEnableReadyTextTrack(playerFragment, z);
    }

    private static final void maybeAutoEnableReadyTextTrack(PlayerFragment playerFragment, boolean z) {
        Context context = playerFragment.getContext();
        if (context == null) {
            return;
        }
        if (z || SubtitleManager.INSTANCE.isSubtitleEnabledPreference$app_release(context)) {
            ImmutableList<Tracks.Group> groups = playerFragment.getPlayer$app_release().getCurrentTracks().getGroups();
            Intrinsics.checkNotNullExpressionValue(groups, "getGroups(...)");
            ArrayList arrayList = new ArrayList();
            for (Tracks.Group group : groups) {
                Tracks.Group group2 = group;
                if (group2.getType() == 3 && group2.isSupported()) {
                    arrayList.add(group);
                }
            }
            ArrayList arrayList2 = arrayList;
            if (arrayList2.isEmpty()) {
                return;
            }
            ArrayList<Tracks.Group> arrayList3 = arrayList2;
            if (!(arrayList3 instanceof Collection) || !arrayList3.isEmpty()) {
                loop1: for (Tracks.Group group3 : arrayList3) {
                    Iterable iterableUntil = RangesKt.until(0, group3.getMediaTrackGroup().length);
                    if (!(iterableUntil instanceof Collection) || !((Collection) iterableUntil).isEmpty()) {
                        Iterator it = iterableUntil.iterator();
                        while (it.hasNext()) {
                            if (group3.isTrackSelected(((IntIterator) it).nextInt())) {
                                if (z) {
                                    break loop1;
                                } else {
                                    return;
                                }
                            }
                        }
                    }
                }
            }
            Log.d(playerFragment.getTAG_PLAYER(), "Hazir text track bulundu, otomatik altyazi secimi yapiliyor (" + arrayList2.size() + " grup)");
            playerFragment.getSubtitleManager$app_release().forceEnableSubtitles();
        }
    }

    private static final long getConfiguredLiveOffsetMs(PlayerFragment playerFragment) {
        Context context = playerFragment.getContext();
        if (context == null) {
            return 0L;
        }
        return PlayerSettingsManager.INSTANCE.getLiveOffsetMs(context);
    }

    private static final DefaultLoadControl buildConfiguredLoadControl(PlayerFragment playerFragment, Context context) {
        long userBufferOverrideMs = PlayerSettingsManager.INSTANCE.getUserBufferOverrideMs(context, PlayerSettingsManager.KEY_MIN_BUFFER);
        long userBufferOverrideMs2 = PlayerSettingsManager.INSTANCE.getUserBufferOverrideMs(context, PlayerSettingsManager.KEY_MAX_BUFFER);
        long userBufferOverrideMs3 = PlayerSettingsManager.INSTANCE.getUserBufferOverrideMs(context, PlayerSettingsManager.KEY_PLAY_BUFFER);
        long userBufferOverrideMs4 = PlayerSettingsManager.INSTANCE.getUserBufferOverrideMs(context, PlayerSettingsManager.KEY_REBUFFER);
        long userBufferOverrideMs5 = PlayerSettingsManager.INSTANCE.getUserBufferOverrideMs(context, PlayerSettingsManager.KEY_BACK_BUFFER);
        boolean z = Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") || Intrinsics.areEqual(playerFragment.getPlaybackMode(), "iframe");
        int iResolveBufferOverride = z ? 15000 : AccessibilityNodeInfoCompat.EXTRA_DATA_TEXT_CHARACTER_LOCATION_ARG_MAX_LENGTH;
        int iResolveBufferOverride2 = z ? MpegAudioUtil.MAX_RATE_BYTES_PER_SECOND : 50000;
        int iResolveBufferOverride3 = z ? 750 : 1500;
        int iResolveBufferOverride4 = z ? CastStatusCodes.ERROR_SERVICE_CREATION_FAILED : 3000;
        int iResolveBufferOverride5 = z ? 5000 : 30000;
        if (userBufferOverrideMs > 0) {
            iResolveBufferOverride = resolveBufferOverride(userBufferOverrideMs, iResolveBufferOverride);
        }
        if (userBufferOverrideMs2 > 0) {
            iResolveBufferOverride2 = resolveBufferOverride(userBufferOverrideMs2, iResolveBufferOverride2);
        }
        if (iResolveBufferOverride2 < iResolveBufferOverride) {
            iResolveBufferOverride2 = iResolveBufferOverride;
        }
        if (userBufferOverrideMs3 > 0) {
            iResolveBufferOverride3 = resolveBufferOverride(userBufferOverrideMs3, iResolveBufferOverride3);
        }
        if (iResolveBufferOverride3 > iResolveBufferOverride) {
            iResolveBufferOverride3 = iResolveBufferOverride;
        }
        if (userBufferOverrideMs4 > 0) {
            iResolveBufferOverride4 = resolveBufferOverride(userBufferOverrideMs4, iResolveBufferOverride4);
        }
        int i = iResolveBufferOverride4 >= 1500 ? iResolveBufferOverride4 : 1500;
        if (i > iResolveBufferOverride) {
            i = iResolveBufferOverride;
        }
        if (userBufferOverrideMs5 > 0) {
            iResolveBufferOverride5 = resolveBufferOverride(userBufferOverrideMs5, iResolveBufferOverride5);
        }
        return new DefaultLoadControl.Builder().setBufferDurationsMs(iResolveBufferOverride, iResolveBufferOverride2, iResolveBufferOverride3, i).setBackBuffer(iResolveBufferOverride5, false).setPrioritizeTimeOverSizeThresholds(true).build();
    }

    private static final int resolveBufferOverride(long j, int i) {
        return j <= 0 ? i : (int) RangesKt.coerceAtMost(j, SieveCacheKt.NodeLinkMask);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean shouldUseHostFormatCache(PlayerFragment playerFragment) {
        return Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && !playerFragment.getIsRadioMode();
    }

    private static final boolean shouldPreferSoftwareDecoders(Context context) {
        return MainActivity.INSTANCE.isTvDevice(context) && isProbablyEmulator();
    }

    private static final String resolveDecoderPreference(Context context, String str) {
        if (Intrinsics.areEqual(str, PlayerSettingsManager.DECODER_MODE_HARDWARE) || Intrinsics.areEqual(str, PlayerSettingsManager.DECODER_MODE_SOFTWARE)) {
            return str;
        }
        if (!shouldPreferSoftwareDecoders(context)) {
            return PlayerSettingsManager.DECODER_MODE_HARDWARE;
        }
        return PlayerSettingsManager.DECODER_MODE_SOFTWARE;
    }

    private static final MediaCodecSelector buildHardwareFirstMediaCodecSelector() {
        return new MediaCodecSelector() { // from class: com.gunes.tv.PlayerFragmentSetupKt$$ExternalSyntheticLambda0
            @Override // androidx.media3.exoplayer.mediacodec.MediaCodecSelector
            public final List getDecoderInfos(String str, boolean z, boolean z2) {
                return PlayerFragmentSetupKt.buildHardwareFirstMediaCodecSelector$lambda$0(str, z, z2);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final List buildHardwareFirstMediaCodecSelector$lambda$0(String mimeType, boolean z, boolean z2) throws MediaCodecUtil.DecoderQueryException {
        Intrinsics.checkNotNullParameter(mimeType, "mimeType");
        List<MediaCodecInfo> decoderInfos = MediaCodecSelector.DEFAULT.getDecoderInfos(mimeType, z, z2);
        Intrinsics.checkNotNullExpressionValue(decoderInfos, "getDecoderInfos(...)");
        return CollectionsKt.sortedWith(decoderInfos, new Comparator() { // from class: com.gunes.tv.PlayerFragmentSetupKt$buildHardwareFirstMediaCodecSelector$lambda$0$$inlined$sortedBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Boolean.valueOf(((MediaCodecInfo) t).softwareOnly), Boolean.valueOf(((MediaCodecInfo) t2).softwareOnly));
            }
        });
    }

    private static final boolean isProbablyEmulator() {
        String FINGERPRINT = Build.FINGERPRINT;
        Intrinsics.checkNotNullExpressionValue(FINGERPRINT, "FINGERPRINT");
        String lowerCase = FINGERPRINT.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String MODEL = Build.MODEL;
        Intrinsics.checkNotNullExpressionValue(MODEL, "MODEL");
        String lowerCase2 = MODEL.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        String MANUFACTURER = Build.MANUFACTURER;
        Intrinsics.checkNotNullExpressionValue(MANUFACTURER, "MANUFACTURER");
        String lowerCase3 = MANUFACTURER.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
        String PRODUCT = Build.PRODUCT;
        Intrinsics.checkNotNullExpressionValue(PRODUCT, "PRODUCT");
        String lowerCase4 = PRODUCT.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase4, "toLowerCase(...)");
        String HARDWARE = Build.HARDWARE;
        Intrinsics.checkNotNullExpressionValue(HARDWARE, "HARDWARE");
        String lowerCase5 = HARDWARE.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase5, "toLowerCase(...)");
        if (StringsKt.startsWith$default(lowerCase, "generic", false, 2, (Object) null)) {
            return true;
        }
        String str = lowerCase;
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) "emulator", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "sdk_gphone", false, 2, (Object) null)) {
            return true;
        }
        String str2 = lowerCase2;
        if (StringsKt.contains$default((CharSequence) str2, (CharSequence) "emulator", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str2, (CharSequence) "android sdk built for", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase3, (CharSequence) "genymotion", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) lowerCase4, (CharSequence) "sdk", false, 2, (Object) null)) {
            return true;
        }
        String str3 = lowerCase5;
        return StringsKt.contains$default((CharSequence) str3, (CharSequence) "goldfish", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str3, (CharSequence) "ranchu", false, 2, (Object) null);
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0038  */
    public static final boolean maybeFallbackToBrowserSnifferAfterPlaybackError(final PlayerFragment playerFragment, PlaybackException error) {
        boolean z;
        String message;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(error, "error");
        if (playerFragment.getContext() == null) {
            return false;
        }
        Throwable cause = error.getCause();
        if (cause instanceof HttpDataSource.InvalidResponseCodeException) {
            HttpDataSource.InvalidResponseCodeException invalidResponseCodeException = (HttpDataSource.InvalidResponseCodeException) cause;
            if (invalidResponseCodeException.responseCode == 404 || invalidResponseCodeException.responseCode == 403 || invalidResponseCodeException.responseCode == 410 || invalidResponseCodeException.responseCode == 500) {
                z = true;
            } else {
                z = false;
            }
        } else {
            z = false;
        }
        boolean z2 = error.errorCode == 2004 || error.errorCode == 2005;
        if (!z && !z2) {
            return false;
        }
        if (Intrinsics.areEqual(playerFragment.getPlaybackMode(), "live") && playerFragment.getIsRadioMode()) {
            return false;
        }
        final String webPageUrl = playerFragment.getWebPageUrl();
        if (webPageUrl == null && (webPageUrl = playerFragment.getIframeUrl()) == null) {
            VodSource currentVodSource = playerFragment.getCurrentVodSource();
            webPageUrl = currentVodSource != null ? currentVodSource.getServerUrl() : null;
        }
        String str = webPageUrl;
        if (str == null || StringsKt.isBlank(str)) {
            return false;
        }
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        if (jElapsedRealtime - playerFragment.getLastBrowserFallbackAtMs() < 15000) {
            Log.w(playerFragment.getTAG_PLAYER(), "Browser fallback cooldown aktif (15s), tekrar tetiklenmiyor");
            return false;
        }
        playerFragment.setLastBrowserFallbackAtMs$app_release(jElapsedRealtime);
        String tag_player = playerFragment.getTAG_PLAYER();
        if (cause == null || (message = cause.getMessage()) == null) {
            message = error.getMessage();
        }
        Log.w(tag_player, "⚠️ Çözülen akış oynatılamadı (" + message + "), WebBrowser canlı koklayıcıya (Gecko fallback) otomatik devrediliyor: " + webPageUrl);
        FragmentActivity activity = playerFragment.getActivity();
        if (activity != null) {
            activity.runOnUiThread(new Runnable() { // from class: com.gunes.tv.PlayerFragmentSetupKt$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    PlayerFragmentSetupKt.maybeFallbackToBrowserSnifferAfterPlaybackError$lambda$0(playerFragment, webPageUrl);
                }
            });
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void maybeFallbackToBrowserSnifferAfterPlaybackError$lambda$0(PlayerFragment playerFragment, String str) {
        if (playerFragment.isAdded()) {
            PlayerFragmentVodPlaybackKt.startAutoDispatchSniffer(playerFragment, str, true);
        }
    }

    public static final void showWebStreamExpiredDialog(final PlayerFragment playerFragment) {
        Context context;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        final String webPageUrl = playerFragment.getWebPageUrl();
        if (webPageUrl == null || (context = playerFragment.getContext()) == null || !playerFragment.isAdded()) {
            return;
        }
        new AlertDialog.Builder(context).setTitle(R.string.ui_browser_stream_expired_title).setMessage(R.string.ui_browser_stream_expired_message).setPositiveButton(R.string.ui_browser_open_in_browser, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentSetupKt$$ExternalSyntheticLambda4
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                PlayerFragmentSetupKt.showWebStreamExpiredDialog$lambda$0(playerFragment, webPageUrl, dialogInterface, i);
            }
        }).setNegativeButton(R.string.common_cancel, new DialogInterface.OnClickListener() { // from class: com.gunes.tv.PlayerFragmentSetupKt$$ExternalSyntheticLambda5
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                PlayerFragmentSetupKt.showWebStreamExpiredDialog$lambda$1(playerFragment, dialogInterface, i);
            }
        }).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showWebStreamExpiredDialog$lambda$0(PlayerFragment playerFragment, String str, DialogInterface dialogInterface, int i) {
        dialogInterface.dismiss();
        try {
            Result.Companion companion = Result.INSTANCE;
            playerFragment.getParentFragmentManager().popBackStack("web_player", 1);
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        FragmentActivity activity = playerFragment.getActivity();
        MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
        if (mainActivity != null) {
            mainActivity.openWebBrowser(str, true);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void showWebStreamExpiredDialog$lambda$1(PlayerFragment playerFragment, DialogInterface dialogInterface, int i) {
        dialogInterface.dismiss();
        try {
            Result.Companion companion = Result.INSTANCE;
            playerFragment.getParentFragmentManager().popBackStack("web_player", 1);
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    public static final boolean isWatchtivoOrStalkerLiveUrl(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str = lowerCase;
        return (StringsKt.contains$default((CharSequence) str, (CharSequence) "/play/live.php", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/stalker_portal/", false, 2, (Object) null) || (StringsKt.contains$default((CharSequence) str, (CharSequence) "live.php", false, 2, (Object) null) && StringsKt.contains$default((CharSequence) str, (CharSequence) "stream=", false, 2, (Object) null))) || (StringsKt.contains$default((CharSequence) str, (CharSequence) "watchtivo", false, 2, (Object) null) || (StringsKt.contains$default((CharSequence) str, (CharSequence) "mac=", false, 2, (Object) null) && (StringsKt.contains$default((CharSequence) str, (CharSequence) "stream=", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "extension=", false, 2, (Object) null))));
    }

    public static final boolean isXtreamLiveUrl(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        String string = StringsKt.trim((CharSequence) url).toString();
        String lowerCase = string.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        int iIndexOf$default = StringsKt.indexOf$default((CharSequence) lowerCase, "/live/", 0, false, 6, (Object) null);
        if (iIndexOf$default == -1) {
            return false;
        }
        String strSubstring = string.substring(iIndexOf$default + 6);
        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        String strTrim = StringsKt.trim(StringsKt.substringBefore$default(StringsKt.substringBefore$default(strSubstring, '?', (String) null, 2, (Object) null), '#', (String) null, 2, (Object) null), '/');
        if (StringsKt.isBlank(strTrim)) {
            return false;
        }
        List listSplit$default = StringsKt.split$default((CharSequence) strTrim, new char[]{'/'}, false, 0, 6, (Object) null);
        ArrayList arrayList = new ArrayList();
        for (Object obj : listSplit$default) {
            if (!StringsKt.isBlank((String) obj)) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        if (arrayList2.size() < 3) {
            return false;
        }
        String lowerCase2 = ((String) CollectionsKt.last((List) arrayList2)).toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
        int iHashCode = lowerCase2.hashCode();
        return iHashCode == 701636069 ? !lowerCase2.equals("index.m3u8") : !(iHashCode == 771122405 ? lowerCase2.equals("playlist.m3u8") : iHashCode == 1175623253 && lowerCase2.equals("master.m3u8"));
    }

    public static final String normalizeLiveStreamUrl(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        String strRemoveSuffix = StringsKt.removeSuffix(StringsKt.trim((CharSequence) url).toString(), (CharSequence) "/");
        if (isWatchtivoOrStalkerLiveUrl(strRemoveSuffix)) {
            String str = strRemoveSuffix;
            if (!StringsKt.contains((CharSequence) str, (CharSequence) "play_token=", true) && StringsKt.contains((CharSequence) str, (CharSequence) "extension=ts", true)) {
                return StringsKt.replace(strRemoveSuffix, "extension=ts", "extension=m3u8", true);
            }
        } else {
            if (!isXtreamLiveUrl(strRemoveSuffix)) {
                return url;
            }
            if (StringsKt.endsWith(strRemoveSuffix, ".ts", true)) {
                String strSubstring = strRemoveSuffix.substring(0, strRemoveSuffix.length() - 3);
                Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                return strSubstring + ".m3u8";
            }
            String str2 = strRemoveSuffix;
            if (StringsKt.contains((CharSequence) str2, (CharSequence) ".ts?", true)) {
                return StringsKt.replaceFirst(strRemoveSuffix, ".ts?", ".m3u8?", true);
            }
            if (StringsKt.contains((CharSequence) str2, (CharSequence) "extension=ts", true)) {
                return StringsKt.replace(strRemoveSuffix, "extension=ts", "extension=m3u8", true);
            }
        }
        return strRemoveSuffix;
    }

    public static final String normalizeStalkerLiveUrl(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        return normalizeLiveStreamUrl(url);
    }

    public static final boolean isDynamicTokenHlsUrl(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        String lowerCase = url.toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        String str = lowerCase;
        return (StringsKt.contains$default((CharSequence) str, (CharSequence) "extension=m3u8", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) ".m3u8", false, 2, (Object) null)) && (isWatchtivoOrStalkerLiveUrl(url) || isXtreamLiveUrl(url) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/stalker_portal/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) str, (CharSequence) "/portal.php", false, 2, (Object) null));
    }

    public static final String toRawTsLiveUrl(String url) {
        String strReplace;
        Intrinsics.checkNotNullParameter(url, "url");
        String strRemoveSuffix = StringsKt.removeSuffix(StringsKt.trim((CharSequence) url).toString(), (CharSequence) "/");
        if (isWatchtivoOrStalkerLiveUrl(strRemoveSuffix)) {
            String str = strRemoveSuffix;
            if (!StringsKt.contains((CharSequence) str, (CharSequence) "extension=m3u8", true)) {
                return null;
            }
            String strReplace2 = new Regex("extension=m3u8", RegexOption.IGNORE_CASE).replace(str, "extension=ts");
            if (Intrinsics.areEqual(strReplace2, strRemoveSuffix)) {
                return null;
            }
            return strReplace2;
        }
        if (isXtreamLiveUrl(strRemoveSuffix)) {
            if (StringsKt.endsWith(strRemoveSuffix, ".m3u8", true)) {
                String strSubstring = strRemoveSuffix.substring(0, strRemoveSuffix.length() - 5);
                Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
                strReplace = strSubstring + ".ts";
            } else {
                String str2 = strRemoveSuffix;
                if (StringsKt.contains((CharSequence) str2, (CharSequence) ".m3u8?", true)) {
                    strReplace = new Regex("\\.m3u8\\?", RegexOption.IGNORE_CASE).replaceFirst(str2, ".ts?");
                } else if (StringsKt.contains((CharSequence) str2, (CharSequence) "extension=m3u8", true)) {
                    strReplace = new Regex("extension=m3u8", RegexOption.IGNORE_CASE).replace(str2, "extension=ts");
                }
            }
            if (!Intrinsics.areEqual(strReplace, strRemoveSuffix)) {
                return strReplace;
            }
        }
        return null;
    }

    public static final String toHlsLiveUrl(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        String strRemoveSuffix = StringsKt.removeSuffix(StringsKt.trim((CharSequence) url).toString(), (CharSequence) "/");
        String strNormalizeLiveStreamUrl = normalizeLiveStreamUrl(strRemoveSuffix);
        if (Intrinsics.areEqual(strNormalizeLiveStreamUrl, strRemoveSuffix) || Intrinsics.areEqual(strNormalizeLiveStreamUrl, url)) {
            return null;
        }
        return strNormalizeLiveStreamUrl;
    }

    public static final boolean canTryAlternateLiveTransport(String rawUrl, String effectiveUrl) {
        Intrinsics.checkNotNullParameter(rawUrl, "rawUrl");
        Intrinsics.checkNotNullParameter(effectiveUrl, "effectiveUrl");
        if (isWatchtivoOrStalkerLiveUrl(rawUrl) || isXtreamLiveUrl(rawUrl)) {
            return (toRawTsLiveUrl(effectiveUrl) == null && toHlsLiveUrl(effectiveUrl) == null && toRawTsLiveUrl(rawUrl) == null && toHlsLiveUrl(rawUrl) == null) ? false : true;
        }
        return false;
    }

    public static final boolean isDeviceNetworkAvailable(Context context) {
        Object objM11376constructorimpl;
        NetworkCapabilities networkCapabilities;
        if (context == null) {
            return true;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            Object systemService = context.getSystemService("connectivity");
            ConnectivityManager connectivityManager = systemService instanceof ConnectivityManager ? (ConnectivityManager) systemService : null;
            if (connectivityManager == null) {
                return true;
            }
            Network activeNetwork = connectivityManager.getActiveNetwork();
            if (activeNetwork == null || (networkCapabilities = connectivityManager.getNetworkCapabilities(activeNetwork)) == null) {
                return false;
            }
            objM11376constructorimpl = Result.m11376constructorimpl(Boolean.valueOf(networkCapabilities.hasCapability(12)));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
            objM11376constructorimpl = true;
        }
        return ((Boolean) objM11376constructorimpl).booleanValue();
    }

    public static final HlsProxyServer ensureLiveStreamProxyServer(PlayerFragment playerFragment, Map<String, String> headers) {
        HlsProxyServer liveStreamProxyServer;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(headers, "headers");
        if (playerFragment.getLiveStreamProxyServer() != null && (liveStreamProxyServer = playerFragment.getLiveStreamProxyServer()) != null && liveStreamProxyServer.getIsRunning()) {
            HlsProxyServer liveStreamProxyServer2 = playerFragment.getLiveStreamProxyServer();
            if (liveStreamProxyServer2 != null) {
                liveStreamProxyServer2.updateHeaders(headers);
            }
            return playerFragment.getLiveStreamProxyServer();
        }
        stopLiveStreamProxyServer(playerFragment);
        HlsProxyServer hlsProxyServer = new HlsProxyServer(8086, headers);
        if (!hlsProxyServer.startServer()) {
            Log.w(playerFragment.getTAG_PLAYER(), "Port 8086 meşgul, dinamik port (0) ile HlsProxyServer deneniyor...");
            hlsProxyServer = new HlsProxyServer(0, headers);
            if (!hlsProxyServer.startServer()) {
                Log.e(playerFragment.getTAG_PLAYER(), "LiveStreamProxyServer başlatılamadı!");
                return null;
            }
        }
        playerFragment.setLiveStreamProxyServer$app_release(hlsProxyServer);
        return hlsProxyServer;
    }

    public static final void stopLiveStreamProxyServer(PlayerFragment playerFragment) {
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        try {
            HlsProxyServer liveStreamProxyServer = playerFragment.getLiveStreamProxyServer();
            if (liveStreamProxyServer != null) {
                liveStreamProxyServer.stopServer();
            }
        } catch (Exception e) {
            Log.w(playerFragment.getTAG_PLAYER(), "Live stream proxy durdurma hatası: " + e.getMessage());
        }
        playerFragment.setLiveStreamProxyServer$app_release(null);
    }

    public static /* synthetic */ void handleDownloadInterception$default(PlayerFragment playerFragment, String str, Map map, List list, int i, Object obj) {
        if ((i & 4) != 0) {
            list = CollectionsKt.emptyList();
        }
        handleDownloadInterception(playerFragment, str, map, list);
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0035  */
    public static final void handleDownloadInterception(PlayerFragment playerFragment, String streamUrl, Map<String, String> map, List<IframeVideoExtractor.ExtractedSubtitle> subtitles) {
        String logo;
        Map<String, String> mapEmptyMap = map;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        Intrinsics.checkNotNullParameter(streamUrl, "streamUrl");
        Intrinsics.checkNotNullParameter(subtitles, "subtitles");
        Context context = playerFragment.getContext();
        if (context == null) {
            return;
        }
        FragmentActivity activity = playerFragment.getActivity();
        String downloadTargetTitle = playerFragment.getDownloadTargetTitle();
        if (downloadTargetTitle == null) {
            downloadTargetTitle = getDownloadItemTitle(playerFragment);
        } else {
            if (StringsKt.isBlank(downloadTargetTitle)) {
                downloadTargetTitle = null;
            }
            if (downloadTargetTitle == null) {
                downloadTargetTitle = getDownloadItemTitle(playerFragment);
            }
        }
        List<IframeVideoExtractor.ExtractedSubtitle> list = subtitles;
        if (list.isEmpty()) {
            List<IframeVideoExtractor.ExtractedSubtitle> directSubtitles$app_release = playerFragment.getDirectSubtitles$app_release();
            if (directSubtitles$app_release.isEmpty()) {
                directSubtitles$app_release = playerFragment.isSubtitleManagerInitialized$app_release() ? playerFragment.getSubtitleManager$app_release().getAvailableExternalSubtitles() : CollectionsKt.emptyList();
            }
            list = directSubtitles$app_release;
        }
        List<IframeVideoExtractor.ExtractedSubtitle> list2 = list;
        Log.d(playerFragment.getTAG_PLAYER(), "⬇️ [Download Intercept] İndirme yakalandı: title=" + downloadTargetTitle + ", url=" + StringsKt.take(streamUrl, 120) + ", headers=" + mapEmptyMap + ", subs=" + list2.size());
        Job playbackSetupJob = playerFragment.getPlaybackSetupJob();
        if (playbackSetupJob != null) {
            Job.DefaultImpls.cancel$default(playbackSetupJob, (CancellationException) null, 1, (Object) null);
        }
        Job vodPlaybackJob = playerFragment.getVodPlaybackJob();
        if (vodPlaybackJob != null) {
            Job.DefaultImpls.cancel$default(vodPlaybackJob, (CancellationException) null, 1, (Object) null);
        }
        PlayerFragmentIframeKt.stopIframeProxyServer(playerFragment);
        stopLiveStreamProxyServer(playerFragment);
        if (playerFragment.isPlayerInitialized$app_release()) {
            try {
                playerFragment.getPlayer$app_release().stop();
                playerFragment.getPlayer$app_release().clearMediaItems();
            } catch (Exception unused) {
            }
        }
        try {
            Fragment fragmentFindFragmentByTag = playerFragment.getParentFragmentManager().findFragmentByTag("auto_dispatch_browser");
            if (fragmentFindFragmentByTag != null) {
                playerFragment.getParentFragmentManager().beginTransaction().remove(fragmentFindFragmentByTag).commitAllowingStateLoss();
            }
        } catch (Exception unused2) {
        }
        if (playerFragment.getParentFragmentManager().getBackStackEntryCount() > 0) {
            playerFragment.getParentFragmentManager().popBackStack();
        } else {
            playerFragment.getParentFragmentManager().beginTransaction().remove(playerFragment).commitAllowingStateLoss();
        }
        String vodPosterUrl = playerFragment.getVodPosterUrl();
        if (vodPosterUrl == null) {
            Channel currentChannel = playerFragment.getCurrentChannel();
            logo = currentChannel != null ? currentChannel.getLogo() : null;
        } else {
            logo = vodPosterUrl;
        }
        if (activity != null && !activity.isFinishing() && !activity.isDestroyed()) {
            VideoDownloadManager videoDownloadManager = VideoDownloadManager.INSTANCE;
            FragmentActivity fragmentActivity = activity;
            if (mapEmptyMap == null) {
                mapEmptyMap = MapsKt.emptyMap();
            }
            videoDownloadManager.prepareAndPromptDownload(fragmentActivity, downloadTargetTitle, streamUrl, mapEmptyMap, list2, logo);
            return;
        }
        String str = downloadTargetTitle;
        String str2 = logo;
        VideoDownloadManager videoDownloadManager2 = VideoDownloadManager.INSTANCE;
        Context applicationContext = context.getApplicationContext();
        Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
        if (mapEmptyMap == null) {
            mapEmptyMap = MapsKt.emptyMap();
        }
        VideoDownloadManager.enqueueDownload$default(videoDownloadManager2, applicationContext, str, streamUrl, mapEmptyMap, list2, null, null, null, null, str2, null, 1504, null);
    }

    public static final String getDownloadItemTitle(PlayerFragment playerFragment) {
        String currentChannelName;
        String str;
        Intrinsics.checkNotNullParameter(playerFragment, "<this>");
        VodItem currentVodItem = playerFragment.getCurrentVodItem();
        if ((currentVodItem == null || (currentChannelName = currentVodItem.getName()) == null) && (currentChannelName = playerFragment.getCurrentChannelName()) == null && (currentChannelName = playerFragment.getIframeTitle()) == null) {
            currentChannelName = "Video";
        }
        if (playerFragment.getVodEpisodeNumber() == null) {
            return currentChannelName;
        }
        String str2 = " - Bölüm " + playerFragment.getVodEpisodeNumber();
        String vodEpisodeTitle = playerFragment.getVodEpisodeTitle();
        if (vodEpisodeTitle == null || StringsKt.isBlank(vodEpisodeTitle)) {
            str = "";
        } else {
            str = " (" + playerFragment.getVodEpisodeTitle() + ")";
        }
        return currentChannelName + str2 + str;
    }
}
