package io.github.anilbeesetti.nextlib.media3ext.ffdecoder;

import androidx.media3.exoplayer.ExoPlayer;
import androidx.media3.exoplayer.Renderer;
import androidx.media3.exoplayer.mediacodec.MediaCodecInfo;
import androidx.media3.exoplayer.trackselection.DefaultTrackSelector;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.concurrent.ConcurrentHashMap;
import kotlin.Metadata;
import kotlin.collections.ArraysKt;
import kotlin.collections.IntIterator;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: DecoderRendererController.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000P\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0001\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003¢\u0006\u0004\b\u0005\u0010\u0006J\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u00032\u0006\u0010\u0018\u001a\u00020\u000fJ\u000e\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u001cJ\u000e\u0010\u001d\u001a\u00020\u00032\u0006\u0010\u001e\u001a\u00020\u001fJ\u001f\u0010 \u001a\b\u0012\u0004\u0012\u00020\u00150\u00142\f\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\u00150\u0014¢\u0006\u0002\u0010!J\u000e\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020%R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0007\u0010\b\"\u0004\b\t\u0010\nR\u001a\u0010\u0004\u001a\u00020\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000b\u0010\b\"\u0004\b\f\u0010\nR \u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u00100\u000eX\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0018\u0010\u0013\u001a\n\u0012\u0004\u0012\u00020\u0015\u0018\u00010\u0014X\u0082\u000e¢\u0006\u0004\n\u0002\u0010\u0016¨\u0006&"}, d2 = {"Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderRendererController;", "", "videoMode", "Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;", "audioMode", "<init>", "(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V", "getVideoMode", "()Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;", "setVideoMode", "(Lio/github/anilbeesetti/nextlib/media3ext/ffdecoder/DecoderMode;)V", "getAudioMode", "setAudioMode", "decoderInfos", "Ljava/util/concurrent/ConcurrentHashMap;", "", "Landroidx/media3/exoplayer/mediacodec/MediaCodecInfo;", "getDecoderInfos$media3ext", "()Ljava/util/concurrent/ConcurrentHashMap;", "renderers", "", "Landroidx/media3/exoplayer/Renderer;", "[Landroidx/media3/exoplayer/Renderer;", "activeMode", "decoderName", "owns", "", "player", "Landroidx/media3/exoplayer/ExoPlayer;", "mode", "trackType", "", "wrapRenderers", "([Landroidx/media3/exoplayer/Renderer;)[Landroidx/media3/exoplayer/Renderer;", "apply", "", "trackSelector", "Landroidx/media3/exoplayer/trackselection/DefaultTrackSelector;", "media3ext"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class DecoderRendererController {
    private volatile DecoderMode audioMode;
    private final ConcurrentHashMap<String, MediaCodecInfo> decoderInfos;
    private Renderer[] renderers;
    private volatile DecoderMode videoMode;

    public DecoderRendererController(DecoderMode videoMode, DecoderMode audioMode) {
        Intrinsics.checkNotNullParameter(videoMode, "videoMode");
        Intrinsics.checkNotNullParameter(audioMode, "audioMode");
        this.videoMode = videoMode;
        this.audioMode = audioMode;
        this.decoderInfos = new ConcurrentHashMap<>();
    }

    public final DecoderMode getVideoMode() {
        return this.videoMode;
    }

    public final void setVideoMode(DecoderMode decoderMode) {
        Intrinsics.checkNotNullParameter(decoderMode, "<set-?>");
        this.videoMode = decoderMode;
    }

    public final DecoderMode getAudioMode() {
        return this.audioMode;
    }

    public final void setAudioMode(DecoderMode decoderMode) {
        Intrinsics.checkNotNullParameter(decoderMode, "<set-?>");
        this.audioMode = decoderMode;
    }

    public final ConcurrentHashMap<String, MediaCodecInfo> getDecoderInfos$media3ext() {
        return this.decoderInfos;
    }

    public final DecoderMode activeMode(String decoderName) {
        Intrinsics.checkNotNullParameter(decoderName, "decoderName");
        if (StringsKt.startsWith$default(decoderName, "ffmpeg", false, 2, (Object) null)) {
            return DecoderMode.FFMPEG;
        }
        MediaCodecInfo mediaCodecInfo = this.decoderInfos.get(decoderName);
        if (mediaCodecInfo != null && mediaCodecInfo.hardwareAccelerated) {
            return DecoderMode.HARDWARE;
        }
        if (mediaCodecInfo == null || !mediaCodecInfo.softwareOnly) {
            return null;
        }
        return DecoderMode.SOFTWARE;
    }

    public final boolean owns(ExoPlayer player) {
        Intrinsics.checkNotNullParameter(player, "player");
        Renderer[] rendererArr = this.renderers;
        if (rendererArr != null && player.getRendererCount() == rendererArr.length) {
            Iterable indices = ArraysKt.getIndices(rendererArr);
            if ((indices instanceof Collection) && ((Collection) indices).isEmpty()) {
                return true;
            }
            Iterator it = indices.iterator();
            while (it.hasNext()) {
                int iNextInt = ((IntIterator) it).nextInt();
                if (player.getRenderer(iNextInt) == rendererArr[iNextInt]) {
                }
            }
            return true;
        }
        return false;
    }

    public final DecoderMode mode(int trackType) {
        return trackType == 2 ? this.videoMode : this.audioMode;
    }

    public final Renderer[] wrapRenderers(Renderer[] renderers) {
        Intrinsics.checkNotNullParameter(renderers, "renderers");
        if (this.renderers != null) {
            throw new IllegalStateException("NextRenderersFactory can only create one renderer set".toString());
        }
        for (Renderer renderer : renderers) {
            if (renderer instanceof FfmpegVideoRenderer) {
                for (Renderer renderer2 : renderers) {
                    if (renderer2 instanceof FfmpegAudioRenderer) {
                        ArrayList arrayList = new ArrayList(renderers.length);
                        for (final ModeAwareRenderer modeAwareRenderer : renderers) {
                            int trackType = modeAwareRenderer.getTrackType();
                            if (trackType == 1 || trackType == 2) {
                                modeAwareRenderer = new ModeAwareRenderer(modeAwareRenderer, new Function0() { // from class: io.github.anilbeesetti.nextlib.media3ext.ffdecoder.DecoderRendererController$$ExternalSyntheticLambda0
                                    @Override // kotlin.jvm.functions.Function0
                                    public final Object invoke() {
                                        return Boolean.valueOf(DecoderRendererController.wrapRenderers$lambda$7$lambda$6(this.f$0, modeAwareRenderer));
                                    }
                                });
                            }
                            arrayList.add(modeAwareRenderer);
                        }
                        Renderer[] rendererArr = (Renderer[]) arrayList.toArray(new Renderer[0]);
                        this.renderers = rendererArr;
                        return rendererArr;
                    }
                }
                break;
            }
        }
        throw new IllegalStateException("Runtime decoder switching requires FFmpeg audio and video renderers".toString());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean wrapRenderers$lambda$7$lambda$6(DecoderRendererController decoderRendererController, Renderer renderer) {
        return DecoderRendererControllerKt.enables(decoderRendererController.mode(renderer.getTrackType()), (renderer instanceof FfmpegVideoRenderer) || (renderer instanceof FfmpegAudioRenderer));
    }

    public final void apply(DefaultTrackSelector trackSelector) {
        Intrinsics.checkNotNullParameter(trackSelector, "trackSelector");
        DefaultTrackSelector.Parameters.Builder builderBuildUponParameters = trackSelector.buildUponParameters();
        Intrinsics.checkNotNullExpressionValue(builderBuildUponParameters, "buildUponParameters(...)");
        Renderer[] rendererArr = this.renderers;
        if (rendererArr != null) {
            int length = rendererArr.length;
            int i = 0;
            int i2 = 0;
            while (i < length) {
                Renderer renderer = rendererArr[i];
                int i3 = i2 + 1;
                if (renderer instanceof ModeAwareRenderer) {
                    builderBuildUponParameters.setRendererDisabled(i2, !((ModeAwareRenderer) renderer).isEnabled().invoke().booleanValue());
                }
                i++;
                i2 = i3;
            }
        }
        trackSelector.setParameters(builderBuildUponParameters);
    }
}
