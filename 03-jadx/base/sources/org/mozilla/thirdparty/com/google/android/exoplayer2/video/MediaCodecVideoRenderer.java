package org.mozilla.thirdparty.com.google.android.exoplayer2.video;

import android.content.Context;
import android.graphics.Point;
import android.media.MediaCodec;
import android.media.MediaCrypto;
import android.media.MediaFormat;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.os.SystemClock;
import android.util.Pair;
import android.view.Surface;
import androidx.media3.exoplayer.audio.SilenceSkippingAudioProcessor;
import androidx.window.core.layout.WindowSizeClass;
import com.google.android.gms.common.Scopes;
import java.nio.ByteBuffer;
import java.util.Collections;
import java.util.List;
import org.mozilla.thirdparty.com.google.android.exoplayer2.ExoPlaybackException;
import org.mozilla.thirdparty.com.google.android.exoplayer2.Format;
import org.mozilla.thirdparty.com.google.android.exoplayer2.FormatHolder;
import org.mozilla.thirdparty.com.google.android.exoplayer2.RendererCapabilities;
import org.mozilla.thirdparty.com.google.android.exoplayer2.decoder.DecoderInputBuffer;
import org.mozilla.thirdparty.com.google.android.exoplayer2.drm.DrmInitData;
import org.mozilla.thirdparty.com.google.android.exoplayer2.drm.DrmSessionManager;
import org.mozilla.thirdparty.com.google.android.exoplayer2.drm.FrameworkMediaCrypto;
import org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecInfo;
import org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer;
import org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecSelector;
import org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecUtil;
import org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaFormatUtil;
import org.mozilla.thirdparty.com.google.android.exoplayer2.util.Assertions;
import org.mozilla.thirdparty.com.google.android.exoplayer2.util.Log;
import org.mozilla.thirdparty.com.google.android.exoplayer2.util.MimeTypes;
import org.mozilla.thirdparty.com.google.android.exoplayer2.util.TraceUtil;
import org.mozilla.thirdparty.com.google.android.exoplayer2.util.Util;

/* JADX INFO: loaded from: classes8.dex */
public class MediaCodecVideoRenderer extends MediaCodecRenderer {
    private static final float INITIAL_FORMAT_MAX_INPUT_SIZE_SCALE_FACTOR = 1.5f;
    private static final String KEY_CROP_BOTTOM = "crop-bottom";
    private static final String KEY_CROP_LEFT = "crop-left";
    private static final String KEY_CROP_RIGHT = "crop-right";
    private static final String KEY_CROP_TOP = "crop-top";
    private static final int MAX_PENDING_OUTPUT_STREAM_OFFSET_COUNT = 10;
    private static final int[] STANDARD_LONG_EDGE_VIDEO_PX = {1920, WindowSizeClass.WIDTH_DP_EXTRA_LARGE_LOWER_BOUND, 1440, 1280, 960, 854, 640, 540, WindowSizeClass.HEIGHT_DP_MEDIUM_LOWER_BOUND};
    private static final String TAG = "MediaCodecVideoRenderer";
    private static final long TUNNELING_EOS_PRESENTATION_TIME_US = Long.MAX_VALUE;
    private static boolean deviceNeedsSetOutputSurfaceWorkaround;
    private static boolean evaluatedDeviceNeedsSetOutputSurfaceWorkaround;
    private final long allowedJoiningTimeMs;
    private int buffersInCodecCount;
    private boolean codecHandlesHdr10PlusOutOfBandMetadata;
    private CodecMaxValues codecMaxValues;
    private boolean codecNeedsSetOutputSurfaceWorkaround;
    private int consecutiveDroppedFrameCount;
    private final Context context;
    private int currentHeight;
    private MediaFormat currentMediaFormat;
    private float currentPixelWidthHeightRatio;
    private int currentUnappliedRotationDegrees;
    private int currentWidth;
    private final boolean deviceNeedsNoPostProcessWorkaround;
    private long droppedFrameAccumulationStartTimeMs;
    private int droppedFrames;
    private Surface dummySurface;
    private final VideoRendererEventListener.EventDispatcher eventDispatcher;
    private VideoFrameMetadataListener frameMetadataListener;
    private final VideoFrameReleaseTimeHelper frameReleaseTimeHelper;
    private long initialPositionUs;
    private long joiningDeadlineMs;
    private long lastInputTimeUs;
    private long lastRenderTimeUs;
    private final int maxDroppedFramesToNotify;
    private long outputStreamOffsetUs;
    private int pendingOutputStreamOffsetCount;
    private final long[] pendingOutputStreamOffsetsUs;
    private final long[] pendingOutputStreamSwitchTimesUs;
    private float pendingPixelWidthHeightRatio;
    private int pendingRotationDegrees;
    private boolean renderedFirstFrame;
    private int reportedHeight;
    private float reportedPixelWidthHeightRatio;
    private int reportedUnappliedRotationDegrees;
    private int reportedWidth;
    private int scalingMode;
    private Surface surface;
    private boolean tunneling;
    private int tunnelingAudioSessionId;
    OnFrameRenderedListenerV23 tunnelingOnFrameRenderedListener;

    private static boolean isBufferLate(long j) {
        return j < -30000;
    }

    private static boolean isBufferVeryLate(long j) {
        return j < -500000;
    }

    public static final class VideoDecoderException extends MediaCodecRenderer.DecoderException {
        public final boolean isSurfaceValid;
        public final int surfaceIdentityHashCode;

        public VideoDecoderException(Throwable th, MediaCodecInfo mediaCodecInfo, Surface surface) {
            super(th, mediaCodecInfo);
            this.surfaceIdentityHashCode = System.identityHashCode(surface);
            this.isSurfaceValid = surface == null || surface.isValid();
        }
    }

    public MediaCodecVideoRenderer(Context context, MediaCodecSelector mediaCodecSelector) {
        this(context, mediaCodecSelector, 0L);
    }

    public MediaCodecVideoRenderer(Context context, MediaCodecSelector mediaCodecSelector, long j) {
        this(context, mediaCodecSelector, j, null, null, -1);
    }

    public MediaCodecVideoRenderer(Context context, MediaCodecSelector mediaCodecSelector, long j, Handler handler, VideoRendererEventListener videoRendererEventListener, int i) {
        this(context, mediaCodecSelector, j, null, false, handler, videoRendererEventListener, i);
    }

    @Deprecated
    public MediaCodecVideoRenderer(Context context, MediaCodecSelector mediaCodecSelector, long j, DrmSessionManager<FrameworkMediaCrypto> drmSessionManager, boolean z, Handler handler, VideoRendererEventListener videoRendererEventListener, int i) {
        this(context, mediaCodecSelector, j, drmSessionManager, z, false, handler, videoRendererEventListener, i);
    }

    public MediaCodecVideoRenderer(Context context, MediaCodecSelector mediaCodecSelector, long j, boolean z, Handler handler, VideoRendererEventListener videoRendererEventListener, int i) {
        this(context, mediaCodecSelector, j, null, false, z, handler, videoRendererEventListener, i);
    }

