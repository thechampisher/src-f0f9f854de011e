.class public Lorg/mozilla/gecko/GeckoAppShell;
.super Ljava/lang/Object;
.source "GeckoAppShell.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/GeckoAppShell$GeckoCrashHandler;,
        Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;,
        Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;,
        Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;,
        Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;
    }
.end annotation


# static fields
.field private static final ADDITIONAL_SEARCH_HEADER_RAM_THRESHOLD_MEGABYTES:I = 0x400

.field public static final APP_PREFS_NAME:Ljava/lang/String; = "GeckoApp"

.field private static final COARSE_POINTER:I = 0x1

.field private static final FINE_POINTER:I = 0x2

.field private static final HIGH_MEMORY_DEVICE_THRESHOLD_MB:I = 0x300

.field private static final HOVER_CAPABLE_POINTER:I = 0x4

.field public static final LINK_TYPE_ETHERNET:I = 0x1

.field public static final LINK_TYPE_MOBILE:I = 0x9

.field public static final LINK_TYPE_UNKNOWN:I = 0x0

.field public static final LINK_TYPE_USB:I = 0x2

.field public static final LINK_TYPE_WIFI:I = 0x3

.field public static final LINK_TYPE_WIMAX:I = 0x4

.field private static final LOGTAG:Ljava/lang/String; = "GeckoAppShell"

.field private static final NO_POINTER:I = 0x0

.field private static final POINTING_DEVICE_MOUSE:I = 0x1

.field private static final POINTING_DEVICE_NONE:I = 0x0

.field private static final POINTING_DEVICE_PEN:I = 0x4

.field private static final POINTING_DEVICE_TOUCH:I = 0x2

.field public static final PREFS_OOM_EXCEPTION:Ljava/lang/String; = "OOMException"

.field public static final SENSOR_ACCELERATION:I = 0x1

.field public static final SENSOR_GAME_ROTATION_VECTOR:I = 0x7

.field public static final SENSOR_GYROSCOPE:I = 0x4

.field public static final SENSOR_LIGHT:I = 0x5

.field public static final SENSOR_LINEAR_ACCELERATION:I = 0x3

.field public static final SENSOR_ORIENTATION:I = 0x0

.field public static final SENSOR_PROXIMITY:I = 0x2

.field public static final SENSOR_ROTATION_VECTOR:I = 0x6

.field static final WAKE_LOCKS_COUNT:I = 0x2

.field static final WAKE_LOCK_AUDIO_PLAYING:Ljava/lang/String; = "audio-playing"

.field static final WAKE_LOCK_CPU:Ljava/lang/String; = "cpu"

.field static final WAKE_LOCK_SCREEN:Ljava/lang/String; = "screen"

.field static final WAKE_LOCK_STATE_LOCKED_BACKGROUND:I = 0x2

.field static final WAKE_LOCK_STATE_LOCKED_FOREGROUND:I = 0x1

.field static final WAKE_LOCK_STATE_UNLOCKED:I = 0x0

.field static final WAKE_LOCK_VIDEO_PLAYING:Ljava/lang/String; = "video-playing"

.field public static final WPL_STATE_IS_DOCUMENT:I = 0x20000

.field public static final WPL_STATE_IS_NETWORK:I = 0x40000

.field public static final WPL_STATE_START:I = 0x1

.field public static final WPL_STATE_STOP:I = 0x10

.field private static gAccelerometerSensor:Landroid/hardware/Sensor; = null

.field private static gGameRotationVectorSensor:Landroid/hardware/Sensor; = null

.field private static gGyroscopeSensor:Landroid/hardware/Sensor; = null

.field private static gLightSensor:Landroid/hardware/Sensor; = null

.field private static gLinearAccelerometerSensor:Landroid/hardware/Sensor; = null

.field private static gOrientationSensor:Landroid/hardware/Sensor; = null

.field private static gRotationVectorSensor:Landroid/hardware/Sensor; = null

.field private static volatile locationHighAccuracyEnabled:Z = false

.field private static volatile locationListeningRequested:Z = false

.field private static volatile locationPaused:Z = false

.field private static final sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

.field private static sAppNotes:Ljava/lang/String;

.field private static sApplicationContext:Landroid/content/Context;

.field private static sConnectivityManager:Landroid/net/ConnectivityManager;

.field private static sCrashHandler:Lorg/mozilla/geckoview/CrashHandler;

.field private static sCrashHandlerService:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;"
        }
    .end annotation
.end field

.field private static sDensity:Ljava/lang/Float;

.field private static sDensityDpi:I

.field private static sIs24HourFormat:Ljava/lang/Boolean;

.field static final sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

.field private static sScreenDepth:I

.field private static sScreenRefreshRate:Ljava/lang/Float;

.field private static sScreenSizeOverride:Landroid/graphics/Rect;

.field private static sTotalRam:I

.field private static sUseMaxScreenDepth:Z

.field private static sVibrationEndTime:J

.field private static sVibrationMaybePlaying:Z

