package androidx.media3.common;

import androidx.media3.common.audio.SpeedProvider;

/* JADX INFO: loaded from: classes6.dex */
public final class SpeedParameters {
    public static final SpeedParameters DEFAULT = new SpeedParameters(SpeedProvider.DEFAULT, false);
    public final boolean shouldMaintainPitch;
    public final SpeedProvider speedProvider;

    public SpeedParameters(SpeedProvider speedProvider, boolean z) {
        this.speedProvider = speedProvider;
        this.shouldMaintainPitch = z;
    }
}
