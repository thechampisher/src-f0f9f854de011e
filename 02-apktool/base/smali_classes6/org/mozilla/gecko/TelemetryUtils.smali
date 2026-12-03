.class public Lorg/mozilla/gecko/TelemetryUtils;
.super Ljava/lang/Object;
.source "TelemetryUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/TelemetryUtils$UptimeTimer;,
        Lorg/mozilla/gecko/TelemetryUtils$Timer;
    }
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "TelemetryUtils"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addToHistogram(Ljava/lang/String;I)V
    .locals 1

    .line 38
    invoke-static {}, Lorg/mozilla/gecko/GeckoThread;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 39
    invoke-static {p0, p1}, Lorg/mozilla/gecko/TelemetryUtils;->nativeAddHistogram(Ljava/lang/String;I)V

    return-void

    .line 41
    :cond_0
    const-class v0, Ljava/lang/String;

    .line 42
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v0, p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 41
    const-class p1, Lorg/mozilla/gecko/TelemetryUtils;

    const-string v0, "nativeAddHistogram"

    invoke-static {p1, v0, p0}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCall(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private static native nativeAddHistogram(Ljava/lang/String;I)V
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        dispatchTo = "gecko"
        stubName = "AddHistogram"
    .end annotation
.end method

.method public static realtime()J
    .locals 2

    .line 32
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method public static uptime()J
    .locals 2

    .line 28
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method
