package androidx.media3.effect;

import android.content.Context;
import android.hardware.HardwareBuffer;
import android.opengl.EGLDisplay;
import android.opengl.GLES20;
import androidx.media3.common.ColorInfo;
import androidx.media3.common.Format;
import androidx.media3.common.VideoFrameProcessingException;
import androidx.media3.common.util.GlUtil;
import androidx.media3.common.util.Log;
import androidx.media3.common.util.Size;
import androidx.media3.common.video.AsyncFrame;
import androidx.media3.common.video.FrameWriter;
import androidx.media3.common.video.SyncFenceWrapper;
import com.google.common.base.Preconditions;
import com.google.common.collect.ImmutableList;
import java.util.Objects;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes6.dex */
final class FrameWriterGlTextureFrameConsumer implements GlTextureFrameConsumer {
    private static final long OUTPUT_USAGE = 512;
    private static final String TAG = "FrameWriterGlTexCons";
    private final Context context;
    private DefaultShaderProgram defaultShaderProgram;
    private EGLDisplay eglDisplay;
    private final FrameWriter frameWriter;
    private final HardwareBufferJniWrapper hardwareBufferJniWrapper;
    private ColorInfo inputColorInfo;
    private Size inputSize;
    private boolean isFrameWriterConfigured;
    private Format outputFormat;

