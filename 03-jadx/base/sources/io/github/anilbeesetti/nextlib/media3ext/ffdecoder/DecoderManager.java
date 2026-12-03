package io.github.anilbeesetti.nextlib.media3ext.ffdecoder;

import android.os.Looper;
import androidx.media3.common.Format;
import androidx.media3.exoplayer.DecoderCounters;
import androidx.media3.exoplayer.DecoderReuseEvaluation;
import androidx.media3.exoplayer.ExoPlayer;
import androidx.media3.exoplayer.analytics.AnalyticsListener;
import androidx.media3.exoplayer.trackselection.DefaultTrackSelector;
import androidx.media3.exoplayer.trackselection.TrackSelector;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: DecoderManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000;\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0006\n\u0002\u0010\b\n\u0000*\u0001\u001a\b\u0007\u0018\u00002\u00020\u0001B\u001b\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\u000e\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u0015\u001a\u00020\u0016J\u000e\u0010\u001e\u001a\u00020\u001d2\u0006\u0010\u001f\u001a\u00020\u0003J\u000e\u0010 \u001a\u00020\u001d2\u0006\u0010\u001f\u001a\u00020\u0003J\u0006\u0010!\u001a\u00020\u001dJ\u0018\u0010\"\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020$2\u0006\u0010\u001f\u001a\u00020\u0003H\u0002R\"\u0010\b\u001a\u0004\u0018\u00010\u00032\b\u0010\u0007\u001a\u0004\u0018\u00010\u0003@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\"\u0010\u000b\u001a\u0004\u0018\u00010\u00032\b\u0010\u0007\u001a\u0004\u0018\u00010\u0003@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0011\u0010\r\u001a\u00020\u00038F¢\u0006\u0006\u001a\u0004\b\u000e\u0010\nR\u0011\u0010\u000f\u001a\u00020\u00038F¢\u0006\u0006\u001a\u0004\b\u0010\u0010\nR\u0014\u0010\u0011\u001a\u00020\u0012X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0016X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0018X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0019\u001a\u00020\u001aX\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u001b¨\u0006%"}, d2 = {"Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager;", "", "initialVideoMode", "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;", "initialAudioMode", "<init>", "(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V", "value", "activeVideoMode", "getActiveVideoMode", "()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;", "activeAudioMode", "getActiveAudioMode", "videoMode", "getVideoMode", "audioMode", "getAudioMode", "controller", "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;", "getController$media3ext", "()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;", "player", "Landroidx/media3/exoplayer/ExoPlayer;", "trackSelector", "Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;", "analyticsListener", "io/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager$analyticsListener$1", "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderManager$analyticsListener$1;", "attach", "", "selectVideoDecoder", "mode", "selectAudioDecoder", "detach", "select", "trackType", "", "media3ext"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class DecoderManager {
    private volatile DecoderMode activeAudioMode;
    private volatile DecoderMode activeVideoMode;
    private final DecoderManager$analyticsListener$1 analyticsListener;
    private final DecoderRendererController controller;
    private ExoPlayer player;
    private DefaultTrackSelector trackSelector;

    /* JADX WARN: Multi-variable type inference failed */
    public DecoderManager() {
        this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
    }

    /* JADX WARN: Type inference failed for: r2v1, types: [io.github.anilbeesetti.nextlib.media3ext.ffdecoder.DecoderManager$analyticsListener$1] */
    public DecoderManager(DecoderMode initialVideoMode, DecoderMode initialAudioMode) {
        Intrinsics.checkNotNullParameter(initialVideoMode, "initialVideoMode");
        Intrinsics.checkNotNullParameter(initialAudioMode, "initialAudioMode");
        this.controller = new DecoderRendererController(initialVideoMode, initialAudioMode);
        this.analyticsListener = new AnalyticsListener() { // from class: io.github.anilbeesetti.nextlib.media3ext.ffdecoder.DecoderManager$analyticsListener$1
            @Override // androidx.media3.exoplayer.analytics.AnalyticsListener
            public void onVideoDecoderInitialized(AnalyticsListener.EventTime eventTime, String decoderName, long initializedTimestampMs, long initializationDurationMs) {
                Intrinsics.checkNotNullParameter(eventTime, "eventTime");
                Intrinsics.checkNotNullParameter(decoderName, "decoderName");
                DecoderManager decoderManager = this.this$0;
                decoderManager.activeVideoMode = decoderManager.getController().activeMode(decoderName);
            }

            @Override // androidx.media3.exoplayer.analytics.AnalyticsListener
            public void onAudioDecoderInitialized(AnalyticsListener.EventTime eventTime, String decoderName, long initializedTimestampMs, long initializationDurationMs) {
                Intrinsics.checkNotNullParameter(eventTime, "eventTime");
                Intrinsics.checkNotNullParameter(decoderName, "decoderName");
                DecoderManager decoderManager = this.this$0;
                decoderManager.activeAudioMode = decoderManager.getController().activeMode(decoderName);
            }

            @Override // androidx.media3.exoplayer.analytics.AnalyticsListener
            public void onVideoInputFormatChanged(AnalyticsListener.EventTime eventTime, Format format, DecoderReuseEvaluation decoderReuseEvaluation) {
                Intrinsics.checkNotNullParameter(eventTime, "eventTime");
                Intrinsics.checkNotNullParameter(format, "format");
                if (decoderReuseEvaluation == null || decoderReuseEvaluation.result == 0) {
                    return;
                }
                DecoderManager decoderManager = this.this$0;
                DecoderRendererController controller = decoderManager.getController();
                String decoderName = decoderReuseEvaluation.decoderName;
                Intrinsics.checkNotNullExpressionValue(decoderName, "decoderName");
                decoderManager.activeVideoMode = controller.activeMode(decoderName);
            }

            @Override // androidx.media3.exoplayer.analytics.AnalyticsListener
            public void onAudioInputFormatChanged(AnalyticsListener.EventTime eventTime, Format format, DecoderReuseEvaluation decoderReuseEvaluation) {
                Intrinsics.checkNotNullParameter(eventTime, "eventTime");
                Intrinsics.checkNotNullParameter(format, "format");
                if (decoderReuseEvaluation == null || decoderReuseEvaluation.result == 0) {
                    return;
                }
                DecoderManager decoderManager = this.this$0;
                DecoderRendererController controller = decoderManager.getController();
                String decoderName = decoderReuseEvaluation.decoderName;
                Intrinsics.checkNotNullExpressionValue(decoderName, "decoderName");
                decoderManager.activeAudioMode = controller.activeMode(decoderName);
            }

            @Override // androidx.media3.exoplayer.analytics.AnalyticsListener
            public void onVideoDisabled(AnalyticsListener.EventTime eventTime, DecoderCounters decoderCounters) {
                Intrinsics.checkNotNullParameter(eventTime, "eventTime");
                Intrinsics.checkNotNullParameter(decoderCounters, "decoderCounters");
                this.this$0.activeVideoMode = null;
            }

            @Override // androidx.media3.exoplayer.analytics.AnalyticsListener
            public void onAudioDisabled(AnalyticsListener.EventTime eventTime, DecoderCounters decoderCounters) {
                Intrinsics.checkNotNullParameter(eventTime, "eventTime");
                Intrinsics.checkNotNullParameter(decoderCounters, "decoderCounters");
                this.this$0.activeAudioMode = null;
            }
        };
    }

    public /* synthetic */ DecoderManager(DecoderMode decoderMode, DecoderMode decoderMode2, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? DecoderMode.AUTO : decoderMode, (i & 2) != 0 ? DecoderMode.AUTO : decoderMode2);
    }

    public final DecoderMode getActiveVideoMode() {
        return this.activeVideoMode;
    }

    public final DecoderMode getActiveAudioMode() {
        return this.activeAudioMode;
    }

    public final DecoderMode getVideoMode() {
        return this.controller.getVideoMode();
    }

    public final DecoderMode getAudioMode() {
        return this.controller.getAudioMode();
    }

    /* JADX INFO: renamed from: getController$media3ext, reason: from getter */
    public final DecoderRendererController getController() {
        return this.controller;
    }

    public final void attach(ExoPlayer player) {
        Intrinsics.checkNotNullParameter(player, "player");
        if (!Intrinsics.areEqual(Looper.myLooper(), player.getApplicationLooper())) {
            throw new IllegalStateException("Use the player's application thread".toString());
        }
        TrackSelector trackSelector = player.getTrackSelector();
        DefaultTrackSelector defaultTrackSelector = trackSelector instanceof DefaultTrackSelector ? (DefaultTrackSelector) trackSelector : null;
        if (defaultTrackSelector == null) {
            throw new IllegalStateException("DecoderManager requires DefaultTrackSelector".toString());
        }
        if (this.player != null) {
            throw new IllegalStateException("DecoderManager is already attached to a player".toString());
        }
        if (!this.controller.owns(player)) {
            throw new IllegalStateException("Set this DecoderManager on NextRenderersFactory before building the player".toString());
        }
        this.player = player;
        this.trackSelector = defaultTrackSelector;
        player.addAnalyticsListener(this.analyticsListener);
        this.controller.apply(defaultTrackSelector);
    }

    public final void selectVideoDecoder(DecoderMode mode) {
        Intrinsics.checkNotNullParameter(mode, "mode");
        select(2, mode);
    }

    public final void selectAudioDecoder(DecoderMode mode) {
        Intrinsics.checkNotNullParameter(mode, "mode");
        select(1, mode);
    }

    public final void detach() {
        ExoPlayer exoPlayer = this.player;
        if (exoPlayer == null) {
            return;
        }
        if (!Intrinsics.areEqual(Looper.myLooper(), exoPlayer.getApplicationLooper())) {
            throw new IllegalStateException("Use the player's application thread".toString());
        }
        exoPlayer.removeAnalyticsListener(this.analyticsListener);
        this.player = null;
        this.trackSelector = null;
        this.activeVideoMode = null;
        this.activeAudioMode = null;
    }

    /* JADX WARN: Code duplicated, block: B:20:0x003b  */
    private final void select(int trackType, DecoderMode mode) {
        boolean z;
        ExoPlayer exoPlayer = this.player;
        if (exoPlayer == null) {
            throw new IllegalStateException("Attach DecoderManager before selecting a decoder".toString());
        }
        if (!Intrinsics.areEqual(Looper.myLooper(), exoPlayer.getApplicationLooper())) {
            throw new IllegalStateException("Use the player's application thread".toString());
        }
        DefaultTrackSelector defaultTrackSelector = this.trackSelector;
        if (defaultTrackSelector == null) {
            throw new IllegalStateException("Required value was null.".toString());
        }
        DecoderMode decoderModeMode = this.controller.mode(trackType);
        if (decoderModeMode == mode) {
            return;
        }
        if (trackType == 2) {
            this.controller.setVideoMode(mode);
        } else {
            this.controller.setAudioMode(mode);
        }
        boolean zRequiresMediaCodecRestart = DecoderManagerKt.requiresMediaCodecRestart(decoderModeMode, mode);
        if (zRequiresMediaCodecRestart) {
            z = exoPlayer.getPlaybackState() != 1;
        }
        if (zRequiresMediaCodecRestart) {
            this.activeVideoMode = null;
            this.activeAudioMode = null;
            exoPlayer.stop();
        }
        this.controller.apply(defaultTrackSelector);
        if (z) {
            exoPlayer.prepare();
        }
    }
}
