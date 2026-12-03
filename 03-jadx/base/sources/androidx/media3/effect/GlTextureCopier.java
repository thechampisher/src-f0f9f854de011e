package androidx.media3.effect;

import android.content.Context;
import android.opengl.GLES20;
import androidx.media3.common.ColorInfo;
import androidx.media3.common.VideoFrameProcessingException;
import androidx.media3.common.util.GlProgram;
import androidx.media3.common.util.GlUtil;
import androidx.media3.common.util.Log;
import androidx.media3.common.util.Util;
import com.google.common.base.Preconditions;
import java.io.IOException;

/* JADX INFO: loaded from: classes6.dex */
final class GlTextureCopier {
    private static final String TAG = "GlTextureCopier";
    private final Context context;
    private int fboId = -1;
    private GlProgram sdrExternalCopyGlProgram;
    private GlProgram sdrInternalCopyGlProgram;

    public GlTextureCopier(Context context) {
        this.context = context;
    }

    public void copyTexture(int i, int i2, int i3, int i4, ColorInfo colorInfo, ColorInfo colorInfo2, float[] fArr, boolean z) throws VideoFrameProcessingException {
        GlProgram glProgram;
        boolean z2 = true;
        Preconditions.checkArgument(!z || colorInfo.equals(colorInfo2), Util.formatInvariant("Color conversion for external textures is not supported yet. Input: %s, Output: %s", colorInfo, colorInfo2));
        try {
            if (z) {
                if (this.sdrExternalCopyGlProgram == null) {
                    GlProgram glProgram2 = new GlProgram(this.context, R.raw.vertex_shader_transformation_es2, R.raw.fragment_shader_transformation_sdr_external_es2);
                    this.sdrExternalCopyGlProgram = glProgram2;
                    setupCommonAttributesAndUniforms(glProgram2);
                    this.sdrExternalCopyGlProgram.setIntUniform("uOutputColorTransfer", 3);
                }
                glProgram = this.sdrExternalCopyGlProgram;
            } else {
                if (this.sdrInternalCopyGlProgram == null) {
                    GlProgram glProgram3 = new GlProgram(this.context, R.raw.vertex_shader_transformation_es2, R.raw.fragment_shader_transformation_sdr_internal_es2);
                    this.sdrInternalCopyGlProgram = glProgram3;
                    setupCommonAttributesAndUniforms(glProgram3);
                    this.sdrInternalCopyGlProgram.setIntUniform("uSdrWorkingColorSpace", 0);
                }
                GlProgram glProgram4 = this.sdrInternalCopyGlProgram;
                glProgram4.setIntUniform("uInputColorTransfer", colorInfo.colorTransfer);
                glProgram4.setIntUniform("uOutputColorTransfer", colorInfo2.colorTransfer);
                glProgram = glProgram4;
            }
            glProgram.setFloatsUniform("uTexTransformationMatrix", fArr);
            if (this.fboId == -1) {
                int[] iArr = new int[1];
                GLES20.glGenFramebuffers(1, iArr, 0);
                GlUtil.checkGlError();
                this.fboId = iArr[0];
            }
            GLES20.glBindFramebuffer(36160, this.fboId);
            GlUtil.checkGlError();
            GLES20.glFramebufferTexture2D(36160, 36064, 3553, i2, 0);
            GlUtil.checkGlError();
            GlUtil.focusFramebufferUsingCurrentContext(this.fboId, i3, i4);
            if (glProgram == null) {
                z2 = false;
            }
            Preconditions.checkState(z2);
            glProgram.use();
            glProgram.setSamplerTexIdUniform("uTexSampler", i, 0);
            glProgram.bindAttributesAndUniforms();
            GLES20.glDrawArrays(5, 0, 4);
            GlUtil.checkGlError();
        } catch (GlUtil.GlException | IOException e) {
            throw VideoFrameProcessingException.from(e);
        }
    }

    public void release() throws VideoFrameProcessingException {
        GlProgram glProgram = this.sdrExternalCopyGlProgram;
        if (glProgram != null) {
            try {
                glProgram.delete();
                e = null;
            } catch (GlUtil.GlException e) {
                e = e;
            }
            this.sdrExternalCopyGlProgram = null;
        } else {
            e = null;
        }
        GlProgram glProgram2 = this.sdrInternalCopyGlProgram;
        if (glProgram2 != null) {
            try {
                glProgram2.delete();
            } catch (GlUtil.GlException e2) {
                if (e == null) {
                    e = e2;
                } else {
                    Log.w(TAG, "Failed to delete sdrInternalCopyGlProgram", e2);
                    e.addSuppressed(e2);
                }
            }
            this.sdrInternalCopyGlProgram = null;
        }
        int i = this.fboId;
        if (i != -1) {
            try {
                GlUtil.deleteFbo(i);
            } catch (GlUtil.GlException e3) {
                if (e == null) {
                    e = e3;
                } else {
                    Log.w(TAG, "Failed to delete FBO", e3);
                    e.addSuppressed(e3);
                }
            }
            this.fboId = -1;
        }
        if (e != null) {
            throw VideoFrameProcessingException.from(e);
        }
    }

    private static void setupCommonAttributesAndUniforms(GlProgram glProgram) {
        glProgram.setBufferAttribute("aFramePosition", GlUtil.getNormalizedCoordinateBounds(), 4);
        glProgram.setFloatsUniform("uTransformationMatrix", GlUtil.create4x4IdentityMatrix());
        glProgram.setFloatsUniform("uRgbMatrix", GlUtil.create4x4IdentityMatrix());
    }
}
