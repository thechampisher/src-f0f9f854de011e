.class public interface abstract Landroidx/media3/effect/HardwareBufferJniWrapper;
.super Ljava/lang/Object;
.source "HardwareBufferJniWrapper.kt"

# interfaces
.implements Landroidx/media3/common/video/HardwareBufferNativeHelpers;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008g\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H&J\u0018\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0003H&J\u0018\u0010\u000c\u001a\u00020\u00082\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\r\u001a\u00020\u0003H&J\u0018\u0010\u000e\u001a\u00020\u00082\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0006H&J\u0018\u0010\u0012\u001a\u00020\u00082\u0006\u0010\u0013\u001a\u00020\u00062\u0006\u0010\u0014\u001a\u00020\u0006H&\u00a8\u0006\u0015\u00c0\u0006\u0003"
    }
    d2 = {
        "Landroidx/media3/effect/HardwareBufferJniWrapper;",
        "Landroidx/media3/common/video/HardwareBufferNativeHelpers;",
        "nativeCreateEglImageFromHardwareBuffer",
        "",
        "displayHandle",
        "hardwareBuffer",
        "Landroid/hardware/HardwareBuffer;",
        "nativeBindEGLImage",
        "",
        "target",
        "",
        "eglImageHandle",
        "nativeDestroyEGLImage",
        "imageHandle",
        "nativeCopyBitmapToHardwareBuffer",
        "bitmap",
        "Landroid/graphics/Bitmap;",
        "hb",
        "nativeCopyHardwareBufferToHardwareBuffer",
        "srcHb",
        "dstHb",
        "lib-effect"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# virtual methods
.method public abstract nativeBindEGLImage(IJ)Z
.end method

.method public abstract nativeCopyBitmapToHardwareBuffer(Landroid/graphics/Bitmap;Landroid/hardware/HardwareBuffer;)Z
.end method

.method public abstract nativeCopyHardwareBufferToHardwareBuffer(Landroid/hardware/HardwareBuffer;Landroid/hardware/HardwareBuffer;)Z
.end method

.method public abstract nativeCreateEglImageFromHardwareBuffer(JLandroid/hardware/HardwareBuffer;)J
.end method

.method public abstract nativeDestroyEGLImage(JJ)Z
.end method
