package androidx.media3.effect;

import android.graphics.Bitmap;
import android.hardware.HardwareBuffer;
import android.os.Build;
import androidx.media3.common.VideoFrameProcessingException;
import androidx.media3.common.util.Consumer;
import androidx.media3.common.video.SyncFenceWrapper;
import com.google.common.base.Preconditions;
import com.google.common.util.concurrent.MoreExecutors;
import j$.time.Duration;
import java.util.concurrent.Executor;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.RejectedExecutionException;

/* JADX INFO: loaded from: classes6.dex */
public class BitmapToHardwareBufferProcessor implements HardwareBufferFrameProcessor {
    private static final Duration RELEASE_TIMEOUT = Duration.ofMillis(500);
    private Bitmap currentBitmap;
    private int currentBitmapGenerationId;
    private HardwareBufferFrame currentFrame;
    private final Consumer<VideoFrameProcessingException> errorCallback;
    private final Executor errorExecutor;
    private final HardwareBufferJniWrapper hardwareBufferJniWrapper;
    private final ExecutorService internalExecutor;

    public BitmapToHardwareBufferProcessor(HardwareBufferJniWrapper hardwareBufferJniWrapper, ExecutorService executorService, Executor executor, Consumer<VideoFrameProcessingException> consumer) {
        this.hardwareBufferJniWrapper = hardwareBufferJniWrapper;
        this.internalExecutor = executorService;
        this.errorExecutor = executor;
        this.errorCallback = consumer;
    }

    @Override // androidx.media3.effect.HardwareBufferFrameProcessor
    public HardwareBufferFrame process(final HardwareBufferFrame hardwareBufferFrame) {
        HardwareBuffer hardwareBufferCopyCpuBitmapToHardwareBuffer;
        final HardwareBufferFrame hardwareBufferFrameRetain;
        if (hardwareBufferFrame.hardwareBuffer != null || !(hardwareBufferFrame.internalFrame instanceof Bitmap)) {
            return hardwareBufferFrame;
        }
        Bitmap bitmap = (Bitmap) Preconditions.checkNotNull((Bitmap) hardwareBufferFrame.internalFrame);
        synchronized (this) {
            Preconditions.checkState(!this.internalExecutor.isShutdown());
            final HardwareBuffer hardwareBuffer = null;
            if (this.currentFrame != null && (this.currentBitmap != bitmap || this.currentBitmapGenerationId != bitmap.getGenerationId())) {
                ((HardwareBufferFrame) Preconditions.checkNotNull(this.currentFrame)).release(null);
                this.currentFrame = null;
            }
            if (this.currentFrame == null) {
                try {
                    if (Build.VERSION.SDK_INT >= 31) {
                        if (bitmap.getConfig() == Bitmap.Config.HARDWARE) {
                            hardwareBuffer = bitmap.getHardwareBuffer();
                        } else {
                            hardwareBuffer = bitmap.copy(Bitmap.Config.HARDWARE, false).getHardwareBuffer();
                        }
                    }
                    if (hardwareBuffer == null) {
                        if (bitmap.getConfig() == Bitmap.Config.HARDWARE) {
                            hardwareBufferCopyCpuBitmapToHardwareBuffer = copyCpuBitmapToHardwareBuffer(bitmap.copy(Bitmap.Config.ARGB_8888, false), this.hardwareBufferJniWrapper);
                        } else {
                            hardwareBufferCopyCpuBitmapToHardwareBuffer = copyCpuBitmapToHardwareBuffer(bitmap, this.hardwareBufferJniWrapper);
                        }
                        hardwareBuffer = hardwareBufferCopyCpuBitmapToHardwareBuffer;
                    }
                    this.currentBitmap = bitmap;
                    this.currentFrame = new HardwareBufferFrame.Builder(hardwareBuffer, MoreExecutors.directExecutor(), new HardwareBufferFrame.ReleaseCallback() { // from class: androidx.media3.effect.BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda2
                        @Override // androidx.media3.effect.HardwareBufferFrame.ReleaseCallback
                        public final void release(SyncFenceWrapper syncFenceWrapper) {
                            this.f$0.m9478x59313a04(hardwareBuffer, syncFenceWrapper);
                        }
                    }).build();
                    this.currentBitmapGenerationId = bitmap.getGenerationId();
                } catch (IllegalStateException e) {
                    if (hardwareBuffer != null) {
                        hardwareBuffer.close();
                    }
                    throw e;
                }
            }
            hardwareBufferFrameRetain = ((HardwareBufferFrame) Preconditions.checkNotNull(this.currentFrame)).retain();
        }
        return new HardwareBufferFrame.Builder(GainmapUtil$$ExternalSyntheticApiModelOutline0.m9527m(Preconditions.checkNotNull(hardwareBufferFrameRetain.hardwareBuffer)), MoreExecutors.directExecutor(), new HardwareBufferFrame.ReleaseCallback() { // from class: androidx.media3.effect.BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda3
            @Override // androidx.media3.effect.HardwareBufferFrame.ReleaseCallback
            public final void release(SyncFenceWrapper syncFenceWrapper) {
                BitmapToHardwareBufferProcessor.lambda$process$1(hardwareBufferFrameRetain, hardwareBufferFrame, syncFenceWrapper);
            }
        }).setFormat(hardwareBufferFrame.format).setInternalFrame(bitmap).setReleaseTimeNs(hardwareBufferFrame.releaseTimeNs).setPresentationTimeUs(hardwareBufferFrame.presentationTimeUs).setSequencePresentationTimeUs(hardwareBufferFrame.sequencePresentationTimeUs).setMetadata(hardwareBufferFrame.getMetadata()).build();
    }

