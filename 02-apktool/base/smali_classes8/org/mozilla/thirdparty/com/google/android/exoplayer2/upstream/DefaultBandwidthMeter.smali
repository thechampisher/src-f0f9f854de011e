.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;
.super Ljava/lang/Object;
.source "DefaultBandwidthMeter.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter;
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;,
        Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$ConnectivityActionReceiver;
    }
.end annotation


# static fields
.field private static final BYTES_TRANSFERRED_FOR_ESTIMATE:I = 0x80000

.field public static final DEFAULT_INITIAL_BITRATE_COUNTRY_GROUPS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[I>;"
        }
    .end annotation
.end field

.field public static final DEFAULT_INITIAL_BITRATE_ESTIMATE:J = 0xf4240L

.field public static final DEFAULT_INITIAL_BITRATE_ESTIMATES_2G:[J

.field public static final DEFAULT_INITIAL_BITRATE_ESTIMATES_3G:[J

.field public static final DEFAULT_INITIAL_BITRATE_ESTIMATES_4G:[J

.field public static final DEFAULT_INITIAL_BITRATE_ESTIMATES_WIFI:[J

.field public static final DEFAULT_SLIDING_WINDOW_MAX_WEIGHT:I = 0x7d0

.field private static final ELAPSED_MILLIS_FOR_ESTIMATE:I = 0x7d0

.field private static singletonInstance:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;


# instance fields
.field private bitrateEstimate:J

.field private final clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

.field private final context:Landroid/content/Context;

.field private final eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher<",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter$EventListener;",
            ">;"
        }
    .end annotation
.end field

.field private final initialBitrateEstimates:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private lastReportedBitrateEstimate:J

.field private networkType:I

.field private networkTypeOverride:I

.field private networkTypeOverrideSet:Z

.field private sampleBytesTransferred:J

.field private sampleStartTimeMs:J

.field private final slidingPercentile:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;

.field private streamCount:I

.field private totalBytesTransferred:J

.field private totalElapsedTimeMs:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 55
    invoke-static {}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->createInitialBitrateCountryGroupAssignment()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->DEFAULT_INITIAL_BITRATE_COUNTRY_GROUPS:Ljava/util/Map;

    const/4 v0, 0x5

    .line 58
    new-array v1, v0, [J

    fill-array-data v1, :array_0

    sput-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->DEFAULT_INITIAL_BITRATE_ESTIMATES_WIFI:[J

    .line 62
    new-array v1, v0, [J

    fill-array-data v1, :array_1

    sput-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->DEFAULT_INITIAL_BITRATE_ESTIMATES_2G:[J

    .line 66
    new-array v1, v0, [J

    fill-array-data v1, :array_2

    sput-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->DEFAULT_INITIAL_BITRATE_ESTIMATES_3G:[J

    .line 70
    new-array v0, v0, [J

    fill-array-data v0, :array_3

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->DEFAULT_INITIAL_BITRATE_ESTIMATES_4G:[J

    return-void

    :array_0
    .array-data 8
        0x56f9a0
        0x3567e0
        0x1e8480
        0x10c8e0
        0x72bf0
    .end array-data

    :array_1
    .array-data 8
        0x30d40
        0x24220
        0x203a0
        0x1c138
        0x17318
    .end array-data

    :array_2
    .array-data 8
        0x2191c0
        0x13d620
        0xecd10
        0xc5c10
        0x77a10
    .end array-data

    :array_3
    .array-data 8
        0x50df20
        0x30d400
        0x1e8480
        0x155cc0
        0xa8750
    .end array-data
.end method

.method public constructor <init>()V
    .locals 6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 258
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    sget-object v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/16 v3, 0x7d0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;-><init>(Landroid/content/Context;Landroid/util/SparseArray;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;Z)V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Landroid/util/SparseArray;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/util/SparseArray<",
            "Ljava/lang/Long;",
            ">;I",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;",
            "Z)V"
        }
    .end annotation

    .line 271
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 272
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->context:Landroid/content/Context;

    .line 273
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->initialBitrateEstimates:Landroid/util/SparseArray;

    .line 274
    new-instance p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;

    invoke-direct {p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;-><init>()V

    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;

    .line 275
    new-instance p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;

    invoke-direct {p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;-><init>(I)V

    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->slidingPercentile:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;

    .line 276
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    if-nez p1, :cond_1

    const/4 p2, 0x0

    goto :goto_1

    .line 278
    :cond_1
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getNetworkType(Landroid/content/Context;)I

    move-result p2

    :goto_1
    iput p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->networkType:I

    .line 279
    invoke-direct {p0, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->getInitialBitrateEstimateForNetworkType(I)J

    move-result-wide p2

    iput-wide p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->bitrateEstimate:J

    if-eqz p1, :cond_2

    if-eqz p5, :cond_2

    .line 283
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$ConnectivityActionReceiver;->getInstance(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$ConnectivityActionReceiver;

    move-result-object p1

    .line 284
    invoke-virtual {p1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$ConnectivityActionReceiver;->register(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;)V

    :cond_2
    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;Landroid/util/SparseArray;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;ZLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$1;)V
    .locals 0

    .line 48
    invoke-direct/range {p0 .. p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;-><init>(Landroid/content/Context;Landroid/util/SparseArray;ILorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;Z)V

    return-void
.end method

.method static synthetic access$100(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;)V
    .locals 0

    .line 48
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->onConnectivityAction()V

    return-void
.end method

.method private static createInitialBitrateCountryGroupAssignment()Ljava/util/Map;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[I>;"
        }
    .end annotation

    .line 490
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 491
    filled-new-array {v1, v1, v2, v2}, [I

    move-result-object v3

    const-string v4, "AD"

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x4

    .line 492
    filled-new-array {v1, v3, v3, v3}, [I

    move-result-object v4

    const-string v5, "AE"

    invoke-virtual {v0, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v4, 0x3

    .line 493
    filled-new-array {v3, v3, v4, v4}, [I

    move-result-object v5

    const-string v6, "AF"

    invoke-virtual {v0, v6, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 494
    const-string v5, "AG"

    filled-new-array {v4, v1, v2, v1}, [I

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 495
    const-string v5, "AI"

    filled-new-array {v1, v2, v2, v4}, [I

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v5, 0x2

    .line 496
    filled-new-array {v1, v5, v2, v1}, [I

    move-result-object v6

    const-string v7, "AL"

    invoke-virtual {v0, v7, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 497
    const-string v6, "AM"

    filled-new-array {v5, v5, v5, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 498
    const-string v6, "AO"

    filled-new-array {v4, v3, v5, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 499
    const-string v6, "AR"

    filled-new-array {v5, v4, v5, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 500
    const-string v6, "AS"

    filled-new-array {v4, v2, v3, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 501
    const-string v6, "AT"

    filled-new-array {v2, v4, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 502
    const-string v6, "AU"

    filled-new-array {v2, v4, v2, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 503
    const-string v6, "AW"

    filled-new-array {v1, v1, v2, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 504
    const-string v6, "AX"

    filled-new-array {v2, v4, v2, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 505
    const-string v6, "AZ"

    filled-new-array {v4, v4, v4, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 506
    const-string v6, "BA"

    filled-new-array {v1, v1, v2, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 507
    const-string v6, "BB"

    filled-new-array {v2, v5, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 508
    const-string v6, "BD"

    filled-new-array {v5, v1, v4, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 509
    const-string v6, "BE"

    filled-new-array {v2, v2, v2, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 510
    const-string v6, "BF"

    filled-new-array {v3, v3, v3, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 511
    const-string v6, "BG"

    filled-new-array {v2, v1, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 512
    const-string v6, "BH"

    filled-new-array {v5, v1, v4, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 513
    const-string v6, "BI"

    filled-new-array {v3, v3, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 514
    const-string v6, "BJ"

    filled-new-array {v3, v3, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 515
    const-string v6, "BL"

    filled-new-array {v1, v2, v5, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 516
    const-string v6, "BM"

    filled-new-array {v1, v5, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 517
    const-string v6, "BN"

    filled-new-array {v3, v1, v4, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 518
    const-string v6, "BO"

    filled-new-array {v1, v5, v4, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 519
    const-string v6, "BQ"

    filled-new-array {v1, v1, v5, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 520
    const-string v6, "BR"

    filled-new-array {v5, v4, v4, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 521
    const-string v6, "BS"

    filled-new-array {v5, v1, v1, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 522
    const-string v6, "BT"

    filled-new-array {v4, v2, v4, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 523
    const-string v6, "BW"

    filled-new-array {v3, v3, v1, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 524
    const-string v6, "BY"

    filled-new-array {v2, v1, v1, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 525
    const-string v6, "BZ"

    filled-new-array {v5, v5, v5, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 526
    const-string v6, "CA"

    filled-new-array {v2, v4, v1, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 527
    const-string v6, "CD"

    filled-new-array {v3, v3, v5, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 528
    const-string v6, "CF"

    filled-new-array {v3, v3, v4, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 529
    const-string v6, "CG"

    filled-new-array {v4, v3, v5, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 530
    const-string v6, "CH"

    filled-new-array {v2, v2, v1, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 531
    const-string v6, "CI"

    filled-new-array {v4, v3, v4, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 532
    const-string v6, "CK"

    filled-new-array {v5, v3, v1, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 533
    const-string v6, "CL"

    filled-new-array {v1, v5, v5, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 534
    const-string v6, "CM"

    filled-new-array {v4, v3, v4, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 535
    const-string v6, "CN"

    filled-new-array {v5, v2, v5, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 536
    const-string v6, "CO"

    filled-new-array {v5, v4, v5, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 537
    const-string v6, "CR"

    filled-new-array {v5, v4, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 538
    const-string v6, "CU"

    filled-new-array {v3, v3, v4, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 539
    const-string v6, "CV"

    filled-new-array {v5, v4, v1, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 540
    const-string v6, "CW"

    filled-new-array {v1, v1, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 541
    const-string v6, "CY"

    filled-new-array {v1, v1, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 542
    const-string v6, "CZ"

    filled-new-array {v2, v1, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 543
    const-string v6, "DE"

    filled-new-array {v2, v1, v1, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 544
    const-string v6, "DJ"

    filled-new-array {v3, v4, v3, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 545
    const-string v6, "DK"

    filled-new-array {v2, v2, v1, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 546
    const-string v6, "DM"

    filled-new-array {v1, v2, v1, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 547
    const-string v6, "DO"

    filled-new-array {v4, v4, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 548
    const-string v6, "DZ"

    filled-new-array {v4, v4, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 549
    const-string v6, "EC"

    filled-new-array {v5, v4, v3, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 550
    const-string v6, "EE"

    filled-new-array {v2, v1, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 551
    const-string v6, "EG"

    filled-new-array {v4, v3, v5, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 552
    const-string v6, "EH"

    filled-new-array {v5, v2, v4, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 553
    const-string v6, "ER"

    filled-new-array {v3, v5, v5, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 554
    const-string v6, "ES"

    filled-new-array {v2, v1, v1, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 555
    const-string v6, "ET"

    filled-new-array {v3, v3, v3, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 556
    const-string v6, "FI"

    filled-new-array {v2, v2, v1, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 557
    const-string v6, "FJ"

    filled-new-array {v4, v2, v4, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 558
    const-string v6, "FK"

    filled-new-array {v4, v3, v5, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 559
    const-string v6, "FM"

    filled-new-array {v3, v2, v3, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 560
    const-string v6, "FO"

    filled-new-array {v2, v2, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 561
    const-string v6, "FR"

    filled-new-array {v1, v2, v4, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 562
    const-string v6, "GA"

    filled-new-array {v4, v4, v5, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 563
    const-string v6, "GB"

    filled-new-array {v2, v1, v4, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 564
    const-string v6, "GD"

    filled-new-array {v5, v2, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 565
    const-string v6, "GE"

    filled-new-array {v1, v1, v1, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 566
    const-string v6, "GF"

    filled-new-array {v5, v4, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 567
    const-string v6, "GG"

    filled-new-array {v2, v1, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 568
    const-string v6, "GH"

    filled-new-array {v4, v4, v5, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 569
    const-string v6, "GI"

    filled-new-array {v2, v2, v2, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 570
    const-string v6, "GL"

    filled-new-array {v5, v5, v2, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 571
    const-string v6, "GM"

    filled-new-array {v3, v3, v4, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 572
    const-string v6, "GN"

    filled-new-array {v4, v3, v3, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 573
    const-string v6, "GP"

    filled-new-array {v5, v1, v1, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 574
    const-string v6, "GQ"

    filled-new-array {v3, v3, v4, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 575
    const-string v6, "GR"

    filled-new-array {v1, v1, v2, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 576
    const-string v6, "GT"

    filled-new-array {v4, v4, v4, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 577
    const-string v6, "GU"

    filled-new-array {v1, v5, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 578
    const-string v6, "GW"

    filled-new-array {v3, v3, v3, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 579
    const-string v6, "GY"

    filled-new-array {v4, v5, v1, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 580
    const-string v6, "HK"

    filled-new-array {v2, v5, v4, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 581
    const-string v6, "HN"

    filled-new-array {v4, v5, v4, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 582
    const-string v6, "HR"

    filled-new-array {v1, v1, v2, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 583
    const-string v6, "HT"

    filled-new-array {v3, v3, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 584
    const-string v6, "HU"

    filled-new-array {v2, v1, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 585
    const-string v6, "ID"

    filled-new-array {v4, v5, v4, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 586
    const-string v6, "IE"

    filled-new-array {v1, v2, v1, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 587
    const-string v6, "IL"

    filled-new-array {v2, v2, v5, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 588
    const-string v6, "IM"

    filled-new-array {v2, v2, v2, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 589
    const-string v6, "IN"

    filled-new-array {v5, v5, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 590
    const-string v6, "IO"

    filled-new-array {v3, v5, v5, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 591
    const-string v6, "IQ"

    filled-new-array {v4, v4, v3, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 592
    const-string v6, "IR"

    filled-new-array {v4, v2, v5, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 593
    const-string v6, "IS"

    filled-new-array {v2, v1, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 594
    const-string v6, "IT"

    filled-new-array {v1, v2, v1, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 595
    const-string v6, "JE"

    filled-new-array {v1, v2, v2, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 596
    const-string v6, "JM"

    filled-new-array {v5, v4, v4, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 597
    const-string v6, "JO"

    filled-new-array {v1, v5, v1, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 598
    const-string v6, "JP"

    filled-new-array {v2, v5, v1, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 599
    const-string v6, "KE"

    filled-new-array {v4, v3, v3, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 600
    const-string v6, "KG"

    filled-new-array {v1, v1, v5, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 601
    const-string v6, "KH"

    filled-new-array {v1, v2, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 602
    const-string v6, "KI"

    filled-new-array {v3, v3, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 603
    const-string v6, "KM"

    filled-new-array {v3, v4, v5, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 604
    const-string v6, "KN"

    filled-new-array {v1, v2, v1, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 605
    const-string v6, "KP"

    filled-new-array {v3, v5, v3, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 606
    const-string v6, "KR"

    filled-new-array {v2, v1, v1, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 607
    const-string v6, "KW"

    filled-new-array {v5, v4, v1, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 608
    const-string v6, "KY"

    filled-new-array {v1, v1, v2, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 609
    const-string v6, "KZ"

    filled-new-array {v1, v5, v5, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 610
    const-string v6, "LA"

    filled-new-array {v5, v5, v1, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 611
    const-string v6, "LB"

    filled-new-array {v4, v5, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 612
    const-string v6, "LC"

    filled-new-array {v1, v1, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 613
    const-string v6, "LI"

    filled-new-array {v2, v2, v5, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 614
    const-string v6, "LK"

    filled-new-array {v5, v1, v5, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 615
    const-string v6, "LR"

    filled-new-array {v4, v3, v4, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 616
    const-string v6, "LS"

    filled-new-array {v4, v4, v5, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 617
    const-string v6, "LT"

    filled-new-array {v2, v2, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 618
    const-string v6, "LU"

    filled-new-array {v2, v2, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 619
    const-string v6, "LV"

    filled-new-array {v2, v2, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 620
    const-string v6, "LY"

    filled-new-array {v3, v3, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 621
    const-string v6, "MA"

    filled-new-array {v5, v1, v5, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 622
    const-string v6, "MC"

    filled-new-array {v2, v2, v2, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 623
    const-string v6, "MD"

    filled-new-array {v1, v1, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 624
    const-string v6, "ME"

    filled-new-array {v1, v5, v1, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 625
    const-string v6, "MF"

    filled-new-array {v1, v1, v1, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 626
    const-string v6, "MG"

    filled-new-array {v4, v3, v5, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 627
    const-string v6, "MH"

    filled-new-array {v3, v2, v5, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 628
    const-string v6, "MK"

    filled-new-array {v1, v2, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 629
    const-string v6, "ML"

    filled-new-array {v3, v3, v5, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 630
    const-string v6, "MM"

    filled-new-array {v4, v4, v1, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 631
    const-string v6, "MN"

    filled-new-array {v5, v4, v5, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 632
    const-string v6, "MO"

    filled-new-array {v2, v2, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 633
    const-string v6, "MP"

    filled-new-array {v2, v5, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 634
    const-string v6, "MQ"

    filled-new-array {v5, v1, v1, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 635
    const-string v6, "MR"

    filled-new-array {v3, v5, v3, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 636
    const-string v6, "MS"

    filled-new-array {v1, v5, v4, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 637
    const-string v6, "MT"

    filled-new-array {v2, v1, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 638
    const-string v6, "MU"

    filled-new-array {v5, v5, v4, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 639
    const-string v6, "MV"

    filled-new-array {v3, v4, v2, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 640
    const-string v6, "MW"

    filled-new-array {v4, v5, v1, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 641
    const-string v6, "MX"

    filled-new-array {v5, v3, v3, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 642
    const-string v6, "MY"

    filled-new-array {v5, v5, v4, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 643
    const-string v6, "MZ"

    filled-new-array {v4, v4, v5, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 644
    const-string v6, "NA"

    filled-new-array {v4, v4, v5, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 645
    const-string v6, "NC"

    filled-new-array {v5, v2, v4, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 646
    const-string v6, "NE"

    filled-new-array {v3, v3, v3, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 647
    const-string v6, "NF"

    filled-new-array {v1, v5, v5, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 648
    const-string v6, "NG"

    filled-new-array {v4, v3, v4, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 649
    const-string v6, "NI"

    filled-new-array {v4, v4, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 650
    const-string v6, "NL"

    filled-new-array {v2, v5, v4, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 651
    const-string v6, "NO"

    filled-new-array {v2, v1, v1, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 652
    const-string v6, "NP"

    filled-new-array {v5, v5, v5, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 653
    const-string v6, "NR"

    filled-new-array {v3, v2, v4, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 654
    const-string v6, "NZ"

    filled-new-array {v2, v2, v1, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 655
    const-string v6, "OM"

    filled-new-array {v4, v5, v1, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 656
    const-string v6, "PA"

    filled-new-array {v1, v4, v4, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 657
    const-string v6, "PE"

    filled-new-array {v5, v4, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 658
    const-string v6, "PF"

    filled-new-array {v5, v5, v2, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 659
    const-string v6, "PG"

    filled-new-array {v3, v4, v4, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 660
    const-string v6, "PH"

    filled-new-array {v4, v2, v4, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 661
    const-string v6, "PK"

    filled-new-array {v4, v4, v4, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 662
    const-string v6, "PL"

    filled-new-array {v1, v2, v1, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 663
    const-string v6, "PM"

    filled-new-array {v2, v5, v5, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 664
    const-string v6, "PR"

    filled-new-array {v1, v5, v4, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 665
    const-string v6, "PS"

    filled-new-array {v4, v4, v5, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 666
    const-string v6, "PT"

    filled-new-array {v1, v1, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 667
    const-string v6, "PW"

    filled-new-array {v5, v1, v5, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 668
    const-string v6, "PY"

    filled-new-array {v5, v2, v5, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 669
    const-string v6, "QA"

    filled-new-array {v5, v5, v1, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 670
    const-string v6, "RE"

    filled-new-array {v1, v2, v5, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 671
    const-string v6, "RO"

    filled-new-array {v2, v1, v1, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 672
    const-string v6, "RS"

    filled-new-array {v1, v5, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 673
    const-string v6, "RU"

    filled-new-array {v2, v1, v1, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 674
    const-string v6, "RW"

    filled-new-array {v3, v3, v5, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 675
    const-string v6, "SA"

    filled-new-array {v5, v5, v5, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 676
    const-string v6, "SB"

    filled-new-array {v3, v3, v4, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 677
    const-string v6, "SC"

    filled-new-array {v3, v5, v2, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 678
    const-string v6, "SD"

    filled-new-array {v3, v3, v3, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 679
    const-string v6, "SE"

    filled-new-array {v2, v1, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 680
    const-string v6, "SG"

    filled-new-array {v2, v5, v4, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 681
    const-string v6, "SH"

    filled-new-array {v3, v3, v5, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 682
    const-string v6, "SI"

    filled-new-array {v2, v2, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 683
    const-string v6, "SJ"

    filled-new-array {v5, v2, v5, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 684
    const-string v6, "SK"

    filled-new-array {v2, v1, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 685
    const-string v6, "SL"

    filled-new-array {v3, v4, v4, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 686
    const-string v6, "SM"

    filled-new-array {v2, v2, v5, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 687
    const-string v6, "SN"

    filled-new-array {v4, v3, v3, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 688
    const-string v6, "SO"

    filled-new-array {v4, v3, v3, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 689
    const-string v6, "SR"

    filled-new-array {v5, v5, v1, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 690
    const-string v6, "SS"

    filled-new-array {v3, v4, v3, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 691
    const-string v6, "ST"

    filled-new-array {v4, v3, v5, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 692
    const-string v6, "SV"

    filled-new-array {v5, v4, v4, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 693
    const-string v6, "SX"

    filled-new-array {v5, v3, v1, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 694
    const-string v6, "SY"

    filled-new-array {v3, v4, v5, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 695
    const-string v6, "SZ"

    filled-new-array {v3, v3, v4, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 696
    const-string v6, "TC"

    filled-new-array {v1, v5, v1, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 697
    const-string v6, "TD"

    filled-new-array {v3, v3, v3, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 698
    const-string v6, "TG"

    filled-new-array {v4, v4, v1, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 699
    const-string v6, "TH"

    filled-new-array {v1, v4, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 700
    const-string v6, "TJ"

    filled-new-array {v3, v3, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 701
    const-string v6, "TL"

    filled-new-array {v3, v5, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 702
    const-string v6, "TM"

    filled-new-array {v3, v1, v5, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 703
    const-string v6, "TN"

    filled-new-array {v5, v5, v1, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 704
    const-string v6, "TO"

    filled-new-array {v4, v4, v4, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 705
    const-string v6, "TR"

    filled-new-array {v5, v5, v1, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 706
    const-string v6, "TT"

    filled-new-array {v1, v4, v1, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 707
    const-string v6, "TV"

    filled-new-array {v3, v5, v5, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 708
    const-string v6, "TW"

    filled-new-array {v2, v2, v2, v2}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 709
    const-string v6, "TZ"

    filled-new-array {v4, v4, v3, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 710
    const-string v6, "UA"

    filled-new-array {v2, v5, v1, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 711
    const-string v6, "UG"

    filled-new-array {v3, v4, v4, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 712
    const-string v6, "US"

    filled-new-array {v1, v1, v4, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 713
    const-string v6, "UY"

    filled-new-array {v5, v5, v1, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 714
    const-string v6, "UZ"

    filled-new-array {v5, v5, v5, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 715
    const-string v6, "VA"

    filled-new-array {v1, v5, v3, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 716
    const-string v6, "VC"

    filled-new-array {v5, v2, v5, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 717
    const-string v6, "VE"

    filled-new-array {v3, v3, v3, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 718
    const-string v6, "VG"

    filled-new-array {v4, v2, v1, v4}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 719
    const-string v6, "VI"

    filled-new-array {v1, v1, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 720
    const-string v6, "VN"

    filled-new-array {v2, v5, v3, v3}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 721
    const-string v6, "VU"

    filled-new-array {v3, v1, v4, v1}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 722
    const-string v6, "WS"

    filled-new-array {v4, v4, v4, v5}, [I

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 723
    const-string v6, "XK"

    filled-new-array {v1, v5, v1, v2}, [I

    move-result-object v2

    invoke-virtual {v0, v6, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 724
    const-string v2, "YE"

    filled-new-array {v3, v3, v3, v4}, [I

    move-result-object v6

    invoke-virtual {v0, v2, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 725
    const-string v2, "YT"

    filled-new-array {v5, v5, v5, v4}, [I

    move-result-object v6

    invoke-virtual {v0, v2, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 726
    const-string v2, "ZA"

    filled-new-array {v5, v3, v5, v5}, [I

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 727
    const-string v2, "ZM"

    filled-new-array {v4, v5, v5, v1}, [I

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 728
    const-string v2, "ZW"

    filled-new-array {v4, v4, v5, v1}, [I

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 729
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method private getInitialBitrateEstimateForNetworkType(I)J
    .locals 2

    .line 415
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->initialBitrateEstimates:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    if-nez p1, :cond_0

    .line 417
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->initialBitrateEstimates:Landroid/util/SparseArray;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    :cond_0
    if-nez p1, :cond_1

    const-wide/32 v0, 0xf4240

    .line 420
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    .line 422
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public static declared-synchronized getSingletonInstance(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;
    .locals 2

    const-class v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;

    monitor-enter v0

    .line 227
    :try_start_0
    sget-object v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->singletonInstance:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;

    if-nez v1, :cond_0

    .line 228
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;

    invoke-direct {v1, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$Builder;->build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;

    move-result-object p0

    sput-object p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->singletonInstance:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;

    .line 230
    :cond_0
    sget-object p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->singletonInstance:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;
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

.method static synthetic lambda$maybeNotifyBandwidthSample$0(IJJLorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter$EventListener;)V
    .locals 2

    move-wide v0, p1

    move p1, p0

    move-object p0, p5

    move-wide p4, p3

    move-wide p2, v0

    .line 411
    invoke-interface/range {p0 .. p5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter$EventListener;->onBandwidthSample(IJJ)V

    return-void
.end method

.method private maybeNotifyBandwidthSample(IJJ)V
    .locals 7

    if-nez p1, :cond_0

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-nez v0, :cond_0

    .line 406
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->lastReportedBitrateEstimate:J

    cmp-long v0, p4, v0

    if-nez v0, :cond_0

    return-void

    .line 409
    :cond_0
    iput-wide p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->lastReportedBitrateEstimate:J

    .line 410
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;

    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$$ExternalSyntheticLambda0;

    move v2, p1

    move-wide v3, p2

    move-wide v5, p4

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter$$ExternalSyntheticLambda0;-><init>(IJJ)V

    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;->dispatch(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher$Event;)V

    return-void
.end method

.method private declared-synchronized onConnectivityAction()V
    .locals 10

    monitor-enter p0

    .line 375
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->networkTypeOverrideSet:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 376
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->networkTypeOverride:I

    goto :goto_0

    .line 377
    :cond_0
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->context:Landroid/content/Context;

    if-nez v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getNetworkType(Landroid/content/Context;)I

    move-result v0

    .line 378
    :goto_0
    iget v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->networkType:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v2, v0, :cond_2

    .line 379
    monitor-exit p0

    return-void

    .line 382
    :cond_2
    :try_start_1
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->networkType:I

    const/4 v2, 0x1

    if-eq v0, v2, :cond_5

    if-eqz v0, :cond_5

    const/16 v2, 0x8

    if-ne v0, v2, :cond_3

    goto :goto_1

    .line 391
    :cond_3
    invoke-direct {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->getInitialBitrateEstimateForNetworkType(I)J

    move-result-wide v2

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->bitrateEstimate:J

    .line 392
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    invoke-interface {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->elapsedRealtime()J

    move-result-wide v2

    .line 393
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->streamCount:I

    if-lez v0, :cond_4

    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->sampleStartTimeMs:J

    sub-long v0, v2, v0

    long-to-int v1, v0

    :cond_4
    move v5, v1

    .line 394
    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->sampleBytesTransferred:J

    iget-wide v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->bitrateEstimate:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v4, p0

    :try_start_2
    invoke-direct/range {v4 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->maybeNotifyBandwidthSample(IJJ)V

    .line 397
    iput-wide v2, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->sampleStartTimeMs:J

    const-wide/16 v0, 0x0

    .line 398
    iput-wide v0, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->sampleBytesTransferred:J

    .line 399
    iput-wide v0, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->totalBytesTransferred:J

    .line 400
    iput-wide v0, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->totalElapsedTimeMs:J

    .line 401
    iget-object v0, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->slidingPercentile:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;

    invoke-virtual {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->reset()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 402
    monitor-exit p0

    return-void

    :cond_5
    :goto_1
    move-object v4, p0

    .line 387
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    move-object v4, p0

    :goto_2
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    :catchall_1
    move-exception v0

    goto :goto_2
.end method


# virtual methods
.method public addEventListener(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter$EventListener;)V
    .locals 1

    .line 315
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;->addListener(Landroid/os/Handler;Ljava/lang/Object;)V

    return-void
.end method

.method public declared-synchronized getBitrateEstimate()J
    .locals 2

    monitor-enter p0

    .line 304
    :try_start_0
    iget-wide v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->bitrateEstimate:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public getTransferListener()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;
    .locals 0

    return-object p0
.end method

.method public declared-synchronized onBytesTransferred(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;ZI)V
    .locals 0

    monitor-enter p0

    if-nez p3, :cond_0

    .line 344
    monitor-exit p0

    return-void

    .line 346
    :cond_0
    :try_start_0
    iget-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->sampleBytesTransferred:J

    int-to-long p3, p4

    add-long/2addr p1, p3

    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->sampleBytesTransferred:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 347
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized onTransferEnd(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Z)V
    .locals 10

    monitor-enter p0

    if-nez p3, :cond_0

    .line 352
    monitor-exit p0

    return-void

    .line 354
    :cond_0
    :try_start_0
    iget p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->streamCount:I

    const/4 p2, 0x1

    if-lez p1, :cond_1

    move p1, p2

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 355
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->elapsedRealtime()J

    move-result-wide v0

    .line 356
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->sampleStartTimeMs:J

    sub-long v2, v0, v2

    long-to-int v5, v2

    .line 357
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->totalElapsedTimeMs:J

    int-to-long v6, v5

    add-long/2addr v2, v6

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->totalElapsedTimeMs:J

    .line 358
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->totalBytesTransferred:J

    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->sampleBytesTransferred:J

    add-long/2addr v2, v6

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->totalBytesTransferred:J

    if-lez v5, :cond_4

    long-to-float p1, v6

    const/high16 p3, 0x45fa0000    # 8000.0f

    mul-float/2addr p1, p3

    int-to-float p3, v5

    div-float/2addr p1, p3

    .line 361
    iget-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->slidingPercentile:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;

    long-to-double v2, v6

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-int v2, v2

    invoke-virtual {p3, v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->addSample(IF)V

    .line 362
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->totalElapsedTimeMs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-wide/16 v6, 0x7d0

    cmp-long p1, v2, v6

    if-gez p1, :cond_2

    :try_start_1
    iget-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->totalBytesTransferred:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-wide/32 v6, 0x80000

    cmp-long p1, v2, v6

    if-ltz p1, :cond_3

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object p1, v0

    move-object v4, p0

    goto :goto_4

    .line 364
    :cond_2
    :goto_1
    :try_start_2
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->slidingPercentile:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;

    const/high16 p3, 0x3f000000    # 0.5f

    invoke-virtual {p1, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/SlidingPercentile;->getPercentile(F)F

    move-result p1

    float-to-long v2, p1

    iput-wide v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->bitrateEstimate:J

    .line 366
    :cond_3
    iget-wide v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->sampleBytesTransferred:J

    iget-wide v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->bitrateEstimate:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object v4, p0

    :try_start_3
    invoke-direct/range {v4 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->maybeNotifyBandwidthSample(IJJ)V

    .line 367
    iput-wide v0, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->sampleStartTimeMs:J

    const-wide/16 v0, 0x0

    .line 368
    iput-wide v0, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->sampleBytesTransferred:J

    goto :goto_2

    :cond_4
    move-object v4, p0

    .line 370
    :goto_2
    iget p1, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->streamCount:I

    sub-int/2addr p1, p2

    iput p1, v4, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->streamCount:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 371
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    move-object v4, p0

    :goto_3
    move-object p1, v0

    :goto_4
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw p1

    :catchall_2
    move-exception v0

    goto :goto_3
.end method

.method public onTransferInitializing(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Z)V
    .locals 0

    return-void
.end method

.method public declared-synchronized onTransferStart(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSpec;Z)V
    .locals 0

    monitor-enter p0

    if-nez p3, :cond_0

    .line 332
    monitor-exit p0

    return-void

    .line 334
    :cond_0
    :try_start_0
    iget p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->streamCount:I

    if-nez p1, :cond_1

    .line 335
    iget-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->clock:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;

    invoke-interface {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Clock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->sampleStartTimeMs:J

    .line 337
    :cond_1
    iget p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->streamCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->streamCount:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 338
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public removeEventListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/BandwidthMeter$EventListener;)V
    .locals 1

    .line 320
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->eventDispatcher:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;

    invoke-virtual {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/EventDispatcher;->removeListener(Ljava/lang/Object;)V

    return-void
.end method

.method public declared-synchronized setNetworkTypeOverride(I)V
    .locals 0

    monitor-enter p0

    .line 297
    :try_start_0
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->networkTypeOverride:I

    const/4 p1, 0x1

    .line 298
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->networkTypeOverrideSet:Z

    .line 299
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultBandwidthMeter;->onConnectivityAction()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 300
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
