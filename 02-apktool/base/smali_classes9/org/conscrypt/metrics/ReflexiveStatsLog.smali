.class public Lorg/conscrypt/metrics/ReflexiveStatsLog;
.super Ljava/lang/Object;
.source "ReflexiveStatsLog.java"


# static fields
.field private static final c_statsEvent:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static final c_statsLog:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private static final write:Lorg/conscrypt/metrics/OptionalMethod;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 30
    invoke-static {}, Lorg/conscrypt/metrics/ReflexiveStatsLog;->initStatsLogClass()Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/conscrypt/metrics/ReflexiveStatsLog;->c_statsLog:Ljava/lang/Class;

    .line 31
    invoke-static {}, Lorg/conscrypt/metrics/ReflexiveStatsLog;->initStatsEventClass()Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Lorg/conscrypt/metrics/ReflexiveStatsLog;->c_statsEvent:Ljava/lang/Class;

    .line 32
    new-instance v2, Lorg/conscrypt/metrics/OptionalMethod;

    const-string/jumbo v3, "write"

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-direct {v2, v0, v3, v1}, Lorg/conscrypt/metrics/OptionalMethod;-><init>(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)V

    sput-object v2, Lorg/conscrypt/metrics/ReflexiveStatsLog;->write:Lorg/conscrypt/metrics/OptionalMethod;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static initStatsEventClass()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 45
    :try_start_0
    const-string v0, "android.util.StatsEvent"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private static initStatsLogClass()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 37
    :try_start_0
    const-string v0, "android.util.StatsLog"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static write(Lorg/conscrypt/metrics/ReflexiveStatsEvent;)V
    .locals 1

    .line 54
    invoke-virtual {p0}, Lorg/conscrypt/metrics/ReflexiveStatsEvent;->getStatsEvent()Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 56
    sget-object v0, Lorg/conscrypt/metrics/ReflexiveStatsLog;->write:Lorg/conscrypt/metrics/OptionalMethod;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/conscrypt/metrics/OptionalMethod;->invokeStatic([Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method