.field private static sWakeLocks:Landroidx/collection/SimpleArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/SimpleArrayMap<",
            "Ljava/lang/String;",
            "Landroid/os/PowerManager$WakeLock;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 543
    new-instance v0, Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;-><init>(Lorg/mozilla/gecko/GeckoAppShell-IA;)V

    sput-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    const/4 v0, 0x1

    .line 1263
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sIs24HourFormat:Ljava/lang/Boolean;

    .line 1559
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v0, v2, :cond_0

    .line 1560
    new-instance v0, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/GeckoAppShell$AndroidSScreenCompat;-><init>(Lorg/mozilla/gecko/GeckoAppShell-IA;)V

    sput-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    return-void

    .line 1562
    :cond_0
    new-instance v0, Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/GeckoAppShell$JellyBeanMR1ScreenCompat;-><init>(Lorg/mozilla/gecko/GeckoAppShell-IA;)V

    sput-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized appendAppNotesToCrashReport(Ljava/lang/String;)V
    .locals 3

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 178
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sAppNotes:Ljava/lang/String;

    if-nez v1, :cond_0

    .line 179
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sAppNotes:Ljava/lang/String;

    goto :goto_0

    .line 181
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lorg/mozilla/gecko/GeckoAppShell;->sAppNotes:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sAppNotes:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 183
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static cancelVibrate()V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const/4 v0, 0x0

    .line 1028
    sput-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->sVibrationMaybePlaying:Z

    const-wide/16 v0, 0x0

    .line 1029
    sput-wide v0, Lorg/mozilla/gecko/GeckoAppShell;->sVibrationEndTime:J

    .line 1031
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->vibrator()Landroid/os/Vibrator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Vibrator;->cancel()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 1033
    :catch_0
    const-string v0, "GeckoAppShell"

    const-string v1, "No VIBRATE permission"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static convertIntToLongArray([I)[J
    .locals 4

    .line 971
    array-length v0, p0

    new-array v0, v0, [J

    const/4 v1, 0x0

    .line 972
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 973
    aget v2, p0, v1

    int-to-long v2, v2

    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static determineReliableLocation(Landroid/location/Location;Landroid/location/Location;)Landroid/location/Location;
    .locals 8

    .line 303
    invoke-virtual {p0}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide v2, 0x165a0bc00L

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gtz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 304
    :goto_0
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoAppShell;->getLocationAccuracy(Landroid/location/Location;)F

    move-result v3

    invoke-static {p1}, Lorg/mozilla/gecko/GeckoAppShell;->getLocationAccuracy(Landroid/location/Location;)F

    move-result v4

    cmpg-float v3, v3, v4

    if-gez v3, :cond_1

    move v3, v1

    goto :goto_1

    :cond_1
    move v3, v2

    .line 305
    :goto_1
    invoke-virtual {p0}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    move-result-wide v4

    invoke-virtual {p1}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-lez v4, :cond_2

    goto :goto_2

    :cond_2
    move v1, v2

    :goto_2
    if-eqz v0, :cond_3

    if-eqz v3, :cond_4

    goto :goto_3

    :cond_3
    if-eqz v1, :cond_4

    :goto_3
    return-object p0

    :cond_4
    return-object p1
.end method

.method private static disableBatteryNotifications()V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1284
    invoke-static {}, Lorg/mozilla/gecko/GeckoBatteryManager;->disableNotifications()V

    return-void
.end method

.method private static disableNetworkNotifications()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1311
    new-instance v0, Lorg/mozilla/gecko/GeckoAppShell$1;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoAppShell$1;-><init>()V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static disableSensor(I)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 700
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "sensor"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    if-eqz p0, :cond_6

    const/4 v1, 0x1

    if-eq p0, v1, :cond_5

    const/4 v1, 0x3

    if-eq p0, v1, :cond_4

    const/4 v1, 0x4

    if-eq p0, v1, :cond_3

    const/4 v1, 0x5

    if-eq p0, v1, :cond_2

    const/4 v1, 0x6

    if-eq p0, v1, :cond_1

    const/4 v1, 0x7

    if-eq p0, v1, :cond_0

    .line 747
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error! Can\'t disable unknown SENSOR type "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "GeckoAppShell"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 704
    :cond_0
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gGameRotationVectorSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_1

    .line 705
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    invoke-virtual {v0, v1, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    return-void

    .line 711
    :cond_1
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gRotationVectorSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_6

    .line 712
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    invoke-virtual {v0, v1, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    return-void

    .line 730
    :cond_2
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gLightSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_7

    .line 731
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    invoke-virtual {v0, v1, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    return-void

    .line 742
    :cond_3
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gGyroscopeSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_7

    .line 743
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    invoke-virtual {v0, v1, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    return-void

    .line 736
    :cond_4
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gLinearAccelerometerSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_7

    .line 737
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    invoke-virtual {v0, v1, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    return-void

    .line 724
    :cond_5
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gAccelerometerSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_7

    .line 725
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    invoke-virtual {v0, v1, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    return-void

    .line 718
    :cond_6
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gOrientationSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_7

    .line 719
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    invoke-virtual {v0, v1, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    :cond_7
    return-void
.end method

.method private static enableBatteryNotifications()V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1279
    invoke-static {}, Lorg/mozilla/gecko/GeckoBatteryManager;->enableNotifications()V

    return-void
.end method

.method private static enableLocationHighAccuracy(Z)V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 418
    sput-boolean p0, Lorg/mozilla/gecko/GeckoAppShell;->locationHighAccuracyEnabled:Z

    return-void
.end method

.method private static declared-synchronized enableLocationUpdates(Z)Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 336
    :try_start_0
    sput-boolean p0, Lorg/mozilla/gecko/GeckoAppShell;->locationListeningRequested:Z

    .line 337
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->updateLocationListeners()Z

    move-result p0

    if-nez p0, :cond_0

    .line 338
    sget-boolean v1, Lorg/mozilla/gecko/GeckoAppShell;->locationListeningRequested:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    .line 340
    sput-boolean v1, Lorg/mozilla/gecko/GeckoAppShell;->locationListeningRequested:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 342
    :cond_0
    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static enableNetworkNotifications()V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1306
    new-instance v0, Lorg/mozilla/gecko/GeckoAppShell$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/mozilla/gecko/GeckoAppShell$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static enableSensor(I)V
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 613
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "sensor"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-eqz p0, :cond_e

    const/4 v3, 0x1

    if-eq p0, v3, :cond_c

    if-eq p0, v1, :cond_a

    const/4 v3, 0x4

    if-eq p0, v3, :cond_8

    const/4 v3, 0x5

    if-eq p0, v3, :cond_6

    const/4 v3, 0x6

    if-eq p0, v3, :cond_3

    const/4 v3, 0x7

    if-eq p0, v3, :cond_0

    .line 692
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error! Can\'t enable unknown SENSOR type "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "GeckoAppShell"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 617
    :cond_0
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gGameRotationVectorSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_1

    const/16 p0, 0xf

    .line 618
    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gGameRotationVectorSensor:Landroid/hardware/Sensor;

    .line 620
    :cond_1
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gGameRotationVectorSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_2

    .line 621
    sget-object v3, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    invoke-virtual {v0, v3, p0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 624
    :cond_2
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gGameRotationVectorSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_3

    goto/16 :goto_0

    .line 630
    :cond_3
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gRotationVectorSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_4

    const/16 p0, 0xb

    .line 631
    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gRotationVectorSensor:Landroid/hardware/Sensor;

    .line 633
    :cond_4
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gRotationVectorSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_5

    .line 634
    sget-object v3, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    invoke-virtual {v0, v3, p0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 637
    :cond_5
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gRotationVectorSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_e

    goto :goto_0

    .line 663
    :cond_6
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gLightSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_7

    .line 664
    invoke-virtual {v0, v3}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gLightSensor:Landroid/hardware/Sensor;

    .line 666
    :cond_7
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gLightSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_10

    .line 667
    sget-object v2, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    invoke-virtual {v0, v2, p0, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    return-void

    .line 682
    :cond_8
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gGyroscopeSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_9

    .line 683
    invoke-virtual {v0, v3}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gGyroscopeSensor:Landroid/hardware/Sensor;

    .line 685
    :cond_9
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gGyroscopeSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_10

    .line 686
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    invoke-virtual {v0, v1, p0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    return-void

    .line 672
    :cond_a
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gLinearAccelerometerSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_b

    const/16 p0, 0xa

    .line 673
    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gLinearAccelerometerSensor:Landroid/hardware/Sensor;

    .line 675
    :cond_b
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gLinearAccelerometerSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_10

    .line 676
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    invoke-virtual {v0, v1, p0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    return-void

    .line 653
    :cond_c
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gAccelerometerSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_d

    .line 654
    invoke-virtual {v0, v3}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gAccelerometerSensor:Landroid/hardware/Sensor;

    .line 656
    :cond_d
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gAccelerometerSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_10

    .line 657
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    invoke-virtual {v0, v1, p0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    return-void

    .line 643
    :cond_e
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gOrientationSensor:Landroid/hardware/Sensor;

    if-nez p0, :cond_f

    .line 644
    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0

    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gOrientationSensor:Landroid/hardware/Sensor;

    .line 646
    :cond_f
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->gOrientationSensor:Landroid/hardware/Sensor;

    if-eqz p0, :cond_10

    .line 647
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    invoke-virtual {v0, v1, p0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    :cond_10
    :goto_0
    return-void
.end method

.method private static ensureConnectivityManager()V
    .locals 2

    .line 1040
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    if-nez v0, :cond_0

    .line 1043
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    sput-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    :cond_0
    return-void
.end method

.method public static declared-synchronized ensureCrashHandling(Ljava/lang/Class;)Lorg/mozilla/geckoview/CrashHandler;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;)",
            "Lorg/mozilla/geckoview/CrashHandler;"
        }
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 154
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sCrashHandler:Lorg/mozilla/geckoview/CrashHandler;

    if-nez v1, :cond_0

    .line 155
    new-instance v1, Lorg/mozilla/gecko/GeckoAppShell$GeckoCrashHandler;

    invoke-direct {v1, p0}, Lorg/mozilla/gecko/GeckoAppShell$GeckoCrashHandler;-><init>(Ljava/lang/Class;)V

    sput-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sCrashHandler:Lorg/mozilla/geckoview/CrashHandler;

    .line 158
    :cond_0
    sget-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sCrashHandler:Lorg/mozilla/geckoview/CrashHandler;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static getAllPointerCapabilities()I
    .locals 6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1433
    invoke-static {}, Landroid/view/InputDevice;->getDeviceIds()[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_2

    aget v4, v0, v2

    .line 1434
    invoke-static {v4}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 1435
    invoke-static {v4}, Lorg/mozilla/gecko/util/InputDeviceUtils;->isPointerTypeDevice(Landroid/view/InputDevice;)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 1439
    :cond_0
    invoke-static {v4}, Lorg/mozilla/gecko/GeckoAppShell;->getPointerCapabilities(Landroid/view/InputDevice;)I

    move-result v4

    or-int/2addr v3, v4

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v3
.end method

.method public static getAppName()Ljava/lang/String;
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1664
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 1665
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 1666
    iget v2, v1, Landroid/content/pm/ApplicationInfo;->labelRes:I

    if-nez v2, :cond_0

    .line 1667
    iget-object v0, v1, Landroid/content/pm/ApplicationInfo;->nonLocalizedLabel:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static declared-synchronized getAppNotes()Ljava/lang/String;
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "ignore"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 174
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sAppNotes:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static getApplicationContext()Landroid/content/Context;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1267
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sApplicationContext:Landroid/content/Context;

    return-object v0
.end method

.method public static getAudioOutputFramesPerBuffer()I
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
    .end annotation

    .line 1584
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    const/16 v1, 0x200

    if-nez v0, :cond_0

    return v1

    .line 1588
    :cond_0
    const-string v2, "android.media.property.OUTPUT_FRAMES_PER_BUFFER"

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    .line 1592
    :cond_1
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static getAudioOutputSampleRate()I
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
    .end annotation

    .line 1600
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    const v1, 0xac44

    if-nez v0, :cond_0

    return v1

    .line 1604
    :cond_0
    const-string v2, "android.media.property.OUTPUT_SAMPLE_RATE"

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    .line 1608
    :cond_1
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method private static getBitmapFromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .locals 5

    .line 1210
    instance-of v0, p0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_0

    .line 1211
    check-cast p0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 1214
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    const/4 v1, 0x1

    if-lez v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    .line 1216
    :goto_0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    if-lez v2, :cond_2

    move v1, v2

    .line 1219
    :cond_2
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1220
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1221
    invoke-virtual {v1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p0, v4, v4, v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1222
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-object v0
.end method

.method public static declared-synchronized getCrashHandlerService()Ljava/lang/Class;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;"
        }
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 169
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sCrashHandlerService:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private static getCurrentBatteryInformation()[D
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1289
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoBatteryManager;->getCurrentInformation(Landroid/content/Context;)[D

    move-result-object v0

    return-object v0
.end method

.method private static getCurrentNetworkInformation()[D
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1301
    invoke-static {}, Lorg/mozilla/gecko/GeckoNetworkManager;->getInstance()Lorg/mozilla/gecko/GeckoNetworkManager;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->getCurrentInformation()[D

    move-result-object v0

    return-object v0
.end method

.method private static getDNSDomains()Ljava/lang/String;
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
        exceptionMode = "nsresult"
    .end annotation

    .line 1099
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->ensureConnectivityManager()V

    .line 1100
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    .line 1101
    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    .line 1105
    :cond_0
    sget-object v2, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v2, v0}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    .line 1110
    :cond_1
    invoke-virtual {v0}, Landroid/net/LinkProperties;->getDomains()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getDefaultLocales()[Ljava/lang/String;
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1640
    invoke-static {}, Landroid/os/LocaleList;->getDefault()Landroid/os/LocaleList;

    move-result-object v0

    .line 1641
    invoke-virtual {v0}, Landroid/os/LocaleList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    .line 1642
    :goto_0
    invoke-virtual {v0}, Landroid/os/LocaleList;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 1643
    invoke-virtual {v0, v2}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private static declared-synchronized getDensity()F
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 849
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sDensity:Ljava/lang/Float;

    if-nez v1, :cond_0

    .line 850
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    sput-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sDensity:Ljava/lang/Float;

    .line 853
    :cond_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sDensity:Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static declared-synchronized getDpi()I
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 830
    :try_start_0
    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sDensityDpi:I

    if-nez v1, :cond_0

    .line 831
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->densityDpi:I

    sput v1, Lorg/mozilla/gecko/GeckoAppShell;->sDensityDpi:I

    .line 833
    :cond_0
    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sDensityDpi:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private static getDrawableForExtension(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 1233
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1234
    invoke-static {p1}, Lorg/mozilla/gecko/GeckoAppShell;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 1235
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, 0x0

    .line 1238
    invoke-virtual {p0, v0, p1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 1239
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_0

    return-object v1

    .line 1241
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ResolveInfo;

    if-nez p1, :cond_1

    return-object v1

    .line 1245
    :cond_1
    iget-object p1, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 1247
    invoke-virtual {p1, p0}, Landroid/content/pm/ActivityInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v1
.end method

.method private static getExceptionStackTrace(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "ignore"
    .end annotation

    .line 283
    invoke-static {p0}, Lorg/mozilla/geckoview/CrashHandler;->getRootException(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object p0

    invoke-static {p0}, Lorg/mozilla/geckoview/CrashHandler;->getExceptionStackTrace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getIconForExtension(Ljava/lang/String;I)[B
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    if-gtz p1, :cond_0

    const/16 p1, 0x10

    :cond_0
    const/4 v0, 0x1

    if-eqz p0, :cond_1

    .line 1179
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2e

    if-ne v1, v2, :cond_1

    .line 1180
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 1183
    :cond_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 1184
    invoke-static {v1, p0}, Lorg/mozilla/gecko/GeckoAppShell;->getDrawableForExtension(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-nez p0, :cond_2

    .line 1189
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v1, Lorg/mozilla/geckoview/R$drawable;->ic_generic_file:I

    .line 1191
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    .line 1188
    invoke-static {p0, v1, v2}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 1194
    :cond_2
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoAppShell;->getBitmapFromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 1195
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ne v1, p1, :cond_3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-eq v1, p1, :cond_4

    .line 1196
    :cond_3
    invoke-static {p0, p1, p1, v0}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    :cond_4
    mul-int/2addr p1, p1

    mul-int/lit8 p1, p1, 0x4

    .line 1199
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 1200
    invoke-virtual {p0, p1}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    .line 1202
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 1204
    const-string p1, "GeckoAppShell"

    const-string v0, "getIconForExtension failed."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getIs24HourFormat()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation

    .line 1659
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sIs24HourFormat:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private static getKeyboardLayout()Ljava/lang/String;
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1154
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 1155
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodManager;->getCurrentInputMethodSubtype()Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 1164
    :cond_0
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodSubtype;->getLanguageTag()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getLastKnownLocation(Landroid/location/LocationManager;)Landroid/location/Location;
    .locals 3

    .line 316
    invoke-virtual {p0}, Landroid/location/LocationManager;->getAllProviders()Ljava/util/List;

    move-result-object v0

    .line 318
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 319
    invoke-virtual {p0, v2}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    if-nez v1, :cond_1

    move-object v1, v2

    goto :goto_0

    .line 328
    :cond_1
    invoke-static {v1, v2}, Lorg/mozilla/gecko/GeckoAppShell;->determineReliableLocation(Landroid/location/Location;Landroid/location/Location;)Landroid/location/Location;

    move-result-object v1

    goto :goto_0

    :cond_2
    return-object v1
.end method

.method private static getLocationAccuracy(Landroid/location/Location;)F
    .locals 1

    .line 294
    invoke-virtual {p0}, Landroid/location/Location;->getAccuracy()F

    move-result v0

    .line 295
    invoke-virtual {p0}, Landroid/location/Location;->hasAccuracy()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    cmpl-float p0, v0, p0

    if-lez p0, :cond_0

    return v0

    :cond_0
    const p0, 0x447a4000    # 1001.0f

    return p0
.end method

.method private static getLocationManager(Landroid/content/Context;)Landroid/location/LocationManager;
    .locals 2

    .line 405
    :try_start_0
    const-string v0, "location"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/location/LocationManager;
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 411
    const-string v0, "GeckoAppShell"

    const-string v1, "LOCATION_SERVICE not found?!"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private static getMaxTouchPoints()I
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1374
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 1375
    const-string v1, "android.hardware.touchscreen.multitouch.jazzhand"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x5

    return v0

    .line 1378
    :cond_0
    const-string v1, "android.hardware.touchscreen.multitouch.distinct"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_1

    return v2

    .line 1381
    :cond_1
    const-string v1, "android.hardware.touchscreen.multitouch"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v2

    .line 1384
    :cond_2
    const-string v1, "android.hardware.touchscreen"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    return v0

    :cond_3
    const/4 v0, 0x0

    return v0
.end method

.method private static getMemoryUsage(Ljava/lang/String;)I
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1677
    new-instance v0, Landroid/os/Debug$MemoryInfo;

    invoke-direct {v0}, Landroid/os/Debug$MemoryInfo;-><init>()V

    .line 1678
    invoke-static {v0}, Landroid/os/Debug;->getMemoryInfo(Landroid/os/Debug$MemoryInfo;)V

    .line 1679
    invoke-virtual {v0, p0}, Landroid/os/Debug$MemoryInfo;->getMemoryStat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    .line 1684
    :cond_0
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return v0
.end method

.method public static getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1228
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v0

    .line 1229
    invoke-virtual {v0, p0}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getMimeTypeFromExtensions(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 768
    new-instance v0, Ljava/util/StringTokenizer;

    const-string v1, ".,; "

    invoke-direct {v0, p0, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    move-object v1, p0

    .line 771
    :cond_0
    :goto_0
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreElements()Z

    move-result v2

    const-string v3, "*"

    if-eqz v2, :cond_5

    .line 772
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v2

    .line 773
    invoke-static {v2}, Lorg/mozilla/gecko/GeckoAppShell;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    const/16 v4, 0x2f

    .line 775
    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    const/4 v5, 0x0

    .line 776
    invoke-virtual {v2, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 777
    invoke-virtual {v5, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_3

    if-nez p0, :cond_2

    goto :goto_1

    :cond_2
    move-object v5, v3

    :goto_1
    move-object p0, v5

    :cond_3
    add-int/lit8 v4, v4, 0x1

    .line 778
    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 779
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    if-nez v1, :cond_4

    move-object v3, v2

    :cond_4
    move-object v1, v3

    goto :goto_0

    :cond_5
    if-nez p0, :cond_6

    move-object p0, v3

    :cond_6
    if-nez v1, :cond_7

    move-object v1, v3

    .line 783
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getNetworkLinkType()I
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1072
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->ensureConnectivityManager()V

    .line 1073
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1078
    :cond_0
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v0

    const/16 v2, 0x9

    if-eqz v0, :cond_4

    const/4 v3, 0x1

    if-eq v0, v3, :cond_3

    const/4 v4, 0x6

    if-eq v0, v4, :cond_2

    if-eq v0, v2, :cond_1

    .line 1088
    const-string v0, "GeckoAppShell"

    const-string v2, "Ignoring the current network type."

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_1
    return v3

    :cond_2
    const/4 v0, 0x4

    return v0

    :cond_3
    const/4 v0, 0x3

    return v0

    :cond_4
    return v2
.end method

.method private static getPointerCapabilities(Landroid/view/InputDevice;)I
    .locals 5

    .line 1401
    invoke-virtual {p0}, Landroid/view/InputDevice;->getSources()I

    move-result p0

    const/16 v0, 0x2002

    .line 1408
    invoke-static {p0, v0}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    const v2, 0x1000010

    const v3, 0x10004

    const v4, 0x100008

    if-nez v1, :cond_3

    const/16 v1, 0x4002

    .line 1409
    invoke-static {p0, v1}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1410
    invoke-static {p0, v4}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1411
    invoke-static {p0, v3}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    const/16 v1, 0x1002

    .line 1413
    invoke-static {p0, v1}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1414
    invoke-static {p0, v2}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_2

    :cond_2
    :goto_0
    const/4 v1, 0x1

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v1, 0x2

    .line 1418
    :goto_2
    invoke-static {p0, v0}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v0

    if-nez v0, :cond_5

    .line 1419
    invoke-static {p0, v4}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v0

    if-nez v0, :cond_5

    .line 1420
    invoke-static {p0, v3}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v0

    if-nez v0, :cond_5

    .line 1421
    invoke-static {p0, v2}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result p0

    if-eqz p0, :cond_4

    goto :goto_3

    :cond_4
    return v1

    :cond_5
    :goto_3
    or-int/lit8 p0, v1, 0x4

    return p0
.end method

.method private static getPointingDeviceKinds()I
    .locals 6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1485
    invoke-static {}, Landroid/view/InputDevice;->getDeviceIds()[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_2

    aget v4, v0, v2

    .line 1486
    invoke-static {v4}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 1487
    invoke-static {v4}, Lorg/mozilla/gecko/util/InputDeviceUtils;->isPointerTypeDevice(Landroid/view/InputDevice;)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 1491
    :cond_0
    invoke-static {v4}, Lorg/mozilla/gecko/GeckoAppShell;->getPointingDeviceKinds(Landroid/view/InputDevice;)I

    move-result v4

    or-int/2addr v3, v4

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v3
.end method

.method private static getPointingDeviceKinds(Landroid/view/InputDevice;)I
    .locals 2

    .line 1455
    invoke-virtual {p0}, Landroid/view/InputDevice;->getSources()I

    move-result p0

    const/16 v0, 0x2002

    .line 1463
    invoke-static {p0, v0}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v0

    const/16 v1, 0x1002

    .line 1466
    invoke-static {p0, v1}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-eqz v1, :cond_0

    or-int/lit8 v0, v0, 0x2

    :cond_0
    const/16 v1, 0x4002

    .line 1469
    invoke-static {p0, v1}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result v1

    if-eqz v1, :cond_1

    or-int/lit8 v0, v0, 0x4

    :cond_1
    const v1, 0xc002

    .line 1473
    invoke-static {p0, v1}, Lorg/mozilla/gecko/GeckoAppShell;->hasInputDeviceSource(II)Z

    move-result p0

    if-eqz p0, :cond_2

    or-int/lit8 p0, v0, 0x4

    return p0

    :cond_2
    return v0
.end method

.method private static getProxyForURI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1352
    new-instance p0, Lorg/mozilla/gecko/util/ProxySelector;

    invoke-direct {p0}, Lorg/mozilla/gecko/util/ProxySelector;-><init>()V

    .line 1354
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/util/ProxySelector;->select(Ljava/lang/String;Ljava/lang/String;)Ljava/net/Proxy;

    move-result-object p0

    .line 1355
    sget-object p1, Ljava/net/Proxy;->NO_PROXY:Ljava/net/Proxy;

    invoke-virtual {p1, p0}, Ljava/net/Proxy;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string p2, "DIRECT"

    if-eqz p1, :cond_0

    return-object p2

    .line 1359
    :cond_0
    invoke-virtual {p0}, Ljava/net/Proxy;->address()Ljava/net/SocketAddress;

    move-result-object p1

    check-cast p1, Ljava/net/InetSocketAddress;

    .line 1360
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/net/InetSocketAddress;->getHostString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/net/InetSocketAddress;->getPort()I

    move-result p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1362
    sget-object p3, Lorg/mozilla/gecko/GeckoAppShell$2;->$SwitchMap$java$net$Proxy$Type:[I

    invoke-virtual {p0}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object p0

    invoke-virtual {p0}, Ljava/net/Proxy$Type;->ordinal()I

    move-result p0

    aget p0, p3, p0

    const/4 p3, 0x1

    if-eq p0, p3, :cond_2

    const/4 p3, 0x2

    if-eq p0, p3, :cond_1

    return-object p2

    .line 1366
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "SOCKS "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1364
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "PROXY "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static getRotation()I
    .locals 1

    .line 1326
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    invoke-interface {v0}, Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;->getRotation()I

    move-result v0

    return v0
.end method

.method private static getScreenAngle()I
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1331
    invoke-static {}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getInstance()Lorg/mozilla/gecko/GeckoScreenOrientation;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getAngle()S

    move-result v0

    return v0
.end method

.method public static declared-synchronized getScreenDepth()I
    .locals 5
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 888
    :try_start_0
    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenDepth:I

    if-nez v1, :cond_1

    const/16 v1, 0x10

    .line 889
    sput v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenDepth:I

    .line 890
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 891
    new-instance v2, Landroid/graphics/PixelFormat;

    invoke-direct {v2}, Landroid/graphics/PixelFormat;-><init>()V

    .line 892
    const-string/jumbo v3, "window"

    .line 893
    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/WindowManager;

    .line 894
    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Display;->getPixelFormat()I

    move-result v3

    invoke-static {v3, v2}, Landroid/graphics/PixelFormat;->getPixelFormatInfo(ILandroid/graphics/PixelFormat;)V

    .line 895
    iget v3, v2, Landroid/graphics/PixelFormat;->bitsPerPixel:I

    const/16 v4, 0x18

    if-lt v3, v4, :cond_1

    invoke-static {v1}, Lorg/mozilla/gecko/GeckoAppShell;->isHighMemoryDevice(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 896
    sget-boolean v1, Lorg/mozilla/gecko/GeckoAppShell;->sUseMaxScreenDepth:Z

    if-eqz v1, :cond_0

    iget v4, v2, Landroid/graphics/PixelFormat;->bitsPerPixel:I

    :cond_0
    sput v4, Lorg/mozilla/gecko/GeckoAppShell;->sScreenDepth:I

    .line 900
    :cond_1
    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenDepth:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private static getScreenOrientation()S
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1322
    invoke-static {}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getInstance()Lorg/mozilla/gecko/GeckoScreenOrientation;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoScreenOrientation;->getScreenOrientation()Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;

    move-result-object v0

    iget-short v0, v0, Lorg/mozilla/gecko/GeckoScreenOrientation$ScreenOrientation;->value:S

    return v0
.end method

.method public static declared-synchronized getScreenRefreshRate()F
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 905
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenRefreshRate:Ljava/lang/Float;

    if-eqz v1, :cond_0

    .line 906
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    .line 910
    :cond_0
    :try_start_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v2, "window"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    .line 911
    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Display;->getRefreshRate()F

    move-result v1

    .line 914
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-ge v2, v3, :cond_1

    .line 916
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    sput-object v2, Lorg/mozilla/gecko/GeckoAppShell;->sScreenRefreshRate:Ljava/lang/Float;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 918
    :cond_1
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method private static declared-synchronized getScreenSize()Landroid/graphics/Rect;
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 1572
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sScreenSizeOverride:Landroid/graphics/Rect;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 1573
    monitor-exit v0

    return-object v1

    .line 1576
    :cond_0
    :try_start_1
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getScreenSizeIgnoreOverride()Landroid/graphics/Rect;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method static getScreenSizeIgnoreOverride()Landroid/graphics/Rect;
    .locals 1

    .line 1567
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sScreenCompat:Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;

    invoke-interface {v0}, Lorg/mozilla/gecko/GeckoAppShell$ScreenCompat;->getScreenSize()Landroid/graphics/Rect;

    move-result-object v0

    return-object v0
.end method

.method private static getShowPasswordSetting()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const/4 v0, 0x1

    .line 1255
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string/jumbo v2, "show_password"

    .line 1254
    invoke-static {v1, v2, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-lez v1, :cond_0

    return v0

    :cond_0
    const/4 v0, 0x0

    :catch_0
    return v0
.end method

.method private static getSystemColors()[I
    .locals 6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const/16 v0, 0xc

    .line 1117
    new-array v1, v0, [I

    fill-array-data v1, :array_0

    .line 1132
    new-array v0, v0, [I

    .line 1134
    new-instance v2, Landroid/view/ContextThemeWrapper;

    .line 1135
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x103003e

    invoke-direct {v2, v3, v4}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 1137
    invoke-virtual {v2, v1}, Landroid/view/ContextThemeWrapper;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v1

    if-eqz v1, :cond_1

    const/4 v2, 0x0

    move v3, v2

    .line 1140
    :goto_0
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 1141
    invoke-virtual {v1, v3}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v4

    .line 1142
    invoke-virtual {v1, v4, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v5

    .line 1143
    aput v5, v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1145
    :cond_0
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    :cond_1
    return-object v0

    :array_0
    .array-data 4
        0x1010036
        0x1010039
        0x1010038
        0x101003a
        0x1010212
        0x1010213
        0x1010099
        0x1010030
        0x1010031
        0x1010060
        0x1010061
        0x1010435
    .end array-data
.end method

.method private static getTotalRam(Landroid/content/Context;)I
    .locals 4

    .line 859
    sget v0, Lorg/mozilla/gecko/GeckoAppShell;->sTotalRam:I

    if-nez v0, :cond_0

    .line 860
    new-instance v0, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 861
    const-string v1, "activity"

    .line 862
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 863
    invoke-virtual {p0, v0}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 864
    iget-wide v0, v0, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide/32 v2, 0x100000

    div-long/2addr v0, v2

    long-to-int p0, v0

    sput p0, Lorg/mozilla/gecko/GeckoAppShell;->sTotalRam:I

    .line 865
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "System memory: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v0, Lorg/mozilla/gecko/GeckoAppShell;->sTotalRam:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "MB."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "GeckoAppShell"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 868
    :cond_0
    sget p0, Lorg/mozilla/gecko/GeckoAppShell;->sTotalRam:I

    return p0
.end method

.method private static declared-synchronized handleUncaughtException(Ljava/lang/Throwable;)V
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        exceptionMode = "ignore"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 288
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sCrashHandler:Lorg/mozilla/geckoview/CrashHandler;

    if-eqz v1, :cond_0

    const/4 v2, 0x0

    .line 289
    invoke-virtual {v1, v2, p0}, Lorg/mozilla/geckoview/CrashHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 291
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static hasHDRScreen()Z
    .locals 7
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 927
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 928
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 929
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_0

    .line 930
    invoke-static {v0}, Landroidx/media3/ui/DefaultTimeBar$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/Display;)Z

    move-result v0

    return v0

    .line 932
    :cond_0
    invoke-virtual {v0}, Landroid/view/Display;->getHdrCapabilities()Landroid/view/Display$HdrCapabilities;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return v1

    .line 936
    :cond_1
    invoke-virtual {v0}, Landroid/view/Display$HdrCapabilities;->getSupportedHdrTypes()[I

    move-result-object v0

    .line 937
    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_4

    aget v4, v0, v3

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eq v4, v5, :cond_3

    const/4 v5, 0x4

    if-eq v4, v5, :cond_3

    const/4 v5, 0x3

    if-eq v4, v5, :cond_3

    if-ne v4, v6, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return v6

    :cond_4
    return v1
.end method

.method private static hasHWVP8Decoder()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const/4 v0, 0x0

    .line 763
    invoke-static {v0}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->hasHWVP8(Z)Z

    move-result v0

    return v0
.end method

.method private static hasHWVP8Encoder()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const/4 v0, 0x1

    .line 758
    invoke-static {v0}, Lorg/mozilla/gecko/util/HardwareCodecCapabilityUtils;->hasHWVP8(Z)Z

    move-result v0

    return v0
.end method

.method private static hasInputDeviceSource(II)Z
    .locals 0

    and-int/2addr p0, p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static declared-synchronized isDeviceRamThresholdOkay()Z
    .locals 3
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 873
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 874
    invoke-static {v1}, Lorg/mozilla/gecko/GeckoAppShell;->getTotalRam(Landroid/content/Context;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v2, 0x400

    if-le v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static native isGpuProcessEnabled()Z
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method private static isHighMemoryDevice(Landroid/content/Context;)Z
    .locals 1

    .line 878
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoAppShell;->getTotalRam(Landroid/content/Context;)I

    move-result p0

    const/16 v0, 0x300

    if-le p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static native isInteractiveWidgetDefaultResizesVisual()Z
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public static isIsolatedProcess()Z
    .locals 1

    .line 1703
    invoke-static {}, Lcom/android/billingclient/api/zzr$$ExternalSyntheticApiModelOutline0;->m$1()Z

    move-result v0

    return v0
.end method

.method private static isNetworkLinkKnown()Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1061
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->ensureConnectivityManager()V

    const/4 v0, 0x0

    .line 1063
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_0

    return v0

    :cond_0
    const/4 v0, 0x1

    :catch_0
    return v0
.end method

.method private static isNetworkLinkUp()Z
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1049
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->ensureConnectivityManager()V

    const/4 v0, 0x0

    .line 1051
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sConnectivityManager:Landroid/net/ConnectivityManager;

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1052
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :catch_0
    :cond_1
    :goto_0
    return v0
.end method

.method public static native isParentProcess()Z
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public static isTablet()Z
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1296
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/gecko/util/HardwareUtils;->isTablet(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method static synthetic lambda$enableNetworkNotifications$0()V
    .locals 1

    .line 1306
    invoke-static {}, Lorg/mozilla/gecko/GeckoNetworkManager;->getInstance()Lorg/mozilla/gecko/GeckoNetworkManager;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/gecko/GeckoNetworkManager;->enableNotifications()V

    return-void
.end method

.method private static moveTaskToBack()V
    .locals 0
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    return-void
.end method

.method public static native nativeAppendAppNotesToCrashReport(Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "AppendAppNotesToCrashReport"
    .end annotation
.end method

.method private static native nativeNotifyObservers(Ljava/lang/String;Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "NotifyObservers"
    .end annotation
.end method

.method private static native notifyAlertListener(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static notifyObservers(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 258
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->RUNNING:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {p0, p1, v0}, Lorg/mozilla/gecko/GeckoAppShell;->notifyObservers(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/gecko/GeckoThread$State;)V

    return-void
.end method

.method public static notifyObservers(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/gecko/GeckoThread$State;)V
    .locals 2

    .line 263
    invoke-static {p2}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 264
    invoke-static {p0, p1}, Lorg/mozilla/gecko/GeckoAppShell;->nativeNotifyObservers(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 266
    :cond_0
    const-class v0, Ljava/lang/String;

    const-class v1, Ljava/lang/String;

    filled-new-array {v0, p0, v1, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-class p1, Lorg/mozilla/gecko/GeckoAppShell;

    const-string v0, "nativeNotifyObservers"

    invoke-static {p2, p1, v0, p0}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private static notifyWakeLockChanged(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1337
    const-string/jumbo v0, "unlocked"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 1339
    :cond_0
    const-string v0, "locked-foreground"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    .line 1341
    :cond_1
    const-string v0, "locked-background"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x2

    .line 1346
    :goto_0
    invoke-static {p0, p1}, Lorg/mozilla/gecko/GeckoAppShell;->setWakeLockState(Ljava/lang/String;I)V

    return-void

    .line 1344
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method static native onLocationChanged(DDDFFFF)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static onNotificationClick(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 804
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result v0

    const-string v1, "alertclickcallback"

    if-eqz v0, :cond_0

    .line 805
    invoke-static {p0, v1, p1}, Lorg/mozilla/gecko/GeckoAppShell;->notifyAlertListener(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 807
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const-string v2, "notifyAlertListener"

    filled-new-array {p0, v1, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-class p1, Lorg/mozilla/gecko/GeckoAppShell;

    invoke-static {v0, p1, v2, p0}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static onNotificationClose(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 794
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 795
    const-string v0, "alertfinished"

    invoke-static {p0, v0, p1}, Lorg/mozilla/gecko/GeckoAppShell;->notifyAlertListener(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method static native onSensorChanged(IFFFFJ)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static native onSystemLocaleChanged()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static native onTimezoneChanged()V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
    .end annotation
.end method

.method public static pauseLocation()V
    .locals 1

    const/4 v0, 0x1

    .line 394
    sput-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->locationPaused:Z

    .line 395
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->updateLocationListeners()Z

    return-void
.end method

.method private static performHapticFeedback(Z)V
    .locals 6
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 952
    sget-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->sVibrationMaybePlaying:Z

    if-eqz v0, :cond_1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sget-wide v2, Lorg/mozilla/gecko/GeckoAppShell;->sVibrationEndTime:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    const/4 v0, 0x3

    const/16 v1, 0x14

    const/4 v2, 0x2

    const/4 v3, 0x4

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz p0, :cond_2

    .line 955
    new-array p0, v3, [I

    aput v5, p0, v5

    aput v4, p0, v4

    aput v1, p0, v2

    const/16 v1, 0x15

    aput v1, p0, v0

    goto :goto_1

    .line 957
    :cond_2
    new-array p0, v3, [I

    aput v5, p0, v5

    const/16 v3, 0xa

    aput v3, p0, v4

    aput v1, p0, v2

    const/16 v1, 0x1e

    aput v1, p0, v0

    .line 959
    :goto_1
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoAppShell;->vibrateOnHapticFeedbackEnabled([I)V

    .line 960
    sput-boolean v5, Lorg/mozilla/gecko/GeckoAppShell;->sVibrationMaybePlaying:Z

    const-wide/16 v0, 0x0

    .line 961
    sput-wide v0, Lorg/mozilla/gecko/GeckoAppShell;->sVibrationEndTime:J

    return-void
.end method

.method static native reportJavaCrash(Ljava/lang/Throwable;Ljava/lang/String;)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
    .end annotation
.end method

.method public static resumeLocation()V
    .locals 1

    const/4 v0, 0x0

    .line 399
    sput-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->locationPaused:Z

    .line 400
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->updateLocationListeners()Z

    return-void
.end method

.method public static setApplicationContext(Landroid/content/Context;)V
    .locals 0

    .line 1271
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sApplicationContext:Landroid/content/Context;

    return-void
.end method

.method public static setCommunicationAudioModeOn(Z)V
    .locals 2
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "any"
    .end annotation

    .line 1614
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    if-nez v0, :cond_0

    return-void

    .line 1620
    :cond_0
    const-string v1, "GeckoAppShell"

    if-eqz p0, :cond_1

    .line 1621
    :try_start_0
    const-string p0, "Setting communication mode ON"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1624
    invoke-virtual {v0}, Landroid/media/AudioManager;->startBluetoothSco()V

    const/4 p0, 0x1

    .line 1625
    invoke-virtual {v0, p0}, Landroid/media/AudioManager;->setBluetoothScoOn(Z)V

    return-void

    .line 1627
    :cond_1
    const-string p0, "Setting communication mode OFF"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1628
    invoke-virtual {v0}, Landroid/media/AudioManager;->stopBluetoothSco()V

    const/4 p0, 0x0

    .line 1629
    invoke-virtual {v0, p0}, Landroid/media/AudioManager;->setBluetoothScoOn(Z)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    .line 1632
    :goto_0
    const-string v0, "could not set communication mode"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static declared-synchronized setCrashHandlerService(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;)V"
        }
    .end annotation

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 165
    :try_start_0
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sCrashHandlerService:Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized setDisplayDensityOverride(Ljava/lang/Float;)V
    .locals 2

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    if-nez p0, :cond_0

    .line 838
    monitor-exit v0

    return-void

    .line 840
    :cond_0
    :try_start_0
    sget-object v1, Lorg/mozilla/gecko/GeckoAppShell;->sDensity:Ljava/lang/Float;

    if-eqz v1, :cond_1

    .line 841
    const-string p0, "GeckoAppShell"

    const-string v1, "Tried to override screen density after it\'s already been set"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 842
    monitor-exit v0

    return-void

    .line 844
    :cond_1
    :try_start_1
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sDensity:Ljava/lang/Float;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 845
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static declared-synchronized setDisplayDpiOverride(Ljava/lang/Integer;)V
    .locals 2

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    if-nez p0, :cond_0

    .line 819
    monitor-exit v0

    return-void

    .line 821
    :cond_0
    :try_start_0
    sget v1, Lorg/mozilla/gecko/GeckoAppShell;->sDensityDpi:I

    if-eqz v1, :cond_1

    .line 822
    const-string p0, "GeckoAppShell"

    const-string v1, "Tried to override screen DPI after it\'s already been set"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 823
    monitor-exit v0

    return-void

    .line 825
    :cond_1
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    sput p0, Lorg/mozilla/gecko/GeckoAppShell;->sDensityDpi:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 826
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static setIs24HourFormat(Ljava/lang/Boolean;)V
    .locals 0

    .line 1654
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sIs24HourFormat:Ljava/lang/Boolean;

    return-void
.end method

.method public static declared-synchronized setScreenSizeOverride(Landroid/graphics/Rect;)V
    .locals 1

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 1502
    :try_start_0
    sput-object p0, Lorg/mozilla/gecko/GeckoAppShell;->sScreenSizeOverride:Landroid/graphics/Rect;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1503
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static setWakeLockState(Ljava/lang/String;I)V
    .locals 4

    .line 573
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sWakeLocks:Landroidx/collection/SimpleArrayMap;

    const/4 v1, 0x2

    if-nez v0, :cond_0

    .line 574
    new-instance v0, Landroidx/collection/SimpleArrayMap;

    invoke-direct {v0, v1}, Landroidx/collection/SimpleArrayMap;-><init>(I)V

    sput-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sWakeLocks:Landroidx/collection/SimpleArrayMap;

    .line 577
    :cond_0
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sWakeLocks:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p0}, Landroidx/collection/SimpleArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager$WakeLock;

    .line 580
    const-string v2, "audio-playing"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    if-ne p1, v1, :cond_1

    goto :goto_3

    :cond_1
    const/4 v1, 0x1

    if-ne p1, v1, :cond_6

    if-nez v0, :cond_6

    .line 586
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "power"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    .line 588
    const-string v0, "cpu"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 590
    :cond_2
    const-string/jumbo v0, "screen"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string/jumbo v0, "video-playing"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    .line 597
    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unsupported wake-lock: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "GeckoAppShell"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_4
    :goto_0
    const v0, 0x2000000a

    .line 594
    invoke-virtual {p1, v0, p0}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p1

    goto :goto_2

    .line 589
    :cond_5
    :goto_1
    invoke-virtual {p1, v1, p0}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p1

    .line 601
    :goto_2
    invoke-virtual {p1}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 602
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sWakeLocks:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {v0, p0, p1}, Landroidx/collection/SimpleArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_6
    if-eq p1, v1, :cond_7

    if-eqz v0, :cond_7

    .line 604
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 605
    sget-object p1, Lorg/mozilla/gecko/GeckoAppShell;->sWakeLocks:Landroidx/collection/SimpleArrayMap;

    invoke-virtual {p1, p0}, Landroidx/collection/SimpleArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    :goto_3
    return-void
.end method

.method private static declared-synchronized updateLocationListeners()Z
    .locals 12

    const-class v1, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v1

    .line 348
    :try_start_0
    sget-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->locationListeningRequested:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    sget-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->locationPaused:Z

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    .line 349
    :goto_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lorg/mozilla/gecko/GeckoAppShell;->getLocationManager(Landroid/content/Context;)Landroid/location/LocationManager;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v5, :cond_1

    .line 351
    monitor-exit v1

    return v3

    :cond_1
    if-nez v0, :cond_3

    .line 356
    :try_start_1
    sget-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->locationListeningRequested:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_2

    .line 357
    monitor-exit v1

    return v3

    .line 359
    :cond_2
    :try_start_2
    sget-object v0, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    invoke-virtual {v5, v0}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 360
    monitor-exit v1

    return v2

    .line 363
    :cond_3
    :try_start_3
    const-string v0, "gps"

    invoke-virtual {v5, v0}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "network"

    .line 364
    invoke-virtual {v5, v0}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v0, :cond_4

    .line 365
    monitor-exit v1

    return v3

    .line 368
    :cond_4
    :try_start_4
    invoke-static {v5}, Lorg/mozilla/gecko/GeckoAppShell;->getLastKnownLocation(Landroid/location/LocationManager;)Landroid/location/Location;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 370
    sget-object v4, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    invoke-virtual {v4, v0}, Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;->onLocationChanged(Landroid/location/Location;)V

    .line 373
    :cond_5
    new-instance v0, Landroid/location/Criteria;

    invoke-direct {v0}, Landroid/location/Criteria;-><init>()V

    .line 374
    invoke-virtual {v0, v3}, Landroid/location/Criteria;->setSpeedRequired(Z)V

    .line 375
    invoke-virtual {v0, v3}, Landroid/location/Criteria;->setBearingRequired(Z)V

    .line 376
    invoke-virtual {v0, v3}, Landroid/location/Criteria;->setAltitudeRequired(Z)V

    .line 377
    sget-boolean v4, Lorg/mozilla/gecko/GeckoAppShell;->locationHighAccuracyEnabled:Z

    if-eqz v4, :cond_6

    .line 378
    invoke-virtual {v0, v2}, Landroid/location/Criteria;->setAccuracy(I)V

    goto :goto_1

    :cond_6
    const/4 v4, 0x2

    .line 380
    invoke-virtual {v0, v4}, Landroid/location/Criteria;->setAccuracy(I)V

    .line 383
    :goto_1
    invoke-virtual {v5, v0, v2}, Landroid/location/LocationManager;->getBestProvider(Landroid/location/Criteria;Z)Ljava/lang/String;

    move-result-object v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez v6, :cond_7

    .line 385
    monitor-exit v1

    return v3

    .line 388
    :cond_7
    :try_start_5
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v11

    .line 389
    sget-object v10, Lorg/mozilla/gecko/GeckoAppShell;->sAndroidListeners:Lorg/mozilla/gecko/GeckoAppShell$AndroidListeners;

    const-wide/16 v7, 0x64

    const/high16 v9, 0x3f000000    # 0.5f

    invoke-virtual/range {v5 .. v11}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 390
    monitor-exit v1

    return v2

    :catchall_0
    move-exception v0

    :try_start_6
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw v0
.end method

.method public static declared-synchronized useMaxScreenDepth(Z)V
    .locals 1

    const-class v0, Lorg/mozilla/gecko/GeckoAppShell;

    monitor-enter v0

    .line 882
    :try_start_0
    sput-boolean p0, Lorg/mozilla/gecko/GeckoAppShell;->sUseMaxScreenDepth:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 883
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static vibrate(J)V
    .locals 4
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 996
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    mul-long/2addr v2, p0

    add-long/2addr v0, v2

    sput-wide v0, Lorg/mozilla/gecko/GeckoAppShell;->sVibrationEndTime:J

    const/4 v0, 0x1

    .line 997
    sput-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->sVibrationMaybePlaying:Z

    .line 999
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->vibrator()Landroid/os/Vibrator;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Landroid/os/Vibrator;->vibrate(J)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 1001
    :catch_0
    const-string p0, "GeckoAppShell"

    const-string p1, "No VIBRATE permission"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static vibrate([JI)V
    .locals 7
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 1011
    array-length v0, p0

    and-int/lit8 v0, v0, -0x2

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_0

    .line 1013
    aget-wide v4, p0, v3

    add-long/2addr v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1016
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    const-wide/32 v5, 0xf4240

    mul-long/2addr v1, v5

    add-long/2addr v3, v1

    sput-wide v3, Lorg/mozilla/gecko/GeckoAppShell;->sVibrationEndTime:J

    const/4 v0, 0x1

    .line 1017
    sput-boolean v0, Lorg/mozilla/gecko/GeckoAppShell;->sVibrationMaybePlaying:Z

    .line 1019
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->vibrator()Landroid/os/Vibrator;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Landroid/os/Vibrator;->vibrate([JI)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 1021
    :catch_0
    const-string p0, "GeckoAppShell"

    const-string p1, "No VIBRATE permission"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static vibrateOnHapticFeedbackEnabled([I)V
    .locals 3

    .line 981
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 980
    const-string v1, "haptic_feedback_enabled"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_1

    .line 985
    array-length v0, p0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 986
    aget p0, p0, v2

    int-to-long v0, p0

    invoke-static {v0, v1}, Lorg/mozilla/gecko/GeckoAppShell;->vibrate(J)V

    return-void

    .line 988
    :cond_0
    invoke-static {p0}, Lorg/mozilla/gecko/GeckoAppShell;->convertIntToLongArray([I)[J

    move-result-object p0

    const/4 v0, -0x1

    invoke-static {p0, v0}, Lorg/mozilla/gecko/GeckoAppShell;->vibrate([JI)V

    :cond_1
    return-void
.end method

.method private static vibrator()Landroid/os/Vibrator;
    .locals 2

    .line 966
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "vibrator"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    return-object v0
.end method
