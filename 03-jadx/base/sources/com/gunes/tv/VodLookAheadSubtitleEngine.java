package com.gunes.tv;

import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.ViewParent;
import android.view.ViewPropertyAnimator;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.lifecycle.LifecycleCoroutineScope;
import androidx.media3.common.Format;
import androidx.media3.common.MediaItem;
import androidx.media3.common.MimeTypes;
import androidx.media3.common.PlaybackException;
import androidx.media3.common.PlaybackParameters;
import androidx.media3.common.Player;
import androidx.media3.common.Tracks;
import androidx.media3.common.audio.AudioProcessor;
import androidx.media3.common.audio.BaseAudioProcessor;
import androidx.media3.container.OpusUtil;
import androidx.media3.datasource.DefaultDataSource;
import androidx.media3.exoplayer.DefaultLoadControl;
import androidx.media3.exoplayer.DefaultRenderersFactory;
import androidx.media3.exoplayer.ExoPlayer;
import androidx.media3.exoplayer.Renderer;
import androidx.media3.exoplayer.audio.AudioSink;
import androidx.media3.exoplayer.audio.DefaultAudioSink;
import androidx.media3.exoplayer.dash.DashMediaSource;
import androidx.media3.exoplayer.hls.DefaultHlsExtractorFactory;
import androidx.media3.exoplayer.hls.HlsMediaSource;
import androidx.media3.exoplayer.mediacodec.MediaCodecSelector;
import androidx.media3.exoplayer.metadata.MetadataOutput;
import androidx.media3.exoplayer.source.MediaSource;
import androidx.media3.exoplayer.source.ProgressiveMediaSource;
import androidx.media3.exoplayer.text.TextOutput;
import androidx.media3.exoplayer.trackselection.DefaultTrackSelector;
import androidx.media3.exoplayer.upstream.DefaultLoadErrorHandlingPolicy;
import androidx.media3.exoplayer.upstream.LoadErrorHandlingPolicy;
import androidx.media3.exoplayer.video.VideoRendererEventListener;
import androidx.media3.extractor.DefaultExtractorsFactory;
import androidx.media3.ui.PlayerView;
import androidx.mediarouter.media.GlobalMediaRouter;
import com.google.android.gms.common.internal.ImagesContract;
import com.google.common.collect.UnmodifiableIterator;
import com.google.mlkit.nl.translate.TranslateLanguage;
import io.github.anilbeesetti.nextlib.media3ext.ffdecoder.NextRenderersFactory;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.concurrent.CancellationException;
import java.util.concurrent.CopyOnWriteArrayList;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.ranges.LongRange;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CompletableJob;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.JobKt__JobKt;
import kotlinx.coroutines.SupervisorKt;
import kotlinx.coroutines.channels.ChannelKt;
import kotlinx.coroutines.channels.SendChannel;

