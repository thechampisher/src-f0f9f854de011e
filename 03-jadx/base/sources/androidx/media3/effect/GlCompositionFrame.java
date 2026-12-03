package androidx.media3.effect;

import androidx.media3.common.GlTextureInfo;
import androidx.media3.common.OverlaySettings;

/* JADX INFO: loaded from: classes6.dex */
final class GlCompositionFrame {
    public final GlTextureInfo glTextureInfo;
    public final OverlaySettings overlaySettings;
    public final float[] transformationMatrix;

    public GlCompositionFrame(GlTextureInfo glTextureInfo, OverlaySettings overlaySettings) {
        this(glTextureInfo, overlaySettings, null);
    }

    public GlCompositionFrame(GlTextureInfo glTextureInfo, OverlaySettings overlaySettings, float[] fArr) {
        this.glTextureInfo = glTextureInfo;
        this.overlaySettings = overlaySettings;
        this.transformationMatrix = fArr;
    }
}
