.class public Lorg/webrtc/videoengine/VideoCaptureAndroid;
.super Ljava/lang/Object;
.source "VideoCaptureAndroid.java"

# interfaces
.implements Lorg/webrtc/CameraVideoCapturer$CameraEventsHandler;
.implements Lorg/webrtc/CapturerObserver;


# static fields
.field private static final TAG:Ljava/lang/String; = "WEBRTC-JC"


# instance fields
.field private cameraVideoCapturer:Lorg/webrtc/CameraVideoCapturer;

.field private final capturerStarted:Ljava/util/concurrent/CountDownLatch;

.field private capturerStartedSucceeded:Z

.field private final capturerStopped:Ljava/util/concurrent/CountDownLatch;

.field private final context:Landroid/content/Context;

.field private final deviceName:Ljava/lang/String;

.field private volatile native_capturer:J


# direct methods
.method private constructor <init>(Landroid/content/Context;Ljava/lang/String;Lorg/webrtc/CameraEnumerator;)V
    .locals 5

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->capturerStarted:Ljava/util/concurrent/CountDownLatch;

    const/4 v0, 0x0

    .line 47
    iput-boolean v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->capturerStartedSucceeded:Z

    .line 48
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->capturerStopped:Ljava/util/concurrent/CountDownLatch;

    .line 61
    const-string v0, "Facing (front|back):"

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 62
    array-length v2, v0

    const/4 v3, 0x2

    const-string v4, "WEBRTC-JC"

    if-ne v2, v3, :cond_0

    .line 63
    aget-object p2, v0, v1

    const-string v0, " (infrared)"

    const-string v1, ""

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->deviceName:Ljava/lang/String;

    goto :goto_0

    .line 65
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "VideoCaptureAndroid: Expected facing mode as part of name: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    iput-object p2, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->deviceName:Ljava/lang/String;

    .line 68
    :goto_0
    iput-object p1, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->context:Landroid/content/Context;

    .line 71
    :try_start_0
    iget-object p2, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->deviceName:Ljava/lang/String;

    invoke-interface {p3, p2, p0}, Lorg/webrtc/CameraEnumerator;->createCapturer(Ljava/lang/String;Lorg/webrtc/CameraVideoCapturer$CameraEventsHandler;)Lorg/webrtc/CameraVideoCapturer;

    move-result-object p2

    iput-object p2, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->cameraVideoCapturer:Lorg/webrtc/CameraVideoCapturer;

    .line 72
    invoke-static {}, Lorg/webrtc/EglBase;->create()Lorg/webrtc/EglBase;

    move-result-object p2

    .line 73
    const-string p3, "VideoCaptureAndroidSurfaceTextureHelper"

    invoke-interface {p2}, Lorg/webrtc/EglBase;->getEglBaseContext()Lorg/webrtc/EglBase$Context;

    move-result-object p2

    invoke-static {p3, p2}, Lorg/webrtc/SurfaceTextureHelper;->create(Ljava/lang/String;Lorg/webrtc/EglBase$Context;)Lorg/webrtc/SurfaceTextureHelper;

    move-result-object p2

    .line 74
    iget-object p3, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->cameraVideoCapturer:Lorg/webrtc/CameraVideoCapturer;

    invoke-interface {p3, p2, p1, p0}, Lorg/webrtc/CameraVideoCapturer;->initialize(Lorg/webrtc/SurfaceTextureHelper;Landroid/content/Context;Lorg/webrtc/CapturerObserver;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 76
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "VideoCaptureAndroid: Exception while creating capturer: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static native GetContext()Landroid/content/Context;
.end method

.method private native ProvideCameraFrame(IILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;IIJJ)V
.end method

.method public static create(Ljava/lang/String;)Lorg/webrtc/videoengine/VideoCaptureAndroid;
    .locals 3

    .line 52
    invoke-static {}, Lorg/webrtc/videoengine/VideoCaptureAndroid;->GetContext()Landroid/content/Context;

    move-result-object v0

    .line 53
    new-instance v1, Lorg/webrtc/videoengine/VideoCaptureAndroid;

    .line 54
    invoke-static {v0}, Lorg/webrtc/Camera2Enumerator;->isSupported(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 55
    new-instance v2, Lorg/webrtc/Camera2Enumerator;

    invoke-direct {v2, v0}, Lorg/webrtc/Camera2Enumerator;-><init>(Landroid/content/Context;)V

    goto :goto_0

    .line 56
    :cond_0
    new-instance v2, Lorg/webrtc/Camera1Enumerator;

    invoke-direct {v2}, Lorg/webrtc/Camera1Enumerator;-><init>()V

    :goto_0
    invoke-direct {v1, v0, p0, v2}, Lorg/webrtc/videoengine/VideoCaptureAndroid;-><init>(Landroid/content/Context;Ljava/lang/String;Lorg/webrtc/CameraEnumerator;)V

    return-object v1
.end method

.method private getDeviceOrientation()I
    .locals 3

    .line 139
    iget-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->context:Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 140
    const-string/jumbo v2, "window"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 142
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    return v1

    :cond_0
    const/16 v0, 0x10e

    return v0

    :cond_1
    const/16 v0, 0xb4

    return v0

    :cond_2
    const/16 v0, 0x5a

    return v0

    :cond_3
    return v1
.end method

.method private declared-synchronized startCapture(IIIIJ)Z
    .locals 3

    const-string/jumbo v0, "startCapture: "

    monitor-enter p0

    .line 98
    :try_start_0
    const-string v1, "WEBRTC-JC"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v0, "x"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "@"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ":"

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v1, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    iget-object p3, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->cameraVideoCapturer:Lorg/webrtc/CameraVideoCapturer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    if-nez p3, :cond_0

    .line 102
    monitor-exit p0

    return v0

    .line 105
    :cond_0
    :try_start_1
    invoke-interface {p3, p1, p2, p4}, Lorg/webrtc/CameraVideoCapturer;->startCapture(III)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 107
    :try_start_2
    iget-object p1, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->capturerStarted:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 111
    :try_start_3
    iget-boolean p1, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->capturerStartedSucceeded:Z

    if-eqz p1, :cond_1

    .line 112
    iput-wide p5, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->native_capturer:J

    .line 114
    :cond_1
    iget-boolean p1, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->capturerStartedSucceeded:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return p1

    .line 109
    :catch_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception p1

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1
.end method

.method private declared-synchronized stopCapture()Z
    .locals 4

    monitor-enter p0

    .line 120
    :try_start_0
    const-string v0, "WEBRTC-JC"

    const-string/jumbo v1, "stopCapture"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    iget-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->cameraVideoCapturer:Lorg/webrtc/CameraVideoCapturer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 122
    monitor-exit p0

    return v1

    :cond_0
    const-wide/16 v2, 0x0

    .line 125
    :try_start_1
    iput-wide v2, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->native_capturer:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 127
    :try_start_2
    iget-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->cameraVideoCapturer:Lorg/webrtc/CameraVideoCapturer;

    invoke-interface {v0}, Lorg/webrtc/CameraVideoCapturer;->stopCapture()V

    .line 128
    iget-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->capturerStopped:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 132
    :try_start_3
    const-string v0, "WEBRTC-JC"

    const-string/jumbo v1, "stopCapture done"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 133
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 130
    :catch_0
    monitor-exit p0

    return v1

    :catchall_0
    move-exception v0

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v0
.end method


# virtual methods
.method public canCapture()Z
    .locals 1

    .line 85
    iget-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->cameraVideoCapturer:Lorg/webrtc/CameraVideoCapturer;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onCameraClosed()V
    .locals 0

    return-void
.end method

.method public onCameraDisconnected()V
    .locals 0

    return-void
.end method

.method public onCameraError(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onCameraFreezed(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onCameraOpening(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onCapturerStarted(Z)V
    .locals 0

    .line 198
    iput-boolean p1, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->capturerStartedSucceeded:Z

    .line 199
    iget-object p1, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->capturerStarted:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onCapturerStopped()V
    .locals 1

    .line 204
    iget-object v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->capturerStopped:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onFirstFrameAvailable()V
    .locals 0

    return-void
.end method

.method public onFrameCaptured(Lorg/webrtc/VideoFrame;)V
    .locals 15

    .line 209
    iget-wide v0, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->native_capturer:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    .line 210
    invoke-virtual/range {p1 .. p1}, Lorg/webrtc/VideoFrame;->getBuffer()Lorg/webrtc/VideoFrame$Buffer;

    move-result-object v0

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$Buffer;->toI420()Lorg/webrtc/VideoFrame$I420Buffer;

    move-result-object v0

    .line 211
    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getWidth()I

    move-result v2

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getHeight()I

    move-result v3

    .line 212
    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getDataY()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getStrideY()I

    move-result v5

    .line 213
    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getDataU()Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getStrideU()I

    move-result v7

    .line 214
    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getDataV()Ljava/nio/ByteBuffer;

    move-result-object v8

    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->getStrideV()I

    move-result v9

    .line 215
    invoke-virtual/range {p1 .. p1}, Lorg/webrtc/VideoFrame;->getRotation()I

    move-result v10

    .line 216
    invoke-virtual/range {p1 .. p1}, Lorg/webrtc/VideoFrame;->getTimestampNs()J

    move-result-wide v11

    const-wide/32 v13, 0xf4240

    div-long/2addr v11, v13

    iget-wide v13, p0, Lorg/webrtc/videoengine/VideoCaptureAndroid;->native_capturer:J

    move-object v1, p0

    .line 211
    invoke-direct/range {v1 .. v14}, Lorg/webrtc/videoengine/VideoCaptureAndroid;->ProvideCameraFrame(IILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;ILjava/nio/ByteBuffer;IIJJ)V

    .line 218
    invoke-interface {v0}, Lorg/webrtc/VideoFrame$I420Buffer;->release()V

    :cond_0
    return-void
.end method
