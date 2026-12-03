package androidx.media3.effect;

import android.content.Context;
import android.hardware.HardwareBuffer;
import android.hardware.SyncFence;
import android.opengl.EGL14;
import android.opengl.EGL15;
import android.opengl.EGLContext;
import android.opengl.EGLDisplay;
import android.opengl.EGLExt;
import android.opengl.EGLSurface;
import android.opengl.EGLSync;
import android.opengl.GLES20;
import android.opengl.Matrix;
import android.os.Build;
import androidx.media3.common.Format;
import androidx.media3.common.GlObjectsProvider;
import androidx.media3.common.GlTextureInfo;
import androidx.media3.common.OverlaySettings;
import androidx.media3.common.VideoFrameProcessingException;
import androidx.media3.common.util.GlProgram;
import androidx.media3.common.util.GlUtil;
import androidx.media3.common.util.Size;
import androidx.media3.common.util.Util;
import androidx.media3.common.video.AsyncFrame;
import androidx.media3.common.video.Frame;
import androidx.media3.common.video.FrameProcessor;
import androidx.media3.common.video.FrameWriter;
import androidx.media3.common.video.SyncFenceWrapper;
import com.google.android.gms.common.internal.ServiceSpecificExtraArgs;
import com.google.common.util.concurrent.FutureCallback;
import com.google.common.util.concurrent.Futures;
import com.google.common.util.concurrent.ListenableFuture;
import com.google.common.util.concurrent.ListeningExecutorService;
import com.google.common.util.concurrent.MoreExecutors;
import j$.time.Duration;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Executor;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.atomic.AtomicBoolean;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: SimpleGlFrameProcessor.kt */
/* JADX INFO: loaded from: classes6.dex */
@Metadata(d1 = {"\u0000²\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0006\b\u0007\u0018\u0000 F2\u00020\u0001:\u0004CDEFBE\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\t0\u0007\u0012\u0006\u0010\n\u001a\u00020\u000b\u0012\u0006\u0010\f\u001a\u00020\r\u0012\u0006\u0010\u000e\u001a\u00020\u000f¢\u0006\u0004\b\u0010\u0010\u0011J\u0016\u00101\u001a\u00020.2\f\u00102\u001a\b\u0012\u0004\u0012\u00020403H\u0016J\b\u00105\u001a\u000206H\u0016J\b\u00107\u001a\u000206H\u0016J\u0016\u00108\u001a\u0002062\f\u00109\u001a\b\u0012\u0004\u0012\u00020403H\u0002J\b\u0010:\u001a\u000206H\u0002J\u001e\u0010;\u001a\u00020<2\f\u0010=\u001a\b\u0012\u0004\u0012\u000204032\u0006\u0010>\u001a\u000204H\u0002J\u0012\u0010?\u001a\u0002062\b\u0010@\u001a\u0004\u0018\u00010AH\u0002J\b\u0010B\u001a\u000206H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\t0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\u0012\u001a\n \u0014*\u0004\u0018\u00010\u00130\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u0012\u0010\u0015\u001a\u00060\u0016R\u00020\u0000X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u001cX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u001eX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001f\u001a\u0004\u0018\u00010 X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010!\u001a\u0004\u0018\u00010\"X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010#\u001a\u0004\u0018\u00010$X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020&X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010'\u001a\u0004\u0018\u00010(X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010)\u001a\u0004\u0018\u00010*X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020,X\u0082\u0004¢\u0006\u0002\n\u0000R\u0012\u0010-\u001a\u00020.8\u0002@\u0002X\u0083\u000e¢\u0006\u0002\n\u0000R\u0012\u0010/\u001a\u00020.8\u0002@\u0002X\u0083\u000e¢\u0006\u0002\n\u0000R\u000e\u00100\u001a\u00020.X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006G"}, d2 = {"Landroidx/media3/effect/SimpleGlFrameProcessor;", "Landroidx/media3/common/video/FrameProcessor;", "context", "Landroid/content/Context;", "hardwareBufferJniWrapper", "Landroidx/media3/effect/HardwareBufferJniWrapper;", "overlaySettingsProvider", "Lkotlin/Function1;", "Landroidx/media3/common/video/HardwareBufferFrame;", "Landroidx/media3/common/OverlaySettings;", "output", "Landroidx/media3/common/video/FrameWriter;", "listenerExecutor", "Ljava/util/concurrent/Executor;", ServiceSpecificExtraArgs.CastExtraArgs.LISTENER, "Landroidx/media3/common/video/FrameProcessor$Listener;", "<init>", "(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;Landroidx/media3/common/video/FrameWriter;Ljava/util/concurrent/Executor;Landroidx/media3/common/video/FrameProcessor$Listener;)V", "glExecutorService", "Lcom/google/common/util/concurrent/ListeningExecutorService;", "kotlin.jvm.PlatformType", "internalExecutor", "Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;", "isReleased", "Ljava/util/concurrent/atomic/AtomicBoolean;", "glObjectsProvider", "Landroidx/media3/common/GlObjectsProvider;", "eglDisplay", "Landroid/opengl/EGLDisplay;", "eglContext", "Landroid/opengl/EGLContext;", "eglSurface", "Landroid/opengl/EGLSurface;", "compositorGlProgram", "Landroidx/media3/effect/DefaultCompositorGlProgram;", "externalCopyGlProgram", "Landroidx/media3/common/util/GlProgram;", "overlayMatrixProvider", "Landroidx/media3/effect/OverlayMatrixProvider;", "targetFormat", "Landroidx/media3/common/Format;", "presentationEffect", "Landroidx/media3/effect/Presentation;", "lock", "", "needsWakeup", "", "hasPendingTask", "endOfStreamSignaled", "queue", "frames", "", "Landroidx/media3/common/video/AsyncFrame;", "signalEndOfStream", "", "close", "queueInternal", "inputFrames", "maybeSetupGl", "processFrames", "Landroidx/media3/effect/SimpleGlFrameProcessor$ProcessedFrameResult;", "inputAsyncFrames", "outputAsyncFrame", "waitAndClose", "fence", "Landroidx/media3/common/video/SyncFenceWrapper;", "maybeTriggerWakeup", "Factory", "ProcessedFrameResult", "InternalExecutor", "Companion", "lib-effect"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class SimpleGlFrameProcessor implements FrameProcessor {
    private static final Duration FENCE_TIMEOUT = Duration.ofMillis(500);
    private static final long USAGE = 768;
    private DefaultCompositorGlProgram compositorGlProgram;
    private final Context context;
    private EGLContext eglContext;
    private EGLDisplay eglDisplay;
    private EGLSurface eglSurface;
    private boolean endOfStreamSignaled;
    private GlProgram externalCopyGlProgram;
    private final ListeningExecutorService glExecutorService;
    private final GlObjectsProvider glObjectsProvider;
    private final HardwareBufferJniWrapper hardwareBufferJniWrapper;
    private boolean hasPendingTask;
    private final InternalExecutor internalExecutor;
    private final AtomicBoolean isReleased;
    private final FrameProcessor.Listener listener;
    private final Executor listenerExecutor;
    private final Object lock;
    private boolean needsWakeup;
    private final FrameWriter output;
    private final OverlayMatrixProvider overlayMatrixProvider;
    private final Function1<androidx.media3.common.video.HardwareBufferFrame, OverlaySettings> overlaySettingsProvider;
    private Presentation presentationEffect;
    private Format targetFormat;

    public /* synthetic */ SimpleGlFrameProcessor(Context context, HardwareBufferJniWrapper hardwareBufferJniWrapper, Function1 function1, FrameWriter frameWriter, Executor executor, FrameProcessor.Listener listener, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, hardwareBufferJniWrapper, function1, frameWriter, executor, listener);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private SimpleGlFrameProcessor(Context context, HardwareBufferJniWrapper hardwareBufferJniWrapper, Function1<? super androidx.media3.common.video.HardwareBufferFrame, ? extends OverlaySettings> function1, FrameWriter frameWriter, Executor executor, FrameProcessor.Listener listener) {
        this.context = context;
        this.hardwareBufferJniWrapper = hardwareBufferJniWrapper;
        this.overlaySettingsProvider = function1;
        this.output = frameWriter;
        this.listenerExecutor = executor;
        this.listener = listener;
        this.glExecutorService = MoreExecutors.listeningDecorator(Util.newSingleThreadExecutor("SimpleGlFrameProcessor::InternalThread"));
        this.internalExecutor = new InternalExecutor();
        this.isReleased = new AtomicBoolean(false);
        this.glObjectsProvider = new DefaultGlObjectsProvider();
        this.overlayMatrixProvider = new OverlayMatrixProvider();
        this.lock = new Object();
    }

    /* JADX INFO: compiled from: SimpleGlFrameProcessor.kt */
    @Metadata(d1 = {"\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B/\b\u0007\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0014\b\u0002\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\t0\u0007¢\u0006\u0004\b\n\u0010\u000bJ \u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\t0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0014"}, d2 = {"Landroidx/media3/effect/SimpleGlFrameProcessor$Factory;", "Landroidx/media3/common/video/FrameProcessor$Factory;", "context", "Landroid/content/Context;", "hardwareBufferJniWrapper", "Landroidx/media3/effect/HardwareBufferJniWrapper;", "overlaySettingsProvider", "Lkotlin/Function1;", "Landroidx/media3/common/video/HardwareBufferFrame;", "Landroidx/media3/common/OverlaySettings;", "<init>", "(Landroid/content/Context;Landroidx/media3/effect/HardwareBufferJniWrapper;Lkotlin/jvm/functions/Function1;)V", "create", "Landroidx/media3/common/video/FrameProcessor;", "output", "Landroidx/media3/common/video/FrameWriter;", "listenerExecutor", "Ljava/util/concurrent/Executor;", ServiceSpecificExtraArgs.CastExtraArgs.LISTENER, "Landroidx/media3/common/video/FrameProcessor$Listener;", "lib-effect"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class Factory implements FrameProcessor.Factory {
        private final Context context;
        private final HardwareBufferJniWrapper hardwareBufferJniWrapper;
        private final Function1<androidx.media3.common.video.HardwareBufferFrame, OverlaySettings> overlaySettingsProvider;

        /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
        public Factory(Context context, HardwareBufferJniWrapper hardwareBufferJniWrapper) {
            this(context, hardwareBufferJniWrapper, null, 4, null);
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(hardwareBufferJniWrapper, "hardwareBufferJniWrapper");
        }

        /* JADX WARN: Multi-variable type inference failed */
        public Factory(Context context, HardwareBufferJniWrapper hardwareBufferJniWrapper, Function1<? super androidx.media3.common.video.HardwareBufferFrame, ? extends OverlaySettings> overlaySettingsProvider) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(hardwareBufferJniWrapper, "hardwareBufferJniWrapper");
            Intrinsics.checkNotNullParameter(overlaySettingsProvider, "overlaySettingsProvider");
            this.context = context;
            this.hardwareBufferJniWrapper = hardwareBufferJniWrapper;
            this.overlaySettingsProvider = overlaySettingsProvider;
        }

        public /* synthetic */ Factory(Context context, HardwareBufferJniWrapper hardwareBufferJniWrapper, Function1 function1, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(context, hardwareBufferJniWrapper, (i & 4) != 0 ? new Function1() { // from class: androidx.media3.effect.SimpleGlFrameProcessor$Factory$$ExternalSyntheticLambda0
                @Override // kotlin.jvm.functions.Function1
                public final Object invoke(Object obj) {
                    return SimpleGlFrameProcessor.Factory._init_$lambda$0((androidx.media3.common.video.HardwareBufferFrame) obj);
                }
            } : function1);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final StaticOverlaySettings _init_$lambda$0(androidx.media3.common.video.HardwareBufferFrame hardwareBufferFrame) {
            Intrinsics.checkNotNullParameter(hardwareBufferFrame, "<unused var>");
            return new StaticOverlaySettings.Builder().build();
        }

        @Override // androidx.media3.common.video.FrameProcessor.Factory
        public FrameProcessor create(FrameWriter output, Executor listenerExecutor, FrameProcessor.Listener listener) {
            Intrinsics.checkNotNullParameter(output, "output");
            Intrinsics.checkNotNullParameter(listenerExecutor, "listenerExecutor");
            Intrinsics.checkNotNullParameter(listener, "listener");
            return new SimpleGlFrameProcessor(this.context, this.hardwareBufferJniWrapper, this.overlaySettingsProvider, output, listenerExecutor, listener, null);
        }
    }

    @Override // androidx.media3.common.video.FrameProcessor
    public boolean queue(final List<AsyncFrame> frames) {
        Intrinsics.checkNotNullParameter(frames, "frames");
        if (this.isReleased.get()) {
            throw new IllegalStateException("Check failed.");
        }
        synchronized (this.lock) {
            if (this.hasPendingTask) {
                this.needsWakeup = true;
                return false;
            }
            this.hasPendingTask = true;
            Unit unit = Unit.INSTANCE;
            this.internalExecutor.execute(new Runnable() { // from class: androidx.media3.effect.SimpleGlFrameProcessor$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.queueInternal(frames);
                }
            });
            return true;
        }
    }

    @Override // androidx.media3.common.video.FrameProcessor
    public void signalEndOfStream() {
        if (this.isReleased.get()) {
            return;
        }
        this.internalExecutor.execute(new Runnable() { // from class: androidx.media3.effect.SimpleGlFrameProcessor$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                SimpleGlFrameProcessor.signalEndOfStream$lambda$3(this.f$0);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void signalEndOfStream$lambda$3(SimpleGlFrameProcessor simpleGlFrameProcessor) {
        synchronized (simpleGlFrameProcessor.lock) {
            if (!simpleGlFrameProcessor.hasPendingTask) {
                simpleGlFrameProcessor.output.signalEndOfStream();
            } else {
                simpleGlFrameProcessor.endOfStreamSignaled = true;
            }
            Unit unit = Unit.INSTANCE;
        }
    }

    @Override // androidx.media3.common.video.FrameProcessor, java.lang.AutoCloseable
    public void close() {
        if (this.isReleased.getAndSet(true)) {
            return;
        }
        this.internalExecutor.execute(new Runnable() { // from class: androidx.media3.effect.SimpleGlFrameProcessor$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() throws GlUtil.GlException {
                SimpleGlFrameProcessor.close$lambda$6(this.f$0);
            }
        });
        this.glExecutorService.shutdown();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void close$lambda$6(SimpleGlFrameProcessor simpleGlFrameProcessor) throws GlUtil.GlException {
        DefaultCompositorGlProgram defaultCompositorGlProgram = simpleGlFrameProcessor.compositorGlProgram;
        if (defaultCompositorGlProgram != null) {
            defaultCompositorGlProgram.release();
        }
        simpleGlFrameProcessor.compositorGlProgram = null;
        GlProgram glProgram = simpleGlFrameProcessor.externalCopyGlProgram;
        if (glProgram != null) {
            glProgram.delete();
        }
        simpleGlFrameProcessor.externalCopyGlProgram = null;
        EGLSurface eGLSurface = simpleGlFrameProcessor.eglSurface;
        if (eGLSurface != null) {
            EGLDisplay eGLDisplay = simpleGlFrameProcessor.eglDisplay;
            if (eGLDisplay == null) {
                throw new IllegalStateException("Required value was null.".toString());
            }
            GlUtil.destroyEglSurface(eGLDisplay, eGLSurface);
        }
        simpleGlFrameProcessor.eglSurface = null;
        EGLDisplay eGLDisplay2 = simpleGlFrameProcessor.eglDisplay;
        if (eGLDisplay2 != null) {
            simpleGlFrameProcessor.glObjectsProvider.release(eGLDisplay2);
        }
        simpleGlFrameProcessor.eglDisplay = null;
        simpleGlFrameProcessor.eglContext = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Type inference failed for: r4v1, types: [T, java.util.List] */
    /* JADX WARN: Type inference failed for: r4v4, types: [T, java.util.List] */
    public final void queueInternal(final List<AsyncFrame> inputFrames) {
        final Frame frame = inputFrames.get(0).frame;
        Intrinsics.checkNotNullExpressionValue(frame, "frame");
        if (this.targetFormat == null) {
            if (!this.output.getInfo().isSupported(frame.getFormat(), USAGE)) {
                this.listenerExecutor.execute(new Runnable() { // from class: androidx.media3.effect.SimpleGlFrameProcessor$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        SimpleGlFrameProcessor.queueInternal$lambda$7(inputFrames, this);
                    }
                });
                this.listenerExecutor.execute(new Runnable() { // from class: androidx.media3.effect.SimpleGlFrameProcessor$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        SimpleGlFrameProcessor.queueInternal$lambda$8(this.f$0, frame);
                    }
                });
                return;
            }
            Format format = frame.getFormat();
            this.targetFormat = format;
            Intrinsics.checkNotNull(format);
            int i = format.width;
            Format format2 = this.targetFormat;
            Intrinsics.checkNotNull(format2);
            this.presentationEffect = Presentation.createForWidthAndHeight(i, format2.height, 0);
            FrameWriter frameWriter = this.output;
            Format format3 = this.targetFormat;
            Intrinsics.checkNotNull(format3);
            frameWriter.configure(format3, 768L);
        }
        AsyncFrame asyncFrameDequeueInputFrame = this.output.dequeueInputFrame(this.internalExecutor, new Runnable() { // from class: androidx.media3.effect.SimpleGlFrameProcessor$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.queueInternal(inputFrames);
            }
        });
        if (asyncFrameDequeueInputFrame == null) {
            return;
        }
        final Ref.ObjectRef objectRef = new Ref.ObjectRef();
        objectRef.element = CollectionsKt.emptyList();
        try {
            ProcessedFrameResult processedFrameResultProcessFrames = processFrames(inputFrames, asyncFrameDequeueInputFrame);
            SyncFenceWrapper drawCompleteFence = processedFrameResultProcessFrames.getDrawCompleteFence();
            objectRef.element = processedFrameResultProcessFrames.getReadCompleteFences();
            Frame frame2 = asyncFrameDequeueInputFrame.frame;
            Intrinsics.checkNotNull(frame2, "null cannot be cast to non-null type androidx.media3.common.video.HardwareBufferFrame");
            androidx.media3.common.video.HardwareBufferFrame hardwareBufferFrameBuild = ((androidx.media3.common.video.HardwareBufferFrame) frame2).buildUpon().setContentTimeUs(frame.getContentTimeUs()).setMetadata(frame.getMetadata()).build();
            Intrinsics.checkNotNullExpressionValue(hardwareBufferFrameBuild, "build(...)");
            this.output.queueInputFrame(hardwareBufferFrameBuild, drawCompleteFence);
            if (this.endOfStreamSignaled) {
                this.output.signalEndOfStream();
                this.endOfStreamSignaled = false;
            }
            this.listenerExecutor.execute(new Runnable() { // from class: androidx.media3.effect.SimpleGlFrameProcessor$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    SimpleGlFrameProcessor.queueInternal$lambda$10(inputFrames, objectRef, this);
                }
            });
            synchronized (this.lock) {
                this.hasPendingTask = false;
                Unit unit = Unit.INSTANCE;
            }
        } finally {
            this.listenerExecutor.execute(new Runnable() { // from class: androidx.media3.effect.SimpleGlFrameProcessor$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    SimpleGlFrameProcessor.queueInternal$lambda$10(inputFrames, objectRef, this);
                }
            });
            synchronized (this.lock) {
                this.hasPendingTask = false;
                Unit unit2 = Unit.INSTANCE;
                maybeTriggerWakeup();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void queueInternal$lambda$7(List list, SimpleGlFrameProcessor simpleGlFrameProcessor) {
        int size = list.size();
        for (int i = 0; i < size; i++) {
            simpleGlFrameProcessor.listener.onFrameProcessed(((AsyncFrame) list.get(i)).frame, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void queueInternal$lambda$8(SimpleGlFrameProcessor simpleGlFrameProcessor, Frame frame) {
        simpleGlFrameProcessor.listener.onError(new VideoFrameProcessingException("Format " + frame.getFormat() + " is unsupported."));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void queueInternal$lambda$10(List list, Ref.ObjectRef objectRef, SimpleGlFrameProcessor simpleGlFrameProcessor) {
        int size = list.size();
        int i = 0;
        while (i < size) {
            simpleGlFrameProcessor.listener.onFrameProcessed(((AsyncFrame) list.get(i)).frame, i < ((List) objectRef.element).size() ? (SyncFenceWrapper) ((List) objectRef.element).get(i) : null);
            i++;
        }
    }

    private final void maybeSetupGl() throws GlUtil.GlException {
        if (this.eglContext != null) {
            return;
        }
        EGLDisplay defaultEglDisplay = GlUtil.getDefaultEglDisplay();
        Intrinsics.checkNotNullExpressionValue(defaultEglDisplay, "getDefaultEglDisplay(...)");
        this.eglDisplay = defaultEglDisplay;
        EGLContext eGLContextCreateEglContext = this.glObjectsProvider.createEglContext(defaultEglDisplay, 3, GlUtil.EGL_CONFIG_ATTRIBUTES_RGBA_8888);
        Intrinsics.checkNotNullExpressionValue(eGLContextCreateEglContext, "createEglContext(...)");
        this.eglContext = eGLContextCreateEglContext;
        this.eglSurface = this.glObjectsProvider.createFocusedPlaceholderEglSurface(eGLContextCreateEglContext, defaultEglDisplay);
        this.compositorGlProgram = new DefaultCompositorGlProgram(this.context);
        GlProgram glProgram = new GlProgram(this.context, R.raw.vertex_shader_transformation_es2, R.raw.fragment_shader_transformation_sdr_external_es2);
        glProgram.setBufferAttribute("aFramePosition", GlUtil.getNormalizedCoordinateBounds(), 4);
        glProgram.setFloatsUniform("uTexTransformationMatrix", GlUtil.create4x4IdentityMatrix());
        glProgram.setFloatsUniform("uTransformationMatrix", GlUtil.create4x4IdentityMatrix());
        glProgram.setFloatsUniform("uRgbMatrix", GlUtil.create4x4IdentityMatrix());
        glProgram.setIntUniform("uSdrWorkingColorSpace", 1);
        glProgram.setIntUniform("uOutputColorTransfer", 3);
        this.externalCopyGlProgram = glProgram;
    }

    /* JADX WARN: Code duplicated, block: B:121:0x0301 A[Catch: Exception -> 0x039c, all -> 0x03ba, TryCatch #10 {Exception -> 0x039c, blocks: (B:113:0x02ec, B:114:0x02f2, B:110:0x02e1, B:121:0x0301, B:122:0x0304), top: B:291:0x0242 }] */
    /* JADX WARN: Code duplicated, block: B:126:0x0313 A[LOOP:6: B:124:0x030d->B:126:0x0313, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:128:0x0323  */
    /* JADX WARN: Code duplicated, block: B:130:0x0328  */
    /* JADX WARN: Code duplicated, block: B:132:0x032d  */
    /* JADX WARN: Code duplicated, block: B:134:0x0333  */
    /* JADX WARN: Code duplicated, block: B:137:0x033e  */
    /* JADX WARN: Code duplicated, block: B:139:0x0344  */
    /* JADX WARN: Code duplicated, block: B:144:0x0358 A[LOOP:7: B:142:0x0352->B:144:0x0358, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:148:0x0370  */
    /* JADX WARN: Code duplicated, block: B:150:0x0380  */
    /* JADX WARN: Code duplicated, block: B:242:0x04c4 A[Catch: all -> 0x04b5, TryCatch #12 {all -> 0x04b5, blocks: (B:236:0x04b1, B:239:0x04b8, B:240:0x04be, B:242:0x04c4, B:244:0x04cc, B:245:0x04d0), top: B:292:0x04b1 }] */
    /* JADX WARN: Code duplicated, block: B:249:0x04db A[LOOP:2: B:247:0x04d5->B:249:0x04db, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:251:0x04eb  */
    /* JADX WARN: Code duplicated, block: B:253:0x04f0  */
    /* JADX WARN: Code duplicated, block: B:256:0x04f7  */
    /* JADX WARN: Code duplicated, block: B:258:0x04fd  */
    /* JADX WARN: Code duplicated, block: B:261:0x0508  */
    /* JADX WARN: Code duplicated, block: B:263:0x050e  */
    /* JADX WARN: Code duplicated, block: B:268:0x0522 A[LOOP:3: B:266:0x051c->B:268:0x0522, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:272:0x053a  */
    /* JADX WARN: Code duplicated, block: B:274:0x054a  */
    /* JADX WARN: Code duplicated, block: B:292:0x04b1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:326:0x04cc A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:328:0x04be A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:332:0x055b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:333:0x0555 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:335:? A[LOOP:4: B:270:0x0534->B:335:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:341:0x0391 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:342:0x038b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:343:? A[LOOP:8: B:146:0x036a->B:343:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r11v1, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r11v17 */
    /* JADX WARN: Type inference failed for: r11v2 */
    /* JADX WARN: Type inference failed for: r11v24 */
    /* JADX WARN: Type inference failed for: r11v26 */
    /* JADX WARN: Type inference failed for: r11v3 */
    /* JADX WARN: Type inference failed for: r11v31 */
    /* JADX WARN: Type inference failed for: r11v32 */
    /* JADX WARN: Type inference failed for: r11v33 */
    /* JADX WARN: Type inference failed for: r11v34 */
    /* JADX WARN: Type inference failed for: r11v4 */
    /* JADX WARN: Type inference failed for: r11v5 */
    /* JADX WARN: Type inference failed for: r11v6 */
    /* JADX WARN: Type inference failed for: r11v8, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r14v15 */
    /* JADX WARN: Type inference failed for: r14v16 */
    /* JADX WARN: Type inference failed for: r14v17 */
    /* JADX WARN: Type inference failed for: r14v23 */
    /* JADX WARN: Type inference failed for: r14v39 */
    /* JADX WARN: Type inference failed for: r14v4 */
    /* JADX WARN: Type inference failed for: r14v41 */
    /* JADX WARN: Type inference failed for: r14v42 */
    /* JADX WARN: Type inference failed for: r14v43 */
    /* JADX WARN: Type inference failed for: r14v8 */
    /* JADX WARN: Type inference failed for: r14v9, types: [int] */
    /* JADX WARN: Type inference failed for: r15v0 */
    /* JADX WARN: Type inference failed for: r15v1 */
    /* JADX WARN: Type inference failed for: r15v10 */
    /* JADX WARN: Type inference failed for: r15v11 */
    /* JADX WARN: Type inference failed for: r15v12 */
    /* JADX WARN: Type inference failed for: r15v13 */
    /* JADX WARN: Type inference failed for: r15v2, types: [int] */
    /* JADX WARN: Type inference failed for: r15v26 */
    /* JADX WARN: Type inference failed for: r15v27 */
    /* JADX WARN: Type inference failed for: r15v28 */
    /* JADX WARN: Type inference failed for: r15v3, types: [androidx.media3.common.video.SyncFenceWrapper] */
    /* JADX WARN: Type inference failed for: r15v31 */
    /* JADX WARN: Type inference failed for: r15v32 */
    /* JADX WARN: Type inference failed for: r15v33 */
    /* JADX WARN: Type inference failed for: r15v4 */
    /* JADX WARN: Type inference failed for: r15v8, types: [int] */
    /* JADX WARN: Type inference failed for: r15v9 */
    /* JADX WARN: Type inference failed for: r27v5 */
    /* JADX WARN: Type inference failed for: r27v6 */
    /* JADX WARN: Type inference failed for: r6v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r6v1 */
    /* JADX WARN: Type inference failed for: r6v11 */
    /* JADX WARN: Type inference failed for: r6v12 */
    /* JADX WARN: Type inference failed for: r6v13, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r6v15 */
    /* JADX WARN: Type inference failed for: r6v16 */
    /* JADX WARN: Type inference failed for: r6v17 */
    /* JADX WARN: Type inference failed for: r6v18 */
    /* JADX WARN: Type inference failed for: r6v2 */
    /* JADX WARN: Type inference failed for: r6v23 */
    /* JADX WARN: Type inference failed for: r6v25 */
    /* JADX WARN: Type inference failed for: r6v3 */
    /* JADX WARN: Type inference failed for: r6v30 */
    /* JADX WARN: Type inference failed for: r6v32 */
    /* JADX WARN: Type inference failed for: r6v38 */
    /* JADX WARN: Type inference failed for: r6v39 */
    /* JADX WARN: Type inference failed for: r6v4 */
    /* JADX WARN: Type inference failed for: r6v40 */
    /* JADX WARN: Type inference failed for: r6v41 */
    /* JADX WARN: Type inference failed for: r6v42 */
    /* JADX WARN: Type inference failed for: r6v43 */
    /* JADX WARN: Type inference failed for: r6v44 */
    /* JADX WARN: Type inference failed for: r6v45 */
    /* JADX WARN: Type inference failed for: r6v46 */
    /* JADX WARN: Type inference failed for: r6v47 */
    /* JADX WARN: Type inference failed for: r6v48 */
    /* JADX WARN: Type inference failed for: r6v49 */
    /* JADX WARN: Type inference failed for: r6v5 */
    /* JADX WARN: Type inference failed for: r6v50 */
    /* JADX WARN: Type inference failed for: r6v51 */
    /* JADX WARN: Type inference failed for: r6v6 */
    /* JADX WARN: Type inference failed for: r6v7, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r6v9 */
    /* JADX WARN: Type inference failed for: r8v37 */
    /* JADX WARN: Type inference failed for: r8v38 */
    /* JADX WARN: Type inference failed for: r8v39 */
    /* JADX WARN: Type inference failed for: r8v40 */
    /* JADX WARN: Type inference failed for: r8v41 */
    /* JADX WARN: Type inference failed for: r8v42 */
    /* JADX WARN: Type inference failed for: r8v7, types: [java.util.List] */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 5 */
    private final ProcessedFrameResult processFrames(List<AsyncFrame> inputAsyncFrames, AsyncFrame outputAsyncFrame) throws Throwable {
        Object obj;
        int i;
        long jNativeCreateEglImageFromHardwareBuffer;
        ?? r15;
        ?? r16;
        ?? r8;
        ?? r6;
        Iterator it;
        Iterator it2;
        Iterator it3;
        long jLongValue;
        HardwareBufferJniWrapper hardwareBufferJniWrapper;
        EGLDisplay eGLDisplay;
        HardwareBufferJniWrapper hardwareBufferJniWrapper2;
        EGLDisplay eGLDisplay2;
        ?? r14;
        ?? r11;
        Object obj2;
        ?? r7;
        ?? r9;
        Object obj3;
        boolean z;
        boolean z2;
        Object obj4;
        int i2;
        boolean z3;
        boolean z4;
        Object obj5;
        int i3;
        SyncFenceWrapper syncFenceWrapper;
        SyncFenceWrapper syncFenceWrapper2;
        ArrayList arrayList;
        Iterator it4;
        Iterator it5;
        Iterator it6;
        long jLongValue2;
        HardwareBufferJniWrapper hardwareBufferJniWrapper3;
        EGLDisplay eGLDisplay3;
        HardwareBufferJniWrapper hardwareBufferJniWrapper4;
        EGLDisplay eGLDisplay4;
        ArrayList arrayList2;
        ?? r10;
        ArrayList arrayList3;
        int i4;
        List<AsyncFrame> list = inputAsyncFrames;
        String str = "getHardwareBuffer(...)";
        String str2 = "null cannot be cast to non-null type androidx.media3.common.video.HardwareBufferFrame";
        ?? r12 = "eglDupNativeFenceFDANDROID(...)";
        Object obj6 = "Required value was null.";
        ArrayList arrayList4 = new ArrayList();
        ArrayList arrayList5 = new ArrayList();
        ArrayList arrayList6 = new ArrayList();
        ArrayList arrayList7 = new ArrayList();
        ArrayList arrayList8 = new ArrayList();
        try {
            maybeSetupGl();
            Frame frame = outputAsyncFrame.frame;
            Intrinsics.checkNotNull(frame, "null cannot be cast to non-null type androidx.media3.common.video.HardwareBufferFrame");
            androidx.media3.common.video.HardwareBufferFrame hardwareBufferFrame = (androidx.media3.common.video.HardwareBufferFrame) frame;
            HardwareBuffer hardwareBuffer = hardwareBufferFrame.getHardwareBuffer();
            Intrinsics.checkNotNullExpressionValue(hardwareBuffer, "getHardwareBuffer(...)");
            int width = hardwareBuffer.getWidth();
            int height = hardwareBuffer.getHeight();
            try {
                if (width <= 0 || height <= 0) {
                    throw new VideoFrameProcessingException("Invalid output dimensions: " + width + 'x' + height + ". Format: " + hardwareBufferFrame.getFormat().width + 'x' + hardwareBufferFrame.getFormat().height + ". HardwareBuffer: " + hardwareBuffer.getWidth() + 'x' + hardwareBuffer.getHeight() + '.');
                }
                Format format = this.targetFormat;
                Intrinsics.checkNotNull(format);
                int i5 = format.width;
                Format format2 = this.targetFormat;
                Intrinsics.checkNotNull(format2);
                ?? r17 = format2.height;
                obj = "Required value was null.";
                try {
                    try {
                        ArrayList arrayList9 = arrayList8;
                        try {
                            this.overlayMatrixProvider.configure(new Size(i5, r17));
                            int size = list.size();
                            ?? r18 = 0;
                            ?? r13 = arrayList5;
                            ArrayList arrayList10 = arrayList6;
                            while (r18 < size) {
                                try {
                                    AsyncFrame asyncFrame = list.get(r18);
                                    Frame frame2 = asyncFrame.frame;
                                    Intrinsics.checkNotNull(frame2, str2);
                                    androidx.media3.common.video.HardwareBufferFrame hardwareBufferFrame2 = (androidx.media3.common.video.HardwareBufferFrame) frame2;
                                    String str3 = str2;
                                    HardwareBuffer hardwareBuffer2 = hardwareBufferFrame2.getHardwareBuffer();
                                    Intrinsics.checkNotNullExpressionValue(hardwareBuffer2, str);
                                    waitAndClose(asyncFrame.acquireFence);
                                    HardwareBufferJniWrapper hardwareBufferJniWrapper5 = this.hardwareBufferJniWrapper;
                                    String str4 = str;
                                    EGLDisplay eGLDisplay5 = this.eglDisplay;
                                    if (eGLDisplay5 == null) {
                                        throw new IllegalStateException(obj.toString());
                                    }
                                    HardwareBuffer hardwareBuffer3 = hardwareBuffer;
                                    long jNativeCreateEglImageFromHardwareBuffer2 = hardwareBufferJniWrapper5.nativeCreateEglImageFromHardwareBuffer(eGLDisplay5.getNativeHandle(), hardwareBuffer2);
                                    if (jNativeCreateEglImageFromHardwareBuffer2 == 0) {
                                        throw new GlUtil.GlException("Failed to create input EGLImage");
                                    }
                                    r13.add(Long.valueOf(jNativeCreateEglImageFromHardwareBuffer2));
                                    boolean z5 = hardwareBuffer2.getFormat() == 1;
                                    int i6 = z5 ? 3553 : 36197;
                                    int iGenerateTexture = GlUtil.generateTexture();
                                    GLES20.glBindTexture(i6, iGenerateTexture);
                                    int i7 = size;
                                    if (!this.hardwareBufferJniWrapper.nativeBindEGLImage(i6, jNativeCreateEglImageFromHardwareBuffer2)) {
                                        throw new IllegalStateException("Check failed.");
                                    }
                                    arrayList10.add(Integer.valueOf(iGenerateTexture));
                                    if (z5) {
                                        i4 = iGenerateTexture;
                                    } else {
                                        int iCreateTexture = GlUtil.createTexture(hardwareBuffer2.getWidth(), hardwareBuffer2.getHeight(), false);
                                        arrayList10.add(Integer.valueOf(iCreateTexture));
                                        int iCreateFboForTexture = GlUtil.createFboForTexture(iCreateTexture);
                                        arrayList7.add(Integer.valueOf(iCreateFboForTexture));
                                        GlUtil.focusFramebufferUsingCurrentContext(iCreateFboForTexture, hardwareBuffer2.getWidth(), hardwareBuffer2.getHeight());
                                        GlProgram glProgram = this.externalCopyGlProgram;
                                        if (glProgram == null) {
                                            throw new IllegalStateException(obj.toString());
                                        }
                                        glProgram.use();
                                        glProgram.setSamplerTexIdUniform("uTexSampler", iGenerateTexture, 0);
                                        glProgram.bindAttributesAndUniforms();
                                        GLES20.glDrawArrays(5, 0, 4);
                                        GlUtil.checkGlError();
                                        i4 = iCreateTexture;
                                    }
                                    GlTextureInfo glTextureInfo = new GlTextureInfo(i4, -1, -1, hardwareBuffer2.getWidth(), hardwareBuffer2.getHeight());
                                    OverlaySettings overlaySettingsInvoke = this.overlaySettingsProvider.invoke(hardwareBufferFrame2);
                                    Presentation presentation = this.presentationEffect;
                                    Intrinsics.checkNotNull(presentation);
                                    presentation.configure(hardwareBuffer2.getWidth(), hardwareBuffer2.getHeight());
                                    Presentation presentation2 = this.presentationEffect;
                                    Intrinsics.checkNotNull(presentation2);
                                    r10 = r13;
                                    arrayList3 = arrayList10;
                                    try {
                                        float[] glMatrixArray = presentation2.getGlMatrixArray(hardwareBufferFrame2.getContentTimeUs());
                                        float[] fArr = new float[16];
                                        Matrix.multiplyMM(fArr, 0, this.overlayMatrixProvider.getTransformationMatrix(new Size(i5, r17), overlaySettingsInvoke), 0, glMatrixArray, 0);
                                        arrayList4.add(new GlCompositionFrame(glTextureInfo, overlaySettingsInvoke, fArr));
                                        list = inputAsyncFrames;
                                        r13 = r10;
                                        arrayList10 = arrayList3;
                                        str2 = str3;
                                        str = str4;
                                        hardwareBuffer = hardwareBuffer3;
                                        size = i7;
                                        r18++;
                                    } catch (Exception e) {
                                        e = e;
                                    } catch (Throwable th) {
                                        th = th;
                                        jNativeCreateEglImageFromHardwareBuffer = 0;
                                        r16 = 0;
                                        i = 0;
                                        r6 = r10;
                                        r8 = arrayList3;
                                        it = arrayList7.iterator();
                                        while (it.hasNext()) {
                                            GlUtil.deleteFbo(((Number) it.next()).intValue());
                                        }
                                        if (r16 != 0) {
                                            GlUtil.deleteFbo(r16);
                                        }
                                        if (i != 0) {
                                            GlUtil.deleteTexture(i);
                                        }
                                        if (jNativeCreateEglImageFromHardwareBuffer != 0) {
                                            hardwareBufferJniWrapper2 = this.hardwareBufferJniWrapper;
                                            eGLDisplay2 = this.eglDisplay;
                                            if (eGLDisplay2 != null) {
                                                throw new IllegalStateException(obj.toString());
                                            }
                                            if (!hardwareBufferJniWrapper2.nativeDestroyEGLImage(eGLDisplay2.getNativeHandle(), jNativeCreateEglImageFromHardwareBuffer)) {
                                                throw new IllegalStateException("Check failed.");
                                            }
                                        }
                                        it2 = r8.iterator();
                                        while (it2.hasNext()) {
                                            GlUtil.deleteTexture(((Number) it2.next()).intValue());
                                        }
                                        it3 = r6.iterator();
                                        while (it3.hasNext()) {
                                            jLongValue = ((Number) it3.next()).longValue();
                                            hardwareBufferJniWrapper = this.hardwareBufferJniWrapper;
                                            eGLDisplay = this.eglDisplay;
                                            if (eGLDisplay != null) {
                                                throw new IllegalStateException(obj.toString());
                                            }
                                            if (hardwareBufferJniWrapper.nativeDestroyEGLImage(eGLDisplay.getNativeHandle(), jLongValue)) {
                                                throw new IllegalStateException("Check failed.");
                                            }
                                        }
                                        throw th;
                                    }
                                } catch (Exception e2) {
                                    e = e2;
                                    r10 = r13;
                                    arrayList3 = arrayList10;
                                } catch (Throwable th2) {
                                    th = th2;
                                    r10 = r13;
                                    arrayList3 = arrayList10;
                                }
                                jNativeCreateEglImageFromHardwareBuffer = 0;
                                r14 = arrayList9;
                                r11 = 0;
                                r15 = 0;
                                i = 0;
                                r7 = r10;
                                obj2 = arrayList3;
                                if (r15 != 0) {
                                    try {
                                        r15.close();
                                    } catch (Throwable th3) {
                                        th = th3;
                                        r16 = r11;
                                        r6 = r7;
                                        r8 = obj2;
                                    }
                                }
                                for (SyncFenceWrapper syncFenceWrapper3 : (Iterable) r14) {
                                    if (syncFenceWrapper3 != null) {
                                        syncFenceWrapper3.close();
                                    }
                                }
                                throw e;
                            }
                            HardwareBuffer hardwareBuffer4 = hardwareBuffer;
                            ?? r19 = r13;
                            ArrayList arrayList11 = arrayList10;
                            try {
                                waitAndClose(outputAsyncFrame.acquireFence);
                                HardwareBufferJniWrapper hardwareBufferJniWrapper6 = this.hardwareBufferJniWrapper;
                                EGLDisplay eGLDisplay6 = this.eglDisplay;
                                if (eGLDisplay6 == null) {
                                    throw new IllegalStateException(obj.toString());
                                }
                                jNativeCreateEglImageFromHardwareBuffer = hardwareBufferJniWrapper6.nativeCreateEglImageFromHardwareBuffer(eGLDisplay6.getNativeHandle(), hardwareBuffer4);
                                if (jNativeCreateEglImageFromHardwareBuffer == 0) {
                                    z = false;
                                    z2 = false;
                                    obj4 = null;
                                    try {
                                        throw new GlUtil.GlException("Failed to create output EGLImage");
                                    } catch (Exception e3) {
                                        e = e3;
                                        i = z2 ? 1 : 0;
                                        r15 = obj4;
                                        r7 = r19;
                                        obj2 = arrayList11;
                                        r11 = z2;
                                        r14 = arrayList9;
                                        if (r15 != 0) {
                                            r15.close();
                                        }
                                        while (r4.hasNext()) {
                                            if (syncFenceWrapper3 != null) {
                                                syncFenceWrapper3.close();
                                            }
                                        }
                                        throw e;
                                    } catch (Throwable th4) {
                                        th = th4;
                                        boolean z6 = z;
                                        i = z6 ? 1 : 0;
                                        r6 = r19;
                                        r8 = arrayList11;
                                        r16 = z6;
                                        it = arrayList7.iterator();
                                        while (it.hasNext()) {
                                            GlUtil.deleteFbo(((Number) it.next()).intValue());
                                        }
                                        if (r16 != 0) {
                                            GlUtil.deleteFbo(r16);
                                        }
                                        if (i != 0) {
                                            GlUtil.deleteTexture(i);
                                        }
                                        if (jNativeCreateEglImageFromHardwareBuffer != 0) {
                                            hardwareBufferJniWrapper2 = this.hardwareBufferJniWrapper;
                                            eGLDisplay2 = this.eglDisplay;
                                            if (eGLDisplay2 != null) {
                                                throw new IllegalStateException(obj.toString());
                                            }
                                            if (!hardwareBufferJniWrapper2.nativeDestroyEGLImage(eGLDisplay2.getNativeHandle(), jNativeCreateEglImageFromHardwareBuffer)) {
                                                throw new IllegalStateException("Check failed.");
                                            }
                                        }
                                        it2 = r8.iterator();
                                        while (it2.hasNext()) {
                                            GlUtil.deleteTexture(((Number) it2.next()).intValue());
                                        }
                                        it3 = r6.iterator();
                                        while (it3.hasNext()) {
                                            jLongValue = ((Number) it3.next()).longValue();
                                            hardwareBufferJniWrapper = this.hardwareBufferJniWrapper;
                                            eGLDisplay = this.eglDisplay;
                                            if (eGLDisplay != null) {
                                                throw new IllegalStateException(obj.toString());
                                            }
                                            if (hardwareBufferJniWrapper.nativeDestroyEGLImage(eGLDisplay.getNativeHandle(), jLongValue)) {
                                                throw new IllegalStateException("Check failed.");
                                            }
                                        }
                                        throw th;
                                    }
                                }
                                try {
                                    int iGenerateTexture2 = GlUtil.generateTexture();
                                    try {
                                        GLES20.glBindTexture(3553, iGenerateTexture2);
                                        if (this.hardwareBufferJniWrapper.nativeBindEGLImage(3553, jNativeCreateEglImageFromHardwareBuffer)) {
                                            int iCreateFboForTexture2 = GlUtil.createFboForTexture(iGenerateTexture2);
                                            try {
                                                i3 = iGenerateTexture2;
                                                try {
                                                    try {
                                                        GlTextureInfo glTextureInfo2 = new GlTextureInfo(i3, iCreateFboForTexture2, -1, width, height);
                                                        DefaultCompositorGlProgram defaultCompositorGlProgram = this.compositorGlProgram;
                                                        try {
                                                            if (defaultCompositorGlProgram == null) {
                                                                throw new IllegalStateException(obj.toString());
                                                            }
                                                            defaultCompositorGlProgram.drawFrame(arrayList4, glTextureInfo2);
                                                            EGLDisplay eGLDisplay7 = this.eglDisplay;
                                                            if (eGLDisplay7 == null) {
                                                                throw new IllegalStateException(obj.toString());
                                                            }
                                                            String strEglQueryString = EGL14.eglQueryString(eGLDisplay7, 12373);
                                                            if (strEglQueryString == null) {
                                                                strEglQueryString = "";
                                                            }
                                                            try {
                                                                if (Build.VERSION.SDK_INT >= 33) {
                                                                    arrayList10 = null;
                                                                    syncFenceWrapper = null;
                                                                    try {
                                                                        if (StringsKt.contains$default((CharSequence) strEglQueryString, (CharSequence) "EGL_ANDROID_native_fence_sync", false, 2, (Object) null)) {
                                                                            EGLSync eGLSyncEglCreateSync = EGL15.eglCreateSync(eGLDisplay7, 12612, new long[]{12344}, 0);
                                                                            GlUtil.checkEglException("eglCreateSync failed");
                                                                            if (!Intrinsics.areEqual(eGLSyncEglCreateSync, EGL15.EGL_NO_SYNC)) {
                                                                                try {
                                                                                    SyncFence syncFenceEglDupNativeFenceFDANDROID = EGLExt.eglDupNativeFenceFDANDROID(eGLDisplay7, eGLSyncEglCreateSync);
                                                                                    Intrinsics.checkNotNullExpressionValue(syncFenceEglDupNativeFenceFDANDROID, "eglDupNativeFenceFDANDROID(...)");
                                                                                    GlUtil.checkEglException("eglDupNativeFenceFDANDROID failed");
                                                                                    if (!syncFenceEglDupNativeFenceFDANDROID.isValid()) {
                                                                                        try {
                                                                                            GLES20.glFlush();
                                                                                            syncFenceEglDupNativeFenceFDANDROID = EGLExt.eglDupNativeFenceFDANDROID(eGLDisplay7, eGLSyncEglCreateSync);
                                                                                            Intrinsics.checkNotNullExpressionValue(syncFenceEglDupNativeFenceFDANDROID, "eglDupNativeFenceFDANDROID(...)");
                                                                                            GlUtil.checkEglException("eglDupNativeFenceFDANDROID failed after glFlush");
                                                                                        } catch (Throwable th5) {
                                                                                            th = th5;
                                                                                        }
                                                                                    }
                                                                                    if (syncFenceEglDupNativeFenceFDANDROID.isValid()) {
                                                                                        SyncFenceWrapper syncFenceWrapperOf = SyncFenceWrapper.of(syncFenceEglDupNativeFenceFDANDROID);
                                                                                        try {
                                                                                            int size2 = inputAsyncFrames.size();
                                                                                            int i8 = 0;
                                                                                            arrayList9 = arrayList9;
                                                                                            while (i8 < size2) {
                                                                                                SyncFence syncFenceEglDupNativeFenceFDANDROID2 = EGLExt.eglDupNativeFenceFDANDROID(eGLDisplay7, eGLSyncEglCreateSync);
                                                                                                Intrinsics.checkNotNullExpressionValue(syncFenceEglDupNativeFenceFDANDROID2, "eglDupNativeFenceFDANDROID(...)");
                                                                                                GlUtil.checkEglException("eglDupNativeFenceFDANDROID failed for input frame");
                                                                                                if (!syncFenceEglDupNativeFenceFDANDROID2.isValid()) {
                                                                                                    throw new IllegalStateException("Check failed.");
                                                                                                }
                                                                                                ArrayList arrayList12 = arrayList9;
                                                                                                try {
                                                                                                    arrayList12.add(SyncFenceWrapper.of(syncFenceEglDupNativeFenceFDANDROID2));
                                                                                                    i8++;
                                                                                                    arrayList9 = arrayList12;
                                                                                                } catch (Throwable th6) {
                                                                                                    th = th6;
                                                                                                }
                                                                                                th = th6;
                                                                                                EGL15.eglDestroySync(eGLDisplay7, eGLSyncEglCreateSync);
                                                                                                GlUtil.checkEglException("eglDestroySync failed");
                                                                                                throw th;
                                                                                            }
                                                                                            syncFenceWrapper2 = syncFenceWrapperOf;
                                                                                            arrayList2 = arrayList9;
                                                                                        } catch (Throwable th7) {
                                                                                            th = th7;
                                                                                        }
                                                                                    } else {
                                                                                        syncFenceWrapper2 = null;
                                                                                        arrayList2 = arrayList9;
                                                                                    }
                                                                                    arrayList = arrayList2;
                                                                                    EGL15.eglDestroySync(eGLDisplay7, eGLSyncEglCreateSync);
                                                                                    GlUtil.checkEglException("eglDestroySync failed");
                                                                                } catch (Throwable th8) {
                                                                                    th = th8;
                                                                                }
                                                                            }
                                                                            if (syncFenceWrapper2 == null) {
                                                                                GLES20.glFinish();
                                                                            }
                                                                            ProcessedFrameResult processedFrameResult = new ProcessedFrameResult(syncFenceWrapper2, arrayList);
                                                                            it4 = arrayList7.iterator();
                                                                            while (it4.hasNext()) {
                                                                                GlUtil.deleteFbo(((Number) it4.next()).intValue());
                                                                            }
                                                                            if (iCreateFboForTexture2 != 0) {
                                                                                GlUtil.deleteFbo(iCreateFboForTexture2);
                                                                            }
                                                                            if (i3 != 0) {
                                                                                GlUtil.deleteTexture(i3);
                                                                            }
                                                                            if (jNativeCreateEglImageFromHardwareBuffer != 0) {
                                                                                hardwareBufferJniWrapper4 = this.hardwareBufferJniWrapper;
                                                                                eGLDisplay4 = this.eglDisplay;
                                                                                if (eGLDisplay4 != null) {
                                                                                    throw new IllegalStateException(obj.toString());
                                                                                }
                                                                                if (!hardwareBufferJniWrapper4.nativeDestroyEGLImage(eGLDisplay4.getNativeHandle(), jNativeCreateEglImageFromHardwareBuffer)) {
                                                                                    throw new IllegalStateException("Check failed.");
                                                                                }
                                                                            }
                                                                            it5 = arrayList11.iterator();
                                                                            while (it5.hasNext()) {
                                                                                GlUtil.deleteTexture(((Number) it5.next()).intValue());
                                                                            }
                                                                            it6 = r19.iterator();
                                                                            while (it6.hasNext()) {
                                                                                jLongValue2 = ((Number) it6.next()).longValue();
                                                                                hardwareBufferJniWrapper3 = this.hardwareBufferJniWrapper;
                                                                                eGLDisplay3 = this.eglDisplay;
                                                                                if (eGLDisplay3 != null) {
                                                                                    throw new IllegalStateException(obj.toString());
                                                                                }
                                                                                if (hardwareBufferJniWrapper3.nativeDestroyEGLImage(eGLDisplay3.getNativeHandle(), jLongValue2)) {
                                                                                    throw new IllegalStateException("Check failed.");
                                                                                }
                                                                            }
                                                                            return processedFrameResult;
                                                                        }
                                                                    } catch (Exception e4) {
                                                                        e = e4;
                                                                        r18 = arrayList9;
                                                                    }
                                                                } else {
                                                                    syncFenceWrapper = null;
                                                                }
                                                                syncFenceWrapper2 = syncFenceWrapper;
                                                                arrayList = arrayList9;
                                                                if (syncFenceWrapper2 == null) {
                                                                    GLES20.glFinish();
                                                                }
                                                                ProcessedFrameResult processedFrameResult2 = new ProcessedFrameResult(syncFenceWrapper2, arrayList);
                                                                it4 = arrayList7.iterator();
                                                                while (it4.hasNext()) {
                                                                    GlUtil.deleteFbo(((Number) it4.next()).intValue());
                                                                }
                                                                if (iCreateFboForTexture2 != 0) {
                                                                    GlUtil.deleteFbo(iCreateFboForTexture2);
                                                                }
                                                                if (i3 != 0) {
                                                                    GlUtil.deleteTexture(i3);
                                                                }
                                                                if (jNativeCreateEglImageFromHardwareBuffer != 0) {
                                                                    hardwareBufferJniWrapper4 = this.hardwareBufferJniWrapper;
                                                                    eGLDisplay4 = this.eglDisplay;
                                                                    if (eGLDisplay4 != null) {
                                                                        throw new IllegalStateException(obj.toString());
                                                                    }
                                                                    if (!hardwareBufferJniWrapper4.nativeDestroyEGLImage(eGLDisplay4.getNativeHandle(), jNativeCreateEglImageFromHardwareBuffer)) {
                                                                        throw new IllegalStateException("Check failed.");
                                                                    }
                                                                }
                                                                it5 = arrayList11.iterator();
                                                                while (it5.hasNext()) {
                                                                    GlUtil.deleteTexture(((Number) it5.next()).intValue());
                                                                }
                                                                it6 = r19.iterator();
                                                                while (it6.hasNext()) {
                                                                    jLongValue2 = ((Number) it6.next()).longValue();
                                                                    hardwareBufferJniWrapper3 = this.hardwareBufferJniWrapper;
                                                                    eGLDisplay3 = this.eglDisplay;
                                                                    if (eGLDisplay3 != null) {
                                                                        throw new IllegalStateException(obj.toString());
                                                                    }
                                                                    if (hardwareBufferJniWrapper3.nativeDestroyEGLImage(eGLDisplay3.getNativeHandle(), jLongValue2)) {
                                                                        throw new IllegalStateException("Check failed.");
                                                                    }
                                                                }
                                                                return processedFrameResult2;
                                                            } catch (Exception e5) {
                                                                e = e5;
                                                            }
                                                        } catch (Exception e6) {
                                                            e = e6;
                                                        }
                                                    } catch (Throwable th9) {
                                                        th = th9;
                                                        i = i3;
                                                        r16 = iCreateFboForTexture2;
                                                        r6 = r19;
                                                        r8 = arrayList11;
                                                        it = arrayList7.iterator();
                                                        while (it.hasNext()) {
                                                            GlUtil.deleteFbo(((Number) it.next()).intValue());
                                                        }
                                                        if (r16 != 0) {
                                                            GlUtil.deleteFbo(r16);
                                                        }
                                                        if (i != 0) {
                                                            GlUtil.deleteTexture(i);
                                                        }
                                                        if (jNativeCreateEglImageFromHardwareBuffer != 0) {
                                                            hardwareBufferJniWrapper2 = this.hardwareBufferJniWrapper;
                                                            eGLDisplay2 = this.eglDisplay;
                                                            if (eGLDisplay2 != null) {
                                                                throw new IllegalStateException(obj.toString());
                                                            }
                                                            if (!hardwareBufferJniWrapper2.nativeDestroyEGLImage(eGLDisplay2.getNativeHandle(), jNativeCreateEglImageFromHardwareBuffer)) {
                                                                throw new IllegalStateException("Check failed.");
                                                            }
                                                        }
                                                        it2 = r8.iterator();
                                                        while (it2.hasNext()) {
                                                            GlUtil.deleteTexture(((Number) it2.next()).intValue());
                                                        }
                                                        it3 = r6.iterator();
                                                        while (it3.hasNext()) {
                                                            jLongValue = ((Number) it3.next()).longValue();
                                                            hardwareBufferJniWrapper = this.hardwareBufferJniWrapper;
                                                            eGLDisplay = this.eglDisplay;
                                                            if (eGLDisplay != null) {
                                                                throw new IllegalStateException(obj.toString());
                                                            }
                                                            if (hardwareBufferJniWrapper.nativeDestroyEGLImage(eGLDisplay.getNativeHandle(), jLongValue)) {
                                                                throw new IllegalStateException("Check failed.");
                                                            }
                                                        }
                                                        throw th;
                                                    }
                                                } catch (Exception e7) {
                                                    e = e7;
                                                    r18 = arrayList9;
                                                    arrayList10 = null;
                                                }
                                            } catch (Exception e8) {
                                                e = e8;
                                                i3 = iGenerateTexture2;
                                            } catch (Throwable th10) {
                                                th = th10;
                                                i3 = iGenerateTexture2;
                                            }
                                            r17 = arrayList10;
                                            i = i3;
                                            r11 = iCreateFboForTexture2;
                                            r7 = r19;
                                            obj2 = arrayList11;
                                            r14 = r18;
                                            r15 = r17;
                                            if (r15 != 0) {
                                                r15.close();
                                            }
                                            while (r4.hasNext()) {
                                                if (syncFenceWrapper3 != null) {
                                                    syncFenceWrapper3.close();
                                                }
                                            }
                                            throw e;
                                        }
                                        i2 = iGenerateTexture2;
                                        z3 = false;
                                        z4 = false;
                                        obj5 = null;
                                        try {
                                            throw new IllegalStateException("Check failed.");
                                        } catch (Exception e9) {
                                            e = e9;
                                        } catch (Throwable th11) {
                                            th = th11;
                                            r16 = z3;
                                            i = i2;
                                            r6 = r19;
                                            r8 = arrayList11;
                                            it = arrayList7.iterator();
                                            while (it.hasNext()) {
                                                GlUtil.deleteFbo(((Number) it.next()).intValue());
                                            }
                                            if (r16 != 0) {
                                                GlUtil.deleteFbo(r16);
                                            }
                                            if (i != 0) {
                                                GlUtil.deleteTexture(i);
                                            }
                                            if (jNativeCreateEglImageFromHardwareBuffer != 0) {
                                                hardwareBufferJniWrapper2 = this.hardwareBufferJniWrapper;
                                                eGLDisplay2 = this.eglDisplay;
                                                if (eGLDisplay2 != null) {
                                                    throw new IllegalStateException(obj.toString());
                                                }
                                                if (!hardwareBufferJniWrapper2.nativeDestroyEGLImage(eGLDisplay2.getNativeHandle(), jNativeCreateEglImageFromHardwareBuffer)) {
                                                    throw new IllegalStateException("Check failed.");
                                                }
                                            }
                                            it2 = r8.iterator();
                                            while (it2.hasNext()) {
                                                GlUtil.deleteTexture(((Number) it2.next()).intValue());
                                            }
                                            it3 = r6.iterator();
                                            while (it3.hasNext()) {
                                                jLongValue = ((Number) it3.next()).longValue();
                                                hardwareBufferJniWrapper = this.hardwareBufferJniWrapper;
                                                eGLDisplay = this.eglDisplay;
                                                if (eGLDisplay != null) {
                                                    throw new IllegalStateException(obj.toString());
                                                }
                                                if (hardwareBufferJniWrapper.nativeDestroyEGLImage(eGLDisplay.getNativeHandle(), jLongValue)) {
                                                    throw new IllegalStateException("Check failed.");
                                                }
                                            }
                                            throw th;
                                        }
                                    } catch (Exception e10) {
                                        e = e10;
                                        i2 = iGenerateTexture2;
                                        z4 = false;
                                        obj5 = null;
                                    } catch (Throwable th12) {
                                        th = th12;
                                        i2 = iGenerateTexture2;
                                        z3 = false;
                                    }
                                    r15 = obj5;
                                    i = i2;
                                    r7 = r19;
                                    obj2 = arrayList11;
                                    r11 = z4;
                                    r14 = arrayList9;
                                } catch (Exception e11) {
                                    e = e11;
                                    z2 = false;
                                    obj4 = null;
                                    i = z2 ? 1 : 0;
                                    r15 = obj4;
                                    r7 = r19;
                                    obj2 = arrayList11;
                                    r11 = z2;
                                    r14 = arrayList9;
                                } catch (Throwable th13) {
                                    th = th13;
                                    z = false;
                                    boolean z7 = z;
                                    i = z7 ? 1 : 0;
                                    r6 = r19;
                                    r8 = arrayList11;
                                    r16 = z7;
                                }
                                if (r15 != 0) {
                                    r15.close();
                                }
                                while (r4.hasNext()) {
                                    if (syncFenceWrapper3 != null) {
                                        syncFenceWrapper3.close();
                                    }
                                }
                                throw e;
                                it = arrayList7.iterator();
                                while (it.hasNext()) {
                                    GlUtil.deleteFbo(((Number) it.next()).intValue());
                                }
                                if (r16 != 0) {
                                    GlUtil.deleteFbo(r16);
                                }
                                if (i != 0) {
                                    GlUtil.deleteTexture(i);
                                }
                                if (jNativeCreateEglImageFromHardwareBuffer != 0) {
                                    hardwareBufferJniWrapper2 = this.hardwareBufferJniWrapper;
                                    eGLDisplay2 = this.eglDisplay;
                                    if (eGLDisplay2 != null) {
                                        throw new IllegalStateException(obj.toString());
                                    }
                                    if (!hardwareBufferJniWrapper2.nativeDestroyEGLImage(eGLDisplay2.getNativeHandle(), jNativeCreateEglImageFromHardwareBuffer)) {
                                        throw new IllegalStateException("Check failed.");
                                    }
                                }
                                it2 = r8.iterator();
                                while (it2.hasNext()) {
                                    GlUtil.deleteTexture(((Number) it2.next()).intValue());
                                }
                                it3 = r6.iterator();
                                while (it3.hasNext()) {
                                    jLongValue = ((Number) it3.next()).longValue();
                                    hardwareBufferJniWrapper = this.hardwareBufferJniWrapper;
                                    eGLDisplay = this.eglDisplay;
                                    if (eGLDisplay != null) {
                                        throw new IllegalStateException(obj.toString());
                                    }
                                    if (hardwareBufferJniWrapper.nativeDestroyEGLImage(eGLDisplay.getNativeHandle(), jLongValue)) {
                                        throw new IllegalStateException("Check failed.");
                                    }
                                }
                                throw th;
                            } catch (Exception e12) {
                                e = e12;
                                r9 = r19;
                                obj3 = arrayList11;
                                arrayList8 = arrayList9;
                                r12 = r9;
                                obj6 = obj3;
                                arrayList5 = 0;
                                arrayList6 = null;
                                i = arrayList5 == true ? 1 : 0;
                                r15 = arrayList6;
                                jNativeCreateEglImageFromHardwareBuffer = 0;
                                r7 = r12;
                                obj2 = obj6;
                                r11 = arrayList5;
                                r14 = arrayList8;
                            } catch (Throwable th14) {
                                th = th14;
                                r12 = r19;
                                obj6 = arrayList11;
                                arrayList5 = 0;
                                ?? r110 = arrayList5;
                                i = r110 == true ? 1 : 0;
                                jNativeCreateEglImageFromHardwareBuffer = 0;
                                r6 = r12;
                                r8 = obj6;
                                r16 = r110;
                            }
                        } catch (Exception e13) {
                            e = e13;
                            r9 = arrayList5;
                            obj3 = arrayList6;
                        }
                    } catch (Exception e14) {
                        e = e14;
                        r12 = arrayList5;
                        obj6 = arrayList6;
                        arrayList8 = arrayList8;
                    }
                } catch (Throwable th15) {
                    th = th15;
                    r12 = arrayList5;
                    obj6 = arrayList6;
                    arrayList5 = 0;
                    ?? r111 = arrayList5;
                    i = r111 == true ? 1 : 0;
                    jNativeCreateEglImageFromHardwareBuffer = 0;
                    r6 = r12;
                    r8 = obj6;
                    r16 = r111;
                    it = arrayList7.iterator();
                    while (it.hasNext()) {
                        GlUtil.deleteFbo(((Number) it.next()).intValue());
                    }
                    if (r16 != 0) {
                        GlUtil.deleteFbo(r16);
                    }
                    if (i != 0) {
                        GlUtil.deleteTexture(i);
                    }
                    if (jNativeCreateEglImageFromHardwareBuffer != 0) {
                        hardwareBufferJniWrapper2 = this.hardwareBufferJniWrapper;
                        eGLDisplay2 = this.eglDisplay;
                        if (eGLDisplay2 != null) {
                            throw new IllegalStateException(obj.toString());
                        }
                        if (!hardwareBufferJniWrapper2.nativeDestroyEGLImage(eGLDisplay2.getNativeHandle(), jNativeCreateEglImageFromHardwareBuffer)) {
                            throw new IllegalStateException("Check failed.");
                        }
                    }
                    it2 = r8.iterator();
                    while (it2.hasNext()) {
                        GlUtil.deleteTexture(((Number) it2.next()).intValue());
                    }
                    it3 = r6.iterator();
                    while (it3.hasNext()) {
                        jLongValue = ((Number) it3.next()).longValue();
                        hardwareBufferJniWrapper = this.hardwareBufferJniWrapper;
                        eGLDisplay = this.eglDisplay;
                        if (eGLDisplay != null) {
                            throw new IllegalStateException(obj.toString());
                        }
                        if (hardwareBufferJniWrapper.nativeDestroyEGLImage(eGLDisplay.getNativeHandle(), jLongValue)) {
                            throw new IllegalStateException("Check failed.");
                        }
                    }
                    throw th;
                }
            } catch (Exception e15) {
                e = e15;
                i = arrayList5 == true ? 1 : 0;
                r15 = arrayList6;
                jNativeCreateEglImageFromHardwareBuffer = 0;
                r7 = r12;
                obj2 = obj6;
                r11 = arrayList5;
                r14 = arrayList8;
            } catch (Throwable th16) {
                th = th16;
                ?? r112 = arrayList5;
                i = r112 == true ? 1 : 0;
                jNativeCreateEglImageFromHardwareBuffer = 0;
                r6 = r12;
                r8 = obj6;
                r16 = r112;
            }
        } catch (Exception e16) {
            e = e16;
            obj = "Required value was null.";
        } catch (Throwable th17) {
            th = th17;
            obj = "Required value was null.";
        }
        r12 = arrayList5;
        obj6 = arrayList6;
        arrayList8 = arrayList8;
        arrayList5 = 0;
        arrayList6 = null;
        i = arrayList5 == true ? 1 : 0;
        r15 = arrayList6;
        jNativeCreateEglImageFromHardwareBuffer = 0;
        r7 = r12;
        obj2 = obj6;
        r11 = arrayList5;
        r14 = arrayList8;
        if (r15 != 0) {
            r15.close();
        }
        while (r4.hasNext()) {
            if (syncFenceWrapper3 != null) {
                syncFenceWrapper3.close();
            }
        }
        throw e;
    }

    private final void waitAndClose(SyncFenceWrapper fence) {
        if (fence == null) {
            return;
        }
        try {
            if (!fence.await(FENCE_TIMEOUT)) {
                throw new IllegalStateException("Fence timeout".toString());
            }
            fence.close();
        } catch (Throwable th) {
            fence.close();
            throw th;
        }
    }

    private final void maybeTriggerWakeup() {
        boolean z;
        synchronized (this.lock) {
            z = this.needsWakeup;
            this.needsWakeup = false;
            Unit unit = Unit.INSTANCE;
        }
        if (z) {
            this.listenerExecutor.execute(new Runnable() { // from class: androidx.media3.effect.SimpleGlFrameProcessor$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    SimpleGlFrameProcessor.maybeTriggerWakeup$lambda$15(this.f$0);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void maybeTriggerWakeup$lambda$15(SimpleGlFrameProcessor simpleGlFrameProcessor) {
        simpleGlFrameProcessor.listener.onWakeup();
    }

    /* JADX INFO: compiled from: SimpleGlFrameProcessor.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B!\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u000e\u0010\u0004\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00030\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\u000b\u0010\f\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0011\u0010\r\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00030\u0005HÆ\u0003J'\u0010\u000e\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0010\b\u0002\u0010\u0004\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00030\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0019\u0010\u0004\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00030\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0016"}, d2 = {"Landroidx/media3/effect/SimpleGlFrameProcessor$ProcessedFrameResult;", "", "drawCompleteFence", "Landroidx/media3/common/video/SyncFenceWrapper;", "readCompleteFences", "", "<init>", "(Landroidx/media3/common/video/SyncFenceWrapper;Ljava/util/List;)V", "getDrawCompleteFence", "()Landroidx/media3/common/video/SyncFenceWrapper;", "getReadCompleteFences", "()Ljava/util/List;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "", "lib-effect"}, k = 1, mv = {2, 2, 0}, xi = 48)
    private static final /* data */ class ProcessedFrameResult {
        private final SyncFenceWrapper drawCompleteFence;
        private final List<SyncFenceWrapper> readCompleteFences;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ ProcessedFrameResult copy$default(ProcessedFrameResult processedFrameResult, SyncFenceWrapper syncFenceWrapper, List list, int i, Object obj) {
            if ((i & 1) != 0) {
                syncFenceWrapper = processedFrameResult.drawCompleteFence;
            }
            if ((i & 2) != 0) {
                list = processedFrameResult.readCompleteFences;
            }
            return processedFrameResult.copy(syncFenceWrapper, list);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final SyncFenceWrapper getDrawCompleteFence() {
            return this.drawCompleteFence;
        }

        public final List<SyncFenceWrapper> component2() {
            return this.readCompleteFences;
        }

        public final ProcessedFrameResult copy(SyncFenceWrapper drawCompleteFence, List<SyncFenceWrapper> readCompleteFences) {
            Intrinsics.checkNotNullParameter(readCompleteFences, "readCompleteFences");
            return new ProcessedFrameResult(drawCompleteFence, readCompleteFences);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ProcessedFrameResult)) {
                return false;
            }
            ProcessedFrameResult processedFrameResult = (ProcessedFrameResult) other;
            return Intrinsics.areEqual(this.drawCompleteFence, processedFrameResult.drawCompleteFence) && Intrinsics.areEqual(this.readCompleteFences, processedFrameResult.readCompleteFences);
        }

        public int hashCode() {
            SyncFenceWrapper syncFenceWrapper = this.drawCompleteFence;
            return ((syncFenceWrapper == null ? 0 : syncFenceWrapper.hashCode()) * 31) + this.readCompleteFences.hashCode();
        }

        public String toString() {
            return "ProcessedFrameResult(drawCompleteFence=" + this.drawCompleteFence + ", readCompleteFences=" + this.readCompleteFences + ')';
        }

        public ProcessedFrameResult(SyncFenceWrapper syncFenceWrapper, List<SyncFenceWrapper> readCompleteFences) {
            Intrinsics.checkNotNullParameter(readCompleteFences, "readCompleteFences");
            this.drawCompleteFence = syncFenceWrapper;
            this.readCompleteFences = readCompleteFences;
        }

        public final SyncFenceWrapper getDrawCompleteFence() {
            return this.drawCompleteFence;
        }

        public final List<SyncFenceWrapper> getReadCompleteFences() {
            return this.readCompleteFences;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: SimpleGlFrameProcessor.kt */
    @Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0082\u0004\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016¨\u0006\b"}, d2 = {"Landroidx/media3/effect/SimpleGlFrameProcessor$InternalExecutor;", "Ljava/util/concurrent/Executor;", "<init>", "(Landroidx/media3/effect/SimpleGlFrameProcessor;)V", "execute", "", "runnable", "Ljava/lang/Runnable;", "lib-effect"}, k = 1, mv = {2, 2, 0}, xi = 48)
    final class InternalExecutor implements Executor {
        public InternalExecutor() {
        }

        @Override // java.util.concurrent.Executor
        public void execute(Runnable runnable) {
            Intrinsics.checkNotNullParameter(runnable, "runnable");
            try {
                ListenableFuture<?> listenableFutureSubmit = SimpleGlFrameProcessor.this.glExecutorService.submit(runnable);
                final SimpleGlFrameProcessor simpleGlFrameProcessor = SimpleGlFrameProcessor.this;
                Futures.addCallback(listenableFutureSubmit, new FutureCallback<Object>() { // from class: androidx.media3.effect.SimpleGlFrameProcessor$InternalExecutor$execute$1
                    @Override // com.google.common.util.concurrent.FutureCallback
                    public void onSuccess(Object result) {
                    }

                    @Override // com.google.common.util.concurrent.FutureCallback
                    public void onFailure(Throwable t) {
                        Intrinsics.checkNotNullParameter(t, "t");
                        simpleGlFrameProcessor.listener.onError(new VideoFrameProcessingException(t));
                    }
                }, SimpleGlFrameProcessor.this.listenerExecutor);
            } catch (RejectedExecutionException e) {
                Executor executor = SimpleGlFrameProcessor.this.listenerExecutor;
                final SimpleGlFrameProcessor simpleGlFrameProcessor2 = SimpleGlFrameProcessor.this;
                executor.execute(new Runnable() { // from class: androidx.media3.effect.SimpleGlFrameProcessor$InternalExecutor$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        SimpleGlFrameProcessor.InternalExecutor.execute$lambda$0(simpleGlFrameProcessor2, e);
                    }
                });
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final void execute$lambda$0(SimpleGlFrameProcessor simpleGlFrameProcessor, RejectedExecutionException rejectedExecutionException) {
            simpleGlFrameProcessor.listener.onError(new VideoFrameProcessingException(rejectedExecutionException));
        }
    }
}