/* JADX INFO: compiled from: VodLookAheadSubtitleEngine.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000Ë\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0006\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\b\u001f\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0010\b\n\u0002\b\f*\u0001F\b\u0007\u0018\u0000 y2\u00020\u0001:\u0004yz{|BG\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\t\u0012\u001e\u0010\n\u001a\u001a\u0012\n\u0012\b\u0012\u0004\u0012\u00020\r0\f\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000f0\u000b¢\u0006\u0004\b\u0010\u0010\u0011J<\u0010H\u001a\u00020\u000f2\u0006\u0010I\u001a\u00020\u00192\b\u0010J\u001a\u0004\u0018\u00010\u000e2\u0006\u0010K\u001a\u00020\u00142\u0012\u0010L\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\u00162\u0006\u0010M\u001a\u00020\u000eJ\u0006\u0010N\u001a\u00020\u0019J\b\u0010O\u001a\u00020\u000fH\u0002J\u0006\u0010P\u001a\u00020@J\u0006\u0010Q\u001a\u00020\u000fJ\u0006\u0010R\u001a\u00020\u0019J\u001e\u0010S\u001a\u00020\u000f2\u0006\u0010T\u001a\u00020 2\f\u0010U\u001a\b\u0012\u0004\u0012\u00020605H\u0002J\u0010\u0010V\u001a\u00020\u000f2\b\b\u0002\u0010W\u001a\u00020\u0019J\u0006\u0010X\u001a\u00020\u000fJ\b\u0010Y\u001a\u00020\u000eH\u0002J\u0016\u0010Z\u001a\u00020\u000f2\f\u0010[\u001a\b\u0012\u0004\u0012\u00020605H\u0002J\b\u0010\\\u001a\u00020\u000fH\u0002J\u001e\u0010]\u001a\u00020\u00192\u0006\u0010^\u001a\u00020 2\f\u0010U\u001a\b\u0012\u0004\u0012\u00020605H\u0002J\u0016\u0010_\u001a\u00020\u000f2\f\u0010U\u001a\b\u0012\u0004\u0012\u00020605H\u0002J\b\u0010`\u001a\u00020\u000fH\u0002J\u0010\u0010a\u001a\u00020\u000f2\u0006\u0010b\u001a\u00020 H\u0002J\b\u0010c\u001a\u00020\u000fH\u0002J,\u0010d\u001a\u00020e2\u0006\u0010J\u001a\u00020\u000e2\u0006\u0010K\u001a\u00020\u00142\u0012\u0010L\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\u0016H\u0002J\u001b\u0010f\u001a\u00020\u000f2\f\u0010g\u001a\b\u0012\u0004\u0012\u00020%0\fH\u0000¢\u0006\u0002\bhJ\u0018\u0010i\u001a\u00020\u000f2\u0006\u0010j\u001a\u00020 2\u0006\u0010k\u001a\u00020 H\u0002J\u0018\u0010l\u001a\u00020\u00192\u0006\u0010j\u001a\u00020 2\u0006\u0010k\u001a\u00020 H\u0002J\u0010\u0010m\u001a\u00020 2\u0006\u0010n\u001a\u00020 H\u0002J\b\u0010o\u001a\u00020\u000fH\u0002J\b\u0010p\u001a\u00020qH\u0002J\b\u0010r\u001a\u000209H\u0002J$\u0010s\u001a\u00020\u000f2\u0006\u0010t\u001a\u00020\u000e2\b\b\u0002\u0010u\u001a\u00020\u00192\b\b\u0002\u0010v\u001a\u00020 H\u0002J\b\u0010w\u001a\u00020\u000fH\u0002J\b\u0010x\u001a\u00020\u000fH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R&\u0010\n\u001a\u001a\u0012\n\u0012\b\u0012\u0004\u0012\u00020\r0\f\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000f0\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000e0\u0016X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0019X\u0082\u000e¢\u0006\u0002\n\u0000R\u001e\u0010\u001b\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u0019@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u001cR\u000e\u0010\u001d\u001a\u00020\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0019X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020 X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020 X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\"\u001a\u0004\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010#\u001a\b\u0012\u0004\u0012\u00020%0$X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010&\u001a\b\u0012\u0004\u0012\u00020'0$X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010(\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010)\u001a\u0004\u0018\u00010*X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010+\u001a\u0004\u0018\u00010,X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010-\u001a\u0004\u0018\u00010.X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010/\u001a\u0004\u0018\u00010.X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00100\u001a\u000201X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u00102\u001a\u000203X\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u00104\u001a\n\u0012\u0004\u0012\u000206\u0018\u000105X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u00107\u001a\u00020\u0019X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00108\u001a\u0004\u0018\u000109X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010:\u001a\u00020;X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010<\u001a\u00020=X\u0082\u0004¢\u0006\u0002\n\u0000R(\u0010>\u001a\u0010\u0012\u0004\u0012\u00020@\u0012\u0004\u0012\u00020\u000f\u0018\u00010?X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bA\u0010B\"\u0004\bC\u0010DR\u0010\u0010E\u001a\u00020FX\u0082\u0004¢\u0006\u0004\n\u0002\u0010G¨\u0006}"}, d2 = {"Lcom/gunes/tv/VodLookAheadSubtitleEngine;", "", "context", "Landroid/content/Context;", "mainPlayer", "Landroidx/media3/exoplayer/ExoPlayer;", "playerView", "Landroidx/media3/ui/PlayerView;", "lifecycleScope", "Landroidx/lifecycle/LifecycleCoroutineScope;", "onCuesUpdated", "Lkotlin/Function2;", "", "Lcom/gunes/tv/SubtitleParserHelper$TimedCue;", "", "", "<init>", "(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;Landroidx/media3/ui/PlayerView;Landroidx/lifecycle/LifecycleCoroutineScope;Lkotlin/jvm/functions/Function2;)V", "mediaUrl", "mediaFormat", "Lcom/gunes/tv/MediaSourceType;", "requestHeaders", "", "contentKey", "isVodEligible", "", "value", "isRunning", "()Z", "statusSummary", "statusError", "extractedHeadMs", "", "cachedMainPlayerPosMs", "cachedDetectedTrackLang", "segments", "Ljava/util/concurrent/CopyOnWriteArrayList;", "Lcom/gunes/tv/AiSubtitleSettingsManager$AiSubtitleSegment;", "coveredRanges", "Lkotlin/ranges/LongRange;", "lookAheadPlayer", "lookAheadTrackSelector", "Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;", "captureProcessor", "Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;", "coordinatorJob", "Lkotlinx/coroutines/Job;", "workerJob", "workerJobSupervisor", "Lkotlinx/coroutines/CompletableJob;", "workerScope", "Lkotlinx/coroutines/CoroutineScope;", "chunkChannel", "Lkotlinx/coroutines/channels/Channel;", "Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;", "usingLiveTapFallback", "statusPillView", "Landroid/widget/TextView;", "mainHandler", "Landroid/os/Handler;", "autoHidePillRunnable", "Ljava/lang/Runnable;", "onStatusChanged", "Lkotlin/Function1;", "Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;", "getOnStatusChanged", "()Lkotlin/jvm/functions/Function1;", "setOnStatusChanged", "(Lkotlin/jvm/functions/Function1;)V", "mainPlayerListener", "com/gunes/tv/VodLookAheadSubtitleEngine$mainPlayerListener$1", "Lcom/gunes/tv/VodLookAheadSubtitleEngine$mainPlayerListener$1;", "configureMediaContext", "isVodMode", ImagesContract.URL, "format", "headers", "key", "isEligibleForCurrentPlayback", "refreshMainThreadSnapshots", "getCurrentStatus", "refreshDisplayModeImmediately", "start", "attachOneShotInstantFirstChunkTap", "anchorPosMs", "outChannel", "stop", "clearMemory", "release", "detectEffectiveSpokenLanguage", "startWorkerPipeline", "ch", "startCoordinatorLoop", "setupLookAheadExtractor", "startPositionMs", "activateLiveAudioTapFallback", "detachLiveAudioTap", "realignExtractorToPosition", "targetPosMs", "releaseLookAheadPlayer", "buildAudioOnlyMediaSource", "Landroidx/media3/exoplayer/source/MediaSource;", "mergeNewSegments", "incoming", "mergeNewSegments$app_release", "markRangeCovered", "startMs", "endMs", "isRangeAlreadyCovered", "findNextUncoveredTimestamp", "fromMs", "publishCurrentCues", "currentLeadSeconds", "", "ensureStatusPill", "updateStatus", "text", "isError", "showPillMs", "hideStatusPillImmediate", "notifyStatusListeners", "Companion", "CapturedAudioChunk", "EngineStatus", "Capture16kMonoAudioProcessor", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class VodLookAheadSubtitleEngine {
    private static final long INITIAL_CHUNK_MS = 10000;
    private static final float LOOKAHEAD_SPEED = 2.2f;
    private static final long MAX_LEAD_AHEAD_MS = 85000;
    private static final long RESUME_LEAD_BELOW_MS = 45000;
    private static final long SEEK_REALIGN_THRESHOLD_MS = 4500;
    private static final long STEADY_CHUNK_MS = 22000;
    private static final String TAG = "VodAiSubtitleEngine";
    private final Runnable autoHidePillRunnable;
    private volatile String cachedDetectedTrackLang;
    private volatile long cachedMainPlayerPosMs;
    private Capture16kMonoAudioProcessor captureProcessor;
    private kotlinx.coroutines.channels.Channel<CapturedAudioChunk> chunkChannel;
    private String contentKey;
    private final Context context;
    private Job coordinatorJob;
    private final CopyOnWriteArrayList<LongRange> coveredRanges;
    private volatile long extractedHeadMs;
    private volatile boolean isRunning;
    private boolean isVodEligible;
    private final LifecycleCoroutineScope lifecycleScope;
    private ExoPlayer lookAheadPlayer;
    private DefaultTrackSelector lookAheadTrackSelector;
    private final Handler mainHandler;
    private final ExoPlayer mainPlayer;
    private final VodLookAheadSubtitleEngine$mainPlayerListener$1 mainPlayerListener;
    private MediaSourceType mediaFormat;
    private String mediaUrl;
    private final Function2<List<SubtitleParserHelper.TimedCue>, String, Unit> onCuesUpdated;
    private Function1<? super EngineStatus, Unit> onStatusChanged;
    private final PlayerView playerView;
    private Map<String, String> requestHeaders;
    private final CopyOnWriteArrayList<AiSubtitleSettingsManager.AiSubtitleSegment> segments;
    private volatile boolean statusError;
    private TextView statusPillView;
    private volatile String statusSummary;
    private boolean usingLiveTapFallback;
    private Job workerJob;
    private final CompletableJob workerJobSupervisor;
    private final CoroutineScope workerScope;
    public static final int $stable = 8;

    /* JADX INFO: compiled from: VodLookAheadSubtitleEngine.kt */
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
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v14, types: [com.gunes.tv.VodLookAheadSubtitleEngine$mainPlayerListener$1] */
    public VodLookAheadSubtitleEngine(Context context, ExoPlayer mainPlayer, PlayerView playerView, LifecycleCoroutineScope lifecycleScope, Function2<? super List<SubtitleParserHelper.TimedCue>, ? super String, Unit> onCuesUpdated) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(mainPlayer, "mainPlayer");
        Intrinsics.checkNotNullParameter(playerView, "playerView");
        Intrinsics.checkNotNullParameter(lifecycleScope, "lifecycleScope");
        Intrinsics.checkNotNullParameter(onCuesUpdated, "onCuesUpdated");
        this.context = context;
        this.mainPlayer = mainPlayer;
        this.playerView = playerView;
        this.lifecycleScope = lifecycleScope;
        this.onCuesUpdated = onCuesUpdated;
        this.mediaFormat = MediaSourceType.UNKNOWN;
        this.requestHeaders = MapsKt.emptyMap();
        this.contentKey = "generic_vod";
        this.statusSummary = "Hazır";
        this.segments = new CopyOnWriteArrayList<>();
        this.coveredRanges = new CopyOnWriteArrayList<>();
        CompletableJob completableJobSupervisorJob$default = SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null);
        this.workerJobSupervisor = completableJobSupervisorJob$default;
        this.workerScope = CoroutineScopeKt.CoroutineScope(Dispatchers.getDefault().plus(completableJobSupervisorJob$default));
        this.mainHandler = new Handler(Looper.getMainLooper());
        this.autoHidePillRunnable = new Runnable() { // from class: com.gunes.tv.VodLookAheadSubtitleEngine$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                VodLookAheadSubtitleEngine.autoHidePillRunnable$lambda$0(this.f$0);
            }
        };
        ?? r2 = new Player.Listener() { // from class: com.gunes.tv.VodLookAheadSubtitleEngine$mainPlayerListener$1
            @Override // androidx.media3.common.Player.Listener
            public void onTracksChanged(Tracks tracks) {
                Intrinsics.checkNotNullParameter(tracks, "tracks");
                this.this$0.refreshMainThreadSnapshots();
            }

            @Override // androidx.media3.common.Player.Listener
            public void onPositionDiscontinuity(Player.PositionInfo oldPosition, Player.PositionInfo newPosition, int reason) {
                Intrinsics.checkNotNullParameter(oldPosition, "oldPosition");
                Intrinsics.checkNotNullParameter(newPosition, "newPosition");
                this.this$0.cachedMainPlayerPosMs = RangesKt.coerceAtLeast(newPosition.positionMs, 0L);
                if (this.this$0.getIsRunning()) {
                    if (reason == 1 || reason == 2) {
                        long jCoerceAtLeast = RangesKt.coerceAtLeast(newPosition.positionMs, 0L);
                        if (Math.abs(jCoerceAtLeast - oldPosition.positionMs) >= 4500) {
                            this.this$0.realignExtractorToPosition(jCoerceAtLeast);
                        }
                    }
                }
            }
        };
        this.mainPlayerListener = r2;
        mainPlayer.addListener((Player.Listener) r2);
    }

    public static final /* synthetic */ int access$currentLeadSeconds(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine) {
        return vodLookAheadSubtitleEngine.currentLeadSeconds();
    }

    public static final /* synthetic */ String access$detectEffectiveSpokenLanguage(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine) {
        return vodLookAheadSubtitleEngine.detectEffectiveSpokenLanguage();
    }

    public static final /* synthetic */ long access$getCachedMainPlayerPosMs$p(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine) {
        return vodLookAheadSubtitleEngine.cachedMainPlayerPosMs;
    }

    public static final /* synthetic */ String access$getContentKey$p(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine) {
        return vodLookAheadSubtitleEngine.contentKey;
    }

    public static final /* synthetic */ Context access$getContext$p(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine) {
        return vodLookAheadSubtitleEngine.context;
    }

    public static final /* synthetic */ CopyOnWriteArrayList access$getCoveredRanges$p(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine) {
        return vodLookAheadSubtitleEngine.coveredRanges;
    }

    public static final /* synthetic */ long access$getExtractedHeadMs$p(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine) {
        return vodLookAheadSubtitleEngine.extractedHeadMs;
    }

    public static final /* synthetic */ CopyOnWriteArrayList access$getSegments$p(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine) {
        return vodLookAheadSubtitleEngine.segments;
    }

    public static final /* synthetic */ boolean access$getUsingLiveTapFallback$p(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine) {
        return vodLookAheadSubtitleEngine.usingLiveTapFallback;
    }

    public static final /* synthetic */ boolean access$isRangeAlreadyCovered(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine, long j, long j2) {
        return vodLookAheadSubtitleEngine.isRangeAlreadyCovered(j, j2);
    }

    public static final /* synthetic */ void access$markRangeCovered(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine, long j, long j2) {
        vodLookAheadSubtitleEngine.markRangeCovered(j, j2);
    }

    /* JADX INFO: compiled from: VodLookAheadSubtitleEngine.kt */
    @Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\u0017\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0006HÆ\u0003J'\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0006HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0018HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r¨\u0006\u0019"}, d2 = {"Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;", "", "startMs", "", "durationMs", "pcm16Mono", "", "<init>", "(JJ[S)V", "getStartMs", "()J", "getDurationMs", "getPcm16Mono", "()[S", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class CapturedAudioChunk {
        public static final int $stable = 8;
        private final long durationMs;
        private final short[] pcm16Mono;
        private final long startMs;

        public static /* synthetic */ CapturedAudioChunk copy$default(CapturedAudioChunk capturedAudioChunk, long j, long j2, short[] sArr, int i, Object obj) {
            if ((i & 1) != 0) {
                j = capturedAudioChunk.startMs;
            }
            long j3 = j;
            if ((i & 2) != 0) {
                j2 = capturedAudioChunk.durationMs;
            }
            long j4 = j2;
            if ((i & 4) != 0) {
                sArr = capturedAudioChunk.pcm16Mono;
            }
            return capturedAudioChunk.copy(j3, j4, sArr);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final long getStartMs() {
            return this.startMs;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final long getDurationMs() {
            return this.durationMs;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final short[] getPcm16Mono() {
            return this.pcm16Mono;
        }

        public final CapturedAudioChunk copy(long startMs, long durationMs, short[] pcm16Mono) {
            Intrinsics.checkNotNullParameter(pcm16Mono, "pcm16Mono");
            return new CapturedAudioChunk(startMs, durationMs, pcm16Mono);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof CapturedAudioChunk)) {
                return false;
            }
            CapturedAudioChunk capturedAudioChunk = (CapturedAudioChunk) other;
            return this.startMs == capturedAudioChunk.startMs && this.durationMs == capturedAudioChunk.durationMs && Intrinsics.areEqual(this.pcm16Mono, capturedAudioChunk.pcm16Mono);
        }

        public int hashCode() {
            return (((Long.hashCode(this.startMs) * 31) + Long.hashCode(this.durationMs)) * 31) + Arrays.hashCode(this.pcm16Mono);
        }

        public String toString() {
            return "CapturedAudioChunk(startMs=" + this.startMs + ", durationMs=" + this.durationMs + ", pcm16Mono=" + Arrays.toString(this.pcm16Mono) + ")";
        }

        public CapturedAudioChunk(long j, long j2, short[] pcm16Mono) {
            Intrinsics.checkNotNullParameter(pcm16Mono, "pcm16Mono");
            this.startMs = j;
            this.durationMs = j2;
            this.pcm16Mono = pcm16Mono;
        }

        public final long getStartMs() {
            return this.startMs;
        }

        public final long getDurationMs() {
            return this.durationMs;
        }

        public final short[] getPcm16Mono() {
            return this.pcm16Mono;
        }
    }

    /* JADX INFO: compiled from: VodLookAheadSubtitleEngine.kt */
    @Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0015\b\u0087\b\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\u0007\u0012\b\b\u0002\u0010\t\u001a\u00020\u0003¢\u0006\u0004\b\n\u0010\u000bJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0007HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0007HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J;\u0010\u0017\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\u00072\b\b\u0002\u0010\t\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0018\u001a\u00020\u00032\b\u0010\u0019\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001a\u001a\u00020\u0007HÖ\u0001J\t\u0010\u001b\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0002\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\b\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010R\u0011\u0010\t\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\f¨\u0006\u001c"}, d2 = {"Lcom/gunes/tv/VodLookAheadSubtitleEngine$EngineStatus;", "", "isActive", "", "summaryText", "", "leadSeconds", "", "generatedCueCount", "isError", "<init>", "(ZLjava/lang/String;IIZ)V", "()Z", "getSummaryText", "()Ljava/lang/String;", "getLeadSeconds", "()I", "getGeneratedCueCount", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class EngineStatus {
        public static final int $stable = 0;
        private final int generatedCueCount;
        private final boolean isActive;
        private final boolean isError;
        private final int leadSeconds;
        private final String summaryText;

        public static /* synthetic */ EngineStatus copy$default(EngineStatus engineStatus, boolean z, String str, int i, int i2, boolean z2, int i3, Object obj) {
            if ((i3 & 1) != 0) {
                z = engineStatus.isActive;
            }
            if ((i3 & 2) != 0) {
                str = engineStatus.summaryText;
            }
            if ((i3 & 4) != 0) {
                i = engineStatus.leadSeconds;
            }
            if ((i3 & 8) != 0) {
                i2 = engineStatus.generatedCueCount;
            }
            if ((i3 & 16) != 0) {
                z2 = engineStatus.isError;
            }
            boolean z3 = z2;
            int i4 = i;
            return engineStatus.copy(z, str, i4, i2, z3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final boolean getIsActive() {
            return this.isActive;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getSummaryText() {
            return this.summaryText;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final int getLeadSeconds() {
            return this.leadSeconds;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final int getGeneratedCueCount() {
            return this.generatedCueCount;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final boolean getIsError() {
            return this.isError;
        }

        public final EngineStatus copy(boolean isActive, String summaryText, int leadSeconds, int generatedCueCount, boolean isError) {
            Intrinsics.checkNotNullParameter(summaryText, "summaryText");
            return new EngineStatus(isActive, summaryText, leadSeconds, generatedCueCount, isError);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof EngineStatus)) {
                return false;
            }
            EngineStatus engineStatus = (EngineStatus) other;
            return this.isActive == engineStatus.isActive && Intrinsics.areEqual(this.summaryText, engineStatus.summaryText) && this.leadSeconds == engineStatus.leadSeconds && this.generatedCueCount == engineStatus.generatedCueCount && this.isError == engineStatus.isError;
        }

        public int hashCode() {
            return (((((((Boolean.hashCode(this.isActive) * 31) + this.summaryText.hashCode()) * 31) + Integer.hashCode(this.leadSeconds)) * 31) + Integer.hashCode(this.generatedCueCount)) * 31) + Boolean.hashCode(this.isError);
        }

        public String toString() {
            return "EngineStatus(isActive=" + this.isActive + ", summaryText=" + this.summaryText + ", leadSeconds=" + this.leadSeconds + ", generatedCueCount=" + this.generatedCueCount + ", isError=" + this.isError + ")";
        }

        public EngineStatus(boolean z, String summaryText, int i, int i2, boolean z2) {
            Intrinsics.checkNotNullParameter(summaryText, "summaryText");
            this.isActive = z;
            this.summaryText = summaryText;
            this.leadSeconds = i;
            this.generatedCueCount = i2;
            this.isError = z2;
        }

        public /* synthetic */ EngineStatus(boolean z, String str, int i, int i2, boolean z2, int i3, DefaultConstructorMarker defaultConstructorMarker) {
            this(z, str, i, i2, (i3 & 16) != 0 ? false : z2);
        }

        public final boolean isActive() {
            return this.isActive;
        }

        public final String getSummaryText() {
            return this.summaryText;
        }

        public final int getLeadSeconds() {
            return this.leadSeconds;
        }

        public final int getGeneratedCueCount() {
            return this.generatedCueCount;
        }

        public final boolean isError() {
            return this.isError;
        }
    }

    /* JADX INFO: renamed from: isRunning, reason: from getter */
    public final boolean getIsRunning() {
        return this.isRunning;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void autoHidePillRunnable$lambda$0(final VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine) {
        ViewPropertyAnimator viewPropertyAnimatorAnimate;
        ViewPropertyAnimator viewPropertyAnimatorAlpha;
        ViewPropertyAnimator duration;
        ViewPropertyAnimator viewPropertyAnimatorWithEndAction;
        TextView textView = vodLookAheadSubtitleEngine.statusPillView;
        if (textView == null || (viewPropertyAnimatorAnimate = textView.animate()) == null || (viewPropertyAnimatorAlpha = viewPropertyAnimatorAnimate.alpha(0.0f)) == null || (duration = viewPropertyAnimatorAlpha.setDuration(280L)) == null || (viewPropertyAnimatorWithEndAction = duration.withEndAction(new Runnable() { // from class: com.gunes.tv.VodLookAheadSubtitleEngine$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                VodLookAheadSubtitleEngine.autoHidePillRunnable$lambda$0$0(this.f$0);
            }
        })) == null) {
            return;
        }
        viewPropertyAnimatorWithEndAction.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void autoHidePillRunnable$lambda$0$0(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine) {
        TextView textView = vodLookAheadSubtitleEngine.statusPillView;
        if (textView != null) {
            textView.setVisibility(8);
        }
    }

    public final Function1<EngineStatus, Unit> getOnStatusChanged() {
        return this.onStatusChanged;
    }

    public final void setOnStatusChanged(Function1<? super EngineStatus, Unit> function1) {
        this.onStatusChanged = function1;
    }

    public final void configureMediaContext(boolean isVodMode, String url, MediaSourceType format, Map<String, String> headers, String key) {
        String str;
        Intrinsics.checkNotNullParameter(format, "format");
        Intrinsics.checkNotNullParameter(headers, "headers");
        Intrinsics.checkNotNullParameter(key, "key");
        boolean z = false;
        boolean z2 = (Intrinsics.areEqual(this.mediaUrl, url) && Intrinsics.areEqual(this.contentKey, key)) ? false : true;
        if (isVodMode && (str = url) != null && !StringsKt.isBlank(str)) {
            z = true;
        }
        this.isVodEligible = z;
        this.mediaUrl = url;
        this.mediaFormat = format;
        this.requestHeaders = headers;
        this.contentKey = key;
        if (!z) {
            stop(true);
        } else if (z2 && this.isRunning) {
            stop(true);
        }
    }

    public final boolean isEligibleForCurrentPlayback() {
        String str;
        return (!this.isVodEligible || (str = this.mediaUrl) == null || StringsKt.isBlank(str)) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void refreshMainThreadSnapshots() {
        Object objM11376constructorimpl;
        if (Intrinsics.areEqual(Looper.myLooper(), Looper.getMainLooper())) {
            try {
                Result.Companion companion = Result.INSTANCE;
                VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine = this;
                objM11376constructorimpl = Result.m11376constructorimpl(Long.valueOf(RangesKt.coerceAtLeast(this.mainPlayer.getCurrentPosition(), 0L)));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            Long lValueOf = Long.valueOf(this.cachedMainPlayerPosMs);
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = lValueOf;
            }
            this.cachedMainPlayerPosMs = ((Number) objM11376constructorimpl).longValue();
            Format audioFormat = this.mainPlayer.getAudioFormat();
            String strNormalizeSpokenLanguageCode = AiSubtitleSettingsManager.INSTANCE.normalizeSpokenLanguageCode(audioFormat != null ? audioFormat.language : null, audioFormat != null ? audioFormat.label : null);
            if (strNormalizeSpokenLanguageCode != null) {
                this.cachedDetectedTrackLang = strNormalizeSpokenLanguageCode;
                return;
            }
            UnmodifiableIterator<Tracks.Group> it = this.mainPlayer.getCurrentTracks().getGroups().iterator();
            Intrinsics.checkNotNullExpressionValue(it, "iterator(...)");
            while (it.hasNext()) {
                Tracks.Group next = it.next();
                if (next.getType() == 1 && next.isSelected() && next.getMediaTrackGroup().length > 0) {
                    Format format = next.getMediaTrackGroup().getFormat(0);
                    Intrinsics.checkNotNullExpressionValue(format, "getFormat(...)");
                    String strNormalizeSpokenLanguageCode2 = AiSubtitleSettingsManager.INSTANCE.normalizeSpokenLanguageCode(format.language, format.label);
                    if (strNormalizeSpokenLanguageCode2 != null) {
                        this.cachedDetectedTrackLang = strNormalizeSpokenLanguageCode2;
                        return;
                    }
                }
            }
        }
    }

    public final EngineStatus getCurrentStatus() {
        Object objM11376constructorimpl;
        if (Intrinsics.areEqual(Looper.myLooper(), Looper.getMainLooper())) {
            try {
                Result.Companion companion = Result.INSTANCE;
                VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine = this;
                objM11376constructorimpl = Result.m11376constructorimpl(Long.valueOf(RangesKt.coerceAtLeast(this.mainPlayer.getCurrentPosition(), 0L)));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            Long lValueOf = Long.valueOf(this.cachedMainPlayerPosMs);
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = lValueOf;
            }
            this.cachedMainPlayerPosMs = ((Number) objM11376constructorimpl).longValue();
        }
        long j = this.cachedMainPlayerPosMs;
        return new EngineStatus(this.isRunning, this.statusSummary, (!this.isRunning || this.extractedHeadMs <= j) ? 0 : (int) ((this.extractedHeadMs - j) / 1000), this.segments.size(), this.statusError);
    }

    public final void refreshDisplayModeImmediately() {
        if (this.isRunning || !this.segments.isEmpty()) {
            publishCurrentCues();
        }
    }

    public final boolean start() {
        String groqApiKey;
        String geminiApiKey;
        if (!isEligibleForCurrentPlayback()) {
            return false;
        }
        AiSubtitleSettingsManager.Provider provider = AiSubtitleSettingsManager.INSTANCE.getProvider(this.context);
        if (provider == AiSubtitleSettingsManager.Provider.GEMINI_API && ((geminiApiKey = AiSubtitleSettingsManager.INSTANCE.getGeminiApiKey(this.context)) == null || StringsKt.isBlank(geminiApiKey))) {
            updateStatus("⚠️ Önce Gemini API anahtarı ekleyin veya Ücretsiz AI modunu seçin", true, SEEK_REALIGN_THRESHOLD_MS);
            return false;
        }
        if (provider == AiSubtitleSettingsManager.Provider.GROQ_WHISPER && ((groqApiKey = AiSubtitleSettingsManager.INSTANCE.getGroqApiKey(this.context)) == null || StringsKt.isBlank(groqApiKey))) {
            updateStatus("⚠️ Önce Groq API anahtarı ekleyin veya Ücretsiz AI modunu seçin", true, SEEK_REALIGN_THRESHOLD_MS);
            return false;
        }
        stop(false);
        this.isRunning = true;
        this.usingLiveTapFallback = false;
        this.statusError = false;
        String targetLanguage = AiSubtitleSettingsManager.INSTANCE.getTargetLanguage(this.context);
        this.segments.clear();
        this.coveredRanges.clear();
        AiSubtitleSettingsManager.PersistedAiSubtitleCache persistedAiSubtitleCacheLoadCachedSubtitles = AiSubtitleSettingsManager.INSTANCE.loadCachedSubtitles(this.context, this.contentKey, targetLanguage);
        if (persistedAiSubtitleCacheLoadCachedSubtitles != null && !persistedAiSubtitleCacheLoadCachedSubtitles.getSegments().isEmpty()) {
            this.segments.addAll(CollectionsKt.sortedWith(persistedAiSubtitleCacheLoadCachedSubtitles.getSegments(), new Comparator() { // from class: com.gunes.tv.VodLookAheadSubtitleEngine$start$$inlined$sortedBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues(Long.valueOf(((AiSubtitleSettingsManager.AiSubtitleSegment) t).getStartMs()), Long.valueOf(((AiSubtitleSettingsManager.AiSubtitleSegment) t2).getStartMs()));
                }
            }));
            Iterator<T> it = persistedAiSubtitleCacheLoadCachedSubtitles.getCoveredRangesMs().iterator();
            while (it.hasNext()) {
                List list = (List) it.next();
                if (list.size() >= 2 && ((Number) list.get(1)).longValue() > ((Number) list.get(0)).longValue()) {
                    this.coveredRanges.add(new LongRange(((Number) list.get(0)).longValue(), ((Number) list.get(1)).longValue()));
                }
            }
            publishCurrentCues();
        } else {
            publishCurrentCues();
        }
        refreshMainThreadSnapshots();
        long j = this.cachedMainPlayerPosMs;
        long jFindNextUncoveredTimestamp = findNextUncoveredTimestamp(j);
        this.extractedHeadMs = jFindNextUncoveredTimestamp;
        kotlinx.coroutines.channels.Channel<CapturedAudioChunk> channelChannel$default = ChannelKt.Channel$default(6, null, null, 6, null);
        this.chunkChannel = channelChannel$default;
        AiSubtitleSettingsManager.LanguageOption languageOptionFindTargetLanguageOption = AiSubtitleSettingsManager.INSTANCE.findTargetLanguageOption(targetLanguage);
        updateStatus("🤖 AI Altyazı hazırlanıyor (" + languageOptionFindTargetLanguageOption.getFlag() + " " + languageOptionFindTargetLanguageOption.getNativeName() + ")...", false, LiveStreamQualityMonitor.AUTO_SWITCH_COOLDOWN_MS);
        startWorkerPipeline(channelChannel$default);
        if (!isRangeAlreadyCovered(j, 6000 + j)) {
            attachOneShotInstantFirstChunkTap(j, channelChannel$default);
            jFindNextUncoveredTimestamp = Math.max(jFindNextUncoveredTimestamp, j + 7000);
        }
        if (!setupLookAheadExtractor(jFindNextUncoveredTimestamp, channelChannel$default)) {
            activateLiveAudioTapFallback(channelChannel$default);
        }
        startCoordinatorLoop();
        return true;
    }

    private final void attachOneShotInstantFirstChunkTap(final long anchorPosMs, final kotlinx.coroutines.channels.Channel<CapturedAudioChunk> outChannel) {
        final float[] fArr = new float[288000];
        final Ref.IntRef intRef = new Ref.IntRef();
        final Ref.IntRef intRef2 = new Ref.IntRef();
        intRef2.element = OpusUtil.SAMPLE_RATE;
        final Ref.BooleanRef booleanRef = new Ref.BooleanRef();
        GunesAudioProEngine.INSTANCE.setLivePcmTapListener(new GunesAudioProEngine.LivePcmTapListener() { // from class: com.gunes.tv.VodLookAheadSubtitleEngine.attachOneShotInstantFirstChunkTap.1
            @Override // com.gunes.tv.GunesAudioProEngine.LivePcmTapListener
            public void onRawPcmFrame(float monoSample, int sampleRateHz) {
                if (!VodLookAheadSubtitleEngine.this.getIsRunning() || booleanRef.element || VodLookAheadSubtitleEngine.this.usingLiveTapFallback) {
                    return;
                }
                if (sampleRateHz != intRef2.element && sampleRateHz > 0) {
                    intRef2.element = sampleRateHz;
                    intRef.element = 0;
                }
                int i = intRef.element;
                float[] fArr2 = fArr;
                if (i < fArr2.length) {
                    int i2 = intRef.element;
                    intRef.element = i2 + 1;
                    fArr2[i2] = monoSample;
                }
                if (intRef.element >= intRef2.element * 5 || intRef.element >= fArr.length) {
                    booleanRef.element = true;
                    if (!VodLookAheadSubtitleEngine.this.usingLiveTapFallback) {
                        GunesAudioProEngine.INSTANCE.setLivePcmTapListener(null);
                    }
                    short[] sArrResampleMonoFloatTo16kShort = Pcm16kWavUtils.INSTANCE.resampleMonoFloatTo16kShort(fArr, intRef.element, intRef2.element);
                    long jCoerceAtLeast = RangesKt.coerceAtLeast((((long) sArrResampleMonoFloatTo16kShort.length) * 1000) / ((long) 16000), 1000L);
                    if (sArrResampleMonoFloatTo16kShort.length == 0) {
                        return;
                    }
                    outChannel.mo10130trySendJP2dKIU(new CapturedAudioChunk(anchorPosMs, jCoerceAtLeast, sArrResampleMonoFloatTo16kShort));
                }
            }
        });
    }

    public static /* synthetic */ void stop$default(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        vodLookAheadSubtitleEngine.stop(z);
    }

    public final void stop(boolean clearMemory) {
        this.isRunning = false;
        Job job = this.coordinatorJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.coordinatorJob = null;
        Job job2 = this.workerJob;
        if (job2 != null) {
            Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
        }
        this.workerJob = null;
        JobKt__JobKt.cancelChildren$default((Job) this.workerJobSupervisor, (CancellationException) null, 1, (Object) null);
        kotlinx.coroutines.channels.Channel<CapturedAudioChunk> channel = this.chunkChannel;
        if (channel != null) {
            SendChannel.DefaultImpls.close$default(channel, null, 1, null);
        }
        this.chunkChannel = null;
        detachLiveAudioTap();
        releaseLookAheadPlayer();
        if (clearMemory) {
            this.segments.clear();
            this.coveredRanges.clear();
        }
        hideStatusPillImmediate();
        this.statusSummary = "Kapalı";
        this.statusError = false;
        notifyStatusListeners();
    }

    public final void release() {
        this.mainPlayer.removeListener(this.mainPlayerListener);
        stop(true);
        TextView textView = this.statusPillView;
        if (textView != null) {
            ViewParent parent = textView.getParent();
            FrameLayout frameLayout = parent instanceof FrameLayout ? (FrameLayout) parent : null;
            if (frameLayout != null) {
                frameLayout.removeView(textView);
            }
        }
        this.statusPillView = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String detectEffectiveSpokenLanguage() {
        String sourceLanguage = AiSubtitleSettingsManager.INSTANCE.getSourceLanguage(this.context);
        if (!Intrinsics.areEqual(sourceLanguage, "auto")) {
            return sourceLanguage;
        }
        if (Intrinsics.areEqual(Looper.myLooper(), Looper.getMainLooper())) {
            refreshMainThreadSnapshots();
        }
        String str = this.cachedDetectedTrackLang;
        return str == null ? "auto" : str;
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodLookAheadSubtitleEngine.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1", f = "VodLookAheadSubtitleEngine.kt", i = {0, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 9, 9, 9, 9, 9, 9, 9, 9, 9, 10, 10, 10, 10, 10, 10, 11, 11, 11, 11, 11, 11, 11}, l = {408, 421, 438, 447, 462, 478, 499, GlobalMediaRouter.CallbackHandler.MSG_PROVIDER_REMOVED, 535, 548, 559, 565}, m = "invokeSuspend", n = {"$this$launch", "$this$launch", "chunk", "chunkEndMs", "nowPosMs", "$this$launch", "chunk", "vad", "chunkEndMs", "nowPosMs", "leadSec", "$this$launch", "chunk", "vad", "chunkEndMs", "nowPosMs", "$this$launch", "chunk", "vad", "provider", "targetLang", "spokenLang", "voskLang", "chunkEndMs", "nowPosMs", "$this$launch", "chunk", "vad", "provider", "targetLang", "spokenLang", "voskLang", "rawPhrases", "resolvedSrc", "chunkEndMs", "nowPosMs", "$this$launch", "chunk", "vad", "provider", "targetLang", "spokenLang", "key", "wav", "chunkEndMs", "nowPosMs", "$this$launch", "chunk", "vad", "provider", "targetLang", "spokenLang", "key", "wav", "chunkEndMs", "nowPosMs", "$this$launch", "chunk", "vad", "provider", "targetLang", "spokenLang", "newSegments", "chunkEndMs", "nowPosMs", "wasEmptyBefore", "$this$launch", "chunk", "vad", "provider", "targetLang", "spokenLang", "newSegments", "chunkEndMs", "nowPosMs", "$this$launch", "chunk", "vad", "illegal", "chunkEndMs", "nowPosMs", "$this$launch", "chunk", "vad", "e", "chunkEndMs", "nowPosMs", "hasReadyAhead"}, s = {"L$0", "L$0", "L$2", "J$0", "J$1", "L$0", "L$2", "L$3", "J$0", "J$1", "I$0", "L$0", "L$2", "L$3", "J$0", "J$1", "L$0", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "J$0", "J$1", "L$0", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9", "J$0", "J$1", "L$0", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "J$0", "J$1", "L$0", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "J$0", "J$1", "L$0", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "J$0", "J$1", "Z$0", "L$0", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "J$0", "J$1", "L$0", "L$2", "L$3", "L$4", "J$0", "J$1", "L$0", "L$2", "L$3", "L$4", "J$0", "J$1", "I$0"}, v = 1)
    static final class C07281 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ kotlinx.coroutines.channels.Channel<CapturedAudioChunk> $ch;
        int I$0;
        long J$0;
        long J$1;
        private /* synthetic */ Object L$0;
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
        final /* synthetic */ VodLookAheadSubtitleEngine this$0;

        /* JADX INFO: renamed from: com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1$WhenMappings */
        /* JADX INFO: compiled from: VodLookAheadSubtitleEngine.kt */
        @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
        public static final /* synthetic */ class WhenMappings {
            public static final /* synthetic */ int[] $EnumSwitchMapping$0;

            static {
                int[] iArr = new int[AiSubtitleSettingsManager.Provider.values().length];
                try {
                    iArr[AiSubtitleSettingsManager.Provider.FREE_OFFLINE_NO_KEY.ordinal()] = 1;
                } catch (NoSuchFieldError unused) {
                }
                try {
                    iArr[AiSubtitleSettingsManager.Provider.GEMINI_API.ordinal()] = 2;
                } catch (NoSuchFieldError unused2) {
                }
                try {
                    iArr[AiSubtitleSettingsManager.Provider.GROQ_WHISPER.ordinal()] = 3;
                } catch (NoSuchFieldError unused3) {
                }
                $EnumSwitchMapping$0 = iArr;
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C07281(kotlinx.coroutines.channels.Channel<CapturedAudioChunk> channel, VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine, Continuation<? super C07281> continuation) {
            super(2, continuation);
            this.$ch = channel;
            this.this$0 = vodLookAheadSubtitleEngine;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C07281 c07281 = new C07281(this.$ch, this.this$0, continuation);
            c07281.L$0 = obj;
            return c07281;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07281) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Not initialized variable reg: 8, insn: 0x01b8: MOVE (r16 I:??[OBJECT, ARRAY]) = (r8 I:??[OBJECT, ARRAY]), block:B:40:0x01b5 */
        /* JADX WARN: Not initialized variable reg: 8, insn: 0x01c4: MOVE (r16 I:??[OBJECT, ARRAY]) = (r8 I:??[OBJECT, ARRAY]), block:B:44:0x01c2 */
        /* JADX WARN: Not initialized variable reg: 9, insn: 0x01ba: MOVE (r8 I:??[OBJECT, ARRAY]) = (r9 I:??[OBJECT, ARRAY]), block:B:40:0x01b5 */
        /* JADX WARN: Not initialized variable reg: 9, insn: 0x01c6: MOVE (r8 I:??[OBJECT, ARRAY]) = (r9 I:??[OBJECT, ARRAY]), block:B:44:0x01c2 */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:226:0x0791 -> B:73:0x02e7). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:322:0x095e -> B:323:0x095f). Please report as a decompilation issue!!! */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:72:0x02e6 -> B:73:0x02e7). Please report as a decompilation issue!!! */
        /*  JADX ERROR: Type inference failed
            jadx.core.utils.exceptions.JadxOverflowException: Type inference error: updates count limit reached with updateSeq = 25381. Try increasing type updates limit count.
            	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
            	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
            	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
            	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:79)
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r39) {
            /*
                Method dump skipped, instruction units count: 2538
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodLookAheadSubtitleEngine.C07281.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1$1, reason: invalid class name and collision with other inner class name */
        /* JADX INFO: compiled from: VodLookAheadSubtitleEngine.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1$1", f = "VodLookAheadSubtitleEngine.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class C01821 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;
            final /* synthetic */ VodLookAheadSubtitleEngine this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C01821(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine, Continuation<? super C01821> continuation) {
                super(2, continuation);
                this.this$0 = vodLookAheadSubtitleEngine;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C01821(this.this$0, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((C01821) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (this.this$0.getIsRunning() && this.this$0.extractedHeadMs < this.this$0.cachedMainPlayerPosMs + 5000) {
                    VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine = this.this$0;
                    vodLookAheadSubtitleEngine.realignExtractorToPosition(vodLookAheadSubtitleEngine.cachedMainPlayerPosMs + 8000);
                }
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1$2, reason: invalid class name */
        /* JADX INFO: compiled from: VodLookAheadSubtitleEngine.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1$2", f = "VodLookAheadSubtitleEngine.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ int $leadSec;
            int label;
            final /* synthetic */ VodLookAheadSubtitleEngine this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass2(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine, int i, Continuation<? super AnonymousClass2> continuation) {
                super(2, continuation);
                this.this$0 = vodLookAheadSubtitleEngine;
                this.$leadSec = i;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass2(this.this$0, this.$leadSec, continuation);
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
                if (this.this$0.getIsRunning()) {
                    VodLookAheadSubtitleEngine.updateStatus$default(this.this$0, "🟢 AI Altyazı aktif (+" + this.$leadSec + " sn önden • Sessiz sahne geçildi)", false, 0L, 2, null);
                }
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1$3, reason: invalid class name */
        /* JADX INFO: compiled from: VodLookAheadSubtitleEngine.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1$3", f = "VodLookAheadSubtitleEngine.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;
            final /* synthetic */ VodLookAheadSubtitleEngine this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass3(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine, Continuation<? super AnonymousClass3> continuation) {
                super(2, continuation);
                this.this$0 = vodLookAheadSubtitleEngine;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass3(this.this$0, continuation);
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
                if (this.this$0.getIsRunning() && this.this$0.segments.isEmpty()) {
                    this.this$0.updateStatus("🎙️ Ses yakalandı, yapay zeka çeviriyor...", false, 20000L);
                }
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invokeSuspend$lambda$0(final VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine, final String str) {
            vodLookAheadSubtitleEngine.mainHandler.post(new Runnable() { // from class: com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    VodLookAheadSubtitleEngine.C07281.invokeSuspend$lambda$0$0(vodLookAheadSubtitleEngine, str);
                }
            });
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invokeSuspend$lambda$0$0(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine, String str) {
            if (vodLookAheadSubtitleEngine.getIsRunning()) {
                vodLookAheadSubtitleEngine.updateStatus(str, false, 5000L);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invokeSuspend$lambda$2(final VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine, final String str) {
            vodLookAheadSubtitleEngine.mainHandler.post(new Runnable() { // from class: com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    VodLookAheadSubtitleEngine.C07281.invokeSuspend$lambda$2$0(vodLookAheadSubtitleEngine, str);
                }
            });
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void invokeSuspend$lambda$2$0(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine, String str) {
            if (vodLookAheadSubtitleEngine.getIsRunning()) {
                vodLookAheadSubtitleEngine.updateStatus(str, false, 4000L);
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1$4, reason: invalid class name */
        /* JADX INFO: compiled from: VodLookAheadSubtitleEngine.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1$4", f = "VodLookAheadSubtitleEngine.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass4 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ String $targetLang;
            final /* synthetic */ boolean $wasEmptyBefore;
            int label;
            final /* synthetic */ VodLookAheadSubtitleEngine this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass4(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine, String str, boolean z, Continuation<? super AnonymousClass4> continuation) {
                super(2, continuation);
                this.this$0 = vodLookAheadSubtitleEngine;
                this.$targetLang = str;
                this.$wasEmptyBefore = z;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass4(this.this$0, this.$targetLang, this.$wasEmptyBefore, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass4) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (this.this$0.getIsRunning()) {
                    this.this$0.publishCurrentCues();
                    AiSubtitleSettingsManager.LanguageOption languageOptionFindTargetLanguageOption = AiSubtitleSettingsManager.INSTANCE.findTargetLanguageOption(this.$targetLang);
                    int iCurrentLeadSeconds = this.this$0.currentLeadSeconds();
                    this.this$0.updateStatus("🟢 AI Altyazı hazır: +" + iCurrentLeadSeconds + " sn önden (" + languageOptionFindTargetLanguageOption.getFlag() + " " + languageOptionFindTargetLanguageOption.getNativeName() + " • " + this.this$0.segments.size() + " satır)", false, this.$wasEmptyBefore ? 3200L : 0L);
                }
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1$5, reason: invalid class name */
        /* JADX INFO: compiled from: VodLookAheadSubtitleEngine.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1$5", f = "VodLookAheadSubtitleEngine.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass5 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;
            final /* synthetic */ VodLookAheadSubtitleEngine this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass5(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine, Continuation<? super AnonymousClass5> continuation) {
                super(2, continuation);
                this.this$0 = vodLookAheadSubtitleEngine;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass5(this.this$0, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass5) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (this.this$0.getIsRunning()) {
                    int iCurrentLeadSeconds = this.this$0.currentLeadSeconds();
                    this.this$0.updateStatus("🟢 AI Altyazı dinliyor (+" + iCurrentLeadSeconds + " sn önden)", false, 0L);
                }
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1$6, reason: invalid class name */
        /* JADX INFO: compiled from: VodLookAheadSubtitleEngine.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1$6", f = "VodLookAheadSubtitleEngine.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass6 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ IllegalArgumentException $illegal;
            int label;
            final /* synthetic */ VodLookAheadSubtitleEngine this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass6(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine, IllegalArgumentException illegalArgumentException, Continuation<? super AnonymousClass6> continuation) {
                super(2, continuation);
                this.this$0 = vodLookAheadSubtitleEngine;
                this.$illegal = illegalArgumentException;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass6(this.this$0, this.$illegal, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass6) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                this.this$0.updateStatus("❌ " + this.$illegal.getMessage(), true, 7000L);
                return Unit.INSTANCE;
            }
        }

        /* JADX INFO: renamed from: com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1$7, reason: invalid class name */
        /* JADX INFO: compiled from: VodLookAheadSubtitleEngine.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
        @DebugMetadata(c = "com.gunes.tv.VodLookAheadSubtitleEngine$startWorkerPipeline$1$7", f = "VodLookAheadSubtitleEngine.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
        static final class AnonymousClass7 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Exception $e;
            final /* synthetic */ boolean $hasReadyAhead;
            int label;
            final /* synthetic */ VodLookAheadSubtitleEngine this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass7(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine, Exception exc, boolean z, Continuation<? super AnonymousClass7> continuation) {
                super(2, continuation);
                this.this$0 = vodLookAheadSubtitleEngine;
                this.$e = exc;
                this.$hasReadyAhead = z;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass7(this.this$0, this.$e, this.$hasReadyAhead, continuation);
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return ((AnonymousClass7) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                String strTake;
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                if (this.this$0.getIsRunning()) {
                    VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine = this.this$0;
                    String message = this.$e.getMessage();
                    if (message == null || (strTake = StringsKt.take(message, 48)) == null) {
                        strTake = "Tekrar deneniyor";
                    }
                    String str = "⚠️ AI geçici gecikme: " + strTake;
                    boolean z = this.$hasReadyAhead;
                    vodLookAheadSubtitleEngine.updateStatus(str, !z, z ? 0L : 4000L);
                }
                return Unit.INSTANCE;
            }
        }
    }

    private final void startWorkerPipeline(kotlinx.coroutines.channels.Channel<CapturedAudioChunk> ch) {
        this.workerJob = BuildersKt__Builders_commonKt.launch$default(this.workerScope, null, null, new C07281(ch, this, null), 3, null);
    }

    /* JADX INFO: renamed from: com.gunes.tv.VodLookAheadSubtitleEngine$startCoordinatorLoop$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: VodLookAheadSubtitleEngine.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.VodLookAheadSubtitleEngine$startCoordinatorLoop$1", f = "VodLookAheadSubtitleEngine.kt", i = {0, 0, 0, 0, 0, 0, 1, 1}, l = {597, 618}, m = "invokeSuspend", n = {"$this$launch", "exo", "mainPos", TypedValues.TransitionType.S_DURATION, "head", "leadMs", "$this$launch", "exo"}, s = {"L$0", "L$1", "J$0", "J$1", "J$2", "J$3", "L$0", "L$1"}, v = 1)
    static final class C07271 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        long J$0;
        long J$1;
        long J$2;
        long J$3;
        private /* synthetic */ Object L$0;
        Object L$1;
        int label;

        C07271(Continuation<? super C07271> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            C07271 c07271 = VodLookAheadSubtitleEngine.this.new C07271(continuation);
            c07271.L$0 = obj;
            return c07271;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C07271) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:53:0x0162, code lost:
        
            if (kotlinx.coroutines.DelayKt.delay(r16, r20) == r2) goto L54;
         */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:53:0x0162 -> B:55:0x0165). Please report as a decompilation issue!!! */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r21) {
            /*
                Method dump skipped, instruction units count: 363
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.VodLookAheadSubtitleEngine.C07271.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    private final void startCoordinatorLoop() {
        Job job = this.coordinatorJob;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.coordinatorJob = BuildersKt__Builders_commonKt.launch$default(this.lifecycleScope, Dispatchers.getMain(), null, new C07271(null), 2, null);
    }

    private final boolean setupLookAheadExtractor(long startPositionMs, final kotlinx.coroutines.channels.Channel<CapturedAudioChunk> outChannel) {
        String str = this.mediaUrl;
        if (str == null) {
            return false;
        }
        try {
            final Capture16kMonoAudioProcessor capture16kMonoAudioProcessor = new Capture16kMonoAudioProcessor(startPositionMs, 10000L, STEADY_CHUNK_MS, new Function1() { // from class: com.gunes.tv.VodLookAheadSubtitleEngine$$ExternalSyntheticLambda3
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return VodLookAheadSubtitleEngine.setupLookAheadExtractor$lambda$0(this.f$0, outChannel, (VodLookAheadSubtitleEngine.CapturedAudioChunk) obj);
                }
            });
            this.captureProcessor = capture16kMonoAudioProcessor;
            final Context context = this.context;
            DefaultRenderersFactory enableDecoderFallback = new NextRenderersFactory(context) { // from class: com.gunes.tv.VodLookAheadSubtitleEngine$setupLookAheadExtractor$renderersFactory$1
                @Override // androidx.media3.exoplayer.DefaultRenderersFactory
                protected void buildMetadataRenderers(Context context2, MetadataOutput output, Looper outputLooper, int extensionRendererMode, ArrayList<Renderer> out) {
                    Intrinsics.checkNotNullParameter(context2, "context");
                    Intrinsics.checkNotNullParameter(output, "output");
                    Intrinsics.checkNotNullParameter(outputLooper, "outputLooper");
                    Intrinsics.checkNotNullParameter(out, "out");
                }

                @Override // io.github.anilbeesetti.nextlib.media3ext.ffdecoder.NextRenderersFactory, androidx.media3.exoplayer.DefaultRenderersFactory
                protected void buildTextRenderers(Context context2, TextOutput output, Looper outputLooper, int extensionRendererMode, ArrayList<Renderer> out) {
                    Intrinsics.checkNotNullParameter(context2, "context");
                    Intrinsics.checkNotNullParameter(output, "output");
                    Intrinsics.checkNotNullParameter(outputLooper, "outputLooper");
                    Intrinsics.checkNotNullParameter(out, "out");
                }

                @Override // io.github.anilbeesetti.nextlib.media3ext.ffdecoder.NextRenderersFactory, androidx.media3.exoplayer.DefaultRenderersFactory
                protected void buildVideoRenderers(Context context2, int extensionRendererMode, MediaCodecSelector mediaCodecSelector, boolean enableDecoderFallback2, Handler eventHandler, VideoRendererEventListener eventListener, long allowedVideoJoiningTimeMs, ArrayList<Renderer> out) {
                    Intrinsics.checkNotNullParameter(context2, "context");
                    Intrinsics.checkNotNullParameter(mediaCodecSelector, "mediaCodecSelector");
                    Intrinsics.checkNotNullParameter(eventHandler, "eventHandler");
                    Intrinsics.checkNotNullParameter(eventListener, "eventListener");
                    Intrinsics.checkNotNullParameter(out, "out");
                }

                @Override // androidx.media3.exoplayer.DefaultRenderersFactory
                protected AudioSink buildAudioSink(Context context2, boolean enableFloatOutput, boolean enableAudioTrackPlaybackParams) {
                    Intrinsics.checkNotNullParameter(context2, "context");
                    DefaultAudioSink defaultAudioSinkBuild = new DefaultAudioSink.Builder(context2).setEnableFloatOutput(enableFloatOutput).setEnableAudioTrackPlaybackParams(false).setAudioProcessors(new VodLookAheadSubtitleEngine.Capture16kMonoAudioProcessor[]{capture16kMonoAudioProcessor}).build();
                    Intrinsics.checkNotNullExpressionValue(defaultAudioSinkBuild, "build(...)");
                    return defaultAudioSinkBuild;
                }
            }.setExtensionRendererMode(1).setEnableDecoderFallback(true);
            Intrinsics.checkNotNullExpressionValue(enableDecoderFallback, "setEnableDecoderFallback(...)");
            Format audioFormat = this.mainPlayer.getAudioFormat();
            String str2 = audioFormat != null ? audioFormat.language : null;
            DefaultTrackSelector defaultTrackSelector = new DefaultTrackSelector(this.context);
            DefaultTrackSelector.Parameters.Builder trackTypeDisabled = defaultTrackSelector.buildUponParameters().setForceLowestBitrate(true).setTrackTypeDisabled(2, true).setTrackTypeDisabled(3, true).setTrackTypeDisabled(5, true);
            Intrinsics.checkNotNullExpressionValue(trackTypeDisabled, "setTrackTypeDisabled(...)");
            String str3 = str2;
            if (str3 != null && !StringsKt.isBlank(str3)) {
                trackTypeDisabled.setPreferredAudioLanguage(str2);
            }
            defaultTrackSelector.setParameters(trackTypeDisabled.build());
            this.lookAheadTrackSelector = defaultTrackSelector;
            DefaultLoadControl defaultLoadControlBuild = new DefaultLoadControl.Builder().setBufferDurationsMs(2000, 12000, 500, 1000).build();
            Intrinsics.checkNotNullExpressionValue(defaultLoadControlBuild, "build(...)");
            ExoPlayer exoPlayerBuild = new ExoPlayer.Builder(this.context).setRenderersFactory(enableDecoderFallback).setTrackSelector(defaultTrackSelector).setLoadControl(defaultLoadControlBuild).build();
            Intrinsics.checkNotNullExpressionValue(exoPlayerBuild, "build(...)");
            exoPlayerBuild.setVolume(0.0f);
            exoPlayerBuild.setPlaybackParameters(new PlaybackParameters(LOOKAHEAD_SPEED));
            exoPlayerBuild.addListener(new Player.Listener() { // from class: com.gunes.tv.VodLookAheadSubtitleEngine.setupLookAheadExtractor.1
                @Override // androidx.media3.common.Player.Listener
                public void onPlayerError(PlaybackException error) {
                    Intrinsics.checkNotNullParameter(error, "error");
                    Log.w(VodLookAheadSubtitleEngine.TAG, "⚠️ Önden ses çıkarıcı bağlantı uyarısı (" + error.getErrorCodeName() + "), canlı PCM yedek moduna geçiliyor");
                    if (!VodLookAheadSubtitleEngine.this.getIsRunning() || VodLookAheadSubtitleEngine.this.usingLiveTapFallback) {
                        return;
                    }
                    VodLookAheadSubtitleEngine.this.releaseLookAheadPlayer();
                    kotlinx.coroutines.channels.Channel channel = VodLookAheadSubtitleEngine.this.chunkChannel;
                    if (channel != null) {
                        VodLookAheadSubtitleEngine.this.activateLiveAudioTapFallback(channel);
                    }
                }
            });
            exoPlayerBuild.setMediaSource(buildAudioOnlyMediaSource(str, this.mediaFormat, this.requestHeaders));
            exoPlayerBuild.prepare();
            if (startPositionMs > 0) {
                exoPlayerBuild.seekTo(startPositionMs);
            }
            exoPlayerBuild.setPlayWhenReady(true);
            this.lookAheadPlayer = exoPlayerBuild;
            Log.i(TAG, "🚀 VOD Önden Ses Çıkarıcı (2.2x) başlatıldı: pos=" + startPositionMs + TranslateLanguage.MALAY);
            return true;
        } catch (Exception e) {
            Log.w(TAG, "Önden ses çıkarıcı kurulamadı: " + e.getMessage());
            return false;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit setupLookAheadExtractor$lambda$0(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine, kotlinx.coroutines.channels.Channel channel, CapturedAudioChunk chunk) {
        Intrinsics.checkNotNullParameter(chunk, "chunk");
        vodLookAheadSubtitleEngine.extractedHeadMs = Math.max(vodLookAheadSubtitleEngine.extractedHeadMs, chunk.getStartMs() + chunk.getDurationMs());
        channel.mo10130trySendJP2dKIU(chunk);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void activateLiveAudioTapFallback(final kotlinx.coroutines.channels.Channel<CapturedAudioChunk> outChannel) {
        this.usingLiveTapFallback = true;
        final float[] fArr = new float[528000];
        final Ref.IntRef intRef = new Ref.IntRef();
        final Ref.IntRef intRef2 = new Ref.IntRef();
        intRef2.element = OpusUtil.SAMPLE_RATE;
        final Ref.LongRef longRef = new Ref.LongRef();
        longRef.element = this.cachedMainPlayerPosMs;
        final int i = 160000;
        GunesAudioProEngine.INSTANCE.setLivePcmTapListener(new GunesAudioProEngine.LivePcmTapListener() { // from class: com.gunes.tv.VodLookAheadSubtitleEngine.activateLiveAudioTapFallback.1
            @Override // com.gunes.tv.GunesAudioProEngine.LivePcmTapListener
            public void onRawPcmFrame(float monoSample, int sampleRateHz) {
                if (VodLookAheadSubtitleEngine.this.getIsRunning()) {
                    if (sampleRateHz != intRef2.element && sampleRateHz > 0) {
                        intRef2.element = sampleRateHz;
                        intRef.element = 0;
                    }
                    if (intRef.element == 0) {
                        Ref.LongRef longRef2 = longRef;
                        longRef2.element = Math.max(longRef2.element, VodLookAheadSubtitleEngine.this.cachedMainPlayerPosMs);
                    }
                    int i2 = intRef.element;
                    float[] fArr2 = fArr;
                    if (i2 < fArr2.length) {
                        int i3 = intRef.element;
                        intRef.element = i3 + 1;
                        fArr2[i3] = monoSample;
                    }
                    if (intRef.element >= intRef2.element * 10 || intRef.element >= fArr.length) {
                        short[] sArrResampleMonoFloatTo16kShort = Pcm16kWavUtils.INSTANCE.resampleMonoFloatTo16kShort(fArr, intRef.element, intRef2.element);
                        long jCoerceAtLeast = RangesKt.coerceAtLeast((((long) sArrResampleMonoFloatTo16kShort.length) * 1000) / ((long) 16000), 1000L);
                        long j = longRef.element;
                        longRef.element = j + jCoerceAtLeast;
                        VodLookAheadSubtitleEngine.this.extractedHeadMs = longRef.element;
                        intRef.element = 0;
                        if (sArrResampleMonoFloatTo16kShort.length >= i / 4) {
                            outChannel.mo10130trySendJP2dKIU(new CapturedAudioChunk(j, jCoerceAtLeast, sArrResampleMonoFloatTo16kShort));
                        }
                    }
                }
            }
        });
        updateStatus("🟢 AI Altyazı aktif (Tek-Bağlantı Canlı Ses Koruması)", false, IframeVideoExtractorConstantsKt.FOLLOW_UP_NAV_DELAY_MS);
    }

    private final void detachLiveAudioTap() {
        GunesAudioProEngine.INSTANCE.setLivePcmTapListener(null);
        this.usingLiveTapFallback = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void realignExtractorToPosition(long targetPosMs) {
        Object objM11376constructorimpl;
        long jFindNextUncoveredTimestamp = findNextUncoveredTimestamp(targetPosMs);
        this.extractedHeadMs = jFindNextUncoveredTimestamp;
        Capture16kMonoAudioProcessor capture16kMonoAudioProcessor = this.captureProcessor;
        if (capture16kMonoAudioProcessor != null) {
            capture16kMonoAudioProcessor.resetAnchor(jFindNextUncoveredTimestamp, true);
        }
        ExoPlayer exoPlayer = this.lookAheadPlayer;
        if (exoPlayer != null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine = this;
                exoPlayer.seekTo(jFindNextUncoveredTimestamp);
                exoPlayer.setPlayWhenReady(true);
                objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            Result.m11375boximpl(objM11376constructorimpl);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void releaseLookAheadPlayer() {
        Object objM11376constructorimpl;
        this.captureProcessor = null;
        this.lookAheadTrackSelector = null;
        ExoPlayer exoPlayer = this.lookAheadPlayer;
        if (exoPlayer != null) {
            try {
                Result.Companion companion = Result.INSTANCE;
                VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine = this;
                exoPlayer.setPlayWhenReady(false);
                exoPlayer.stop();
                exoPlayer.release();
                objM11376constructorimpl = Result.m11376constructorimpl(Unit.INSTANCE);
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            Result.m11375boximpl(objM11376constructorimpl);
        }
        this.lookAheadPlayer = null;
    }

    private final MediaSource buildAudioOnlyMediaSource(String url, MediaSourceType format, Map<String, String> headers) {
        DefaultDataSource.Factory factory;
        if (StringsKt.startsWith(url, "file://", true) || StringsKt.startsWith(url, "content://", true)) {
            factory = new DefaultDataSource.Factory(this.context);
        } else {
            factory = new ConfiguredDataSourceFactory(this.context, headers, null, true);
        }
        MediaItem.Builder uri = new MediaItem.Builder().setUri(Uri.parse(url));
        Intrinsics.checkNotNullExpressionValue(uri, "setUri(...)");
        Locale ROOT = Locale.ROOT;
        Intrinsics.checkNotNullExpressionValue(ROOT, "ROOT");
        String lowerCase = url.toLowerCase(ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        if (StringsKt.contains$default((CharSequence) lowerCase, (CharSequence) ".ts", false, 2, (Object) null)) {
            uri.setMimeType(MimeTypes.VIDEO_MP2T);
        }
        MediaItem mediaItemBuild = uri.build();
        Intrinsics.checkNotNullExpressionValue(mediaItemBuild, "build(...)");
        DefaultLoadErrorHandlingPolicy defaultLoadErrorHandlingPolicy = new DefaultLoadErrorHandlingPolicy(2);
        DefaultExtractorsFactory constantBitrateSeekingEnabled = new DefaultExtractorsFactory().setTsExtractorFlags(9).setConstantBitrateSeekingEnabled(true);
        Intrinsics.checkNotNullExpressionValue(constantBitrateSeekingEnabled, "setConstantBitrateSeekingEnabled(...)");
        if (StringsKt.contains((CharSequence) url, (CharSequence) ".m3u8", true)) {
            format = MediaSourceType.HLS;
        }
        int i = WhenMappings.$EnumSwitchMapping$0[format.ordinal()];
        if (i == 1) {
            HlsMediaSource hlsMediaSourceCreateMediaSource = new HlsMediaSource.Factory(factory).setExtractorFactory(new DefaultHlsExtractorFactory(9, true)).setPlaylistParserFactory(new SanitizedHlsPlaylistParserFactory(null, true, false, 1, null)).setAllowChunklessPreparation(true).setLoadErrorHandlingPolicy((LoadErrorHandlingPolicy) defaultLoadErrorHandlingPolicy).createMediaSource(mediaItemBuild);
            Intrinsics.checkNotNull(hlsMediaSourceCreateMediaSource);
            return hlsMediaSourceCreateMediaSource;
        }
        if (i == 2) {
            DashMediaSource dashMediaSourceCreateMediaSource = new DashMediaSource.Factory(factory).setLoadErrorHandlingPolicy((LoadErrorHandlingPolicy) defaultLoadErrorHandlingPolicy).createMediaSource(mediaItemBuild);
            Intrinsics.checkNotNull(dashMediaSourceCreateMediaSource);
            return dashMediaSourceCreateMediaSource;
        }
        ProgressiveMediaSource progressiveMediaSourceCreateMediaSource = new ProgressiveMediaSource.Factory(factory, constantBitrateSeekingEnabled).setLoadErrorHandlingPolicy((LoadErrorHandlingPolicy) defaultLoadErrorHandlingPolicy).createMediaSource(mediaItemBuild);
        Intrinsics.checkNotNull(progressiveMediaSourceCreateMediaSource);
        return progressiveMediaSourceCreateMediaSource;
    }

    public final void mergeNewSegments$app_release(List<AiSubtitleSettingsManager.AiSubtitleSegment> incoming) {
        Intrinsics.checkNotNullParameter(incoming, "incoming");
        if (incoming.isEmpty()) {
            return;
        }
        synchronized (this.segments) {
            Iterator<T> it = incoming.iterator();
            if (!it.hasNext()) {
                throw new NoSuchElementException();
            }
            final long startMs = ((AiSubtitleSettingsManager.AiSubtitleSegment) it.next()).getStartMs();
            while (it.hasNext()) {
                long startMs2 = ((AiSubtitleSettingsManager.AiSubtitleSegment) it.next()).getStartMs();
                if (startMs > startMs2) {
                    startMs = startMs2;
                }
            }
            Iterator<T> it2 = incoming.iterator();
            if (!it2.hasNext()) {
                throw new NoSuchElementException();
            }
            final long endMs = ((AiSubtitleSettingsManager.AiSubtitleSegment) it2.next()).getEndMs();
            while (it2.hasNext()) {
                long endMs2 = ((AiSubtitleSettingsManager.AiSubtitleSegment) it2.next()).getEndMs();
                if (endMs < endMs2) {
                    endMs = endMs2;
                }
            }
            CollectionsKt.removeAll((List) this.segments, new Function1() { // from class: com.gunes.tv.VodLookAheadSubtitleEngine$$ExternalSyntheticLambda2
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return Boolean.valueOf(VodLookAheadSubtitleEngine.mergeNewSegments$lambda$0$2(startMs, endMs, (AiSubtitleSettingsManager.AiSubtitleSegment) obj));
                }
            });
            this.segments.addAll(incoming);
            List listSortedWith = CollectionsKt.sortedWith(this.segments, new Comparator() { // from class: com.gunes.tv.VodLookAheadSubtitleEngine$mergeNewSegments$lambda$0$$inlined$sortedBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues(Long.valueOf(((AiSubtitleSettingsManager.AiSubtitleSegment) t).getStartMs()), Long.valueOf(((AiSubtitleSettingsManager.AiSubtitleSegment) t2).getStartMs()));
                }
            });
            this.segments.clear();
            this.segments.addAll(listSortedWith);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean mergeNewSegments$lambda$0$2(long j, long j2, AiSubtitleSettingsManager.AiSubtitleSegment aiSubtitleSegment) {
        return Math.min(aiSubtitleSegment.getEndMs(), j2) - Math.max(aiSubtitleSegment.getStartMs(), j) > 600;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void markRangeCovered(long startMs, long endMs) {
        if (endMs <= startMs) {
            return;
        }
        synchronized (this.coveredRanges) {
            this.coveredRanges.add(new LongRange(startMs, endMs));
            List<LongRange> listSortedWith = CollectionsKt.sortedWith(this.coveredRanges, new Comparator() { // from class: com.gunes.tv.VodLookAheadSubtitleEngine$markRangeCovered$lambda$0$$inlined$sortedBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues(Long.valueOf(((LongRange) t).getFirst()), Long.valueOf(((LongRange) t2).getFirst()));
                }
            });
            ArrayList arrayList = new ArrayList();
            for (LongRange longRange : listSortedWith) {
                if (arrayList.isEmpty()) {
                    Intrinsics.checkNotNull(longRange);
                    arrayList.add(longRange);
                } else {
                    LongRange longRange2 = (LongRange) CollectionsKt.last((List) arrayList);
                    if (longRange.getFirst() <= longRange2.getLast() + 500) {
                        arrayList.set(CollectionsKt.getLastIndex(arrayList), new LongRange(longRange2.getFirst(), Math.max(longRange2.getLast(), longRange.getLast())));
                    } else {
                        Intrinsics.checkNotNull(longRange);
                        arrayList.add(longRange);
                    }
                }
            }
            this.coveredRanges.clear();
            this.coveredRanges.addAll(arrayList);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isRangeAlreadyCovered(long startMs, long endMs) {
        CopyOnWriteArrayList<LongRange> copyOnWriteArrayList = this.coveredRanges;
        if ((copyOnWriteArrayList instanceof Collection) && copyOnWriteArrayList.isEmpty()) {
            return false;
        }
        for (LongRange longRange : copyOnWriteArrayList) {
            if (startMs >= longRange.getFirst() - 400 && endMs <= longRange.getLast() + 400) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final long findNextUncoveredTimestamp(long fromMs) {
        long jCoerceAtLeast = RangesKt.coerceAtLeast(fromMs, 0L);
        for (LongRange longRange : CollectionsKt.sortedWith(this.coveredRanges, new Comparator() { // from class: com.gunes.tv.VodLookAheadSubtitleEngine$findNextUncoveredTimestamp$$inlined$sortedBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                return ComparisonsKt.compareValues(Long.valueOf(((LongRange) t).getFirst()), Long.valueOf(((LongRange) t2).getFirst()));
            }
        })) {
            long first = longRange.getFirst();
            if (jCoerceAtLeast <= longRange.getLast() && first <= jCoerceAtLeast) {
                jCoerceAtLeast = longRange.getLast();
            }
        }
        return jCoerceAtLeast;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void publishCurrentCues() {
        AiSubtitleSettingsManager.DisplayMode displayMode = AiSubtitleSettingsManager.INSTANCE.getDisplayMode(this.context);
        AiSubtitleSettingsManager.LanguageOption languageOptionFindTargetLanguageOption = AiSubtitleSettingsManager.INSTANCE.findTargetLanguageOption(AiSubtitleSettingsManager.INSTANCE.getTargetLanguage(this.context));
        CopyOnWriteArrayList<AiSubtitleSettingsManager.AiSubtitleSegment> copyOnWriteArrayList = this.segments;
        ArrayList arrayList = new ArrayList();
        for (AiSubtitleSettingsManager.AiSubtitleSegment aiSubtitleSegment : copyOnWriteArrayList) {
            AiSubtitleSettingsManager aiSubtitleSettingsManager = AiSubtitleSettingsManager.INSTANCE;
            Intrinsics.checkNotNull(aiSubtitleSegment);
            SubtitleParserHelper.TimedCue timedCueBuildTimedCue = aiSubtitleSettingsManager.buildTimedCue(aiSubtitleSegment, displayMode);
            if (timedCueBuildTimedCue != null) {
                arrayList.add(timedCueBuildTimedCue);
            }
        }
        this.onCuesUpdated.invoke(arrayList, "🤖 AI " + languageOptionFindTargetLanguageOption.getNativeName() + " (" + displayMode.getShortBadge() + ")");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int currentLeadSeconds() {
        Object objM11376constructorimpl;
        if (Intrinsics.areEqual(Looper.myLooper(), Looper.getMainLooper())) {
            try {
                Result.Companion companion = Result.INSTANCE;
                VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine = this;
                objM11376constructorimpl = Result.m11376constructorimpl(Long.valueOf(RangesKt.coerceAtLeast(this.mainPlayer.getCurrentPosition(), 0L)));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            Long lValueOf = Long.valueOf(this.cachedMainPlayerPosMs);
            if (Result.m11382isFailureimpl(objM11376constructorimpl)) {
                objM11376constructorimpl = lValueOf;
            }
            this.cachedMainPlayerPosMs = ((Number) objM11376constructorimpl).longValue();
        }
        return RangesKt.coerceAtLeast((int) ((this.extractedHeadMs - this.cachedMainPlayerPosMs) / 1000), 0);
    }

    private final TextView ensureStatusPill() {
        TextView textView = this.statusPillView;
        if (textView != null) {
            return textView;
        }
        float f = this.context.getResources().getDisplayMetrics().density;
        TextView textView2 = new TextView(this.context);
        textView2.setTextColor(-1);
        textView2.setTextSize(2, 12.5f);
        textView2.setTypeface(Typeface.DEFAULT_BOLD);
        int i = (int) (14 * f);
        int i2 = (int) (7 * f);
        textView2.setPadding(i, i2, i, i2);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(0);
        gradientDrawable.setCornerRadius(20.0f * f);
        gradientDrawable.setColor(Color.parseColor("#CC0F172A"));
        gradientDrawable.setStroke(RangesKt.coerceAtLeast((int) (1.2f * f), 1), Color.parseColor("#80F59E0B"));
        textView2.setBackground(gradientDrawable);
        textView2.setVisibility(8);
        textView2.setElevation(10.0f * f);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2);
        layoutParams.gravity = 8388661;
        layoutParams.topMargin = (int) (56 * f);
        layoutParams.setMarginEnd((int) (20 * f));
        this.playerView.addView(textView2, layoutParams);
        this.statusPillView = textView2;
        return textView2;
    }

    static /* synthetic */ void updateStatus$default(VodLookAheadSubtitleEngine vodLookAheadSubtitleEngine, String str, boolean z, long j, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        if ((i & 4) != 0) {
            j = 0;
        }
        vodLookAheadSubtitleEngine.updateStatus(str, z, j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateStatus(String text, boolean isError, long showPillMs) {
        this.statusSummary = text;
        this.statusError = isError;
        notifyStatusListeners();
        if (showPillMs > 0) {
            TextView textViewEnsureStatusPill = ensureStatusPill();
            this.mainHandler.removeCallbacks(this.autoHidePillRunnable);
            textViewEnsureStatusPill.setText(text);
            Drawable background = textViewEnsureStatusPill.getBackground();
            GradientDrawable gradientDrawable = background instanceof GradientDrawable ? (GradientDrawable) background : null;
            if (gradientDrawable != null) {
                gradientDrawable.setStroke(RangesKt.coerceAtLeast((int) (this.context.getResources().getDisplayMetrics().density * 1.2f), 1), Color.parseColor(isError ? "#CCEF4444" : "#99F59E0B"));
            }
            textViewEnsureStatusPill.setAlpha(1.0f);
            textViewEnsureStatusPill.setVisibility(0);
            this.mainHandler.postDelayed(this.autoHidePillRunnable, showPillMs);
        }
    }

    private final void hideStatusPillImmediate() {
        this.mainHandler.removeCallbacks(this.autoHidePillRunnable);
        TextView textView = this.statusPillView;
        if (textView != null) {
            textView.setVisibility(8);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void notifyStatusListeners() {
        Function1<? super EngineStatus, Unit> function1 = this.onStatusChanged;
        if (function1 != null) {
            function1.invoke(getCurrentStatus());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: VodLookAheadSubtitleEngine.kt */
    @Metadata(d1 = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u0014\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\b\u0002\u0018\u00002\u00020\u0001B3\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\t0\u0007¢\u0006\u0004\b\n\u0010\u000bJ\u0016\u0010\u0017\u001a\u00020\t2\u0006\u0010\u0018\u001a\u00020\u00032\u0006\u0010\u0019\u001a\u00020\u000eJ\u0010\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001bH\u0014J\u0010\u0010\u001d\u001a\u00020\t2\u0006\u0010\u001e\u001a\u00020\u001fH\u0016J\u0010\u0010 \u001a\u00020\t2\u0006\u0010!\u001a\u00020\u0010H\u0002J\b\u0010\"\u001a\u00020\tH\u0014J\b\u0010#\u001a\u00020\tH\u0014J\b\u0010$\u001a\u00020\tH\u0014R\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\t0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0003X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0010X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0003X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006%"}, d2 = {"Lcom/gunes/tv/VodLookAheadSubtitleEngine$Capture16kMonoAudioProcessor;", "Landroidx/media3/common/audio/BaseAudioProcessor;", "initialAnchorMs", "", "firstChunkDurationMs", "steadyChunkDurationMs", "onChunkCaptured", "Lkotlin/Function1;", "Lcom/gunes/tv/VodLookAheadSubtitleEngine$CapturedAudioChunk;", "", "<init>", "(JJJLkotlin/jvm/functions/Function1;)V", "anchorTimestampMs", "isFirstChunk", "", "inSampleRate", "", "inChannels", "inEncoding", "stagingMonoFloat", "", "stagingCount", "currentChunkStartMs", "resetAnchor", "newAnchorMs", "resetFastFirstChunk", "onConfigure", "Landroidx/media3/common/audio/AudioProcessor$AudioFormat;", "inputAudioFormat", "queueInput", "inputBuffer", "Ljava/nio/ByteBuffer;", "emitCurrentStagingChunk", "sr", "onQueueEndOfStream", "onFlush", "onReset", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    static final class Capture16kMonoAudioProcessor extends BaseAudioProcessor {
        private volatile long anchorTimestampMs;
        private long currentChunkStartMs;
        private final long firstChunkDurationMs;
        private int inChannels;
        private int inEncoding;
        private int inSampleRate;
        private volatile boolean isFirstChunk;
        private final Function1<CapturedAudioChunk, Unit> onChunkCaptured;
        private int stagingCount;
        private float[] stagingMonoFloat;
        private final long steadyChunkDurationMs;

        /* JADX WARN: Multi-variable type inference failed */
        public Capture16kMonoAudioProcessor(long j, long j2, long j3, Function1<? super CapturedAudioChunk, Unit> onChunkCaptured) {
            Intrinsics.checkNotNullParameter(onChunkCaptured, "onChunkCaptured");
            this.firstChunkDurationMs = j2;
            this.steadyChunkDurationMs = j3;
            this.onChunkCaptured = onChunkCaptured;
            this.anchorTimestampMs = j;
            this.isFirstChunk = true;
            this.stagingMonoFloat = new float[1728000];
            this.currentChunkStartMs = j;
        }

        public final void resetAnchor(long newAnchorMs, boolean resetFastFirstChunk) {
            synchronized (this) {
                this.anchorTimestampMs = newAnchorMs;
                this.currentChunkStartMs = newAnchorMs;
                this.stagingCount = 0;
                if (resetFastFirstChunk) {
                    this.isFirstChunk = true;
                }
                Unit unit = Unit.INSTANCE;
            }
        }

        @Override // androidx.media3.common.audio.BaseAudioProcessor
        protected AudioProcessor.AudioFormat onConfigure(AudioProcessor.AudioFormat inputAudioFormat) {
            Intrinsics.checkNotNullParameter(inputAudioFormat, "inputAudioFormat");
            int i = inputAudioFormat.encoding;
            if (i != 2 && i != 4) {
                AudioProcessor.AudioFormat NOT_SET = AudioProcessor.AudioFormat.NOT_SET;
                Intrinsics.checkNotNullExpressionValue(NOT_SET, "NOT_SET");
                return NOT_SET;
            }
            synchronized (this) {
                this.inSampleRate = inputAudioFormat.sampleRate;
                this.inChannels = inputAudioFormat.channelCount;
                this.inEncoding = i;
                int iCoerceAtLeast = RangesKt.coerceAtLeast(this.inSampleRate * 36, 32000);
                if (this.stagingMonoFloat.length < iCoerceAtLeast) {
                    this.stagingMonoFloat = new float[iCoerceAtLeast];
                }
                this.stagingCount = 0;
                this.currentChunkStartMs = this.anchorTimestampMs;
                Unit unit = Unit.INSTANCE;
            }
            return inputAudioFormat;
        }

        @Override // androidx.media3.common.audio.AudioProcessor
        public void queueInput(ByteBuffer inputBuffer) {
            float f;
            Intrinsics.checkNotNullParameter(inputBuffer, "inputBuffer");
            int iRemaining = inputBuffer.remaining();
            if (iRemaining == 0) {
                return;
            }
            ByteBuffer byteBufferReplaceOutputBuffer = replaceOutputBuffer(iRemaining);
            Intrinsics.checkNotNullExpressionValue(byteBufferReplaceOutputBuffer, "replaceOutputBuffer(...)");
            ByteBuffer byteBufferOrder = inputBuffer.slice().order(ByteOrder.LITTLE_ENDIAN);
            byteBufferReplaceOutputBuffer.put(inputBuffer);
            byteBufferReplaceOutputBuffer.flip();
            synchronized (this) {
                int i = this.inSampleRate;
                int i2 = this.inChannels;
                if (i > 0 && i2 > 0) {
                    int i3 = 4;
                    boolean z = this.inEncoding == 4;
                    if (!z) {
                        i3 = 2;
                    }
                    int iRemaining2 = byteBufferOrder.remaining() / (i3 * i2);
                    int iCoerceAtLeast = RangesKt.coerceAtLeast((int) ((((long) i) * (this.isFirstChunk ? this.firstChunkDurationMs : this.steadyChunkDurationMs)) / 1000), i);
                    for (int i4 = 0; i4 < iRemaining2; i4++) {
                        int i5 = 3;
                        float f2 = 0.0f;
                        if (z) {
                            if (i2 >= 6) {
                                float f3 = byteBufferOrder.getFloat();
                                float f4 = byteBufferOrder.getFloat();
                                float f5 = byteBufferOrder.getFloat();
                                while (i5 < i2) {
                                    byteBufferOrder.getFloat();
                                    i5++;
                                }
                                f = (f5 * 0.65f) + ((f3 + f4) * 0.22f);
                            } else {
                                for (int i6 = 0; i6 < i2; i6++) {
                                    f2 += byteBufferOrder.getFloat();
                                }
                                f = f2 / i2;
                            }
                        } else if (i2 >= 6) {
                            float f6 = byteBufferOrder.getShort() / 32768.0f;
                            float f7 = byteBufferOrder.getShort() / 32768.0f;
                            float f8 = byteBufferOrder.getShort() / 32768.0f;
                            while (i5 < i2) {
                                byteBufferOrder.getShort();
                                i5++;
                            }
                            f = (f8 * 0.65f) + ((f6 + f7) * 0.22f);
                        } else {
                            for (int i7 = 0; i7 < i2; i7++) {
                                f2 += byteBufferOrder.getShort() / 32768.0f;
                            }
                            f = f2 / i2;
                        }
                        int i8 = this.stagingCount;
                        float[] fArr = this.stagingMonoFloat;
                        if (i8 < fArr.length) {
                            this.stagingCount = i8 + 1;
                            fArr[i8] = f;
                        }
                        if (this.stagingCount >= iCoerceAtLeast) {
                            emitCurrentStagingChunk(i);
                        }
                    }
                    Unit unit = Unit.INSTANCE;
                }
            }
        }

        private final void emitCurrentStagingChunk(int sr) {
            if (this.stagingCount <= 0 || sr <= 0) {
                return;
            }
            short[] sArrResampleMonoFloatTo16kShort = Pcm16kWavUtils.INSTANCE.resampleMonoFloatTo16kShort(this.stagingMonoFloat, this.stagingCount, sr);
            long jCoerceAtLeast = RangesKt.coerceAtLeast((((long) this.stagingCount) * 1000) / ((long) sr), 500L);
            long j = this.currentChunkStartMs;
            long j2 = j + jCoerceAtLeast;
            this.currentChunkStartMs = j2;
            this.anchorTimestampMs = j2;
            this.stagingCount = 0;
            this.isFirstChunk = false;
            if (sArrResampleMonoFloatTo16kShort.length == 0) {
                return;
            }
            this.onChunkCaptured.invoke(new CapturedAudioChunk(j, jCoerceAtLeast, sArrResampleMonoFloatTo16kShort));
        }

        @Override // androidx.media3.common.audio.BaseAudioProcessor
        protected void onQueueEndOfStream() {
            synchronized (this) {
                int i = this.stagingCount;
                int i2 = this.inSampleRate;
                if (i >= i2 / 2 && i2 > 0) {
                    emitCurrentStagingChunk(i2);
                }
                Unit unit = Unit.INSTANCE;
            }
        }

        @Override // androidx.media3.common.audio.BaseAudioProcessor
        protected void onFlush() {
            synchronized (this) {
                this.stagingCount = 0;
                this.currentChunkStartMs = this.anchorTimestampMs;
                Unit unit = Unit.INSTANCE;
            }
        }

        @Override // androidx.media3.common.audio.BaseAudioProcessor
        protected void onReset() {
            synchronized (this) {
                this.stagingCount = 0;
                this.inSampleRate = 0;
                this.inChannels = 0;
                this.inEncoding = 0;
                Unit unit = Unit.INSTANCE;
            }
        }
    }
}
