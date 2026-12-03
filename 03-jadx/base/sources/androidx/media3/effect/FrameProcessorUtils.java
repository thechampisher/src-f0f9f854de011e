package androidx.media3.effect;

import android.hardware.HardwareBuffer;
import android.hardware.SyncFence;
import android.opengl.EGL14;
import android.opengl.EGL15;
import android.opengl.EGLDisplay;
import android.opengl.EGLExt;
import android.opengl.EGLSync;
import android.opengl.GLES20;
import android.os.Build;
import androidx.media3.common.GlObjectsProvider;
import androidx.media3.common.VideoFrameProcessingException;
import androidx.media3.common.util.Consumer;
import androidx.media3.common.util.GlUtil;
import androidx.media3.common.util.Log;
import androidx.media3.common.util.ThrowingRunnable;
import androidx.media3.common.video.AsyncFrame;
import androidx.media3.common.video.SyncFenceWrapper;
import com.google.common.base.Preconditions;
import com.google.common.collect.ImmutableList;
import com.google.common.util.concurrent.FutureCallback;
import com.google.common.util.concurrent.Futures;
import com.google.common.util.concurrent.ListeningExecutorService;
import com.google.common.util.concurrent.MoreExecutors;
import j$.time.Duration;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes6.dex */
final class FrameProcessorUtils {
    private static final Duration FENCE_TIMEOUT_DURATION = Duration.ofMillis(500);
    private static final String TAG = "FrameProcessorUtils";
    private static final long TIMEOUT_MS = 500;

    public static final class EglImageTextureWrapper {
        final long eglImage;
        final int fboId;
        final int outputTexId;
        final int texId;

        EglImageTextureWrapper(long j, int i, int i2) {
            this(j, i, i2, i);
        }

        private EglImageTextureWrapper(long j, int i, int i2, int i3) {
            this.eglImage = j;
            this.texId = i;
            this.fboId = i2;
            this.outputTexId = i3;
        }

        public EglImageTextureWrapper withOutputTexId(int i) {
            return new EglImageTextureWrapper(this.eglImage, this.texId, this.fboId, i);
        }
    }

    public static void setupOpenGl(GlObjectsProvider glObjectsProvider) throws GlUtil.GlException {
        EGLDisplay defaultEglDisplay = GlUtil.getDefaultEglDisplay();
        glObjectsProvider.createFocusedPlaceholderEglSurface(glObjectsProvider.createEglContext(defaultEglDisplay, 2, GlUtil.EGL_CONFIG_ATTRIBUTES_RGBA_8888), defaultEglDisplay);
    }

    public static void releaseOpenGl(GlObjectsProvider glObjectsProvider) throws GlUtil.GlException {
        glObjectsProvider.release(GlUtil.getDefaultEglDisplay());
    }

    public static void shutdownGlExecutorService(ExecutorService executorService) {
        executorService.shutdown();
        try {
            if (executorService.awaitTermination(500L, TimeUnit.MILLISECONDS)) {
                return;
            }
            Log.e(TAG, "Failed to shut down GL Executor");
        } catch (InterruptedException unused) {
            Thread.currentThread().interrupt();
        }
    }

    public static EglImageTextureWrapper createAndBindEglImage(EGLDisplay eGLDisplay, HardwareBuffer hardwareBuffer, HardwareBufferJniWrapper hardwareBufferJniWrapper, int i, boolean z) throws GlUtil.GlException {
        int iCreateFboForTexture;
        long nativeHandle = eGLDisplay.getNativeHandle();
        long jNativeCreateEglImageFromHardwareBuffer = hardwareBufferJniWrapper.nativeCreateEglImageFromHardwareBuffer(nativeHandle, hardwareBuffer);
        if (jNativeCreateEglImageFromHardwareBuffer == 0) {
            throw new GlUtil.GlException("Failed to create EGLImage from HardwareBuffer");
        }
        int iGenerateTexture = GlUtil.generateTexture();
        GlUtil.checkGlError();
        GLES20.glBindTexture(i, iGenerateTexture);
        if (!hardwareBufferJniWrapper.nativeBindEGLImage(i, jNativeCreateEglImageFromHardwareBuffer)) {
            hardwareBufferJniWrapper.nativeDestroyEGLImage(nativeHandle, jNativeCreateEglImageFromHardwareBuffer);
            GlUtil.deleteTexture(iGenerateTexture);
            throw new GlUtil.GlException("Failed to bind EGLImage to texture");
        }
        if (z) {
            iCreateFboForTexture = GlUtil.createFboForTexture(iGenerateTexture);
            GlUtil.focusFramebufferUsingCurrentContext(iCreateFboForTexture, hardwareBuffer.getWidth(), hardwareBuffer.getHeight());
        } else {
            iCreateFboForTexture = -1;
        }
        return new EglImageTextureWrapper(jNativeCreateEglImageFromHardwareBuffer, iGenerateTexture, iCreateFboForTexture);
    }