    @Deprecated
    public MediaCodecVideoRenderer(Context context, MediaCodecSelector mediaCodecSelector, long j, DrmSessionManager<FrameworkMediaCrypto> drmSessionManager, boolean z, boolean z2, Handler handler, VideoRendererEventListener videoRendererEventListener, int i) {
        super(2, mediaCodecSelector, drmSessionManager, z, z2, 30.0f);
        this.allowedJoiningTimeMs = j;
        this.maxDroppedFramesToNotify = i;
        Context applicationContext = context.getApplicationContext();
        this.context = applicationContext;
        this.frameReleaseTimeHelper = new VideoFrameReleaseTimeHelper(applicationContext);
        this.eventDispatcher = new VideoRendererEventListener.EventDispatcher(handler, videoRendererEventListener);
        this.deviceNeedsNoPostProcessWorkaround = deviceNeedsNoPostProcessWorkaround();
        this.pendingOutputStreamOffsetsUs = new long[10];
        this.pendingOutputStreamSwitchTimesUs = new long[10];
        this.outputStreamOffsetUs = -9223372036854775807L;
        this.lastInputTimeUs = -9223372036854775807L;
        this.joiningDeadlineMs = -9223372036854775807L;
        this.currentWidth = -1;
        this.currentHeight = -1;
        this.currentPixelWidthHeightRatio = -1.0f;
        this.pendingPixelWidthHeightRatio = -1.0f;
        this.scalingMode = 1;
        clearReportedVideoSize();
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer
    protected int supportsFormat(MediaCodecSelector mediaCodecSelector, DrmSessionManager<FrameworkMediaCrypto> drmSessionManager, Format format) throws MediaCodecUtil.DecoderQueryException {
        int i = 0;
        if (!MimeTypes.isVideo(format.sampleMimeType)) {
            return RendererCapabilities.create(0);
        }
        DrmInitData drmInitData = format.drmInitData;
        boolean z = drmInitData != null;
        List<MediaCodecInfo> decoderInfos = getDecoderInfos(mediaCodecSelector, format, z, false);
        if (z && decoderInfos.isEmpty()) {
            decoderInfos = getDecoderInfos(mediaCodecSelector, format, false, false);
        }
        if (decoderInfos.isEmpty()) {
            return RendererCapabilities.create(1);
        }
        if (drmInitData != null && !FrameworkMediaCrypto.class.equals(format.exoMediaCryptoType) && (format.exoMediaCryptoType != null || !supportsFormatDrm(drmSessionManager, drmInitData))) {
            return RendererCapabilities.create(2);
        }
        MediaCodecInfo mediaCodecInfo = decoderInfos.get(0);
        boolean zIsFormatSupported = mediaCodecInfo.isFormatSupported(format);
        int i2 = mediaCodecInfo.isSeamlessAdaptationSupported(format) ? 16 : 8;
        if (zIsFormatSupported) {
            List<MediaCodecInfo> decoderInfos2 = getDecoderInfos(mediaCodecSelector, format, z, true);
            if (!decoderInfos2.isEmpty()) {
                MediaCodecInfo mediaCodecInfo2 = decoderInfos2.get(0);
                if (mediaCodecInfo2.isFormatSupported(format) && mediaCodecInfo2.isSeamlessAdaptationSupported(format)) {
                    i = 32;
                }
            }
        }
        return RendererCapabilities.create(zIsFormatSupported ? 4 : 3, i2, i);
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer
    protected List<MediaCodecInfo> getDecoderInfos(MediaCodecSelector mediaCodecSelector, Format format, boolean z) throws MediaCodecUtil.DecoderQueryException {
        return getDecoderInfos(mediaCodecSelector, format, z, this.tunneling);
    }

    private static List<MediaCodecInfo> getDecoderInfos(MediaCodecSelector mediaCodecSelector, Format format, boolean z, boolean z2) throws MediaCodecUtil.DecoderQueryException {
        Pair<Integer, Integer> codecProfileAndLevel;
        String str = format.sampleMimeType;
        if (str == null) {
            return Collections.EMPTY_LIST;
        }
        List<MediaCodecInfo> decoderInfosSortedByFormatSupport = MediaCodecUtil.getDecoderInfosSortedByFormatSupport(mediaCodecSelector.getDecoderInfos(str, z, z2), format);
        if ("video/dolby-vision".equals(str) && (codecProfileAndLevel = MediaCodecUtil.getCodecProfileAndLevel(format)) != null) {
            int iIntValue = ((Integer) codecProfileAndLevel.first).intValue();
            if (iIntValue == 16 || iIntValue == 256) {
                decoderInfosSortedByFormatSupport.addAll(mediaCodecSelector.getDecoderInfos("video/hevc", z, z2));
            } else if (iIntValue == 512) {
                decoderInfosSortedByFormatSupport.addAll(mediaCodecSelector.getDecoderInfos("video/avc", z, z2));
            }
        }
        return Collections.unmodifiableList(decoderInfosSortedByFormatSupport);
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer, org.mozilla.thirdparty.com.google.android.exoplayer2.BaseRenderer
    protected void onEnabled(boolean z) throws ExoPlaybackException {
        super.onEnabled(z);
        int i = this.tunnelingAudioSessionId;
        int i2 = getConfiguration().tunnelingAudioSessionId;
        this.tunnelingAudioSessionId = i2;
        this.tunneling = i2 != 0;
        if (i2 != i) {
            releaseCodec();
        }
        this.eventDispatcher.enabled(this.decoderCounters);
        this.frameReleaseTimeHelper.enable();
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.BaseRenderer
    protected void onStreamChanged(Format[] formatArr, long j) throws ExoPlaybackException {
        if (this.outputStreamOffsetUs == -9223372036854775807L) {
            this.outputStreamOffsetUs = j;
        } else {
            int i = this.pendingOutputStreamOffsetCount;
            if (i == this.pendingOutputStreamOffsetsUs.length) {
                Log.w(TAG, "Too many stream changes, so dropping offset: " + this.pendingOutputStreamOffsetsUs[this.pendingOutputStreamOffsetCount - 1]);
            } else {
                this.pendingOutputStreamOffsetCount = i + 1;
            }
            long[] jArr = this.pendingOutputStreamOffsetsUs;
            int i2 = this.pendingOutputStreamOffsetCount;
            jArr[i2 - 1] = j;
            this.pendingOutputStreamSwitchTimesUs[i2 - 1] = this.lastInputTimeUs;
        }
        super.onStreamChanged(formatArr, j);
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer, org.mozilla.thirdparty.com.google.android.exoplayer2.BaseRenderer
    protected void onPositionReset(long j, boolean z) throws ExoPlaybackException {
        super.onPositionReset(j, z);
        clearRenderedFirstFrame();
        this.initialPositionUs = -9223372036854775807L;
        this.consecutiveDroppedFrameCount = 0;
        this.lastInputTimeUs = -9223372036854775807L;
        int i = this.pendingOutputStreamOffsetCount;
        if (i != 0) {
            this.outputStreamOffsetUs = this.pendingOutputStreamOffsetsUs[i - 1];
            this.pendingOutputStreamOffsetCount = 0;
        }
        if (z) {
            setJoiningDeadlineMs();
        } else {
            this.joiningDeadlineMs = -9223372036854775807L;
        }
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer, org.mozilla.thirdparty.com.google.android.exoplayer2.Renderer
    public boolean isReady() {
        Surface surface;
        if (super.isReady() && (this.renderedFirstFrame || (((surface = this.dummySurface) != null && this.surface == surface) || getCodec() == null || this.tunneling))) {
            this.joiningDeadlineMs = -9223372036854775807L;
            return true;
        }
        if (this.joiningDeadlineMs == -9223372036854775807L) {
            return false;
        }
        if (SystemClock.elapsedRealtime() < this.joiningDeadlineMs) {
            return true;
        }
        this.joiningDeadlineMs = -9223372036854775807L;
        return false;
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer, org.mozilla.thirdparty.com.google.android.exoplayer2.BaseRenderer
    protected void onStarted() {
        super.onStarted();
        this.droppedFrames = 0;
        this.droppedFrameAccumulationStartTimeMs = SystemClock.elapsedRealtime();
        this.lastRenderTimeUs = SystemClock.elapsedRealtime() * 1000;
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer, org.mozilla.thirdparty.com.google.android.exoplayer2.BaseRenderer
    protected void onStopped() {
        this.joiningDeadlineMs = -9223372036854775807L;
        maybeNotifyDroppedFrames();
        super.onStopped();
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer, org.mozilla.thirdparty.com.google.android.exoplayer2.BaseRenderer
    protected void onDisabled() {
        this.lastInputTimeUs = -9223372036854775807L;
        this.outputStreamOffsetUs = -9223372036854775807L;
        this.pendingOutputStreamOffsetCount = 0;
        this.currentMediaFormat = null;
        clearReportedVideoSize();
        clearRenderedFirstFrame();
        this.frameReleaseTimeHelper.disable();
        this.tunnelingOnFrameRenderedListener = null;
        try {
            super.onDisabled();
        } finally {
            this.eventDispatcher.disabled(this.decoderCounters);
        }
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer, org.mozilla.thirdparty.com.google.android.exoplayer2.BaseRenderer
    protected void onReset() {
        Surface surface;
        try {
            super.onReset();
            surface = this.dummySurface;
            if (surface != null) {
                if (this.surface == surface) {
                    this.surface = null;
                }
            }
        } finally {
            if (this.dummySurface != null) {
                Surface surface2 = this.surface;
                surface = this.dummySurface;
                if (surface2 == surface) {
                    this.surface = null;
                }
                surface.release();
                this.dummySurface = null;
            }
        }
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.BaseRenderer, org.mozilla.thirdparty.com.google.android.exoplayer2.PlayerMessage.Target
    public void handleMessage(int i, Object obj) throws ExoPlaybackException {
        if (i == 1) {
            setSurface((Surface) obj);
            return;
        }
        if (i != 4) {
            if (i == 6) {
                this.frameMetadataListener = (VideoFrameMetadataListener) obj;
                return;
            } else {
                super.handleMessage(i, obj);
                return;
            }
        }
        this.scalingMode = ((Integer) obj).intValue();
        MediaCodec codec = getCodec();
        if (codec != null) {
            codec.setVideoScalingMode(this.scalingMode);
        }
    }

    private void setSurface(Surface surface) throws ExoPlaybackException {
        if (surface == null) {
            Surface surface2 = this.dummySurface;
            if (surface2 != null) {
                surface = surface2;
            } else {
                MediaCodecInfo codecInfo = getCodecInfo();
                if (codecInfo != null && shouldUseDummySurface(codecInfo)) {
                    surface = DummySurface.newInstanceV17(this.context, codecInfo.secure);
                    this.dummySurface = surface;
                }
            }
        }
        if (this.surface != surface) {
            this.surface = surface;
            int state = getState();
            MediaCodec codec = getCodec();
            if (codec != null) {
                if (Util.SDK_INT >= 23 && surface != null && !this.codecNeedsSetOutputSurfaceWorkaround) {
                    setOutputSurfaceV23(codec, surface);
                } else {
                    releaseCodec();
                    maybeInitCodec();
                }
            }
            if (surface != null && surface != this.dummySurface) {
                maybeRenotifyVideoSizeChanged();
                clearRenderedFirstFrame();
                if (state == 2) {
                    setJoiningDeadlineMs();
                    return;
                }
                return;
            }
            clearReportedVideoSize();
            clearRenderedFirstFrame();
            return;
        }
        if (surface == null || surface == this.dummySurface) {
            return;
        }
        maybeRenotifyVideoSizeChanged();
        maybeRenotifyRenderedFirstFrame();
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer
    protected boolean shouldInitCodec(MediaCodecInfo mediaCodecInfo) {
        return this.surface != null || shouldUseDummySurface(mediaCodecInfo);
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer
    protected boolean getCodecNeedsEosPropagation() {
        return this.tunneling && Util.SDK_INT < 23;
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer
    protected void configureCodec(MediaCodecInfo mediaCodecInfo, MediaCodec mediaCodec, Format format, MediaCrypto mediaCrypto, float f) {
        String str = mediaCodecInfo.codecMimeType;
        CodecMaxValues codecMaxValues = getCodecMaxValues(mediaCodecInfo, format, getStreamFormats());
        this.codecMaxValues = codecMaxValues;
        MediaFormat mediaFormat = getMediaFormat(format, str, codecMaxValues, f, this.deviceNeedsNoPostProcessWorkaround, this.tunnelingAudioSessionId);
        if (this.surface == null) {
            Assertions.checkState(shouldUseDummySurface(mediaCodecInfo));
            if (this.dummySurface == null) {
                this.dummySurface = DummySurface.newInstanceV17(this.context, mediaCodecInfo.secure);
            }
            this.surface = this.dummySurface;
        }
        mediaCodec.configure(mediaFormat, this.surface, mediaCrypto, 0);
        if (Util.SDK_INT < 23 || !this.tunneling) {
            return;
        }
        this.tunnelingOnFrameRenderedListener = new OnFrameRenderedListenerV23(mediaCodec);
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer
    protected int canKeepCodec(MediaCodec mediaCodec, MediaCodecInfo mediaCodecInfo, Format format, Format format2) {
        if (!mediaCodecInfo.isSeamlessAdaptationSupported(format, format2, true) || format2.width > this.codecMaxValues.width || format2.height > this.codecMaxValues.height || getMaxInputSize(mediaCodecInfo, format2) > this.codecMaxValues.inputSize) {
            return 0;
        }
        return format.initializationDataEquals(format2) ? 3 : 2;
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer
    protected void releaseCodec() {
        try {
            super.releaseCodec();
        } finally {
            this.buffersInCodecCount = 0;
        }
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer
    protected boolean flushOrReleaseCodec() {
        try {
            return super.flushOrReleaseCodec();
        } finally {
            this.buffersInCodecCount = 0;
        }
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer
    protected float getCodecOperatingRateV23(float f, Format format, Format[] formatArr) {
        float fMax = -1.0f;
        for (Format format2 : formatArr) {
            float f2 = format2.frameRate;
            if (f2 != -1.0f) {
                fMax = Math.max(fMax, f2);
            }
        }
        if (fMax == -1.0f) {
            return -1.0f;
        }
        return fMax * f;
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer
    protected void onCodecInitialized(String str, long j, long j2) {
        this.eventDispatcher.decoderInitialized(str, j, j2);
        this.codecNeedsSetOutputSurfaceWorkaround = codecNeedsSetOutputSurfaceWorkaround(str);
        this.codecHandlesHdr10PlusOutOfBandMetadata = ((MediaCodecInfo) Assertions.checkNotNull(getCodecInfo())).isHdr10PlusOutOfBandMetadataSupported();
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer
    protected void onInputFormatChanged(FormatHolder formatHolder) throws ExoPlaybackException {
        super.onInputFormatChanged(formatHolder);
        Format format = formatHolder.format;
        this.eventDispatcher.inputFormatChanged(format);
        this.pendingPixelWidthHeightRatio = format.pixelWidthHeightRatio;
        this.pendingRotationDegrees = format.rotationDegrees;
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer
    protected void onQueueInputBuffer(DecoderInputBuffer decoderInputBuffer) {
        if (!this.tunneling) {
            this.buffersInCodecCount++;
        }
        this.lastInputTimeUs = Math.max(decoderInputBuffer.timeUs, this.lastInputTimeUs);
        if (Util.SDK_INT >= 23 || !this.tunneling) {
            return;
        }
        onProcessedTunneledBuffer(decoderInputBuffer.timeUs);
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer
    protected void onOutputFormatChanged(MediaCodec mediaCodec, MediaFormat mediaFormat) {
        int integer;
        int integer2;
        this.currentMediaFormat = mediaFormat;
        boolean z = mediaFormat.containsKey(KEY_CROP_RIGHT) && mediaFormat.containsKey(KEY_CROP_LEFT) && mediaFormat.containsKey(KEY_CROP_BOTTOM) && mediaFormat.containsKey(KEY_CROP_TOP);
        if (z) {
            integer = (mediaFormat.getInteger(KEY_CROP_RIGHT) - mediaFormat.getInteger(KEY_CROP_LEFT)) + 1;
        } else {
            integer = mediaFormat.getInteger("width");
        }
        if (z) {
            integer2 = (mediaFormat.getInteger(KEY_CROP_BOTTOM) - mediaFormat.getInteger(KEY_CROP_TOP)) + 1;
        } else {
            integer2 = mediaFormat.getInteger("height");
        }
        processOutputFormat(mediaCodec, integer, integer2);
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer
    protected void handleInputBufferSupplementalData(DecoderInputBuffer decoderInputBuffer) throws ExoPlaybackException {
        if (this.codecHandlesHdr10PlusOutOfBandMetadata) {
            ByteBuffer byteBuffer = (ByteBuffer) Assertions.checkNotNull(decoderInputBuffer.supplementalData);
            if (byteBuffer.remaining() >= 7) {
                byte b = byteBuffer.get();
                short s = byteBuffer.getShort();
                short s2 = byteBuffer.getShort();
                byte b2 = byteBuffer.get();
                byte b3 = byteBuffer.get();
                byteBuffer.position(0);
                if (b == -75 && s == 60 && s2 == 1 && b2 == 4 && b3 == 0) {
                    byte[] bArr = new byte[byteBuffer.remaining()];
                    byteBuffer.get(bArr);
                    byteBuffer.position(0);
                    setHdr10PlusInfoV29(getCodec(), bArr);
                }
            }
        }
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer
    protected boolean processOutputBuffer(long j, long j2, MediaCodec mediaCodec, ByteBuffer byteBuffer, int i, int i2, long j3, boolean z, boolean z2, Format format) throws ExoPlaybackException {
        long j4;
        boolean z3;
        if (this.initialPositionUs == -9223372036854775807L) {
            this.initialPositionUs = j;
        }
        long j5 = j3 - this.outputStreamOffsetUs;
        if (z && !z2) {
            skipOutputBuffer(mediaCodec, i, j5);
            return true;
        }
        long j6 = j3 - j;
        if (this.surface == this.dummySurface) {
            if (!isBufferLate(j6)) {
                return false;
            }
            skipOutputBuffer(mediaCodec, i, j5);
            return true;
        }
        long jElapsedRealtime = SystemClock.elapsedRealtime() * 1000;
        long j7 = jElapsedRealtime - this.lastRenderTimeUs;
        boolean z4 = getState() == 2;
        if (this.joiningDeadlineMs == -9223372036854775807L && j >= this.outputStreamOffsetUs) {
            if (this.renderedFirstFrame) {
                j4 = j6;
                if (!z4 || !shouldForceRenderOutputBuffer(j4, j7)) {
                }
            }
            long jNanoTime = System.nanoTime();
            notifyFrameMetadataListener(j5, jNanoTime, format, this.currentMediaFormat);
            if (Util.SDK_INT >= 21) {
                renderOutputBufferV21(mediaCodec, i, j5, jNanoTime);
            } else {
                renderOutputBuffer(mediaCodec, i, j5);
            }
            return true;
        }
        j4 = j6;
        if (z4 && j != this.initialPositionUs) {
            long j8 = j4 - (jElapsedRealtime - j2);
            long jNanoTime2 = System.nanoTime();
            long jAdjustReleaseTime = this.frameReleaseTimeHelper.adjustReleaseTime(j3, (j8 * 1000) + jNanoTime2);
            long j9 = (jAdjustReleaseTime - jNanoTime2) / 1000;
            boolean z5 = this.joiningDeadlineMs != -9223372036854775807L;
            if (shouldDropBuffersToKeyframe(j9, j2, z2)) {
                z3 = z5;
                if (maybeDropBuffersToKeyframe(mediaCodec, i, j5, j, z3)) {
                    return false;
                }
            } else {
                z3 = z5;
            }
            if (shouldDropOutputBuffer(j9, j2, z2)) {
                if (z3) {
                    skipOutputBuffer(mediaCodec, i, j5);
                } else {
                    dropOutputBuffer(mediaCodec, i, j5);
                }
                return true;
            }
            if (Util.SDK_INT >= 21) {
                if (j9 < 50000) {
                    notifyFrameMetadataListener(j5, jAdjustReleaseTime, format, this.currentMediaFormat);
                    renderOutputBufferV21(mediaCodec, i, j5, jAdjustReleaseTime);
                    return true;
                }
            } else if (j9 < 30000) {
                if (j9 > 11000) {
                    try {
                        Thread.sleep((j9 - 10000) / 1000);
                    } catch (InterruptedException unused) {
                        Thread.currentThread().interrupt();
                        return false;
                    }
                }
                notifyFrameMetadataListener(j5, jAdjustReleaseTime, format, this.currentMediaFormat);
                renderOutputBuffer(mediaCodec, i, j5);
                return true;
            }
        }
        return false;
    }

    private void processOutputFormat(MediaCodec mediaCodec, int i, int i2) {
        this.currentWidth = i;
        this.currentHeight = i2;
        this.currentPixelWidthHeightRatio = this.pendingPixelWidthHeightRatio;
        if (Util.SDK_INT >= 21) {
            int i3 = this.pendingRotationDegrees;
            if (i3 == 90 || i3 == 270) {
                int i4 = this.currentWidth;
                this.currentWidth = this.currentHeight;
                this.currentHeight = i4;
                this.currentPixelWidthHeightRatio = 1.0f / this.currentPixelWidthHeightRatio;
            }
        } else {
            this.currentUnappliedRotationDegrees = this.pendingRotationDegrees;
        }
        mediaCodec.setVideoScalingMode(this.scalingMode);
    }

    private void notifyFrameMetadataListener(long j, long j2, Format format, MediaFormat mediaFormat) {
        VideoFrameMetadataListener videoFrameMetadataListener = this.frameMetadataListener;
        if (videoFrameMetadataListener != null) {
            videoFrameMetadataListener.onVideoFrameAboutToBeRendered(j, j2, format, mediaFormat);
        }
    }

    protected long getOutputStreamOffsetUs() {
        return this.outputStreamOffsetUs;
    }

    protected void onProcessedTunneledBuffer(long j) {
        Format formatUpdateOutputFormatForTime = updateOutputFormatForTime(j);
        if (formatUpdateOutputFormatForTime != null) {
            processOutputFormat(getCodec(), formatUpdateOutputFormatForTime.width, formatUpdateOutputFormatForTime.height);
        }
        maybeNotifyVideoSizeChanged();
        this.decoderCounters.renderedOutputBufferCount++;
        maybeNotifyRenderedFirstFrame();
        onProcessedOutputBuffer(j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onProcessedTunneledEndOfStream() {
        setPendingOutputEndOfStream();
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer
    protected void onProcessedOutputBuffer(long j) {
        if (!this.tunneling) {
            this.buffersInCodecCount--;
        }
        while (true) {
            int i = this.pendingOutputStreamOffsetCount;
            if (i == 0 || j < this.pendingOutputStreamSwitchTimesUs[0]) {
                return;
            }
            long[] jArr = this.pendingOutputStreamOffsetsUs;
            this.outputStreamOffsetUs = jArr[0];
            int i2 = i - 1;
            this.pendingOutputStreamOffsetCount = i2;
            System.arraycopy(jArr, 1, jArr, 0, i2);
            long[] jArr2 = this.pendingOutputStreamSwitchTimesUs;
            System.arraycopy(jArr2, 1, jArr2, 0, this.pendingOutputStreamOffsetCount);
            clearRenderedFirstFrame();
        }
    }

    protected boolean shouldDropOutputBuffer(long j, long j2, boolean z) {
        return isBufferLate(j) && !z;
    }

    protected boolean shouldDropBuffersToKeyframe(long j, long j2, boolean z) {
        return isBufferVeryLate(j) && !z;
    }

    protected boolean shouldForceRenderOutputBuffer(long j, long j2) {
        return isBufferLate(j) && j2 > SilenceSkippingAudioProcessor.DEFAULT_MINIMUM_SILENCE_DURATION_US;
    }

    protected void skipOutputBuffer(MediaCodec mediaCodec, int i, long j) {
        TraceUtil.beginSection("skipVideoBuffer");
        mediaCodec.releaseOutputBuffer(i, false);
        TraceUtil.endSection();
        this.decoderCounters.skippedOutputBufferCount++;
    }

    protected void dropOutputBuffer(MediaCodec mediaCodec, int i, long j) {
        TraceUtil.beginSection("dropVideoBuffer");
        mediaCodec.releaseOutputBuffer(i, false);
        TraceUtil.endSection();
        updateDroppedBufferCounters(1);
    }

    protected boolean maybeDropBuffersToKeyframe(MediaCodec mediaCodec, int i, long j, long j2, boolean z) throws ExoPlaybackException {
        int iSkipSource = skipSource(j2);
        if (iSkipSource == 0) {
            return false;
        }
        this.decoderCounters.droppedToKeyframeCount++;
        int i2 = this.buffersInCodecCount + iSkipSource;
        if (z) {
            this.decoderCounters.skippedOutputBufferCount += i2;
        } else {
            updateDroppedBufferCounters(i2);
        }
        flushOrReinitializeCodec();
        return true;
    }

    protected void updateDroppedBufferCounters(int i) {
        this.decoderCounters.droppedBufferCount += i;
        this.droppedFrames += i;
        this.consecutiveDroppedFrameCount += i;
        this.decoderCounters.maxConsecutiveDroppedBufferCount = Math.max(this.consecutiveDroppedFrameCount, this.decoderCounters.maxConsecutiveDroppedBufferCount);
        int i2 = this.maxDroppedFramesToNotify;
        if (i2 <= 0 || this.droppedFrames < i2) {
            return;
        }
        maybeNotifyDroppedFrames();
    }

    protected void renderOutputBuffer(MediaCodec mediaCodec, int i, long j) {
        maybeNotifyVideoSizeChanged();
        TraceUtil.beginSection("releaseOutputBuffer");
        mediaCodec.releaseOutputBuffer(i, true);
        TraceUtil.endSection();
        this.lastRenderTimeUs = SystemClock.elapsedRealtime() * 1000;
        this.decoderCounters.renderedOutputBufferCount++;
        this.consecutiveDroppedFrameCount = 0;
        maybeNotifyRenderedFirstFrame();
    }

    protected void renderOutputBufferV21(MediaCodec mediaCodec, int i, long j, long j2) {
        maybeNotifyVideoSizeChanged();
        TraceUtil.beginSection("releaseOutputBuffer");
        mediaCodec.releaseOutputBuffer(i, j2);
        TraceUtil.endSection();
        this.lastRenderTimeUs = SystemClock.elapsedRealtime() * 1000;
        this.decoderCounters.renderedOutputBufferCount++;
        this.consecutiveDroppedFrameCount = 0;
        maybeNotifyRenderedFirstFrame();
    }

    private boolean shouldUseDummySurface(MediaCodecInfo mediaCodecInfo) {
        if (Util.SDK_INT < 23 || this.tunneling || codecNeedsSetOutputSurfaceWorkaround(mediaCodecInfo.name)) {
            return false;
        }
        return !mediaCodecInfo.secure || DummySurface.isSecureSupported(this.context);
    }

    private void setJoiningDeadlineMs() {
        this.joiningDeadlineMs = this.allowedJoiningTimeMs > 0 ? SystemClock.elapsedRealtime() + this.allowedJoiningTimeMs : -9223372036854775807L;
    }

    private void clearRenderedFirstFrame() {
        MediaCodec codec;
        this.renderedFirstFrame = false;
        if (Util.SDK_INT < 23 || !this.tunneling || (codec = getCodec()) == null) {
            return;
        }
        this.tunnelingOnFrameRenderedListener = new OnFrameRenderedListenerV23(codec);
    }

    void maybeNotifyRenderedFirstFrame() {
        if (this.renderedFirstFrame) {
            return;
        }
        this.renderedFirstFrame = true;
        this.eventDispatcher.renderedFirstFrame(this.surface);
    }

    private void maybeRenotifyRenderedFirstFrame() {
        if (this.renderedFirstFrame) {
            this.eventDispatcher.renderedFirstFrame(this.surface);
        }
    }

    private void clearReportedVideoSize() {
        this.reportedWidth = -1;
        this.reportedHeight = -1;
        this.reportedPixelWidthHeightRatio = -1.0f;
        this.reportedUnappliedRotationDegrees = -1;
    }

    private void maybeNotifyVideoSizeChanged() {
        int i = this.currentWidth;
        if (i == -1 && this.currentHeight == -1) {
            return;
        }
        if (this.reportedWidth == i && this.reportedHeight == this.currentHeight && this.reportedUnappliedRotationDegrees == this.currentUnappliedRotationDegrees && this.reportedPixelWidthHeightRatio == this.currentPixelWidthHeightRatio) {
            return;
        }
        this.eventDispatcher.videoSizeChanged(i, this.currentHeight, this.currentUnappliedRotationDegrees, this.currentPixelWidthHeightRatio);
        this.reportedWidth = this.currentWidth;
        this.reportedHeight = this.currentHeight;
        this.reportedUnappliedRotationDegrees = this.currentUnappliedRotationDegrees;
        this.reportedPixelWidthHeightRatio = this.currentPixelWidthHeightRatio;
    }

    private void maybeRenotifyVideoSizeChanged() {
        int i = this.reportedWidth;
        if (i == -1 && this.reportedHeight == -1) {
            return;
        }
        this.eventDispatcher.videoSizeChanged(i, this.reportedHeight, this.reportedUnappliedRotationDegrees, this.reportedPixelWidthHeightRatio);
    }

    private void maybeNotifyDroppedFrames() {
        if (this.droppedFrames > 0) {
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            this.eventDispatcher.droppedFrames(this.droppedFrames, jElapsedRealtime - this.droppedFrameAccumulationStartTimeMs);
            this.droppedFrames = 0;
            this.droppedFrameAccumulationStartTimeMs = jElapsedRealtime;
        }
    }

    private static void setHdr10PlusInfoV29(MediaCodec mediaCodec, byte[] bArr) {
        Bundle bundle = new Bundle();
        bundle.putByteArray("hdr10-plus-info", bArr);
        mediaCodec.setParameters(bundle);
    }

    private static void setOutputSurfaceV23(MediaCodec mediaCodec, Surface surface) {
        mediaCodec.setOutputSurface(surface);
    }

    private static void configureTunnelingV21(MediaFormat mediaFormat, int i) {
        mediaFormat.setFeatureEnabled("tunneled-playback", true);
        mediaFormat.setInteger("audio-session-id", i);
    }

    protected MediaFormat getMediaFormat(Format format, String str, CodecMaxValues codecMaxValues, float f, boolean z, int i) {
        Pair<Integer, Integer> codecProfileAndLevel;
        MediaFormat mediaFormat = new MediaFormat();
        mediaFormat.setString("mime", str);
        mediaFormat.setInteger("width", format.width);
        mediaFormat.setInteger("height", format.height);
        MediaFormatUtil.setCsdBuffers(mediaFormat, format.initializationData);
        MediaFormatUtil.maybeSetFloat(mediaFormat, "frame-rate", format.frameRate);
        MediaFormatUtil.maybeSetInteger(mediaFormat, "rotation-degrees", format.rotationDegrees);
        MediaFormatUtil.maybeSetColorInfo(mediaFormat, format.colorInfo);
        if ("video/dolby-vision".equals(format.sampleMimeType) && (codecProfileAndLevel = MediaCodecUtil.getCodecProfileAndLevel(format)) != null) {
            MediaFormatUtil.maybeSetInteger(mediaFormat, Scopes.PROFILE, ((Integer) codecProfileAndLevel.first).intValue());
        }
        mediaFormat.setInteger("max-width", codecMaxValues.width);
        mediaFormat.setInteger("max-height", codecMaxValues.height);
        MediaFormatUtil.maybeSetInteger(mediaFormat, "max-input-size", codecMaxValues.inputSize);
        if (Util.SDK_INT >= 23) {
            mediaFormat.setInteger("priority", 0);
            if (f != -1.0f) {
                mediaFormat.setFloat("operating-rate", f);
            }
        }
        if (z) {
            mediaFormat.setInteger("no-post-process", 1);
            mediaFormat.setInteger("auto-frc", 0);
        }
        if (i != 0) {
            configureTunnelingV21(mediaFormat, i);
        }
        return mediaFormat;
    }

    protected CodecMaxValues getCodecMaxValues(MediaCodecInfo mediaCodecInfo, Format format, Format[] formatArr) {
        int codecMaxInputSize;
        int iMax = format.width;
        int iMax2 = format.height;
        int maxInputSize = getMaxInputSize(mediaCodecInfo, format);
        if (formatArr.length == 1) {
            if (maxInputSize != -1 && (codecMaxInputSize = getCodecMaxInputSize(mediaCodecInfo, format.sampleMimeType, format.width, format.height)) != -1) {
                maxInputSize = Math.min((int) (maxInputSize * INITIAL_FORMAT_MAX_INPUT_SIZE_SCALE_FACTOR), codecMaxInputSize);
            }
            return new CodecMaxValues(iMax, iMax2, maxInputSize);
        }
        boolean z = false;
        for (Format format2 : formatArr) {
            if (mediaCodecInfo.isSeamlessAdaptationSupported(format, format2, false)) {
                z |= format2.width == -1 || format2.height == -1;
                iMax = Math.max(iMax, format2.width);
                iMax2 = Math.max(iMax2, format2.height);
                maxInputSize = Math.max(maxInputSize, getMaxInputSize(mediaCodecInfo, format2));
            }
        }
        if (z) {
            Log.w(TAG, "Resolutions unknown. Codec max resolution: " + iMax + "x" + iMax2);
            Point codecMaxSize = getCodecMaxSize(mediaCodecInfo, format);
            if (codecMaxSize != null) {
                iMax = Math.max(iMax, codecMaxSize.x);
                iMax2 = Math.max(iMax2, codecMaxSize.y);
                maxInputSize = Math.max(maxInputSize, getCodecMaxInputSize(mediaCodecInfo, format.sampleMimeType, iMax, iMax2));
                Log.w(TAG, "Codec max resolution adjusted to: " + iMax + "x" + iMax2);
            }
        }
        return new CodecMaxValues(iMax, iMax2, maxInputSize);
    }

    @Override // org.mozilla.thirdparty.com.google.android.exoplayer2.mediacodec.MediaCodecRenderer
    protected MediaCodecRenderer.DecoderException createDecoderException(Throwable th, MediaCodecInfo mediaCodecInfo) {
        return new VideoDecoderException(th, mediaCodecInfo, this.surface);
    }

    private static Point getCodecMaxSize(MediaCodecInfo mediaCodecInfo, Format format) {
        boolean z = format.height > format.width;
        int i = z ? format.height : format.width;
        int i2 = z ? format.width : format.height;
        float f = i2 / i;
        for (int i3 : STANDARD_LONG_EDGE_VIDEO_PX) {
            int i4 = (int) (i3 * f);
            if (i3 <= i || i4 <= i2) {
                break;
            }
            if (Util.SDK_INT >= 21) {
                int i5 = z ? i4 : i3;
                if (!z) {
                    i3 = i4;
                }
                Point pointAlignVideoSizeV21 = mediaCodecInfo.alignVideoSizeV21(i5, i3);
                if (mediaCodecInfo.isVideoSizeAndRateSupportedV21(pointAlignVideoSizeV21.x, pointAlignVideoSizeV21.y, format.frameRate)) {
                    return pointAlignVideoSizeV21;
                }
            } else {
                try {
                    int iCeilDivide = Util.ceilDivide(i3, 16) * 16;
                    int iCeilDivide2 = Util.ceilDivide(i4, 16) * 16;
                    if (iCeilDivide * iCeilDivide2 <= MediaCodecUtil.maxH264DecodableFrameSize()) {
                        int i6 = z ? iCeilDivide2 : iCeilDivide;
                        if (!z) {
                            iCeilDivide = iCeilDivide2;
                        }
                        return new Point(i6, iCeilDivide);
                    }
                } catch (MediaCodecUtil.DecoderQueryException unused) {
                }
            }
        }
        return null;
    }

    private static int getMaxInputSize(MediaCodecInfo mediaCodecInfo, Format format) {
        if (format.maxInputSize != -1) {
            int size = format.initializationData.size();
            int length = 0;
            for (int i = 0; i < size; i++) {
                length += format.initializationData.get(i).length;
            }
            return format.maxInputSize + length;
        }
        return getCodecMaxInputSize(mediaCodecInfo, format.sampleMimeType, format.width, format.height);
    }

    private static int getCodecMaxInputSize(MediaCodecInfo mediaCodecInfo, String str, int i, int i2) {
        int iCeilDivide;
        if (i == -1 || i2 == -1) {
            return -1;
        }
        str.hashCode();
        int i3 = 4;
        switch (str) {
            case "video/3gpp":
            case "video/mp4v-es":
            case "video/x-vnd.on2.vp8":
                iCeilDivide = i * i2;
                i3 = 2;
                return (iCeilDivide * 3) / (i3 * 2);
            case "video/hevc":
            case "video/x-vnd.on2.vp9":
                iCeilDivide = i * i2;
                return (iCeilDivide * 3) / (i3 * 2);
            case "video/avc":
                if ("BRAVIA 4K 2015".equals(Util.MODEL) || ("Amazon".equals(Util.MANUFACTURER) && ("KFSOWI".equals(Util.MODEL) || ("AFTS".equals(Util.MODEL) && mediaCodecInfo.secure)))) {
                    return -1;
                }
                iCeilDivide = Util.ceilDivide(i, 16) * Util.ceilDivide(i2, 16) * 256;
                i3 = 2;
                return (iCeilDivide * 3) / (i3 * 2);
            default:
                return -1;
        }
    }

    private static boolean deviceNeedsNoPostProcessWorkaround() {
        return "NVIDIA".equals(Util.MANUFACTURER);
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    protected boolean codecNeedsSetOutputSurfaceWorkaround(String str) {
        if (str.startsWith("OMX.google")) {
            return false;
        }
        synchronized (MediaCodecVideoRenderer.class) {
            if (!evaluatedDeviceNeedsSetOutputSurfaceWorkaround) {
                if ("dangal".equals(Util.DEVICE)) {
                    deviceNeedsSetOutputSurfaceWorkaround = true;
                } else if (Util.SDK_INT <= 27 && "HWEML".equals(Util.DEVICE)) {
                    deviceNeedsSetOutputSurfaceWorkaround = true;
                } else if (Util.SDK_INT < 27) {
                    String str2 = Util.DEVICE;
                    switch (str2.hashCode()) {
                        case -2144781245:
                            if (str2.equals("GIONEE_SWW1609")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -2144781185:
                            if (str2.equals("GIONEE_SWW1627")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -2144781160:
                            if (str2.equals("GIONEE_SWW1631")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -2097309513:
                            if (str2.equals("K50a40")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -2022874474:
                            if (str2.equals("CP8676_I02")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -1978993182:
                            if (str2.equals("NX541J")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -1978990237:
                            if (str2.equals("NX573J")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -1936688988:
                            if (str2.equals("PGN528")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -1936688066:
                            if (str2.equals("PGN610")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -1936688065:
                            if (str2.equals("PGN611")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -1931988508:
                            if (str2.equals("AquaPowerM")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -1696512866:
                            if (str2.equals("XT1663")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -1680025915:
                            if (str2.equals("ComioS1")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -1615810839:
                            if (str2.equals("Phantom6")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -1554255044:
                            if (str2.equals("vernee_M5")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -1481772737:
                            if (str2.equals("panell_dl")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -1481772730:
                            if (str2.equals("panell_ds")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -1481772729:
                            if (str2.equals("panell_dt")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -1320080169:
                            if (str2.equals("GiONEE_GBL7319")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -1217592143:
                            if (str2.equals("BRAVIA_ATV2")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -1180384755:
                            if (str2.equals("iris60")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -1139198265:
                            if (str2.equals("Slate_Pro")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -1052835013:
                            if (str2.equals("namath")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -993250464:
                            if (str2.equals("A10-70F")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -993250458:
                            if (str2.equals("A10-70L")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -965403638:
                            if (str2.equals("s905x018")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -958336948:
                            if (str2.equals("ELUGA_Ray_X")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -879245230:
                            if (str2.equals("tcl_eu")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -842500323:
                            if (str2.equals("nicklaus_f")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -821392978:
                            if (str2.equals("A7000-a")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -797483286:
                            if (str2.equals("SVP-DTV15")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -794946968:
                            if (str2.equals("watson")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -788334647:
                            if (str2.equals("whyred")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -782144577:
                            if (str2.equals("OnePlus5T")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -575125681:
                            if (str2.equals("GiONEE_CBL7513")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -521118391:
                            if (str2.equals("GIONEE_GBL7360")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -430914369:
                            if (str2.equals("Pixi4-7_3G")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -290434366:
                            if (str2.equals("taido_row")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -282781963:
                            if (str2.equals("BLACK-1X")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -277133239:
                            if (str2.equals("Z12_PRO")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -173639913:
                            if (str2.equals("ELUGA_A3_Pro")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case -56598463:
                            if (str2.equals("woods_fn")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 2126:
                            if (str2.equals("C1")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 2564:
                            if (str2.equals("Q5")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 2715:
                            if (str2.equals("V1")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 2719:
                            if (str2.equals("V5")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 3483:
                            if (str2.equals("mh")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 73405:
                            if (str2.equals("JGZ")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 75739:
                            if (str2.equals("M5c")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 76779:
                            if (str2.equals("MX6")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 78669:
                            if (str2.equals("P85")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 79305:
                            if (str2.equals("PLE")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 80618:
                            if (str2.equals("QX1")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 88274:
                            if (str2.equals("Z80")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 98846:
                            if (str2.equals("cv1")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 98848:
                            if (str2.equals("cv3")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 99329:
                            if (str2.equals("deb")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 101481:
                            if (str2.equals("flo")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 1513190:
                            if (str2.equals("1601")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 1514184:
                            if (str2.equals("1713")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 1514185:
                            if (str2.equals("1714")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 2436959:
                            if (str2.equals("P681")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 2463773:
                            if (str2.equals("Q350")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 2464648:
                            if (str2.equals("Q427")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 2689555:
                            if (str2.equals("XE2X")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 3154429:
                            if (str2.equals("fugu")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 3284551:
                            if (str2.equals("kate")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 3351335:
                            if (str2.equals("mido")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 3386211:
                            if (str2.equals("p212")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 41325051:
                            if (str2.equals("MEIZU_M5")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 55178625:
                            if (str2.equals("Aura_Note_2")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 61542055:
                            if (str2.equals("A1601")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 65355429:
                            if (str2.equals("E5643")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 66214468:
                            if (str2.equals("F3111")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 66214470:
                            if (str2.equals("F3113")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 66214473:
                            if (str2.equals("F3116")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 66215429:
                            if (str2.equals("F3211")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 66215431:
                            if (str2.equals("F3213")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 66215433:
                            if (str2.equals("F3215")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 66216390:
                            if (str2.equals("F3311")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 76402249:
                            if (str2.equals("PRO7S")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 76404105:
                            if (str2.equals("Q4260")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 76404911:
                            if (str2.equals("Q4310")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 80963634:
                            if (str2.equals("V23GB")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 82882791:
                            if (str2.equals("X3_HK")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 98715550:
                            if (str2.equals("i9031")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 101370885:
                            if (str2.equals("l5460")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 102844228:
                            if (str2.equals("le_x6")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 165221241:
                            if (str2.equals("A2016a40")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 182191441:
                            if (str2.equals("CPY83_I00")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 245388979:
                            if (str2.equals("marino_f")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 287431619:
                            if (str2.equals("griffin")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 307593612:
                            if (str2.equals("A7010a48")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 308517133:
                            if (str2.equals("A7020a48")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 316215098:
                            if (str2.equals("TB3-730F")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 316215116:
                            if (str2.equals("TB3-730X")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 316246811:
                            if (str2.equals("TB3-850F")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 316246818:
                            if (str2.equals("TB3-850M")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 407160593:
                            if (str2.equals("Pixi5-10_4G")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 507412548:
                            if (str2.equals("QM16XE_U")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 793982701:
                            if (str2.equals("GIONEE_WBL5708")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 794038622:
                            if (str2.equals("GIONEE_WBL7365")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 794040393:
                            if (str2.equals("GIONEE_WBL7519")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 835649806:
                            if (str2.equals("manning")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 917340916:
                            if (str2.equals("A7000plus")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 958008161:
                            if (str2.equals("j2xlteins")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 1060579533:
                            if (str2.equals("panell_d")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 1150207623:
                            if (str2.equals("LS-5017")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 1176899427:
                            if (str2.equals("itel_S41")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 1280332038:
                            if (str2.equals("hwALE-H")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 1306947716:
                            if (str2.equals("EverStar_S")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 1349174697:
                            if (str2.equals("htc_e56ml_dtul")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 1522194893:
                            if (str2.equals("woods_f")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 1691543273:
                            if (str2.equals("CPH1609")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 1709443163:
                            if (str2.equals("iball8735_9806")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 1865889110:
                            if (str2.equals("santoni")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 1906253259:
                            if (str2.equals("PB2-670M")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 1977196784:
                            if (str2.equals("Infinix-X572")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 2006372676:
                            if (str2.equals("BRAVIA_ATV3_4K")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 2029784656:
                            if (str2.equals("HWBLN-H")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 2030379515:
                            if (str2.equals("HWCAM-H")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 2033393791:
                            if (str2.equals("ASUS_X00AD_2")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 2047190025:
                            if (str2.equals("ELUGA_Note")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 2047252157:
                            if (str2.equals("ELUGA_Prim")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 2048319463:
                            if (str2.equals("HWVNS-H")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                        case 2048855701:
                            if (str2.equals("HWWAS-H")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                            break;
                    }
                    String str3 = Util.MODEL;
                    int iHashCode = str3.hashCode();
                    if (iHashCode != -594534941) {
                        if (iHashCode != 2006354) {
                            if (iHashCode == 2006367 && str3.equals("AFTN")) {
                                deviceNeedsSetOutputSurfaceWorkaround = true;
                            }
                        } else if (str3.equals("AFTA")) {
                            deviceNeedsSetOutputSurfaceWorkaround = true;
                        }
                    } else if (str3.equals("JSN-L21")) {
                        deviceNeedsSetOutputSurfaceWorkaround = true;
                    }
                }
                evaluatedDeviceNeedsSetOutputSurfaceWorkaround = true;
            }
        }
        return deviceNeedsSetOutputSurfaceWorkaround;
    }

    protected Surface getSurface() {
        return this.surface;
    }

    protected static final class CodecMaxValues {
        public final int height;
        public final int inputSize;
        public final int width;

        public CodecMaxValues(int i, int i2, int i3) {
            this.width = i;
            this.height = i2;
            this.inputSize = i3;
        }
    }

    private final class OnFrameRenderedListenerV23 implements MediaCodec.OnFrameRenderedListener, Handler.Callback {
        private static final int HANDLE_FRAME_RENDERED = 0;
        private final Handler handler;

        public OnFrameRenderedListenerV23(MediaCodec mediaCodec) {
            Handler handler = new Handler(this);
            this.handler = handler;
            mediaCodec.setOnFrameRenderedListener(this, handler);
        }

        @Override // android.media.MediaCodec.OnFrameRenderedListener
        public void onFrameRendered(MediaCodec mediaCodec, long j, long j2) {
            if (Util.SDK_INT < 30) {
                this.handler.sendMessageAtFrontOfQueue(Message.obtain(this.handler, 0, (int) (j >> 32), (int) j));
            } else {
                handleFrameRendered(j);
            }
        }

        @Override // android.os.Handler.Callback
        public boolean handleMessage(Message message) {
            if (message.what != 0) {
                return false;
            }
            handleFrameRendered(Util.toLong(message.arg1, message.arg2));
            return true;
        }

        private void handleFrameRendered(long j) {
            if (this != MediaCodecVideoRenderer.this.tunnelingOnFrameRenderedListener) {
                return;
            }
            if (j == Long.MAX_VALUE) {
                MediaCodecVideoRenderer.this.onProcessedTunneledEndOfStream();
            } else {
                MediaCodecVideoRenderer.this.onProcessedTunneledBuffer(j);
            }
        }
    }
}
