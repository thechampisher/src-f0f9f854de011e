package androidx.media3.effect;

import android.content.Context;
import android.hardware.HardwareBuffer;
import android.opengl.EGLDisplay;
import android.opengl.GLES20;
import androidx.media3.common.ColorInfo;
import androidx.media3.common.Format;
import androidx.media3.common.GlTextureInfo;
import androidx.media3.common.VideoFrameProcessingException;
import androidx.media3.common.util.Consumer;
import androidx.media3.common.util.GlUtil;
import androidx.media3.common.util.Log;
import androidx.media3.common.video.FrameProcessor;
import androidx.media3.common.video.SyncFenceWrapper;
import com.google.common.base.Preconditions;
import com.google.common.collect.Iterables;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes6.dex */
final class HardwareBufferToGlTextureConverter implements DefaultGlFrameProcessor.HardwareBufferConverter {
    private static final String TAG = "HB2GLConverter";
    private final Context context;
    private EGLDisplay eglDisplay;
    private final Consumer<VideoFrameProcessingException> errorConsumer;
    private GlTextureCopier glTextureCopier;
    private final HardwareBufferJniWrapper hardwareBufferJniWrapper;
    private final ColorInfo outputColorInfo;
    private final Map<androidx.media3.common.video.HardwareBufferFrame, FrameProcessorUtils.EglImageTextureWrapper> activeEglImageTextureWrappers = new HashMap();
    private final float[] textureTransformMatrix = new float[16];

    HardwareBufferToGlTextureConverter(Context context, HardwareBufferJniWrapper hardwareBufferJniWrapper, ColorInfo colorInfo, Consumer<VideoFrameProcessingException> consumer) {
        this.context = context;
        this.hardwareBufferJniWrapper = hardwareBufferJniWrapper;
        this.outputColorInfo = colorInfo;
        this.errorConsumer = consumer;
    }

