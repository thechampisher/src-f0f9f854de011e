package androidx.media3.effect;

import android.graphics.Bitmap;
import android.hardware.HardwareBuffer;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import androidx.media3.common.video.HardwareBufferNativeHelpers;
import kotlin.Metadata;

/* JADX INFO: compiled from: HardwareBufferJniWrapper.kt */
/* JADX INFO: loaded from: classes6.dex */
@Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\bg\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H&J\u0018\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0003H&J\u0018\u0010\f\u001a\u00020\b2\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\r\u001a\u00020\u0003H&J\u0018\u0010\u000e\u001a\u00020\b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0006H&J\u0018\u0010\u0012\u001a\u00020\b2\u0006\u0010\u0013\u001a\u00020\u00062\u0006\u0010\u0014\u001a\u00020\u0006H&¨\u0006\u0015À\u0006\u0003"}, d2 = {"Landroidx/media3/effect/HardwareBufferJniWrapper;", "Landroidx/media3/common/video/HardwareBufferNativeHelpers;", "nativeCreateEglImageFromHardwareBuffer", "", "displayHandle", "hardwareBuffer", "Landroid/hardware/HardwareBuffer;", "nativeBindEGLImage", "", TypedValues.AttributesType.S_TARGET, "", "eglImageHandle", "nativeDestroyEGLImage", "imageHandle", "nativeCopyBitmapToHardwareBuffer", "bitmap", "Landroid/graphics/Bitmap;", "hb", "nativeCopyHardwareBufferToHardwareBuffer", "srcHb", "dstHb", "lib-effect"}, k = 1, mv = {2, 2, 0}, xi = 48)
public interface HardwareBufferJniWrapper extends HardwareBufferNativeHelpers {
    boolean nativeBindEGLImage(int target, long eglImageHandle);

    @Override // androidx.media3.common.video.HardwareBufferNativeHelpers
    boolean nativeCopyBitmapToHardwareBuffer(Bitmap bitmap, HardwareBuffer hb);

    @Override // androidx.media3.common.video.HardwareBufferNativeHelpers
    boolean nativeCopyHardwareBufferToHardwareBuffer(HardwareBuffer srcHb, HardwareBuffer dstHb);

    long nativeCreateEglImageFromHardwareBuffer(long displayHandle, HardwareBuffer hardwareBuffer);

    boolean nativeDestroyEGLImage(long displayHandle, long imageHandle);
}