    FrameWriterGlTextureFrameConsumer(Context context, FrameWriter frameWriter, HardwareBufferJniWrapper hardwareBufferJniWrapper) {
        this.context = context;
        this.frameWriter = frameWriter;
        this.hardwareBufferJniWrapper = hardwareBufferJniWrapper;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // androidx.media3.effect.GlTextureFrameConsumer
    public boolean queue(GlTextureFrame glTextureFrame, Executor executor, Runnable runnable) throws VideoFrameProcessingException {
        SyncFenceWrapper syncFenceWrapper;
        if (!this.isFrameWriterConfigured) {
            Format formatEstablishOutputFormat = establishOutputFormat(glTextureFrame.format);
            this.outputFormat = formatEstablishOutputFormat;
            this.frameWriter.configure(formatEstablishOutputFormat, 512L);
            this.isFrameWriterConfigured = true;
        }
        maybeReconfigureShader(glTextureFrame);
        AsyncFrame asyncFrameDequeueInputFrame = this.frameWriter.dequeueInputFrame(executor, runnable);
        if (asyncFrameDequeueInputFrame == null) {
            return false;
        }
        if (!FrameProcessorUtils.waitAndCloseFence(asyncFrameDequeueInputFrame)) {
            GLES20.glFinish();
        }
        Preconditions.checkArgument(asyncFrameDequeueInputFrame.frame instanceof androidx.media3.common.video.HardwareBufferFrame);
        androidx.media3.common.video.HardwareBufferFrame hardwareBufferFrame = (androidx.media3.common.video.HardwareBufferFrame) asyncFrameDequeueInputFrame.frame;
        HardwareBuffer hardwareBuffer = hardwareBufferFrame.getHardwareBuffer();
        FrameProcessorUtils.EglImageTextureWrapper eglImageTextureWrapper = null;
        SyncFenceWrapper syncFenceWrapper2 = null;
        try {
            if (this.eglDisplay == null) {
                this.eglDisplay = GlUtil.getDefaultEglDisplay();
            }
            FrameProcessorUtils.EglImageTextureWrapper eglImageTextureWrapperCreateAndBindEglImage = FrameProcessorUtils.createAndBindEglImage(this.eglDisplay, hardwareBuffer, this.hardwareBufferJniWrapper, 3553, true);
            try {
                GlUtil.clearFocusedBuffersOpaque();
                ((DefaultShaderProgram) Preconditions.checkNotNull(this.defaultShaderProgram)).drawFrame(glTextureFrame.glTextureInfo.texId, glTextureFrame.presentationTimeUs);
                GlUtil.checkGlError();
                ImmutableList<SyncFenceWrapper> immutableListGenerateSyncFences = FrameProcessorUtils.generateSyncFences(2);
                if (immutableListGenerateSyncFences.size() == 2) {
                    SyncFenceWrapper syncFenceWrapper3 = immutableListGenerateSyncFences.get(0);
                    syncFenceWrapper2 = immutableListGenerateSyncFences.get(1);
                    syncFenceWrapper = syncFenceWrapper3;
                } else {
                    syncFenceWrapper = null;
                }
                androidx.media3.common.video.HardwareBufferFrame hardwareBufferFrameBuild = hardwareBufferFrame.buildUpon().setContentTimeUs(glTextureFrame.presentationTimeUs).build();
                if (syncFenceWrapper2 == null || syncFenceWrapper == null) {
                    GLES20.glFinish();
                }
                this.frameWriter.queueInputFrame(hardwareBufferFrameBuild, syncFenceWrapper2);
                glTextureFrame.release(syncFenceWrapper);
                try {
                    FrameProcessorUtils.releaseEglImageTexture(eglImageTextureWrapperCreateAndBindEglImage, this.hardwareBufferJniWrapper);
                    return true;
                } catch (GlUtil.GlException e) {
                    throw VideoFrameProcessingException.from(e);
                }
            } catch (GlUtil.GlException e2) {
                e = e2;
                eglImageTextureWrapper = eglImageTextureWrapperCreateAndBindEglImage;
                if (eglImageTextureWrapper != null) {
                    try {
                        FrameProcessorUtils.releaseEglImageTexture(eglImageTextureWrapper, this.hardwareBufferJniWrapper);
                    } catch (GlUtil.GlException e3) {
                        Log.w(TAG, "Failed to release EGLImage during error recovery", e3);
                    }
                }
                throw VideoFrameProcessingException.from(e);
            }
        } catch (GlUtil.GlException e4) {
            e = e4;
        }
    }

    @Override // androidx.media3.effect.GlTextureFrameConsumer
    public void signalEndOfStream() {
        this.frameWriter.signalEndOfStream();
    }

    @Override // androidx.media3.effect.GlTextureFrameConsumer, java.lang.AutoCloseable
    public void close() throws VideoFrameProcessingException {
        this.frameWriter.close();
        DefaultShaderProgram defaultShaderProgram = this.defaultShaderProgram;
        if (defaultShaderProgram != null) {
            defaultShaderProgram.release();
            this.defaultShaderProgram = null;
        }
    }

    private Format establishOutputFormat(Format format) {
        int iCalculateOutputRotationDegrees = calculateOutputRotationDegrees(format);
        return updateFormat(format, (iCalculateOutputRotationDegrees == 90 || iCalculateOutputRotationDegrees == 270) ? format.height : format.width, (iCalculateOutputRotationDegrees == 90 || iCalculateOutputRotationDegrees == 270) ? format.width : format.height, (360 - iCalculateOutputRotationDegrees) % 360);
    }

    private void maybeReconfigureShader(GlTextureFrame glTextureFrame) throws VideoFrameProcessingException {
        Format format = glTextureFrame.format;
        Preconditions.checkArgument(format.rotationDegrees == 0);
        ColorInfo colorInfo = (ColorInfo) Preconditions.checkNotNull(format.colorInfo);
        if (this.inputSize != null && format.width == this.inputSize.getWidth() && format.height == this.inputSize.getHeight() && Objects.equals(colorInfo, this.inputColorInfo)) {
            return;
        }
        DefaultShaderProgram defaultShaderProgram = this.defaultShaderProgram;
        if (defaultShaderProgram != null) {
            defaultShaderProgram.release();
            this.defaultShaderProgram = null;
        }
        ScaleAndRotateTransformation scaleAndRotateTransformationBuild = new ScaleAndRotateTransformation.Builder().setScale(1.0f, -1.0f).setRotationDegrees((360 - ((Format) Preconditions.checkNotNull(this.outputFormat)).rotationDegrees) % 360).build();
        ImmutableList.Builder builder = ImmutableList.builder();
        builder.add(scaleAndRotateTransformationBuild).add(Presentation.createForWidthAndHeight(this.outputFormat.width, this.outputFormat.height, 0));
        this.defaultShaderProgram = DefaultShaderProgram.create(this.context, builder.build(), ImmutableList.of(), ColorInfo.isTransferHdr(colorInfo));
        this.inputSize = new Size(format.width, format.height);
        this.inputColorInfo = colorInfo;
        this.defaultShaderProgram.configure(glTextureFrame.glTextureInfo.width, glTextureFrame.glTextureInfo.height);
    }

    private int calculateOutputRotationDegrees(Format format) {
        if (format.width >= format.height || this.frameWriter.getInfo().isSupported(format, 512L)) {
            return 0;
        }
        int i = format.height;
        int i2 = format.width;
        if (this.frameWriter.getInfo().isSupported(updateFormat(format, i, i2, 90), 512L)) {
            return 90;
        }
        return this.frameWriter.getInfo().isSupported(updateFormat(format, i, i2, 270), 512L) ? 270 : 0;
    }

    private static Format updateFormat(Format format, int i, int i2, int i3) {
        return format.buildUpon().setWidth(i).setHeight(i2).setRotationDegrees(i3).build();
    }
}