    public static void releaseEglImageTexture(EglImageTextureWrapper eglImageTextureWrapper, HardwareBufferJniWrapper hardwareBufferJniWrapper) throws GlUtil.GlException {
        long nativeHandle = GlUtil.getDefaultEglDisplay().getNativeHandle();
        if (eglImageTextureWrapper.fboId != -1) {
            GlUtil.deleteFbo(eglImageTextureWrapper.fboId);
        }
        if (eglImageTextureWrapper.outputTexId != eglImageTextureWrapper.texId) {
            GlUtil.deleteTexture(eglImageTextureWrapper.outputTexId);
        }
        GlUtil.deleteTexture(eglImageTextureWrapper.texId);
        hardwareBufferJniWrapper.nativeDestroyEGLImage(nativeHandle, eglImageTextureWrapper.eglImage);
    }

    public static ImmutableList<SyncFenceWrapper> generateSyncFences(int i) throws GlUtil.GlException {
        EGLDisplay defaultEglDisplay = GlUtil.getDefaultEglDisplay();
        String strEglQueryString = EGL14.eglQueryString(defaultEglDisplay, 12373);
        if (Build.VERSION.SDK_INT < 33 || !strEglQueryString.contains("EGL_ANDROID_native_fence_sync")) {
            return ImmutableList.of();
        }
        EGLSync eGLSync = EGL15.EGL_NO_SYNC;
        ImmutableList.Builder builder = new ImmutableList.Builder();
        try {
            EGLSync eGLSyncEglCreateSync = EGL15.eglCreateSync(defaultEglDisplay, 12612, new long[]{12344}, 0);
            GlUtil.checkEglException("eglCreateSync failed");
            if (eGLSyncEglCreateSync == EGL15.EGL_NO_SYNC) {
                ImmutableList<SyncFenceWrapper> immutableListOf = ImmutableList.of();
                EGL15.eglDestroySync(defaultEglDisplay, eGLSyncEglCreateSync);
                GlUtil.checkEglException("eglDestroySync failed");
                return immutableListOf;
            }
            SyncFence syncFenceEglDupNativeFenceFDANDROID = EGLExt.eglDupNativeFenceFDANDROID(defaultEglDisplay, eGLSyncEglCreateSync);
            GlUtil.checkEglException("eglDupNativeFenceFDANDROID failed");
            if (!syncFenceEglDupNativeFenceFDANDROID.isValid()) {
                GLES20.glFlush();
                syncFenceEglDupNativeFenceFDANDROID = EGLExt.eglDupNativeFenceFDANDROID(defaultEglDisplay, eGLSyncEglCreateSync);
                GlUtil.checkEglException("eglDupNativeFenceFDANDROID failed after glFlush");
            }
            if (!syncFenceEglDupNativeFenceFDANDROID.isValid()) {
                ImmutableList<SyncFenceWrapper> immutableListOf2 = ImmutableList.of();
                EGL15.eglDestroySync(defaultEglDisplay, eGLSyncEglCreateSync);
                GlUtil.checkEglException("eglDestroySync failed");
                return immutableListOf2;
            }
            builder.add(SyncFenceWrapper.of(syncFenceEglDupNativeFenceFDANDROID));
            for (int i2 = 0; i2 < i - 1; i2++) {
                SyncFence syncFenceEglDupNativeFenceFDANDROID2 = EGLExt.eglDupNativeFenceFDANDROID(defaultEglDisplay, eGLSyncEglCreateSync);
                GlUtil.checkEglException("eglDupNativeFenceFDANDROID failed for input frame");
                Preconditions.checkState(syncFenceEglDupNativeFenceFDANDROID2.isValid());
                builder.add(SyncFenceWrapper.of(syncFenceEglDupNativeFenceFDANDROID2));
            }
            EGL15.eglDestroySync(defaultEglDisplay, eGLSyncEglCreateSync);
            GlUtil.checkEglException("eglDestroySync failed");
            return builder.build();
        } catch (Throwable th) {
            EGL15.eglDestroySync(defaultEglDisplay, eGLSync);
            GlUtil.checkEglException("eglDestroySync failed");
            throw th;
        }
    }

