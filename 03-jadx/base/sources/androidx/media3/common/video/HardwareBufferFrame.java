package androidx.media3.common.video;

import android.hardware.HardwareBuffer;
import java.util.Map;

/* JADX INFO: loaded from: classes6.dex */
public interface HardwareBufferFrame extends Frame {

    public interface Builder {
        HardwareBufferFrame build();

        Builder setContentTimeUs(long j);

        Builder setMetadata(Map<String, Object> map);
    }

    Builder buildUpon();

    HardwareBuffer getHardwareBuffer();
}
