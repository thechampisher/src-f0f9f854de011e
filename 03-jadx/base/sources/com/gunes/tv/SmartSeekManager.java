package com.gunes.tv;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.TextureView;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.OvershootInterpolator;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.constraintlayout.motion.widget.Key;
import androidx.media3.exoplayer.ExoPlayer;
import com.bumptech.glide.Glide;
import com.google.mlkit.nl.translate.TranslateLanguage;
import com.sun.jna.Callback;
import java.util.Arrays;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: SmartSeekManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000£\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\b9*\u0001T\b\u0007\u0018\u0000 \u008b\u00012\u00020\u0001:\u0002\u008b\u0001Bu\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012H\b\u0002\u0010\b\u001aB\u0012\u0013\u0012\u00110\n¢\u0006\f\b\u000b\u0012\b\b\f\u0012\u0004\b\b(\r\u0012!\u0012\u001f\u0012\u0006\u0012\u0004\u0018\u00010\u000f\u0012\u0004\u0012\u00020\u00100\u000e¢\u0006\f\b\u000b\u0012\b\b\f\u0012\u0004\b\b(\u0011\u0012\u0004\u0012\u00020\u0010\u0018\u00010\t\u0012\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0013¢\u0006\u0004\b\u0014\u0010\u0015J\u0010\u0010Z\u001a\u00020\u00102\b\u0010[\u001a\u0004\u0018\u00010NJ\u000e\u0010\\\u001a\u00020A2\u0006\u0010]\u001a\u00020AJ\u0006\u0010^\u001a\u00020AJ\u000e\u0010_\u001a\u00020\u00102\u0006\u0010]\u001a\u00020AJ\u000e\u0010`\u001a\u00020\u00102\u0006\u0010\r\u001a\u00020\nJ\u000e\u0010a\u001a\u00020\u00102\u0006\u0010\r\u001a\u00020\nJ\u0006\u0010b\u001a\u00020\u0010J\u0006\u0010c\u001a\u00020AJ\u0006\u0010d\u001a\u00020\u0010J\u0006\u0010e\u001a\u00020AJ\u0010\u0010f\u001a\u00020\u00102\u0006\u0010g\u001a\u00020>H\u0002J\u0010\u0010h\u001a\u00020\u00102\u0006\u0010\r\u001a\u00020\nH\u0002J\u0010\u0010i\u001a\u00020\u00102\u0006\u0010j\u001a\u00020\nH\u0002J\b\u0010k\u001a\u00020\u0010H\u0002J\u0010\u0010l\u001a\u00020>2\u0006\u0010m\u001a\u00020\nH\u0002J\b\u0010n\u001a\u00020AH\u0002J\u0010\u0010o\u001a\u00020\u00102\u0006\u0010\r\u001a\u00020\nH\u0002J\b\u0010p\u001a\u00020\u0010H\u0002J\u0010\u0010q\u001a\u00020\u00102\u0006\u0010\r\u001a\u00020\nH\u0002J\b\u0010r\u001a\u00020\u0010H\u0002J \u0010s\u001a\u00020\u00102\u0006\u0010t\u001a\u00020\n2\u0006\u0010u\u001a\u00020\n2\u0006\u0010v\u001a\u00020\nH\u0002J\b\u0010w\u001a\u00020\u0010H\u0002J\u0018\u0010x\u001a\u00020\u00102\u0006\u0010]\u001a\u00020A2\u0006\u0010y\u001a\u00020AH\u0002J\b\u0010z\u001a\u00020\u0010H\u0002J\b\u0010{\u001a\u00020\u0010H\u0002J\u0018\u0010|\u001a\u00020\u00102\u0006\u0010}\u001a\u00020\n2\u0006\u0010]\u001a\u00020AH\u0002J\u0010\u0010~\u001a\u00020\u00102\u0006\u0010\u007f\u001a\u00020\nH\u0002J\u0014\u0010\u0080\u0001\u001a\u00020\u00102\t\u0010\u0081\u0001\u001a\u0004\u0018\u00010\u001eH\u0002J\t\u0010\u0082\u0001\u001a\u00020\u0010H\u0002J\u0014\u0010\u0083\u0001\u001a\u00020\u00102\t\u0010\u0084\u0001\u001a\u0004\u0018\u00010!H\u0002J\u0012\u0010\u0085\u0001\u001a\u00020>2\u0007\u0010\u0086\u0001\u001a\u00020>H\u0002J\u0012\u0010\u0087\u0001\u001a\u00020N2\u0007\u0010\u0088\u0001\u001a\u00020\nH\u0002J\u0012\u0010\u0089\u0001\u001a\u00020N2\u0007\u0010\u0088\u0001\u001a\u00020\nH\u0002J\t\u0010\u008a\u0001\u001a\u00020NH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000RN\u0010\b\u001aB\u0012\u0013\u0012\u00110\n¢\u0006\f\b\u000b\u0012\b\b\f\u0012\u0004\b\b(\r\u0012!\u0012\u001f\u0012\u0006\u0012\u0004\u0018\u00010\u000f\u0012\u0004\u0012\u00020\u00100\u000e¢\u0006\f\b\u000b\u0012\b\b\f\u0012\u0004\b\b(\u0011\u0012\u0004\u0012\u00020\u0010\u0018\u00010\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0016\u001a\u00020\n8BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0017\u0010\u0018R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u001eX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001f\u001a\u0004\u0018\u00010\u001eX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010 \u001a\u0004\u0018\u00010!X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\"\u001a\u0004\u0018\u00010!X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010#\u001a\u0004\u0018\u00010!X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010$\u001a\u0004\u0018\u00010!X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010%\u001a\u0004\u0018\u00010\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010&\u001a\u0004\u0018\u00010\u001eX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010'\u001a\u0004\u0018\u00010!X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010(\u001a\u0004\u0018\u00010\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010)\u001a\u0004\u0018\u00010\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010*\u001a\u0004\u0018\u00010\u001eX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010+\u001a\u0004\u0018\u00010,X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010-\u001a\u0004\u0018\u00010\u001eX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010.\u001a\u0004\u0018\u00010/X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00100\u001a\u0004\u0018\u00010\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00101\u001a\u0004\u0018\u00010!X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00102\u001a\u0004\u0018\u00010!X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00103\u001a\u0004\u0018\u00010\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00104\u001a\u0004\u0018\u00010!X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00105\u001a\u0004\u0018\u00010\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00106\u001a\u0004\u0018\u00010\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00107\u001a\u0004\u0018\u00010\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00108\u001a\u0004\u0018\u00010\u001aX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u00109\u001a\u0004\u0018\u00010!X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010:\u001a\u00020;X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010<\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020>X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020>X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010@\u001a\u00020AX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010B\u001a\u00020AX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010C\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010D\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010E\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010F\u001a\u00020>X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010G\u001a\u0004\u0018\u00010HX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010I\u001a\u00020AX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010J\u001a\u00020AX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010K\u001a\u00020AX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010L\u001a\u00020AX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010M\u001a\u0004\u0018\u00010NX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010O\u001a\u00020AX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010P\u001a\u00020QX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010R\u001a\u00020QX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010S\u001a\u00020TX\u0082\u0004¢\u0006\u0004\n\u0002\u0010UR\u000e\u0010V\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u0012\u0010W\u001a\u0004\u0018\u00010\nX\u0082\u000e¢\u0006\u0004\n\u0002\u0010XR\u000e\u0010Y\u001a\u00020QX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u008c\u0001"}, d2 = {"Lcom/gunes/tv/SmartSeekManager;", "", "context", "Landroid/content/Context;", "player", "Landroidx/media3/exoplayer/ExoPlayer;", "overlayContainer", "Landroid/view/ViewGroup;", "onThumbnailRequest", "Lkotlin/Function2;", "", "Lkotlin/ParameterName;", "name", "positionMs", "Lkotlin/Function1;", "Landroid/graphics/Bitmap;", "", Callback.METHOD_NAME, "thumbnailProvider", "Lcom/gunes/tv/SeekThumbnailProvider;", "<init>", "(Landroid/content/Context;Landroidx/media3/exoplayer/ExoPlayer;Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function2;Lcom/gunes/tv/SeekThumbnailProvider;)V", "doubleTapSeekMs", "getDoubleTapSeekMs", "()J", "overlayRoot", "Landroid/view/View;", "rewindContainer", "forwardContainer", "rewindIcon", "Landroid/widget/ImageView;", "forwardIcon", "rewindSecondsText", "Landroid/widget/TextView;", "forwardSecondsText", "rewindPositionText", "forwardPositionText", "totalInfoContainer", "totalInfoIcon", "totalInfoText", "thumbnailContainer", "thumbnailFrameBox", "thumbnailPosterBg", "thumbnailTexture", "Landroid/view/TextureView;", "thumbnailImage", "thumbnailLoading", "Landroid/widget/ProgressBar;", "thumbnailPill", "thumbnailTime", "thumbnailDelta", "timelineContainer", "timelineCurrentTime", "timelineTrackContainer", "timelinePlayedBar", "timelineTargetBar", "timelineThumb", "timelineDurationTime", "handler", "Landroid/os/Handler;", "seekKeyDownTime", "currentSeekStep", "", "seekDirection", "isKeyHeld", "", "isTimeBarScrubbing", "accumulatedSeekMs", "sessionStartPosition", "currentTargetPosition", "tapCount", "currentActiveAnimator", "Landroid/animation/AnimatorSet;", "isOverlayHiding", "isSeekActive", "isPlayerPausedByUs", "hasRenderedFrameInSession", "currentPosterUrl", "", "shouldResumeAfterSeek", "hideOverlayRunnable", "Ljava/lang/Runnable;", "commitSeekRunnable", "repeatSeekRunnable", "com/gunes/tv/SmartSeekManager$repeatSeekRunnable$1", "Lcom/gunes/tv/SmartSeekManager$repeatSeekRunnable$1;", "lastThumbnailRequestMs", "pendingThumbnailPositionMs", "Ljava/lang/Long;", "pendingThumbnailRunnable", "setPosterUrl", "posterUrl", "onSeekKeyDown", "forward", "onSeekKeyUp", "onDoubleTapSeek", "onTimeBarScrubStart", "onTimeBarScrubMove", "onTimeBarScrubStop", "isSeekRelatedError", "release", "isSeeking", "startNewSeekSession", "direction", "primeInitialPreviewFrame", "accumulateSeek", "amountMs", "doCommitSeek", "calculateSeekStep", "holdDurationMs", "canShowVisualPreviewBox", "updateThumbnailPreview", "flushPendingThumbnailRequest", "dispatchThumbnailRequest", "updateDeltaPill", "updateTimelineAndCardPosition", "targetPosMs", "startPosMs", "durationMs", "inflateOverlay", "showOverlay", "isScrubBarOnly", "cancelHideAnimation", "fadeOutOverlay", "updateOverlayUI", "seekStepMs", "updateTotalInfo", "currentPositionMs", "animateIcon", "iconView", "animateStepChange", "animateTextPop", "tv", "dpToPx", "dp", "formatTime", TranslateLanguage.MALAY, "formatSeekDuration", "formatTotalSeek", "Companion", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class SmartSeekManager {
    private static final long COMMIT_DELAY_MS = 400;
    private static final long OVERLAY_HIDE_DELAY = 1000;
    private static final long REPEAT_SEEK_INTERVAL = 260;
    private static final String TAG = "SmartSeekDebug";
    private static final long THUMBNAIL_REQUEST_INTERVAL_MS = 50;
    private long accumulatedSeekMs;
    private final Runnable commitSeekRunnable;
    private final Context context;
    private AnimatorSet currentActiveAnimator;
    private String currentPosterUrl;
    private int currentSeekStep;
    private long currentTargetPosition;
    private View forwardContainer;
    private ImageView forwardIcon;
    private TextView forwardPositionText;
    private TextView forwardSecondsText;
    private final Handler handler;
    private boolean hasRenderedFrameInSession;
    private final Runnable hideOverlayRunnable;
    private boolean isKeyHeld;
    private boolean isOverlayHiding;
    private boolean isPlayerPausedByUs;
    private boolean isSeekActive;
    private boolean isTimeBarScrubbing;
    private long lastThumbnailRequestMs;
    private final Function2<Long, Function1<? super Bitmap, Unit>, Unit> onThumbnailRequest;
    private final ViewGroup overlayContainer;
    private View overlayRoot;
    private Long pendingThumbnailPositionMs;
    private final Runnable pendingThumbnailRunnable;
    private final ExoPlayer player;
    private final SmartSeekManager$repeatSeekRunnable$1 repeatSeekRunnable;
    private View rewindContainer;
    private ImageView rewindIcon;
    private TextView rewindPositionText;
    private TextView rewindSecondsText;
    private int seekDirection;
    private long seekKeyDownTime;
    private long sessionStartPosition;
    private boolean shouldResumeAfterSeek;
    private int tapCount;
    private View thumbnailContainer;
    private TextView thumbnailDelta;
    private View thumbnailFrameBox;
    private ImageView thumbnailImage;
    private ProgressBar thumbnailLoading;
    private View thumbnailPill;
    private ImageView thumbnailPosterBg;
    private final SeekThumbnailProvider thumbnailProvider;
    private TextureView thumbnailTexture;
    private TextView thumbnailTime;
    private View timelineContainer;
    private TextView timelineCurrentTime;
    private TextView timelineDurationTime;
    private View timelinePlayedBar;
    private View timelineTargetBar;
    private View timelineThumb;
    private View timelineTrackContainer;
    private View totalInfoContainer;
    private ImageView totalInfoIcon;
    private TextView totalInfoText;
    public static final int $stable = 8;
    private static final long[] SEEK_STEPS_MS = {5000, 10000, 15000, 30000, 60000, 120000, LiveStreamQualityMonitor.DEFAULT_SUGGESTION_SUPPRESS_MS, 300000};
    private static final long[] STEP_THRESHOLDS_MS = {0, 300, 700, 1200, 1800, 2500, IframeVideoExtractorConstantsKt.FOLLOW_UP_NAV_DELAY_MS, 5000};

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v4, types: [com.gunes.tv.SmartSeekManager$repeatSeekRunnable$1] */
    public SmartSeekManager(Context context, ExoPlayer player, ViewGroup overlayContainer, Function2<? super Long, ? super Function1<? super Bitmap, Unit>, Unit> function2, SeekThumbnailProvider seekThumbnailProvider) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(player, "player");
        Intrinsics.checkNotNullParameter(overlayContainer, "overlayContainer");
        this.context = context;
        this.player = player;
        this.overlayContainer = overlayContainer;
        this.onThumbnailRequest = function2;
        this.thumbnailProvider = seekThumbnailProvider;
        this.handler = new Handler(Looper.getMainLooper());
        this.hideOverlayRunnable = new Runnable() { // from class: com.gunes.tv.SmartSeekManager$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.fadeOutOverlay();
            }
        };
        this.commitSeekRunnable = new Runnable() { // from class: com.gunes.tv.SmartSeekManager$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.doCommitSeek();
            }
        };
        this.repeatSeekRunnable = new Runnable() { // from class: com.gunes.tv.SmartSeekManager$repeatSeekRunnable$1
            @Override // java.lang.Runnable
            public void run() {
                if (this.this$0.isKeyHeld) {
                    long jCurrentTimeMillis = System.currentTimeMillis() - this.this$0.seekKeyDownTime;
                    int iCalculateSeekStep = this.this$0.calculateSeekStep(jCurrentTimeMillis);
                    if (iCalculateSeekStep != this.this$0.currentSeekStep) {
                        this.this$0.currentSeekStep = iCalculateSeekStep;
                        this.this$0.animateStepChange();
                        Log.d("SmartSeekDebug", "Kademe → " + this.this$0.currentSeekStep + " (" + (SmartSeekManager.SEEK_STEPS_MS[this.this$0.currentSeekStep] / ((long) 1000)) + "sn) [" + jCurrentTimeMillis + "ms]");
                    }
                    long j = SmartSeekManager.SEEK_STEPS_MS[this.this$0.currentSeekStep];
                    SmartSeekManager smartSeekManager = this.this$0;
                    smartSeekManager.accumulateSeek(j * ((long) smartSeekManager.seekDirection));
                    this.this$0.handler.postDelayed(this, 260L);
                }
            }
        };
        this.pendingThumbnailRunnable = new Runnable() { // from class: com.gunes.tv.SmartSeekManager$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                SmartSeekManager.pendingThumbnailRunnable$lambda$0(this.f$0);
            }
        };
        inflateOverlay();
    }

    public /* synthetic */ SmartSeekManager(Context context, ExoPlayer exoPlayer, ViewGroup viewGroup, Function2 function2, SeekThumbnailProvider seekThumbnailProvider, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, exoPlayer, viewGroup, (i & 8) != 0 ? null : function2, (i & 16) != 0 ? null : seekThumbnailProvider);
    }

    private final long getDoubleTapSeekMs() {
        return PlayerSettingsManager.INSTANCE.getDoubleTapMs(this.context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void pendingThumbnailRunnable$lambda$0(SmartSeekManager smartSeekManager) {
        Long l = smartSeekManager.pendingThumbnailPositionMs;
        if (l != null) {
            long jLongValue = l.longValue();
            smartSeekManager.pendingThumbnailPositionMs = null;
            smartSeekManager.dispatchThumbnailRequest(jLongValue);
        }
    }

    public final void setPosterUrl(String posterUrl) {
        Object objM11376constructorimpl;
        if (posterUrl == null || StringsKt.isBlank(posterUrl)) {
            posterUrl = null;
        }
        this.currentPosterUrl = posterUrl;
        ImageView imageView = this.thumbnailPosterBg;
        if (imageView == null) {
            return;
        }
        if (posterUrl != null) {
            imageView.setVisibility(0);
            try {
                Result.Companion companion = Result.INSTANCE;
                SmartSeekManager smartSeekManager = this;
                objM11376constructorimpl = Result.m11376constructorimpl(Glide.with(this.context).load(posterUrl).centerCrop().into(imageView));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM11376constructorimpl = Result.m11376constructorimpl(ResultKt.createFailure(th));
            }
            Result.m11375boximpl(objM11376constructorimpl);
            return;
        }
        imageView.setImageDrawable(null);
        imageView.setVisibility(8);
    }

    public final boolean onSeekKeyDown(boolean forward) {
        long duration = this.player.getDuration();
        if (duration == -9223372036854775807L || duration <= 0) {
            return false;
        }
        int i = forward ? 1 : -1;
        if (this.isKeyHeld) {
            return true;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        this.handler.removeCallbacks(this.commitSeekRunnable);
        if (this.isOverlayHiding) {
            cancelHideAnimation();
        }
        int i2 = this.seekDirection;
        if (i2 == 0 || i2 != i) {
            startNewSeekSession(i);
        }
        this.handler.removeCallbacks(this.hideOverlayRunnable);
        this.handler.removeCallbacks(this.repeatSeekRunnable);
        this.isKeyHeld = true;
        this.seekKeyDownTime = jCurrentTimeMillis;
        this.currentSeekStep = 0;
        this.tapCount++;
        long j = SEEK_STEPS_MS[0];
        showOverlay(forward, false);
        accumulateSeek(((long) i) * j);
        updateOverlayUI(j, forward);
        this.handler.postDelayed(this.repeatSeekRunnable, REPEAT_SEEK_INTERVAL);
        return true;
    }

    public final boolean onSeekKeyUp() {
        if (!this.isKeyHeld && this.seekDirection == 0) {
            return false;
        }
        this.isKeyHeld = false;
        this.currentSeekStep = 0;
        this.handler.removeCallbacks(this.repeatSeekRunnable);
        flushPendingThumbnailRequest();
        this.handler.removeCallbacks(this.commitSeekRunnable);
        this.handler.postDelayed(this.commitSeekRunnable, COMMIT_DELAY_MS);
        Log.d(TAG, "Tuş bırakıldı. Hedef: " + formatTime(this.currentTargetPosition) + " (commit 400ms sonra)");
        return true;
    }

    public final void onDoubleTapSeek(boolean forward) {
        long duration = this.player.getDuration();
        if (duration == -9223372036854775807L || duration <= 0) {
            return;
        }
        int i = forward ? 1 : -1;
        if (this.isOverlayHiding) {
            cancelHideAnimation();
        }
        this.handler.removeCallbacks(this.commitSeekRunnable);
        int i2 = this.seekDirection;
        if (i2 == 0 || i2 != i) {
            startNewSeekSession(i);
        }
        this.handler.removeCallbacks(this.hideOverlayRunnable);
        this.tapCount++;
        showOverlay(forward, false);
        accumulateSeek(getDoubleTapSeekMs() * ((long) i));
        updateOverlayUI(getDoubleTapSeekMs(), forward);
        this.handler.removeCallbacks(this.commitSeekRunnable);
        this.handler.postDelayed(this.commitSeekRunnable, COMMIT_DELAY_MS);
    }

    public final void onTimeBarScrubStart(long positionMs) {
        long duration = this.player.getDuration();
        if (duration == -9223372036854775807L || duration <= 0) {
            return;
        }
        this.handler.removeCallbacks(this.commitSeekRunnable);
        this.handler.removeCallbacks(this.hideOverlayRunnable);
        if (this.isOverlayHiding) {
            cancelHideAnimation();
        }
        this.isTimeBarScrubbing = true;
        this.isSeekActive = true;
        this.sessionStartPosition = this.player.getCurrentPosition();
        long jCoerceIn = RangesKt.coerceIn(positionMs, 0L, duration);
        this.currentTargetPosition = jCoerceIn;
        long j = this.sessionStartPosition;
        long j2 = jCoerceIn - j;
        this.accumulatedSeekMs = j2;
        this.seekDirection = j2 >= 0 ? 1 : -1;
        Log.i(TAG, "Scrub Başladı: " + formatTime(j) + " → " + formatTime(this.currentTargetPosition));
        SeekThumbnailProvider seekThumbnailProvider = this.thumbnailProvider;
        if (seekThumbnailProvider != null) {
            seekThumbnailProvider.onSeekSessionStarted(this.sessionStartPosition);
        }
        primeInitialPreviewFrame(this.currentTargetPosition);
        showOverlay(this.accumulatedSeekMs >= 0, true);
        updateTimelineAndCardPosition(this.currentTargetPosition, this.sessionStartPosition, duration);
        updateThumbnailPreview(this.currentTargetPosition);
    }

    public final void onTimeBarScrubMove(long positionMs) {
        long duration = this.player.getDuration();
        if (duration == -9223372036854775807L || duration <= 0) {
            return;
        }
        if (!this.isTimeBarScrubbing) {
            onTimeBarScrubStart(positionMs);
            return;
        }
        long j = this.currentTargetPosition;
        long jCoerceIn = RangesKt.coerceIn(positionMs, 0L, duration);
        this.currentTargetPosition = jCoerceIn;
        long j2 = this.sessionStartPosition;
        this.accumulatedSeekMs = jCoerceIn - j2;
        this.seekDirection = jCoerceIn >= j ? 1 : -1;
        updateTimelineAndCardPosition(jCoerceIn, j2, duration);
        updateThumbnailPreview(this.currentTargetPosition);
    }

    public final void onTimeBarScrubStop() {
        if (this.isTimeBarScrubbing) {
            Log.i(TAG, "Scrub Bitti: Hedef=" + formatTime(this.currentTargetPosition) + " (" + formatTotalSeek() + ")");
            this.isTimeBarScrubbing = false;
            this.seekDirection = 0;
            SeekThumbnailProvider seekThumbnailProvider = this.thumbnailProvider;
            if (seekThumbnailProvider != null) {
                seekThumbnailProvider.onSeekSessionEnded();
            }
            SeekThumbnailProvider seekThumbnailProvider2 = this.thumbnailProvider;
            if (seekThumbnailProvider2 != null) {
                seekThumbnailProvider2.schedulePreWarm(this.currentTargetPosition);
            }
            flushPendingThumbnailRequest();
            this.handler.removeCallbacks(this.hideOverlayRunnable);
            this.handler.postDelayed(this.hideOverlayRunnable, 450L);
        }
    }

    /* JADX INFO: renamed from: isSeekRelatedError, reason: from getter */
    public final boolean getIsSeekActive() {
        return this.isSeekActive;
    }

    public final void release() {
        this.handler.removeCallbacksAndMessages(null);
        AnimatorSet animatorSet = this.currentActiveAnimator;
        if (animatorSet != null) {
            animatorSet.cancel();
        }
        this.currentActiveAnimator = null;
        SeekThumbnailProvider seekThumbnailProvider = this.thumbnailProvider;
        if (seekThumbnailProvider != null) {
            seekThumbnailProvider.setOnLiveTextureFrameRendered(null);
        }
        SeekThumbnailProvider seekThumbnailProvider2 = this.thumbnailProvider;
        if (seekThumbnailProvider2 != null) {
            seekThumbnailProvider2.onSeekSessionEnded();
        }
        SeekThumbnailProvider seekThumbnailProvider3 = this.thumbnailProvider;
        if (seekThumbnailProvider3 != null) {
            seekThumbnailProvider3.bindPreviewTextureView(null);
        }
    }

    public final boolean isSeeking() {
        return this.seekDirection != 0 || this.isKeyHeld || this.isTimeBarScrubbing;
    }

    private final void startNewSeekSession(int direction) {
        this.seekDirection = direction;
        this.accumulatedSeekMs = 0L;
        this.currentSeekStep = 0;
        this.tapCount = 0;
        long currentPosition = this.player.getCurrentPosition();
        this.sessionStartPosition = currentPosition;
        this.currentTargetPosition = currentPosition;
        this.isSeekActive = true;
        this.shouldResumeAfterSeek = this.player.getPlayWhenReady();
        SeekThumbnailProvider seekThumbnailProvider = this.thumbnailProvider;
        if (seekThumbnailProvider != null) {
            seekThumbnailProvider.onSeekSessionStarted(this.sessionStartPosition);
        }
        primeInitialPreviewFrame(this.sessionStartPosition);
        if (!this.isPlayerPausedByUs && this.player.getPlayWhenReady()) {
            this.player.setPlayWhenReady(false);
            this.isPlayerPausedByUs = true;
            Log.d(TAG, "⏸️ Player durduruldu (seek başlıyor)");
        }
        Log.i(TAG, "Yeni Seek Seansı: Yön " + direction + ", Başlangıç: " + formatTime(this.sessionStartPosition));
    }

    private final void primeInitialPreviewFrame(final long positionMs) {
        SeekThumbnailProvider seekThumbnailProvider = this.thumbnailProvider;
        Bitmap immediateCachedOrNearestBitmap = seekThumbnailProvider != null ? seekThumbnailProvider.getImmediateCachedOrNearestBitmap(positionMs) : null;
        if (immediateCachedOrNearestBitmap != null && !immediateCachedOrNearestBitmap.isRecycled()) {
            this.hasRenderedFrameInSession = true;
            ProgressBar progressBar = this.thumbnailLoading;
            if (progressBar != null) {
                progressBar.setVisibility(8);
            }
            ImageView imageView = this.thumbnailImage;
            if (imageView != null) {
                imageView.setImageBitmap(immediateCachedOrNearestBitmap);
            }
            ImageView imageView2 = this.thumbnailImage;
            if (imageView2 != null) {
                imageView2.setAlpha(1.0f);
            }
            ImageView imageView3 = this.thumbnailImage;
            if (imageView3 != null) {
                imageView3.setVisibility(0);
                return;
            }
            return;
        }
        this.handler.postDelayed(new Runnable() { // from class: com.gunes.tv.SmartSeekManager$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                SmartSeekManager.primeInitialPreviewFrame$lambda$0(this.f$0, positionMs);
            }
        }, 12L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void primeInitialPreviewFrame$lambda$0(SmartSeekManager smartSeekManager, long j) {
        if (!smartSeekManager.isSeekActive || smartSeekManager.hasRenderedFrameInSession) {
            return;
        }
        SeekThumbnailProvider seekThumbnailProvider = smartSeekManager.thumbnailProvider;
        Bitmap immediateCachedOrNearestBitmap = seekThumbnailProvider != null ? seekThumbnailProvider.getImmediateCachedOrNearestBitmap(j) : null;
        if (immediateCachedOrNearestBitmap == null || immediateCachedOrNearestBitmap.isRecycled()) {
            return;
        }
        smartSeekManager.hasRenderedFrameInSession = true;
        ProgressBar progressBar = smartSeekManager.thumbnailLoading;
        if (progressBar != null) {
            progressBar.setVisibility(8);
        }
        ImageView imageView = smartSeekManager.thumbnailImage;
        if (imageView != null) {
            imageView.setImageBitmap(immediateCachedOrNearestBitmap);
        }
        ImageView imageView2 = smartSeekManager.thumbnailImage;
        if (imageView2 != null) {
            imageView2.setAlpha(1.0f);
        }
        ImageView imageView3 = smartSeekManager.thumbnailImage;
        if (imageView3 != null) {
            imageView3.setVisibility(0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void accumulateSeek(long amountMs) {
        long duration = this.player.getDuration();
        if (duration == -9223372036854775807L || duration <= 0) {
            return;
        }
        long jCoerceIn = RangesKt.coerceIn(this.currentTargetPosition + amountMs, 0L, duration);
        this.currentTargetPosition = jCoerceIn;
        this.accumulatedSeekMs = jCoerceIn - this.sessionStartPosition;
        Log.v(TAG, "accumulate: amount=" + amountMs + "ms → hedef=" + formatTime(jCoerceIn));
        updateTotalInfo(this.currentTargetPosition);
        updateTimelineAndCardPosition(this.currentTargetPosition, this.sessionStartPosition, duration);
        updateThumbnailPreview(this.currentTargetPosition);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void doCommitSeek() {
        long duration = this.player.getDuration();
        if (duration == -9223372036854775807L || duration <= 0) {
            return;
        }
        long jCoerceIn = RangesKt.coerceIn(this.currentTargetPosition, 0L, duration);
        Log.i(TAG, "✅ commitSeek: " + formatTime(this.sessionStartPosition) + " → " + formatTime(jCoerceIn) + " (" + formatTotalSeek() + ")");
        this.player.seekTo(jCoerceIn);
        if (this.shouldResumeAfterSeek) {
            this.player.play();
        } else {
            this.player.pause();
        }
        this.player.setPlayWhenReady(this.shouldResumeAfterSeek);
        this.isPlayerPausedByUs = false;
        this.seekDirection = 0;
        SeekThumbnailProvider seekThumbnailProvider = this.thumbnailProvider;
        if (seekThumbnailProvider != null) {
            seekThumbnailProvider.onSeekSessionEnded();
        }
        Log.d(TAG, "▶️ Player devam ediyor");
        SeekThumbnailProvider seekThumbnailProvider2 = this.thumbnailProvider;
        if (seekThumbnailProvider2 != null) {
            seekThumbnailProvider2.schedulePreWarm(jCoerceIn);
        }
        this.handler.removeCallbacks(this.hideOverlayRunnable);
        this.handler.postDelayed(this.hideOverlayRunnable, 1000L);
        this.handler.postDelayed(new Runnable() { // from class: com.gunes.tv.SmartSeekManager$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                SmartSeekManager.doCommitSeek$lambda$0(this.f$0);
            }
        }, 2000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void doCommitSeek$lambda$0(SmartSeekManager smartSeekManager) {
        if (smartSeekManager.isKeyHeld || smartSeekManager.seekDirection != 0 || smartSeekManager.isTimeBarScrubbing) {
            return;
        }
        smartSeekManager.isSeekActive = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int calculateSeekStep(long holdDurationMs) {
        int length = STEP_THRESHOLDS_MS.length;
        int i = 0;
        for (int i2 = 0; i2 < length && holdDurationMs >= STEP_THRESHOLDS_MS[i2]; i2++) {
            i = i2;
        }
        return RangesKt.coerceAtMost(i, SEEK_STEPS_MS.length - 1);
    }

    private final boolean canShowVisualPreviewBox() {
        SeekThumbnailProvider seekThumbnailProvider = this.thumbnailProvider;
        if (seekThumbnailProvider != null) {
            return seekThumbnailProvider.canProvidePreview();
        }
        return this.onThumbnailRequest != null;
    }

    private final void updateThumbnailPreview(long positionMs) {
        ImageView imageView;
        View view = this.thumbnailContainer;
        if (view != null) {
            view.setVisibility(0);
        }
        TextView textView = this.thumbnailTime;
        if (textView != null) {
            textView.setText(formatTime(positionMs));
        }
        updateDeltaPill();
        if (!canShowVisualPreviewBox()) {
            View view2 = this.thumbnailFrameBox;
            if (view2 != null) {
                view2.setVisibility(8);
                return;
            }
            return;
        }
        View view3 = this.thumbnailFrameBox;
        if (view3 != null) {
            view3.setVisibility(0);
        }
        SeekThumbnailProvider seekThumbnailProvider = this.thumbnailProvider;
        Bitmap immediateCachedOrNearestBitmap = seekThumbnailProvider != null ? seekThumbnailProvider.getImmediateCachedOrNearestBitmap(positionMs) : null;
        if (immediateCachedOrNearestBitmap != null && !immediateCachedOrNearestBitmap.isRecycled()) {
            this.hasRenderedFrameInSession = true;
            ProgressBar progressBar = this.thumbnailLoading;
            if (progressBar != null) {
                progressBar.setVisibility(8);
            }
            ImageView imageView2 = this.thumbnailImage;
            if (imageView2 != null) {
                imageView2.setImageBitmap(immediateCachedOrNearestBitmap);
            }
            ImageView imageView3 = this.thumbnailImage;
            if (imageView3 != null) {
                imageView3.setAlpha(1.0f);
            }
            ImageView imageView4 = this.thumbnailImage;
            if (imageView4 != null) {
                imageView4.setVisibility(0);
            }
        } else if (!this.hasRenderedFrameInSession) {
            ProgressBar progressBar2 = this.thumbnailLoading;
            if (progressBar2 != null) {
                progressBar2.setVisibility(0);
            }
            if (this.currentPosterUrl != null && (imageView = this.thumbnailPosterBg) != null) {
                imageView.setVisibility(0);
            }
        }
        this.pendingThumbnailPositionMs = Long.valueOf(positionMs);
        long jCurrentTimeMillis = System.currentTimeMillis() - this.lastThumbnailRequestMs;
        if (jCurrentTimeMillis >= THUMBNAIL_REQUEST_INTERVAL_MS) {
            this.handler.removeCallbacks(this.pendingThumbnailRunnable);
            this.pendingThumbnailPositionMs = null;
            dispatchThumbnailRequest(positionMs);
        } else {
            this.handler.removeCallbacks(this.pendingThumbnailRunnable);
            this.handler.postDelayed(this.pendingThumbnailRunnable, RangesKt.coerceAtLeast(THUMBNAIL_REQUEST_INTERVAL_MS - jCurrentTimeMillis, 12L));
        }
    }

    private final void flushPendingThumbnailRequest() {
        Long l = this.pendingThumbnailPositionMs;
        if (l != null) {
            long jLongValue = l.longValue();
            this.handler.removeCallbacks(this.pendingThumbnailRunnable);
            this.pendingThumbnailPositionMs = null;
            dispatchThumbnailRequest(jLongValue);
        }
    }

    private final void dispatchThumbnailRequest(long positionMs) {
        this.lastThumbnailRequestMs = System.currentTimeMillis();
        int i = this.seekDirection;
        if (i == 0) {
            i = 1;
        }
        Function1<? super Bitmap, Unit> function1 = new Function1() { // from class: com.gunes.tv.SmartSeekManager$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return SmartSeekManager.dispatchThumbnailRequest$lambda$0(this.f$0, (Bitmap) obj);
            }
        };
        SeekThumbnailProvider seekThumbnailProvider = this.thumbnailProvider;
        if (seekThumbnailProvider != null) {
            seekThumbnailProvider.requestThumbnail(positionMs, i, function1);
            return;
        }
        Function2<Long, Function1<? super Bitmap, Unit>, Unit> function2 = this.onThumbnailRequest;
        if (function2 != null) {
            function2.invoke(Long.valueOf(positionMs), function1);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit dispatchThumbnailRequest$lambda$0(final SmartSeekManager smartSeekManager, final Bitmap bitmap) {
        smartSeekManager.handler.post(new Runnable() { // from class: com.gunes.tv.SmartSeekManager$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                SmartSeekManager.dispatchThumbnailRequest$lambda$0$0(this.f$0, bitmap);
            }
        });
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void dispatchThumbnailRequest$lambda$0$0(SmartSeekManager smartSeekManager, Bitmap bitmap) {
        if ((smartSeekManager.seekDirection == 0 && !smartSeekManager.isKeyHeld && !smartSeekManager.isTimeBarScrubbing && smartSeekManager.isOverlayHiding) || bitmap == null || bitmap.isRecycled()) {
            return;
        }
        smartSeekManager.hasRenderedFrameInSession = true;
        ProgressBar progressBar = smartSeekManager.thumbnailLoading;
        if (progressBar != null) {
            progressBar.setVisibility(8);
        }
        ImageView imageView = smartSeekManager.thumbnailImage;
        if (imageView != null) {
            imageView.setImageBitmap(bitmap);
        }
        ImageView imageView2 = smartSeekManager.thumbnailImage;
        if (imageView2 != null) {
            imageView2.setAlpha(1.0f);
        }
        ImageView imageView3 = smartSeekManager.thumbnailImage;
        if (imageView3 != null) {
            imageView3.setVisibility(0);
        }
    }

    private final void updateDeltaPill() {
        TextView textView = this.thumbnailDelta;
        if (textView == null) {
            return;
        }
        if (this.accumulatedSeekMs / 1000 == 0) {
            textView.setVisibility(8);
            return;
        }
        textView.setVisibility(0);
        textView.setText(formatTotalSeek());
        textView.setTextColor(Color.parseColor(this.accumulatedSeekMs >= 0 ? "#FFFF5252" : "#FF64B5F6"));
    }

    /* JADX WARN: Code restructure failed: missing block: B:25:0x0058, code lost:
    
        if ((r8 != null ? r8.getWidth() : 0) > 0) goto L26;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private final void updateTimelineAndCardPosition(long r5, long r7, long r9) {
        /*
            r4 = this;
            r0 = 0
            int r0 = (r9 > r0 ? 1 : (r9 == r0 ? 0 : -1))
            if (r0 > 0) goto L7
            goto L3a
        L7:
            float r0 = (float) r5
            float r1 = (float) r9
            float r0 = r0 / r1
            r2 = 0
            r3 = 1065353216(0x3f800000, float:1.0)
            float r0 = kotlin.ranges.RangesKt.coerceIn(r0, r2, r3)
            float r7 = (float) r7
            float r7 = r7 / r1
            float r8 = kotlin.ranges.RangesKt.coerceIn(r7, r2, r3)
            android.widget.TextView r7 = r4.timelineCurrentTime
            if (r7 == 0) goto L24
            java.lang.String r5 = r4.formatTime(r5)
            java.lang.CharSequence r5 = (java.lang.CharSequence) r5
            r7.setText(r5)
        L24:
            android.widget.TextView r5 = r4.timelineDurationTime
            if (r5 == 0) goto L31
            java.lang.String r6 = r4.formatTime(r9)
            java.lang.CharSequence r6 = (java.lang.CharSequence) r6
            r5.setText(r6)
        L31:
            android.view.View r6 = r4.overlayRoot
            if (r6 != 0) goto L36
            goto L3a
        L36:
            android.view.View r10 = r4.thumbnailContainer
            if (r10 != 0) goto L3b
        L3a:
            return
        L3b:
            com.gunes.tv.SmartSeekManager$$ExternalSyntheticLambda0 r5 = new com.gunes.tv.SmartSeekManager$$ExternalSyntheticLambda0
            r7 = r4
            r9 = r0
            r5.<init>()
            int r8 = r6.getWidth()
            if (r8 <= 0) goto L5e
            int r8 = r10.getWidth()
            if (r8 > 0) goto L5a
            android.view.View r8 = r7.timelineTrackContainer
            if (r8 == 0) goto L57
            int r8 = r8.getWidth()
            goto L58
        L57:
            r8 = 0
        L58:
            if (r8 <= 0) goto L5e
        L5a:
            r5.run()
            return
        L5e:
            r6.post(r5)
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.SmartSeekManager.updateTimelineAndCardPosition(long, long, long):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:43:0x0097  */
    public static final void updateTimelineAndCardPosition$lambda$0(View view, SmartSeekManager smartSeekManager, float f, float f2, View view2) {
        int iDpToPx;
        float fCoerceAtLeast;
        View view3;
        int iDpToPx2;
        ViewGroup.LayoutParams layoutParams;
        ViewGroup.LayoutParams layoutParams2;
        Integer numValueOf = Integer.valueOf(view.getWidth());
        if (numValueOf.intValue() <= 0) {
            numValueOf = null;
        }
        int iIntValue = numValueOf != null ? numValueOf.intValue() : smartSeekManager.context.getResources().getDisplayMetrics().widthPixels;
        View view4 = smartSeekManager.timelineTrackContainer;
        if (view4 != null && view4.getWidth() > 0) {
            int width = view4.getWidth();
            float f3 = width;
            int iCoerceIn = RangesKt.coerceIn((int) (f * f3), 0, width);
            int iCoerceIn2 = RangesKt.coerceIn((int) (f3 * f2), 0, width);
            View view5 = smartSeekManager.timelinePlayedBar;
            if (view5 != null) {
                if (view5 == null || (layoutParams2 = view5.getLayoutParams()) == null) {
                    layoutParams2 = null;
                } else {
                    layoutParams2.width = iCoerceIn;
                }
                view5.setLayoutParams(layoutParams2);
            }
            View view6 = smartSeekManager.timelinePlayedBar;
            if (view6 != null) {
                view6.requestLayout();
            }
            View view7 = smartSeekManager.timelineTargetBar;
            if (view7 != null) {
                if (view7 == null || (layoutParams = view7.getLayoutParams()) == null) {
                    layoutParams = null;
                } else {
                    layoutParams.width = iCoerceIn2;
                }
                view7.setLayoutParams(layoutParams);
            }
            View view8 = smartSeekManager.timelineTargetBar;
            if (view8 != null) {
                view8.requestLayout();
            }
            View view9 = smartSeekManager.timelineThumb;
            if (view9 != null) {
                Integer numValueOf2 = Integer.valueOf(view9.getWidth());
                if (numValueOf2.intValue() <= 0) {
                    numValueOf2 = null;
                }
                if (numValueOf2 != null) {
                    iDpToPx2 = numValueOf2.intValue();
                } else {
                    iDpToPx2 = smartSeekManager.dpToPx(12);
                }
            } else {
                iDpToPx2 = smartSeekManager.dpToPx(12);
            }
            View view10 = smartSeekManager.timelineThumb;
            if (view10 != null) {
                view10.setTranslationX(RangesKt.coerceIn(iCoerceIn2 - (iDpToPx2 / 2.0f), 0.0f, width - iDpToPx2));
            }
        }
        Integer numValueOf3 = Integer.valueOf(view2.getWidth());
        Integer num = numValueOf3.intValue() > 0 ? numValueOf3 : null;
        if (num != null) {
            iDpToPx = num.intValue();
        } else {
            iDpToPx = smartSeekManager.dpToPx(smartSeekManager.canShowVisualPreviewBox() ? 208 : 120);
        }
        float fDpToPx = smartSeekManager.dpToPx(32);
        if (view4 != null && view4.getWidth() > 0 && (view3 = smartSeekManager.timelineContainer) != null && view3.getVisibility() == 0) {
            View view11 = smartSeekManager.timelineContainer;
            fCoerceAtLeast = (view11 != null ? view11.getLeft() : smartSeekManager.dpToPx(32)) + view4.getLeft() + (view4.getWidth() * f2);
        } else {
            fCoerceAtLeast = (RangesKt.coerceAtLeast(iIntValue - (fDpToPx * 2.0f), 1.0f) * f2) + fDpToPx;
        }
        view2.setTranslationX(RangesKt.coerceIn(fCoerceAtLeast - (iDpToPx / 2.0f), fDpToPx, RangesKt.coerceAtLeast((iIntValue - iDpToPx) - fDpToPx, fDpToPx)));
    }

    private final void inflateOverlay() {
        View viewInflate = LayoutInflater.from(this.context).inflate(R.layout.seek_overlay, this.overlayContainer, false);
        this.overlayRoot = viewInflate;
        this.overlayContainer.addView(viewInflate);
        View view = this.overlayRoot;
        if (view != null) {
            this.rewindContainer = view.findViewById(R.id.seek_rewind_container);
            this.forwardContainer = view.findViewById(R.id.seek_forward_container);
            this.rewindIcon = (ImageView) view.findViewById(R.id.seek_rewind_icon);
            this.forwardIcon = (ImageView) view.findViewById(R.id.seek_forward_icon);
            this.rewindSecondsText = (TextView) view.findViewById(R.id.seek_rewind_seconds);
            this.forwardSecondsText = (TextView) view.findViewById(R.id.seek_forward_seconds);
            this.rewindPositionText = (TextView) view.findViewById(R.id.seek_rewind_position);
            this.forwardPositionText = (TextView) view.findViewById(R.id.seek_forward_position);
            this.totalInfoContainer = view.findViewById(R.id.seek_total_info);
            this.totalInfoIcon = (ImageView) view.findViewById(R.id.seek_total_icon);
            this.totalInfoText = (TextView) view.findViewById(R.id.seek_total_text);
            this.thumbnailContainer = view.findViewById(R.id.seek_thumbnail_container);
            this.thumbnailFrameBox = view.findViewById(R.id.seek_thumbnail_frame_box);
            this.thumbnailPosterBg = (ImageView) view.findViewById(R.id.seek_thumbnail_poster_bg);
            this.thumbnailTexture = (TextureView) view.findViewById(R.id.seek_thumbnail_texture);
            this.thumbnailImage = (ImageView) view.findViewById(R.id.seek_thumbnail_image);
            this.thumbnailLoading = (ProgressBar) view.findViewById(R.id.seek_thumbnail_loading);
            this.thumbnailPill = view.findViewById(R.id.seek_thumbnail_pill);
            this.thumbnailTime = (TextView) view.findViewById(R.id.seek_thumbnail_time);
            this.thumbnailDelta = (TextView) view.findViewById(R.id.seek_thumbnail_delta);
            this.timelineContainer = view.findViewById(R.id.seek_timeline_container);
            this.timelineCurrentTime = (TextView) view.findViewById(R.id.seek_timeline_current_time);
            this.timelineTrackContainer = view.findViewById(R.id.seek_timeline_track_container);
            this.timelinePlayedBar = view.findViewById(R.id.seek_timeline_played_bar);
            this.timelineTargetBar = view.findViewById(R.id.seek_timeline_target_bar);
            this.timelineThumb = view.findViewById(R.id.seek_timeline_thumb);
            this.timelineDurationTime = (TextView) view.findViewById(R.id.seek_timeline_duration_time);
            SeekThumbnailProvider seekThumbnailProvider = this.thumbnailProvider;
            if (seekThumbnailProvider != null) {
                seekThumbnailProvider.bindPreviewTextureView(this.thumbnailTexture);
            }
            SeekThumbnailProvider seekThumbnailProvider2 = this.thumbnailProvider;
            if (seekThumbnailProvider2 != null) {
                seekThumbnailProvider2.setOnLiveTextureFrameRendered(new Function0() { // from class: com.gunes.tv.SmartSeekManager$$ExternalSyntheticLambda5
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return SmartSeekManager.inflateOverlay$lambda$0$0(this.f$0);
                    }
                });
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit inflateOverlay$lambda$0$0(final SmartSeekManager smartSeekManager) {
        smartSeekManager.handler.post(new Runnable() { // from class: com.gunes.tv.SmartSeekManager$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() {
                SmartSeekManager.inflateOverlay$lambda$0$0$0(this.f$0);
            }
        });
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void inflateOverlay$lambda$0$0$0(SmartSeekManager smartSeekManager) {
        ImageView imageView;
        if (smartSeekManager.seekDirection != 0 || smartSeekManager.isKeyHeld || smartSeekManager.isTimeBarScrubbing || !smartSeekManager.isOverlayHiding) {
            smartSeekManager.hasRenderedFrameInSession = true;
            ProgressBar progressBar = smartSeekManager.thumbnailLoading;
            if (progressBar != null) {
                progressBar.setVisibility(8);
            }
            ImageView imageView2 = smartSeekManager.thumbnailImage;
            if ((imageView2 != null ? imageView2.getDrawable() : null) != null || (imageView = smartSeekManager.thumbnailImage) == null) {
                return;
            }
            imageView.setVisibility(8);
        }
    }

    private final void showOverlay(boolean forward, boolean isScrubBarOnly) {
        ViewPropertyAnimator viewPropertyAnimatorAnimate;
        View view = this.overlayRoot;
        if (view != null && (viewPropertyAnimatorAnimate = view.animate()) != null) {
            viewPropertyAnimatorAnimate.cancel();
        }
        View view2 = this.overlayRoot;
        if (view2 != null) {
            view2.setAlpha(1.0f);
        }
        View view3 = this.overlayRoot;
        if (view3 != null) {
            view3.setVisibility(0);
        }
        this.isOverlayHiding = false;
        if (isScrubBarOnly) {
            View view4 = this.forwardContainer;
            if (view4 != null) {
                view4.setVisibility(8);
            }
            View view5 = this.rewindContainer;
            if (view5 != null) {
                view5.setVisibility(8);
            }
            View view6 = this.totalInfoContainer;
            if (view6 != null) {
                view6.setVisibility(8);
            }
            View view7 = this.timelineContainer;
            if (view7 != null) {
                view7.setVisibility(8);
            }
        } else {
            if (forward) {
                View view8 = this.forwardContainer;
                if (view8 != null) {
                    view8.setVisibility(0);
                }
                View view9 = this.rewindContainer;
                if (view9 != null) {
                    view9.setVisibility(8);
                }
            } else {
                View view10 = this.rewindContainer;
                if (view10 != null) {
                    view10.setVisibility(0);
                }
                View view11 = this.forwardContainer;
                if (view11 != null) {
                    view11.setVisibility(8);
                }
            }
            View view12 = this.totalInfoContainer;
            if (view12 != null) {
                view12.setVisibility(0);
            }
            View view13 = this.timelineContainer;
            if (view13 != null) {
                view13.setVisibility(0);
            }
        }
        View view14 = this.thumbnailContainer;
        if (view14 != null) {
            view14.setVisibility(0);
        }
        View view15 = this.thumbnailPill;
        if (view15 != null) {
            view15.setVisibility(0);
        }
    }

    private final void cancelHideAnimation() {
        ViewPropertyAnimator viewPropertyAnimatorAnimate;
        View view = this.overlayRoot;
        if (view != null && (viewPropertyAnimatorAnimate = view.animate()) != null) {
            viewPropertyAnimatorAnimate.cancel();
        }
        View view2 = this.overlayRoot;
        if (view2 != null) {
            view2.setAlpha(1.0f);
        }
        this.isOverlayHiding = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void fadeOutOverlay() {
        this.isOverlayHiding = true;
        final View view = this.overlayRoot;
        if (view != null) {
            view.animate().alpha(0.002f).setDuration(240L).setListener(new AnimatorListenerAdapter() { // from class: com.gunes.tv.SmartSeekManager$fadeOutOverlay$1$1
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animation) {
                    Intrinsics.checkNotNullParameter(animation, "animation");
                    if (this.this$0.isOverlayHiding) {
                        view.setVisibility(0);
                        view.setAlpha(0.002f);
                        View view2 = this.this$0.rewindContainer;
                        if (view2 != null) {
                            view2.setVisibility(8);
                        }
                        View view3 = this.this$0.forwardContainer;
                        if (view3 != null) {
                            view3.setVisibility(8);
                        }
                        View view4 = this.this$0.totalInfoContainer;
                        if (view4 != null) {
                            view4.setVisibility(8);
                        }
                        View view5 = this.this$0.timelineContainer;
                        if (view5 != null) {
                            view5.setVisibility(8);
                        }
                        View view6 = this.this$0.thumbnailContainer;
                        if (view6 != null) {
                            view6.setVisibility(0);
                        }
                        View view7 = this.this$0.thumbnailPill;
                        if (view7 != null) {
                            view7.setVisibility(8);
                        }
                        ProgressBar progressBar = this.this$0.thumbnailLoading;
                        if (progressBar != null) {
                            progressBar.setVisibility(8);
                        }
                        TextView textView = this.this$0.thumbnailDelta;
                        if (textView != null) {
                            textView.setVisibility(8);
                        }
                        this.this$0.isOverlayHiding = false;
                        this.this$0.seekDirection = 0;
                        this.this$0.accumulatedSeekMs = 0L;
                        this.this$0.currentSeekStep = 0;
                        this.this$0.tapCount = 0;
                        this.this$0.sessionStartPosition = 0L;
                        this.this$0.currentTargetPosition = 0L;
                        this.this$0.isSeekActive = false;
                    }
                }
            }).start();
        }
    }

    private final void updateOverlayUI(long seekStepMs, boolean forward) {
        String seekDuration = formatSeekDuration(seekStepMs);
        String time = formatTime(this.currentTargetPosition);
        if (forward) {
            TextView textView = this.forwardSecondsText;
            if (textView != null) {
                textView.setText(seekDuration);
            }
            TextView textView2 = this.forwardPositionText;
            if (textView2 != null) {
                textView2.setText(time);
            }
            animateIcon(this.forwardIcon);
            return;
        }
        TextView textView3 = this.rewindSecondsText;
        if (textView3 != null) {
            textView3.setText(seekDuration);
        }
        TextView textView4 = this.rewindPositionText;
        if (textView4 != null) {
            textView4.setText(time);
        }
        animateIcon(this.rewindIcon);
    }

    private final void updateTotalInfo(long currentPositionMs) {
        ImageView imageView = this.totalInfoIcon;
        if (imageView != null) {
            imageView.setImageResource(this.seekDirection > 0 ? R.drawable.ic_seek_forward : R.drawable.ic_seek_rewind);
        }
        TextView textView = this.totalInfoText;
        if (textView != null) {
            textView.setText("[ " + formatTotalSeek() + " ] → " + formatTime(currentPositionMs));
        }
        View view = this.totalInfoContainer;
        if (view != null) {
            view.animate().cancel();
            view.setScaleX(1.08f);
            view.setScaleY(1.08f);
            view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(200L).setInterpolator(new AccelerateDecelerateInterpolator()).start();
        }
    }

    private final void animateIcon(ImageView iconView) {
        if (iconView == null) {
            return;
        }
        float f = this.seekDirection > 0 ? 360.0f : -360.0f;
        AnimatorSet animatorSet = this.currentActiveAnimator;
        if (animatorSet != null) {
            animatorSet.cancel();
        }
        AnimatorSet animatorSet2 = new AnimatorSet();
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(iconView, Key.ROTATION, 0.0f, f);
        objectAnimatorOfFloat.setDuration(COMMIT_DELAY_MS);
        objectAnimatorOfFloat.setInterpolator(new AccelerateDecelerateInterpolator());
        Unit unit = Unit.INSTANCE;
        ObjectAnimator objectAnimatorOfFloat2 = ObjectAnimator.ofFloat(iconView, "scaleX", 1.0f, 1.3f, 1.0f);
        objectAnimatorOfFloat2.setDuration(300L);
        objectAnimatorOfFloat2.setInterpolator(new OvershootInterpolator());
        Unit unit2 = Unit.INSTANCE;
        ObjectAnimator objectAnimatorOfFloat3 = ObjectAnimator.ofFloat(iconView, "scaleY", 1.0f, 1.3f, 1.0f);
        objectAnimatorOfFloat3.setDuration(300L);
        objectAnimatorOfFloat3.setInterpolator(new OvershootInterpolator());
        Unit unit3 = Unit.INSTANCE;
        animatorSet2.playTogether(objectAnimatorOfFloat, objectAnimatorOfFloat2, objectAnimatorOfFloat3);
        animatorSet2.start();
        this.currentActiveAnimator = animatorSet2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void animateStepChange() {
        boolean z = this.seekDirection > 0;
        String seekDuration = formatSeekDuration(SEEK_STEPS_MS[this.currentSeekStep]);
        if (z) {
            TextView textView = this.forwardSecondsText;
            if (textView != null) {
                textView.setText(seekDuration);
            }
            animateTextPop(this.forwardSecondsText);
            return;
        }
        TextView textView2 = this.rewindSecondsText;
        if (textView2 != null) {
            textView2.setText(seekDuration);
        }
        animateTextPop(this.rewindSecondsText);
    }

    private final void animateTextPop(TextView tv) {
        if (tv == null) {
            return;
        }
        tv.animate().cancel();
        tv.setScaleX(1.4f);
        tv.setScaleY(1.4f);
        tv.animate().scaleX(1.0f).scaleY(1.0f).setDuration(250L).setInterpolator(new OvershootInterpolator(2.0f)).start();
    }

    private final int dpToPx(int dp) {
        return (int) ((dp * this.context.getResources().getDisplayMetrics().density) + 0.5f);
    }

    private final String formatTime(long ms) {
        if (ms < 0) {
            return "00:00";
        }
        long j = ms / ((long) 1000);
        long j2 = 3600;
        long j3 = j / j2;
        long j4 = 60;
        long j5 = (j % j2) / j4;
        long j6 = j % j4;
        if (j3 > 0) {
            StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
            String str = String.format(Locale.getDefault(), "%02d:%02d:%02d", Arrays.copyOf(new Object[]{Long.valueOf(j3), Long.valueOf(j5), Long.valueOf(j6)}, 3));
            Intrinsics.checkNotNullExpressionValue(str, "format(...)");
            return str;
        }
        StringCompanionObject stringCompanionObject2 = StringCompanionObject.INSTANCE;
        String str2 = String.format(Locale.getDefault(), "%02d:%02d", Arrays.copyOf(new Object[]{Long.valueOf(j5), Long.valueOf(j6)}, 2));
        Intrinsics.checkNotNullExpressionValue(str2, "format(...)");
        return str2;
    }

    private final String formatSeekDuration(long ms) {
        long j = ms / ((long) 1000);
        if (j >= 60) {
            long j2 = 60;
            long j3 = j / j2;
            long j4 = j % j2;
            if (j4 <= 0) {
                return j3 + " dk";
            }
            return j3 + " dk " + j4 + " sn";
        }
        return j + " saniye";
    }

    private final String formatTotalSeek() {
        long j = this.accumulatedSeekMs;
        String str = j >= 0 ? "+" : "-";
        long jAbs = Math.abs(j) / ((long) 1000);
        if (jAbs >= 60) {
            long j2 = 60;
            long j3 = jAbs / j2;
            long j4 = jAbs % j2;
            if (j4 <= 0) {
                return str + j3 + "dk";
            }
            return str + j3 + "dk " + j4 + "sn";
        }
        return str + jAbs + "sn";
    }
}
