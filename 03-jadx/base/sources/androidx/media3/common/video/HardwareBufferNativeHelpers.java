package androidx.media3.common.video;

import android.graphics.Bitmap;
import android.hardware.HardwareBuffer;

/* JADX INFO: loaded from: classes6.dex */
public interface HardwareBufferNativeHelpers {
    boolean nativeCopyBitmapToHardwareBuffer(Bitmap bitmap, HardwareBuffer hardwareBuffer);

    boolean nativeCopyHardwareBufferToHardwareBuffer(HardwareBuffer hardwareBuffer, HardwareBuffer hardwareBuffer2);
}
