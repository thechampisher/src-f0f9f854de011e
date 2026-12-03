package androidx.media3.common.video;

import android.graphics.Bitmap;
import android.hardware.DataSpace;
import android.hardware.HardwareBuffer;
import android.media.Image;
import android.media.ImageWriter;
import android.os.Build;
import android.view.Surface;
import android.view.SurfaceHolder;
import androidx.compose.runtime.composer.linkbuffer.GroupFlagsKt;
import androidx.media3.common.ColorInfo;
import androidx.media3.common.Format;
import androidx.media3.common.VideoFrameProcessingException;
import androidx.media3.effect.GainmapUtil$$ExternalSyntheticApiModelOutline0;
import com.google.common.base.Preconditions;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.Objects;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes6.dex */
public final class SurfaceHolderFrameWriter implements FrameWriter, SurfaceHolder.Callback {
    private static final int CAPACITY = 2;
    private Format currentFormat;
    private long currentUsageFlags;
    private final HardwareBufferNativeHelpers hardwareBufferNativeHelpers;
    private final HardwareBufferPool hardwareBufferPool;
    private ImageWriter imageWriter;
    private boolean isSurfaceChangeRequested;
    private HardwareBuffer lastQueuedHardwareBuffer;
    private final Listener listener;
    private final Executor listenerExecutor;
    private final Object lock;
    private Surface surface;
    private SurfaceHolder surfaceHolder;
    private final Executor surfaceHolderExecutor;
    private Runnable wakeupListener;

    public interface Listener {
        void onEnded();

        void onError(VideoFrameProcessingException videoFrameProcessingException);

        void onFrameAboutToBeRendered(long j, long j2, Format format);
    }

    private static int colorRangeToDataSpaceRange(int i) {
        if (i != 1) {
            return i != 2 ? 0 : 268435456;
        }
        return 134217728;
    }

    private static int colorSpaceToDataSpaceStandard(int i) {
        if (i == 1) {
            return 65536;
        }
        if (i != 2) {
            return i != 6 ? 0 : 393216;
        }
        return 131072;
    }

    private static int colorTransferToDataSpaceTransfer(int i) {
        if (i == 1) {
            return 4194304;
        }
        if (i == 2) {
            return 8388608;
        }
        if (i == 3) {
            return 12582912;
        }
        if (i == 6) {
            return 29360128;
        }
        if (i != 7) {
            return i != 10 ? 0 : 16777216;
        }
        return GroupFlagsKt.HasAuxSlotFlag;
    }

    @Override // android.view.SurfaceHolder.Callback
    public void surfaceCreated(SurfaceHolder surfaceHolder) {
    }

    public static SurfaceHolderFrameWriter create(SurfaceHolder surfaceHolder, Executor executor, Listener listener, Executor executor2) {
        return new SurfaceHolderFrameWriter(surfaceHolder, executor, listener, executor2, null);
    }

    public static SurfaceHolderFrameWriter create(SurfaceHolder surfaceHolder, Executor executor, Listener listener, Executor executor2, HardwareBufferNativeHelpers hardwareBufferNativeHelpers) {
        return new SurfaceHolderFrameWriter(surfaceHolder, executor, listener, executor2, hardwareBufferNativeHelpers);
    }

    private SurfaceHolderFrameWriter(SurfaceHolder surfaceHolder, Executor executor, Listener listener, Executor executor2, HardwareBufferNativeHelpers hardwareBufferNativeHelpers) {
        if (Build.VERSION.SDK_INT < 33) {
            Preconditions.checkState(hardwareBufferNativeHelpers != null);
        }
        this.lock = new Object();
        this.surfaceHolder = surfaceHolder;
        this.surfaceHolderExecutor = executor;
        this.listener = listener;
        this.listenerExecutor = executor2;
        this.hardwareBufferNativeHelpers = hardwareBufferNativeHelpers;
        this.hardwareBufferPool = new HardwareBufferPool(2);
        if (surfaceHolder != null) {
            surfaceHolder.addCallback(this);
        }
    }

    public void setSurfaceHolder(final SurfaceHolder surfaceHolder) {
        synchronized (this.lock) {
            SurfaceHolder surfaceHolder2 = this.surfaceHolder;
            if (surfaceHolder2 != null) {
                surfaceHolder2.removeCallback(this);
            }
            this.surfaceHolder = surfaceHolder;
            HardwareBuffer hardwareBuffer = this.lastQueuedHardwareBuffer;
            if (hardwareBuffer != null) {
                hardwareBuffer.close();
                this.lastQueuedHardwareBuffer = null;
            }
            ImageWriter imageWriter = this.imageWriter;
            if (imageWriter != null) {
                imageWriter.close();
                this.imageWriter = null;
            }
            if (surfaceHolder != null) {
                surfaceHolder.addCallback(this);
                if (this.currentFormat != null) {
                    this.isSurfaceChangeRequested = true;
                    this.surfaceHolderExecutor.execute(new Runnable() { // from class: androidx.media3.common.video.SurfaceHolderFrameWriter$$ExternalSyntheticLambda13
                        @Override // java.lang.Runnable
                        public final void run() {
                            surfaceHolder.setFixedSize(1, 1);
                        }
                    });
                }
            }
        }
    }