    static /* synthetic */ void lambda$process$1(HardwareBufferFrame hardwareBufferFrame, HardwareBufferFrame hardwareBufferFrame2, SyncFenceWrapper syncFenceWrapper) {
        hardwareBufferFrame.release(syncFenceWrapper);
        hardwareBufferFrame2.release(null);
    }

    @Override // java.lang.AutoCloseable
    public void close() {
        synchronized (this) {
            HardwareBufferFrame hardwareBufferFrame = this.currentFrame;
            if (hardwareBufferFrame != null) {
                hardwareBufferFrame.release(null);
                this.currentFrame = null;
                this.currentBitmap = null;
                this.currentBitmapGenerationId = 0;
            }
            if (!this.internalExecutor.isShutdown()) {
                this.internalExecutor.shutdown();
            }
        }
    }

    private static HardwareBuffer copyCpuBitmapToHardwareBuffer(Bitmap bitmap, HardwareBufferJniWrapper hardwareBufferJniWrapper) {
        HardwareBuffer hardwareBufferCreate = HardwareBuffer.create(bitmap.getWidth(), bitmap.getHeight(), 1, 1, 819L);
        Preconditions.checkState(hardwareBufferJniWrapper.nativeCopyBitmapToHardwareBuffer(bitmap, hardwareBufferCreate));
        return hardwareBufferCreate;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: releaseBuffer, reason: merged with bridge method [inline-methods] */
    public void m9478x59313a04(final HardwareBuffer hardwareBuffer, final SyncFenceWrapper syncFenceWrapper) {
        if (syncFenceWrapper == null) {
            hardwareBuffer.close();
            return;
        }
        try {
            this.internalExecutor.execute(new Runnable() { // from class: androidx.media3.effect.BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m9480x6b320729(syncFenceWrapper, hardwareBuffer);
                }
            });
        } catch (RejectedExecutionException unused) {
            syncFenceWrapper.close();
            hardwareBuffer.close();
        }
    }

    /* JADX INFO: renamed from: lambda$releaseBuffer$3$androidx-media3-effect-BitmapToHardwareBufferProcessor, reason: not valid java name */
    /* synthetic */ void m9480x6b320729(SyncFenceWrapper syncFenceWrapper, HardwareBuffer hardwareBuffer) {
        try {
            Preconditions.checkState(syncFenceWrapper.await(RELEASE_TIMEOUT));
        } catch (IllegalStateException e) {
            this.errorExecutor.execute(new Runnable() { // from class: androidx.media3.effect.BitmapToHardwareBufferProcessor$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m9479x69fbb44a(e);
                }
            });
        } finally {
            syncFenceWrapper.close();
            hardwareBuffer.close();
        }
    }

    /* JADX INFO: renamed from: lambda$releaseBuffer$2$androidx-media3-effect-BitmapToHardwareBufferProcessor, reason: not valid java name */
    /* synthetic */ void m9479x69fbb44a(IllegalStateException illegalStateException) {
        this.errorCallback.accept(new VideoFrameProcessingException(illegalStateException));
    }
}