    public static boolean waitAndCloseFence(AsyncFrame asyncFrame) {
        SyncFenceWrapper syncFenceWrapper = asyncFrame.acquireFence;
        if (syncFenceWrapper == null) {
            return true;
        }
        boolean zAwait = syncFenceWrapper.await(FENCE_TIMEOUT_DURATION);
        syncFenceWrapper.close();
        return zAwait;
    }

    public static void submitToGlExecutor(Callable<Void> callable, ListeningExecutorService listeningExecutorService, final Consumer<VideoFrameProcessingException> consumer) {
        Futures.addCallback(listeningExecutorService.submit((Callable) callable), new FutureCallback<Object>() { // from class: androidx.media3.effect.FrameProcessorUtils.1
            @Override // com.google.common.util.concurrent.FutureCallback
            public void onSuccess(Object obj) {
            }

            @Override // com.google.common.util.concurrent.FutureCallback
            public void onFailure(Throwable th) {
                consumer.accept(VideoFrameProcessingException.from(new RuntimeException(th)));
            }
        }, MoreExecutors.directExecutor());
    }

    public static void runAllAndAccumulateExceptions(ThrowingRunnable<?>... throwingRunnableArr) throws VideoFrameProcessingException {
        VideoFrameProcessingException videoFrameProcessingExceptionRunAllAndAccumulateExceptionInternal = runAllAndAccumulateExceptionInternal(throwingRunnableArr);
        if (videoFrameProcessingExceptionRunAllAndAccumulateExceptionInternal != null) {
            throw videoFrameProcessingExceptionRunAllAndAccumulateExceptionInternal;
        }
    }

    public static void runAllAndAccumulateExceptions(Consumer<VideoFrameProcessingException> consumer, ThrowingRunnable<?>... throwingRunnableArr) {
        VideoFrameProcessingException videoFrameProcessingExceptionRunAllAndAccumulateExceptionInternal = runAllAndAccumulateExceptionInternal(throwingRunnableArr);
        if (videoFrameProcessingExceptionRunAllAndAccumulateExceptionInternal != null) {
            consumer.accept(videoFrameProcessingExceptionRunAllAndAccumulateExceptionInternal);
        }
    }

    private static VideoFrameProcessingException runAllAndAccumulateExceptionInternal(ThrowingRunnable<?>... throwingRunnableArr) {
        VideoFrameProcessingException videoFrameProcessingException = null;
        for (ThrowingRunnable<?> throwingRunnable : throwingRunnableArr) {
            if (throwingRunnable != null) {
                try {
                    throwingRunnable.run();
                } catch (Exception e) {
                    VideoFrameProcessingException videoFrameProcessingExceptionFrom = VideoFrameProcessingException.from(e);
                    if (videoFrameProcessingException == null) {
                        videoFrameProcessingException = videoFrameProcessingExceptionFrom;
                    } else {
                        videoFrameProcessingException.addSuppressed(videoFrameProcessingExceptionFrom);
                    }
                }
            }
        }
        return videoFrameProcessingException;
    }

    private FrameProcessorUtils() {
    }
}