    @Override // androidx.media3.common.video.FrameWriter
    public FrameWriter.Info getInfo() {
        return new FrameWriter.Info() { // from class: androidx.media3.common.video.SurfaceHolderFrameWriter$$ExternalSyntheticLambda23
            @Override // androidx.media3.common.video.FrameWriter.Info
            public final boolean isSupported(Format format, long j) {
                return SurfaceHolderFrameWriter.lambda$getInfo$1(format, j);
            }
        };
    }

    static /* synthetic */ boolean lambda$getInfo$1(Format format, long j) {
        if (format.colorInfo != null) {
            return (!ColorInfo.isTransferHdr(format.colorInfo) || Build.VERSION.SDK_INT >= 33) && format.width > 0 && format.height > 0;
        }
        return false;
    }

    @Override // androidx.media3.common.video.FrameWriter
    public void configure(Format format, long j) {
        Preconditions.checkArgument(format.colorInfo != null);
        Preconditions.checkArgument(format.width > 0);
        Preconditions.checkArgument(format.height > 0);
        synchronized (this.lock) {
            if (format.equals(this.currentFormat) && j == this.currentUsageFlags) {
                return;
            }
            this.currentFormat = format;
            this.currentUsageFlags = j;
            HardwareBuffer hardwareBuffer = this.lastQueuedHardwareBuffer;
            if (hardwareBuffer != null) {
                hardwareBuffer.close();
                this.lastQueuedHardwareBuffer = null;
            }
            ImageWriter imageWriter = this.imageWriter;
            if (imageWriter != null) {
                imageWriter.close();
                this.imageWriter = null;
            }
            SurfaceHolder surfaceHolder = this.surfaceHolder;
            if (surfaceHolder == null) {
                return;
            }
            this.isSurfaceChangeRequested = true;
            final SurfaceHolder surfaceHolder2 = (SurfaceHolder) Preconditions.checkNotNull(surfaceHolder);
            this.surfaceHolderExecutor.execute(new Runnable() { // from class: androidx.media3.common.video.SurfaceHolderFrameWriter$$ExternalSyntheticLambda14
                @Override // java.lang.Runnable
                public final void run() {
                    surfaceHolder2.setFixedSize(1, 1);
                }
            });
        }
    }