    /* JADX WARN: Code duplicated, block: B:74:0x010f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:76:0x0120 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // androidx.media3.effect.DefaultGlFrameProcessor.HardwareBufferConverter
    public GlTextureFrame convert(final androidx.media3.common.video.HardwareBufferFrame hardwareBufferFrame, Executor executor, final Executor executor2, final FrameProcessor.Listener listener) throws VideoFrameProcessingException {
        Exception exc;
        int i;
        HardwareBuffer hardwareBufferM9527m = GainmapUtil$$ExternalSyntheticApiModelOutline0.m9527m(Preconditions.checkNotNull(hardwareBufferFrame.getHardwareBuffer()));
        boolean z = true;
        boolean z2 = hardwareBufferM9527m.getFormat() != 1;
        Format format = hardwareBufferFrame.getFormat();
        if (format.rotationDegrees != 90 && format.rotationDegrees != 270) {
            z = false;
        }
        int i2 = z ? format.height : format.width;
        int i3 = z ? format.width : format.height;
        FrameProcessorUtils.EglImageTextureWrapper eglImageTextureWrapper = null;
        try {
            if (this.eglDisplay == null) {
                this.eglDisplay = GlUtil.getDefaultEglDisplay();
            }
            FrameProcessorUtils.EglImageTextureWrapper eglImageTextureWrapperCreateAndBindEglImage = FrameProcessorUtils.createAndBindEglImage(this.eglDisplay, hardwareBufferM9527m, this.hardwareBufferJniWrapper, z2 ? 36197 : 3553, false);
            try {
                int i4 = eglImageTextureWrapperCreateAndBindEglImage.texId;
                ColorInfo colorInfo = format.colorInfo != null ? format.colorInfo : ColorInfo.SDR_BT709_LIMITED;
                GlTextureCopier glTextureCopier = this.glTextureCopier;
                if (glTextureCopier == null) {
                    glTextureCopier = new GlTextureCopier(this.context);
                    this.glTextureCopier = glTextureCopier;
                }
                GlTextureCopier glTextureCopier2 = glTextureCopier;
                int iCreateTexture = GlUtil.createTexture(i2, i3, ColorInfo.isTransferHdr(this.outputColorInfo));
                try {
                    MatrixUtils.populateTransformationMatrix(this.textureTransformMatrix, hardwareBufferM9527m.getWidth(), hardwareBufferM9527m.getHeight(), i2, i3, format.rotationDegrees);
                    i = iCreateTexture;
                    try {
                        glTextureCopier2.copyTexture(i4, i, i2, i3, colorInfo, this.outputColorInfo, this.textureTransformMatrix, z2);
                        this.activeEglImageTextureWrappers.put(hardwareBufferFrame, eglImageTextureWrapperCreateAndBindEglImage.withOutputTexId(i));
                        return new GlTextureFrame.Builder(new GlTextureInfo(i, -1, -1, i2, i3), executor, new Consumer() { // from class: androidx.media3.effect.HardwareBufferToGlTextureConverter$$ExternalSyntheticLambda0
                            @Override // androidx.media3.common.util.Consumer
                            public final void accept(Object obj) {
                                this.f$0.m9555x6d4ba74e(hardwareBufferFrame, executor2, listener, (GlTextureInfo) obj);
                            }
                        }).setPresentationTimeUs(hardwareBufferFrame.getContentTimeUs()).setFormat(hardwareBufferFrame.getFormat().buildUpon().setWidth(i2).setHeight(i3).setRotationDegrees(0).build()).setMetadata(hardwareBufferFrame.getMetadata()).build();
                    } catch (VideoFrameProcessingException e) {
                        e = e;
                        exc = e;
                        eglImageTextureWrapper = eglImageTextureWrapperCreateAndBindEglImage;
                        if (eglImageTextureWrapper != null) {
                            try {
                                FrameProcessorUtils.releaseEglImageTexture(eglImageTextureWrapper, this.hardwareBufferJniWrapper);
                            } catch (GlUtil.GlException e2) {
                                Log.w(TAG, "Failed to release EGLImage during error recovery", e2);
                                exc.addSuppressed(e2);
                            }
                        }
                        if (i != -1) {
                            try {
                                GlUtil.deleteTexture(i);
                            } catch (GlUtil.GlException e3) {
                                Log.w(TAG, "Failed to delete internal texture during error recovery", e3);
                                exc.addSuppressed(e3);
                            }
                        }
                        throw VideoFrameProcessingException.from(exc);
                    } catch (GlUtil.GlException e4) {
                        e = e4;
                        exc = e;
                        eglImageTextureWrapper = eglImageTextureWrapperCreateAndBindEglImage;
                        if (eglImageTextureWrapper != null) {
                            FrameProcessorUtils.releaseEglImageTexture(eglImageTextureWrapper, this.hardwareBufferJniWrapper);
                        }
                        if (i != -1) {
                            GlUtil.deleteTexture(i);
                        }
                        throw VideoFrameProcessingException.from(exc);
                    }
                } catch (VideoFrameProcessingException | GlUtil.GlException e5) {
                    e = e5;
                    i = iCreateTexture;
                }
            } catch (VideoFrameProcessingException | GlUtil.GlException e6) {
                exc = e6;
                i = -1;
            }
        } catch (VideoFrameProcessingException | GlUtil.GlException e7) {
            exc = e7;
            i = -1;
        }
    }

    /* JADX INFO: renamed from: lambda$convert$1$androidx-media3-effect-HardwareBufferToGlTextureConverter, reason: not valid java name */
    /* synthetic */ void m9555x6d4ba74e(final androidx.media3.common.video.HardwareBufferFrame hardwareBufferFrame, Executor executor, final FrameProcessor.Listener listener, GlTextureInfo glTextureInfo) {
        try {
            FrameProcessorUtils.EglImageTextureWrapper eglImageTextureWrapperRemove = this.activeEglImageTextureWrappers.remove(hardwareBufferFrame);
            if (eglImageTextureWrapperRemove != null) {
                FrameProcessorUtils.releaseEglImageTexture(eglImageTextureWrapperRemove, this.hardwareBufferJniWrapper);
            }
            final SyncFenceWrapper syncFenceWrapper = (SyncFenceWrapper) Iterables.getFirst(FrameProcessorUtils.generateSyncFences(1), null);
            if (syncFenceWrapper == null) {
                GLES20.glFinish();
            }
            executor.execute(new Runnable() { // from class: androidx.media3.effect.HardwareBufferToGlTextureConverter$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    listener.onFrameProcessed(hardwareBufferFrame, syncFenceWrapper);
                }
            });
        } catch (GlUtil.GlException e) {
            this.errorConsumer.accept(VideoFrameProcessingException.from(e));
        }
    }

    @Override // androidx.media3.effect.DefaultGlFrameProcessor.HardwareBufferConverter
    public void releaseGlResources(androidx.media3.common.video.HardwareBufferFrame hardwareBufferFrame) throws VideoFrameProcessingException {
        FrameProcessorUtils.EglImageTextureWrapper eglImageTextureWrapperRemove = this.activeEglImageTextureWrappers.remove(hardwareBufferFrame);
        if (eglImageTextureWrapperRemove == null) {
            return;
        }
        try {
            FrameProcessorUtils.releaseEglImageTexture(eglImageTextureWrapperRemove, this.hardwareBufferJniWrapper);
        } catch (GlUtil.GlException e) {
            throw VideoFrameProcessingException.from(e);
        }
    }

    @Override // androidx.media3.effect.DefaultGlFrameProcessor.HardwareBufferConverter, java.lang.AutoCloseable
    public void close() throws VideoFrameProcessingException {
        GlTextureCopier glTextureCopier = this.glTextureCopier;
        Exception exc = null;
        if (glTextureCopier != null) {
            try {
                glTextureCopier.release();
                e = null;
            } catch (VideoFrameProcessingException e) {
                e = e;
            }
            this.glTextureCopier = null;
            exc = e;
        }
        Iterator<FrameProcessorUtils.EglImageTextureWrapper> it = this.activeEglImageTextureWrappers.values().iterator();
        while (it.hasNext()) {
            try {
                FrameProcessorUtils.releaseEglImageTexture(it.next(), this.hardwareBufferJniWrapper);
            } catch (GlUtil.GlException e2) {
                if (exc == null) {
                    exc = e2;
                } else {
                    Log.w(TAG, "Failed to release EGLImage during close", e2);
                }
            }
        }
        this.activeEglImageTextureWrappers.clear();
        if (exc != null) {
            throw VideoFrameProcessingException.from(exc);
        }
    }
}