    @Override // androidx.media3.common.video.FrameWriter
    public AsyncFrame dequeueInputFrame(final Executor executor, final Runnable runnable) {
        synchronized (this.lock) {
            Format format = this.currentFormat;
            long j = this.currentUsageFlags;
            Preconditions.checkState(format != null, "configure() must be called before dequeueInputFrame()");
            if (this.imageWriter != null && !this.isSurfaceChangeRequested) {
                try {
                    if (Build.VERSION.SDK_INT < 33 && j != 0 && j != 48) {
                        Preconditions.checkState(this.hardwareBufferNativeHelpers != null);
                        HardwareBufferPool.HardwareBufferWithFence hardwareBufferWithFence = this.hardwareBufferPool.get(format, j | 3, new Runnable() { // from class: androidx.media3.common.video.SurfaceHolderFrameWriter$$ExternalSyntheticLambda16
                            @Override // java.lang.Runnable
                            public final void run() {
                                executor.execute(runnable);
                            }
                        });
                        if (hardwareBufferWithFence == null) {
                            return null;
                        }
                        return new AsyncFrame(new DefaultHardwareBufferFrame.Builder(hardwareBufferWithFence.hardwareBuffer).setInternalImage(dequeueInternalImage(true)).setFormat(format).build(), hardwareBufferWithFence.acquireFence);
                    }
                    InternalImage internalImageDequeueInternalImage = dequeueInternalImage(false);
                    return new AsyncFrame(new DefaultHardwareBufferFrame.Builder(GainmapUtil$$ExternalSyntheticApiModelOutline0.m9527m(Preconditions.checkNotNull(internalImageDequeueInternalImage.image.getHardwareBuffer()))).setInternalImage(internalImageDequeueInternalImage).setFormat(format).build(), null);
                } catch (IllegalStateException e) {
                    this.listenerExecutor.execute(new Runnable() { // from class: androidx.media3.common.video.SurfaceHolderFrameWriter$$ExternalSyntheticLambda17
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m9465x27637263(e);
                        }
                    });
                    return null;
                }
            }
            this.wakeupListener = new Runnable() { // from class: androidx.media3.common.video.SurfaceHolderFrameWriter$$ExternalSyntheticLambda18
                @Override // java.lang.Runnable
                public final void run() {
                    executor.execute(runnable);
                }
            };
            return null;
        }
    }

    /* JADX INFO: renamed from: lambda$dequeueInputFrame$4$androidx-media3-common-video-SurfaceHolderFrameWriter, reason: not valid java name */
    /* synthetic */ void m9465x27637263(IllegalStateException illegalStateException) {
        this.listener.onError(new VideoFrameProcessingException(illegalStateException));
    }

    /* JADX WARN: Code duplicated, block: B:14:0x003b A[Catch: all -> 0x00f7, TryCatch #2 {, blocks: (B:5:0x001a, B:8:0x0020, B:11:0x0029, B:12:0x0039, B:14:0x003b, B:16:0x003f, B:17:0x0042, B:19:0x0044, B:21:0x0049, B:25:0x0050, B:30:0x007a, B:31:0x007d, B:35:0x008a, B:45:0x00a1, B:47:0x00a5, B:48:0x00aa, B:50:0x00cb, B:52:0x00d5, B:54:0x00d9, B:58:0x00eb, B:57:0x00de, B:43:0x0099, B:42:0x0096, B:44:0x009a, B:39:0x0091, B:26:0x005f, B:28:0x006b, B:33:0x007f), top: B:68:0x001a, inners: #0, #1, #3, #4 }] */
    /* JADX WARN: Code duplicated, block: B:16:0x003f A[Catch: all -> 0x00f7, TryCatch #2 {, blocks: (B:5:0x001a, B:8:0x0020, B:11:0x0029, B:12:0x0039, B:14:0x003b, B:16:0x003f, B:17:0x0042, B:19:0x0044, B:21:0x0049, B:25:0x0050, B:30:0x007a, B:31:0x007d, B:35:0x008a, B:45:0x00a1, B:47:0x00a5, B:48:0x00aa, B:50:0x00cb, B:52:0x00d5, B:54:0x00d9, B:58:0x00eb, B:57:0x00de, B:43:0x0099, B:42:0x0096, B:44:0x009a, B:39:0x0091, B:26:0x005f, B:28:0x006b, B:33:0x007f), top: B:68:0x001a, inners: #0, #1, #3, #4 }] */
    /* JADX WARN: Code duplicated, block: B:19:0x0044 A[Catch: all -> 0x00f7, TryCatch #2 {, blocks: (B:5:0x001a, B:8:0x0020, B:11:0x0029, B:12:0x0039, B:14:0x003b, B:16:0x003f, B:17:0x0042, B:19:0x0044, B:21:0x0049, B:25:0x0050, B:30:0x007a, B:31:0x007d, B:35:0x008a, B:45:0x00a1, B:47:0x00a5, B:48:0x00aa, B:50:0x00cb, B:52:0x00d5, B:54:0x00d9, B:58:0x00eb, B:57:0x00de, B:43:0x0099, B:42:0x0096, B:44:0x009a, B:39:0x0091, B:26:0x005f, B:28:0x006b, B:33:0x007f), top: B:68:0x001a, inners: #0, #1, #3, #4 }] */
    /* JADX WARN: Code duplicated, block: B:21:0x0049 A[Catch: all -> 0x00f7, TryCatch #2 {, blocks: (B:5:0x001a, B:8:0x0020, B:11:0x0029, B:12:0x0039, B:14:0x003b, B:16:0x003f, B:17:0x0042, B:19:0x0044, B:21:0x0049, B:25:0x0050, B:30:0x007a, B:31:0x007d, B:35:0x008a, B:45:0x00a1, B:47:0x00a5, B:48:0x00aa, B:50:0x00cb, B:52:0x00d5, B:54:0x00d9, B:58:0x00eb, B:57:0x00de, B:43:0x0099, B:42:0x0096, B:44:0x009a, B:39:0x0091, B:26:0x005f, B:28:0x006b, B:33:0x007f), top: B:68:0x001a, inners: #0, #1, #3, #4 }] */
    /* JADX WARN: Code duplicated, block: B:23:0x004d  */
    /* JADX WARN: Code duplicated, block: B:24:0x004f  */
    /* JADX WARN: Code duplicated, block: B:28:0x006b A[Catch: all -> 0x008e, TRY_LEAVE, TryCatch #3 {all -> 0x008e, blocks: (B:26:0x005f, B:28:0x006b, B:33:0x007f), top: B:69:0x005f, outer: #2 }] */
    /* JADX WARN: Code duplicated, block: B:30:0x007a A[Catch: all -> 0x00f7, TRY_ENTER, TryCatch #2 {, blocks: (B:5:0x001a, B:8:0x0020, B:11:0x0029, B:12:0x0039, B:14:0x003b, B:16:0x003f, B:17:0x0042, B:19:0x0044, B:21:0x0049, B:25:0x0050, B:30:0x007a, B:31:0x007d, B:35:0x008a, B:45:0x00a1, B:47:0x00a5, B:48:0x00aa, B:50:0x00cb, B:52:0x00d5, B:54:0x00d9, B:58:0x00eb, B:57:0x00de, B:43:0x0099, B:42:0x0096, B:44:0x009a, B:39:0x0091, B:26:0x005f, B:28:0x006b, B:33:0x007f), top: B:68:0x001a, inners: #0, #1, #3, #4 }] */
    /* JADX WARN: Code duplicated, block: B:33:0x007f A[Catch: all -> 0x008e, TRY_ENTER, TRY_LEAVE, TryCatch #3 {all -> 0x008e, blocks: (B:26:0x005f, B:28:0x006b, B:33:0x007f), top: B:69:0x005f, outer: #2 }] */
    /* JADX WARN: Code duplicated, block: B:35:0x008a A[Catch: all -> 0x00f7, TRY_ENTER, TRY_LEAVE, TryCatch #2 {, blocks: (B:5:0x001a, B:8:0x0020, B:11:0x0029, B:12:0x0039, B:14:0x003b, B:16:0x003f, B:17:0x0042, B:19:0x0044, B:21:0x0049, B:25:0x0050, B:30:0x007a, B:31:0x007d, B:35:0x008a, B:45:0x00a1, B:47:0x00a5, B:48:0x00aa, B:50:0x00cb, B:52:0x00d5, B:54:0x00d9, B:58:0x00eb, B:57:0x00de, B:43:0x0099, B:42:0x0096, B:44:0x009a, B:39:0x0091, B:26:0x005f, B:28:0x006b, B:33:0x007f), top: B:68:0x001a, inners: #0, #1, #3, #4 }] */
    /* JADX WARN: Code duplicated, block: B:44:0x009a A[Catch: all -> 0x00f7, TryCatch #2 {, blocks: (B:5:0x001a, B:8:0x0020, B:11:0x0029, B:12:0x0039, B:14:0x003b, B:16:0x003f, B:17:0x0042, B:19:0x0044, B:21:0x0049, B:25:0x0050, B:30:0x007a, B:31:0x007d, B:35:0x008a, B:45:0x00a1, B:47:0x00a5, B:48:0x00aa, B:50:0x00cb, B:52:0x00d5, B:54:0x00d9, B:58:0x00eb, B:57:0x00de, B:43:0x0099, B:42:0x0096, B:44:0x009a, B:39:0x0091, B:26:0x005f, B:28:0x006b, B:33:0x007f), top: B:68:0x001a, inners: #0, #1, #3, #4 }] */
    /* JADX WARN: Code duplicated, block: B:47:0x00a5 A[Catch: all -> 0x00f7, TryCatch #2 {, blocks: (B:5:0x001a, B:8:0x0020, B:11:0x0029, B:12:0x0039, B:14:0x003b, B:16:0x003f, B:17:0x0042, B:19:0x0044, B:21:0x0049, B:25:0x0050, B:30:0x007a, B:31:0x007d, B:35:0x008a, B:45:0x00a1, B:47:0x00a5, B:48:0x00aa, B:50:0x00cb, B:52:0x00d5, B:54:0x00d9, B:58:0x00eb, B:57:0x00de, B:43:0x0099, B:42:0x0096, B:44:0x009a, B:39:0x0091, B:26:0x005f, B:28:0x006b, B:33:0x007f), top: B:68:0x001a, inners: #0, #1, #3, #4 }] */
    /* JADX WARN: Code duplicated, block: B:50:0x00cb A[Catch: all -> 0x00f7, TryCatch #2 {, blocks: (B:5:0x001a, B:8:0x0020, B:11:0x0029, B:12:0x0039, B:14:0x003b, B:16:0x003f, B:17:0x0042, B:19:0x0044, B:21:0x0049, B:25:0x0050, B:30:0x007a, B:31:0x007d, B:35:0x008a, B:45:0x00a1, B:47:0x00a5, B:48:0x00aa, B:50:0x00cb, B:52:0x00d5, B:54:0x00d9, B:58:0x00eb, B:57:0x00de, B:43:0x0099, B:42:0x0096, B:44:0x009a, B:39:0x0091, B:26:0x005f, B:28:0x006b, B:33:0x007f), top: B:68:0x001a, inners: #0, #1, #3, #4 }] */
    /* JADX WARN: Code duplicated, block: B:52:0x00d5 A[Catch: all -> 0x00f7, TRY_LEAVE, TryCatch #2 {, blocks: (B:5:0x001a, B:8:0x0020, B:11:0x0029, B:12:0x0039, B:14:0x003b, B:16:0x003f, B:17:0x0042, B:19:0x0044, B:21:0x0049, B:25:0x0050, B:30:0x007a, B:31:0x007d, B:35:0x008a, B:45:0x00a1, B:47:0x00a5, B:48:0x00aa, B:50:0x00cb, B:52:0x00d5, B:54:0x00d9, B:58:0x00eb, B:57:0x00de, B:43:0x0099, B:42:0x0096, B:44:0x009a, B:39:0x0091, B:26:0x005f, B:28:0x006b, B:33:0x007f), top: B:68:0x001a, inners: #0, #1, #3, #4 }] */
    @Override // androidx.media3.common.video.FrameWriter
    public void queueInputFrame(Frame frame, SyncFenceWrapper syncFenceWrapper) {
        HardwareBuffer hardwareBuffer;
        Object obj;
        final long j;
        long jLongValue;
        boolean z;
        HardwareBuffer hardwareBufferM9527m;
        Preconditions.checkArgument(frame instanceof DefaultHardwareBufferFrame);
        final DefaultHardwareBufferFrame defaultHardwareBufferFrame = (DefaultHardwareBufferFrame) frame;
        InternalImage internalImage = (InternalImage) Preconditions.checkNotNull(defaultHardwareBufferFrame.getInternalImage());
        Image image = internalImage.image;
        ImageWriter imageWriter = internalImage.imageWriter;
        synchronized (this.lock) {
            if (syncFenceWrapper != null) {
                if (Build.VERSION.SDK_INT >= 33) {
                    try {
                        image.setFence(syncFenceWrapper.asSyncFence());
                        if (this.imageWriter != imageWriter) {
                            releaseFrameResources(defaultHardwareBufferFrame);
                            return;
                        }
                        if (internalImage.needsCopy) {
                            if (this.hardwareBufferNativeHelpers != null) {
                                z = true;
                            } else {
                                z = false;
                            }
                            Preconditions.checkState(z);
                            hardwareBufferM9527m = GainmapUtil$$ExternalSyntheticApiModelOutline0.m9527m(Preconditions.checkNotNull(image.getHardwareBuffer()));
                            try {
                                if (!this.hardwareBufferNativeHelpers.nativeCopyHardwareBufferToHardwareBuffer(defaultHardwareBufferFrame.getHardwareBuffer(), hardwareBufferM9527m)) {
                                    this.listenerExecutor.execute(new Runnable() { // from class: androidx.media3.common.video.SurfaceHolderFrameWriter$$ExternalSyntheticLambda22
                                        @Override // java.lang.Runnable
                                        public final void run() {
                                            this.f$0.m9467xe9055687();
                                        }
                                    });
                                    releaseFrameResources(defaultHardwareBufferFrame);
                                    if (hardwareBufferM9527m != null) {
                                        hardwareBufferM9527m.close();
                                    }
                                    return;
                                }
                                this.hardwareBufferPool.recycle(defaultHardwareBufferFrame.getHardwareBuffer(), null);
                                if (hardwareBufferM9527m != null) {
                                    hardwareBufferM9527m.close();
                                }
                            } catch (Throwable th) {
                                if (hardwareBufferM9527m != null) {
                                    try {
                                        hardwareBufferM9527m.close();
                                    } catch (Throwable th2) {
                                        th.addSuppressed(th2);
                                    }
                                }
                                throw th;
                            }
                        } else {
                            defaultHardwareBufferFrame.getHardwareBuffer().close();
                        }
                        hardwareBuffer = this.lastQueuedHardwareBuffer;
                        if (hardwareBuffer != null) {
                            hardwareBuffer.close();
                            this.lastQueuedHardwareBuffer = null;
                        }
                        this.lastQueuedHardwareBuffer = GainmapUtil$$ExternalSyntheticApiModelOutline0.m9527m(Preconditions.checkNotNull(image.getHardwareBuffer()));
                        obj = defaultHardwareBufferFrame.getMetadata().get(Frame.KEY_DISPLAY_TIME_NS);
                        j = -9223372036854775807L;
                        if (obj instanceof Number) {
                            jLongValue = ((Number) obj).longValue();
                            if (jLongValue != -9223372036854775807L) {
                                image.setTimestamp(jLongValue);
                            }
                            j = jLongValue;
                        }
                        try {
                            imageWriter.queueInputImage(image);
                        } catch (IllegalStateException e) {
                            this.listenerExecutor.execute(new Runnable() { // from class: androidx.media3.common.video.SurfaceHolderFrameWriter$$ExternalSyntheticLambda19
                                @Override // java.lang.Runnable
                                public final void run() {
                                    this.f$0.m9468x1259abc8(e);
                                }
                            });
                            image.close();
                        }
                        this.listenerExecutor.execute(new Runnable() { // from class: androidx.media3.common.video.SurfaceHolderFrameWriter$$ExternalSyntheticLambda20
                            @Override // java.lang.Runnable
                            public final void run() {
                                this.f$0.m9469x3bae0109(defaultHardwareBufferFrame, j);
                            }
                        });
                        return;
                    } catch (IOException e2) {
                        this.listenerExecutor.execute(new Runnable() { // from class: androidx.media3.common.video.SurfaceHolderFrameWriter$$ExternalSyntheticLambda21
                            @Override // java.lang.Runnable
                            public final void run() {
                                this.f$0.m9466xbfb10146(e2);
                            }
                        });
                        syncFenceWrapper.close();
                        releaseFrameResources(defaultHardwareBufferFrame);
                        return;
                    }
                }
                if (this.imageWriter != imageWriter) {
                    releaseFrameResources(defaultHardwareBufferFrame);
                    return;
                }
                if (internalImage.needsCopy) {
                    if (this.hardwareBufferNativeHelpers != null) {
                        z = true;
                    } else {
                        z = false;
                    }
                    Preconditions.checkState(z);
                    hardwareBufferM9527m = GainmapUtil$$ExternalSyntheticApiModelOutline0.m9527m(Preconditions.checkNotNull(image.getHardwareBuffer()));
                    if (!this.hardwareBufferNativeHelpers.nativeCopyHardwareBufferToHardwareBuffer(defaultHardwareBufferFrame.getHardwareBuffer(), hardwareBufferM9527m)) {
                        this.listenerExecutor.execute(new Runnable() { // from class: androidx.media3.common.video.SurfaceHolderFrameWriter$$ExternalSyntheticLambda22
                            @Override // java.lang.Runnable
                            public final void run() {
                                this.f$0.m9467xe9055687();
                            }
                        });
                        releaseFrameResources(defaultHardwareBufferFrame);
                        if (hardwareBufferM9527m != null) {
                            hardwareBufferM9527m.close();
                        }
                        return;
                    }
                    this.hardwareBufferPool.recycle(defaultHardwareBufferFrame.getHardwareBuffer(), null);
                    if (hardwareBufferM9527m != null) {
                        hardwareBufferM9527m.close();
                    }
                } else {
                    defaultHardwareBufferFrame.getHardwareBuffer().close();
                }
                hardwareBuffer = this.lastQueuedHardwareBuffer;
                if (hardwareBuffer != null) {
                    hardwareBuffer.close();
                    this.lastQueuedHardwareBuffer = null;
                }
                this.lastQueuedHardwareBuffer = GainmapUtil$$ExternalSyntheticApiModelOutline0.m9527m(Preconditions.checkNotNull(image.getHardwareBuffer()));
                obj = defaultHardwareBufferFrame.getMetadata().get(Frame.KEY_DISPLAY_TIME_NS);
                j = -9223372036854775807L;
                if (obj instanceof Number) {
                    jLongValue = ((Number) obj).longValue();
                    if (jLongValue != -9223372036854775807L) {
                        image.setTimestamp(jLongValue);
                    }
                    j = jLongValue;
                }
                imageWriter.queueInputImage(image);
                this.listenerExecutor.execute(new Runnable() { // from class: androidx.media3.common.video.SurfaceHolderFrameWriter$$ExternalSyntheticLambda20
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m9469x3bae0109(defaultHardwareBufferFrame, j);
                    }
                });
                return;
            }
            if (this.imageWriter != imageWriter) {
                releaseFrameResources(defaultHardwareBufferFrame);
                return;
            }
            if (internalImage.needsCopy) {
                if (this.hardwareBufferNativeHelpers != null) {
                    z = true;
                } else {
                    z = false;
                }
                Preconditions.checkState(z);
                hardwareBufferM9527m = GainmapUtil$$ExternalSyntheticApiModelOutline0.m9527m(Preconditions.checkNotNull(image.getHardwareBuffer()));
                if (!this.hardwareBufferNativeHelpers.nativeCopyHardwareBufferToHardwareBuffer(defaultHardwareBufferFrame.getHardwareBuffer(), hardwareBufferM9527m)) {
                    this.listenerExecutor.execute(new Runnable() { // from class: androidx.media3.common.video.SurfaceHolderFrameWriter$$ExternalSyntheticLambda22
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m9467xe9055687();
                        }
                    });
                    releaseFrameResources(defaultHardwareBufferFrame);
                    if (hardwareBufferM9527m != null) {
                        hardwareBufferM9527m.close();
                    }
                    return;
                }
                this.hardwareBufferPool.recycle(defaultHardwareBufferFrame.getHardwareBuffer(), null);
                if (hardwareBufferM9527m != null) {
                    hardwareBufferM9527m.close();
                }
            } else {
                defaultHardwareBufferFrame.getHardwareBuffer().close();
            }
            hardwareBuffer = this.lastQueuedHardwareBuffer;
            if (hardwareBuffer != null) {
                hardwareBuffer.close();
                this.lastQueuedHardwareBuffer = null;
            }
            this.lastQueuedHardwareBuffer = GainmapUtil$$ExternalSyntheticApiModelOutline0.m9527m(Preconditions.checkNotNull(image.getHardwareBuffer()));
            obj = defaultHardwareBufferFrame.getMetadata().get(Frame.KEY_DISPLAY_TIME_NS);
            j = -9223372036854775807L;
            if (obj instanceof Number) {
                jLongValue = ((Number) obj).longValue();
                if (jLongValue != -9223372036854775807L) {
                    image.setTimestamp(jLongValue);
                }
                j = jLongValue;
            }
            imageWriter.queueInputImage(image);
            this.listenerExecutor.execute(new Runnable() { // from class: androidx.media3.common.video.SurfaceHolderFrameWriter$$ExternalSyntheticLambda20
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m9469x3bae0109(defaultHardwareBufferFrame, j);
                }
            });
            return;
            throw th;
        }
    }

    /* JADX INFO: renamed from: lambda$queueInputFrame$6$androidx-media3-common-video-SurfaceHolderFrameWriter, reason: not valid java name */
    /* synthetic */ void m9466xbfb10146(IOException iOException) {
        this.listener.onError(new VideoFrameProcessingException(iOException));
    }

    /* JADX INFO: renamed from: lambda$queueInputFrame$7$androidx-media3-common-video-SurfaceHolderFrameWriter, reason: not valid java name */
    /* synthetic */ void m9467xe9055687() {
        this.listener.onError(new VideoFrameProcessingException("Failed to copy HardwareBuffer via JNI."));
    }

    /* JADX INFO: renamed from: lambda$queueInputFrame$8$androidx-media3-common-video-SurfaceHolderFrameWriter, reason: not valid java name */
    /* synthetic */ void m9468x1259abc8(IllegalStateException illegalStateException) {
        this.listener.onError(new VideoFrameProcessingException(illegalStateException));
    }

    /* JADX INFO: renamed from: lambda$queueInputFrame$9$androidx-media3-common-video-SurfaceHolderFrameWriter, reason: not valid java name */
    /* synthetic */ void m9469x3bae0109(DefaultHardwareBufferFrame defaultHardwareBufferFrame, long j) {
        this.listener.onFrameAboutToBeRendered(defaultHardwareBufferFrame.getContentTimeUs(), j, defaultHardwareBufferFrame.getFormat());
    }

    private void releaseFrameResources(DefaultHardwareBufferFrame defaultHardwareBufferFrame) {
        defaultHardwareBufferFrame.getHardwareBuffer().close();
        ((InternalImage) Preconditions.checkNotNull((InternalImage) defaultHardwareBufferFrame.getInternalImage())).image.close();
    }

    @Override // androidx.media3.common.video.FrameWriter
    public void signalEndOfStream() {
        Executor executor = this.listenerExecutor;
        final Listener listener = this.listener;
        Objects.requireNonNull(listener);
        executor.execute(new Runnable() { // from class: androidx.media3.common.video.SurfaceHolderFrameWriter$$ExternalSyntheticLambda15
            @Override // java.lang.Runnable
            public final void run() {
                listener.onEnded();
            }
        });
    }

    @Override // androidx.media3.common.video.FrameWriter, java.lang.AutoCloseable
    public void close() {
        synchronized (this.lock) {
            HardwareBuffer hardwareBuffer = this.lastQueuedHardwareBuffer;
            if (hardwareBuffer != null) {
                hardwareBuffer.close();
                this.lastQueuedHardwareBuffer = null;
            }
            ImageWriter imageWriter = this.imageWriter;
            if (imageWriter != null) {
                imageWriter.close();
                this.imageWriter = null;
            }
            SurfaceHolder surfaceHolder = this.surfaceHolder;
            if (surfaceHolder != null) {
                surfaceHolder.removeCallback(this);
                this.surfaceHolder = null;
            }
        }
    }

    @Override // android.view.SurfaceHolder.Callback
    public void surfaceChanged(SurfaceHolder surfaceHolder, int i, int i2, int i3) {
        synchronized (this.lock) {
            if (surfaceHolder != this.surfaceHolder) {
                return;
            }
            Format format = this.currentFormat;
            if (format == null) {
                return;
            }
            int i4 = format.pixelFormat;
            if (i4 == -1) {
                i4 = ColorInfo.isTransferHdr(format.colorInfo) ? 43 : 1;
            }
            if (i2 == format.width && i3 == format.height && i == i4) {
                ImageWriter imageWriter = this.imageWriter;
                if (imageWriter != null) {
                    if (surfaceHolder.getSurface().equals(this.surface)) {
                        return;
                    } else {
                        imageWriter.close();
                    }
                }
                if (Build.VERSION.SDK_INT >= 33) {
                    long j = this.currentUsageFlags | 51;
                    GainmapUtil$$ExternalSyntheticApiModelOutline0.m9543m();
                    this.imageWriter = GainmapUtil$$ExternalSyntheticApiModelOutline0.m(surfaceHolder.getSurface()).setMaxImages(2).setUsage(j).setHardwareBufferFormat(i4).setDataSpace(DataSpace.pack(colorSpaceToDataSpaceStandard(((ColorInfo) Preconditions.checkNotNull(format.colorInfo)).colorSpace), colorTransferToDataSpaceTransfer(format.colorInfo.colorTransfer), colorRangeToDataSpaceRange(format.colorInfo.colorRange))).build();
                } else {
                    this.imageWriter = ImageWriter.newInstance(surfaceHolder.getSurface(), 2);
                }
                this.surface = surfaceHolder.getSurface();
                this.isSurfaceChangeRequested = false;
                maybeRestoreBackupFrame();
                Runnable runnable = this.wakeupListener;
                this.wakeupListener = null;
                if (runnable != null) {
                    runnable.run();
                }
                return;
            }
            this.surface = null;
            surfaceHolder.setFixedSize(format.width, format.height);
            surfaceHolder.setFormat(i4);
        }
    }

    @Override // android.view.SurfaceHolder.Callback
    public void surfaceDestroyed(SurfaceHolder surfaceHolder) {
        synchronized (this.lock) {
            ImageWriter imageWriter = this.imageWriter;
            if (imageWriter != null) {
                imageWriter.close();
                this.imageWriter = null;
            }
        }
    }

    private void maybeRestoreBackupFrame() {
        HardwareBuffer hardwareBuffer;
        Bitmap bitmapCopy;
        ImageWriter imageWriter = this.imageWriter;
        if (imageWriter == null || (hardwareBuffer = this.lastQueuedHardwareBuffer) == null || hardwareBuffer.isClosed()) {
            return;
        }
        Image imageDequeueInputImage = imageWriter.dequeueInputImage();
        if (imageDequeueInputImage.getWidth() != hardwareBuffer.getWidth() || imageDequeueInputImage.getHeight() != hardwareBuffer.getHeight() || imageDequeueInputImage.getFormat() != hardwareBuffer.getFormat()) {
            imageDequeueInputImage.close();
            return;
        }
        HardwareBufferNativeHelpers hardwareBufferNativeHelpers = this.hardwareBufferNativeHelpers;
        if (hardwareBufferNativeHelpers != null) {
            Preconditions.checkState(hardwareBufferNativeHelpers.nativeCopyHardwareBufferToHardwareBuffer(hardwareBuffer, GainmapUtil$$ExternalSyntheticApiModelOutline0.m9527m(Preconditions.checkNotNull(imageDequeueInputImage.getHardwareBuffer()))));
        } else if (Build.VERSION.SDK_INT >= 29 && (bitmapCopy = ((Bitmap) Preconditions.checkNotNull(Bitmap.wrapHardwareBuffer(hardwareBuffer, null))).copy(getBitmapConfig(hardwareBuffer.getFormat()), false)) != null) {
            ByteBuffer buffer = imageDequeueInputImage.getPlanes()[0].getBuffer();
            buffer.rewind();
            bitmapCopy.copyPixelsToBuffer(buffer);
        }
        imageWriter.queueInputImage(imageDequeueInputImage);
    }

    private InternalImage dequeueInternalImage(boolean z) {
        return new InternalImage(((ImageWriter) Preconditions.checkNotNull(this.imageWriter)).dequeueInputImage(), (ImageWriter) Preconditions.checkNotNull(this.imageWriter), z);
    }

    private static final class InternalImage {
        final Image image;
        final ImageWriter imageWriter;
        final boolean needsCopy;

        InternalImage(Image image, ImageWriter imageWriter, boolean z) {
            this.image = image;
            this.imageWriter = imageWriter;
            this.needsCopy = z;
        }
    }

    private static Bitmap.Config getBitmapConfig(int i) {
        boolean z = true;
        if (i != 43 && i != 1) {
            z = false;
        }
        Preconditions.checkArgument(z);
        if (i == 43 && Build.VERSION.SDK_INT >= 33) {
            return Bitmap.Config.RGBA_1010102;
        }
        return Bitmap.Config.ARGB_8888;
    }
}
