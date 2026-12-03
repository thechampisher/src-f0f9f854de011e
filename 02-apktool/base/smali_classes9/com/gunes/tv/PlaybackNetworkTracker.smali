.class public final Lcom/gunes/tv/PlaybackNetworkTracker;
.super Ljava/lang/Object;
.source "PlaybackNetworkTracker.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;,
        Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;,
        Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;,
        Lcom/gunes/tv/PlaybackNetworkTracker$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlaybackNetworkTracker.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlaybackNetworkTracker.kt\ncom/gunes/tv/PlaybackNetworkTracker\n+ 2 MapsJVM.kt\nkotlin/collections/MapsKt__MapsJVMKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,169:1\n72#2,2:170\n72#2,2:173\n1#3:172\n1#3:175\n*S KotlinDebug\n*F\n+ 1 PlaybackNetworkTracker.kt\ncom/gunes/tv/PlaybackNetworkTracker\n*L\n51#1:170,2\n71#1:173,2\n51#1:172\n71#1:175\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0003\u001b\u001c\u001dB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0006J\u0018\u0010\u000b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u00062\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rJ \u0010\u000e\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u00062\u0008\u0010\u000c\u001a\u0004\u0018\u00010\r2\u0006\u0010\u000f\u001a\u00020\u0010J/\u0010\u000e\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u00062\u0008\u0010\u000c\u001a\u0004\u0018\u00010\r2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0006H\u0000\u00a2\u0006\u0002\u0008\u0012J\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u00142\u0006\u0010\n\u001a\u00020\u0006J\u0015\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u000c\u001a\u00020\rH\u0000\u00a2\u0006\u0002\u0008\u0017J\u0015\u0010\u0018\u001a\u00020\r2\u0006\u0010\u000c\u001a\u00020\rH\u0000\u00a2\u0006\u0002\u0008\u0019J\u0010\u0010\u001a\u001a\u00020\u00162\u0006\u0010\u000c\u001a\u00020\rH\u0002R\u001a\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/gunes/tv/PlaybackNetworkTracker;",
        "",
        "<init>",
        "()V",
        "snapshots",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "",
        "Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;",
        "clear",
        "",
        "requestId",
        "recordOpen",
        "url",
        "",
        "recordBytesRead",
        "bytesRead",
        "",
        "nowMs",
        "recordBytesRead$app_release",
        "snapshot",
        "Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;",
        "classifyUrl",
        "Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;",
        "classifyUrl$app_release",
        "unwrapProxiedUrl",
        "unwrapProxiedUrl$app_release",
        "classify",
        "Snapshot",
        "ResourceKind",
        "MutableSnapshot",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field public static final INSTANCE:Lcom/gunes/tv/PlaybackNetworkTracker;

.field private static final snapshots:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/gunes/tv/PlaybackNetworkTracker;

    invoke-direct {v0}, Lcom/gunes/tv/PlaybackNetworkTracker;-><init>()V

    sput-object v0, Lcom/gunes/tv/PlaybackNetworkTracker;->INSTANCE:Lcom/gunes/tv/PlaybackNetworkTracker;

    .line 39
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/gunes/tv/PlaybackNetworkTracker;->snapshots:Ljava/util/concurrent/ConcurrentHashMap;

    const/16 v0, 0x8

    sput v0, Lcom/gunes/tv/PlaybackNetworkTracker;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final classify(Ljava/lang/String;)Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;
    .locals 5

    .line 149
    invoke-virtual {p0, p1}, Lcom/gunes/tv/PlaybackNetworkTracker;->unwrapProxiedUrl$app_release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "toLowerCase(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x3f

    const/4 v1, 0x0

    const/4 v2, 0x2

    .line 150
    invoke-static {p1, v0, v1, v2, v1}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 152
    const-string v3, ".m3u8"

    const/4 v4, 0x0

    invoke-static {v0, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 153
    check-cast p1, Ljava/lang/CharSequence;

    const-string v3, "extension=m3u8"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {p1, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 154
    const-string v3, "/master.txt"

    invoke-static {v0, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 155
    const-string v3, "/playlist.txt"

    invoke-static {v0, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 156
    const-string v3, "/index.txt"

    invoke-static {v0, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 157
    const-string v3, ".mpd"

    invoke-static {v0, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    .line 158
    :cond_0
    const-string v3, ".ts"

    invoke-static {v0, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 159
    const-string v3, "extension=ts"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {p1, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 160
    const-string p1, ".m4s"

    invoke-static {v0, p1, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 161
    const-string p1, ".cmfv"

    invoke-static {v0, p1, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 162
    const-string p1, ".mp4"

    invoke-static {v0, p1, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    move-object p1, v0

    check-cast p1, Ljava/lang/CharSequence;

    const-string v3, "/hls/"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {p1, v3, v4, v2, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 163
    :cond_1
    const-string p1, ".aac"

    invoke-static {v0, p1, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 164
    const-string p1, ".image"

    invoke-static {v0, p1, v4, v2, v1}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    .line 165
    :cond_2
    sget-object p1, Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;->OTHER:Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;

    return-object p1

    .line 164
    :cond_3
    :goto_0
    sget-object p1, Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;->SEGMENT:Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;

    return-object p1

    .line 157
    :cond_4
    :goto_1
    sget-object p1, Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;->PLAYLIST:Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;

    return-object p1
.end method


# virtual methods
.method public final classifyUrl$app_release(Ljava/lang/String;)Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;
    .locals 1

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 122
    invoke-direct {p0, p1}, Lcom/gunes/tv/PlaybackNetworkTracker;->classify(Ljava/lang/String;)Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;

    move-result-object p1

    return-object p1
.end method

.method public final clear(J)V
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_0

    .line 43
    sget-object v0, Lcom/gunes/tv/PlaybackNetworkTracker;->snapshots:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final recordBytesRead(JLjava/lang/String;I)V
    .locals 7

    .line 65
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    move-object v0, p0

    move-wide v1, p1

    move-object v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v6}, Lcom/gunes/tv/PlaybackNetworkTracker;->recordBytesRead$app_release(JLjava/lang/String;IJ)V

    return-void
.end method

.method public final recordBytesRead$app_release(JLjava/lang/String;IJ)V
    .locals 31

    move-object/from16 v0, p3

    move/from16 v1, p4

    move-wide/from16 v2, p5

    const-wide/16 v4, 0x0

    cmp-long v6, p1, v4

    if-lez v6, :cond_c

    .line 69
    move-object v6, v0

    check-cast v6, Ljava/lang/CharSequence;

    if-eqz v6, :cond_b

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto/16 :goto_2

    :cond_0
    if-gtz v1, :cond_1

    goto/16 :goto_3

    .line 71
    :cond_1
    sget-object v6, Lcom/gunes/tv/PlaybackNetworkTracker;->snapshots:Ljava/util/concurrent/ConcurrentHashMap;

    check-cast v6, Ljava/util/concurrent/ConcurrentMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 173
    invoke-interface {v6, v7}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_3

    .line 71
    new-instance v9, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;

    const/16 v29, 0x3ff

    const/16 v30, 0x0

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    const-wide/16 v14, 0x0

    const-wide/16 v16, 0x0

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    const-wide/16 v22, 0x0

    const-wide/16 v24, 0x0

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    invoke-direct/range {v9 .. v30}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;-><init>(JJJJJJJJJIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 174
    invoke-interface {v6, v7, v9}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_2

    move-object v8, v9

    goto :goto_0

    :cond_2
    move-object v8, v6

    .line 71
    :cond_3
    :goto_0
    check-cast v8, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;

    move-object/from16 v6, p0

    .line 72
    invoke-direct {v6, v0}, Lcom/gunes/tv/PlaybackNetworkTracker;->classify(Ljava/lang/String;)Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;

    move-result-object v0

    .line 73
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    monitor-enter v8

    .line 74
    :try_start_0
    invoke-virtual {v8, v2, v3}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->setLastAnyByteAtMs(J)V

    .line 76
    sget-object v7, Lcom/gunes/tv/PlaybackNetworkTracker$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;->ordinal()I

    move-result v9

    aget v7, v7, v9

    const/4 v9, 0x1

    if-eq v7, v9, :cond_6

    const/4 v10, 0x2

    if-eq v7, v10, :cond_5

    const/4 v10, 0x3

    if-ne v7, v10, :cond_4

    goto :goto_1

    :cond_4
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 78
    :cond_5
    invoke-virtual {v8, v2, v3}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->setLastSegmentByteAtMs(J)V

    goto :goto_1

    .line 77
    :cond_6
    invoke-virtual {v8, v2, v3}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->setLastPlaylistByteAtMs(J)V

    .line 82
    :goto_1
    sget-object v7, Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;->SEGMENT:Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;

    if-eq v0, v7, :cond_7

    .line 83
    sget-object v7, Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;->OTHER:Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;

    if-ne v0, v7, :cond_a

    invoke-virtual {v8}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->getLastPlaylistByteAtMs()J

    move-result-wide v10

    cmp-long v0, v10, v4

    if-nez v0, :cond_a

    .line 85
    :cond_7
    invoke-virtual {v8}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->getTotalSegmentBytes()J

    move-result-wide v10

    int-to-long v0, v1

    add-long/2addr v10, v0

    invoke-virtual {v8, v10, v11}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->setTotalSegmentBytes(J)V

    .line 86
    invoke-virtual {v8}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->getWindowBytes()J

    move-result-wide v10

    add-long/2addr v10, v0

    invoke-virtual {v8, v10, v11}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->setWindowBytes(J)V

    .line 87
    invoke-virtual {v8}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->getWindowStartMs()J

    move-result-wide v0

    cmp-long v0, v0, v4

    if-nez v0, :cond_8

    .line 88
    invoke-virtual {v8, v2, v3}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->setWindowStartMs(J)V

    .line 90
    :cond_8
    invoke-virtual {v8}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->getWindowStartMs()J

    move-result-wide v0

    sub-long v0, v2, v0

    const-wide/16 v10, 0x5dc

    cmp-long v7, v0, v10

    if-ltz v7, :cond_a

    .line 92
    invoke-virtual {v8}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->getWindowBytes()J

    move-result-wide v10

    const-wide/16 v12, 0x8

    mul-long/2addr v10, v12

    div-long/2addr v10, v0

    long-to-int v0, v10

    invoke-static {v0, v9}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 93
    invoke-virtual {v8}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->getLastEstimatedSegmentKbps()I

    move-result v1

    if-lez v1, :cond_9

    int-to-double v10, v1

    const-wide v12, 0x3fd999999999999aL    # 0.4

    mul-double/2addr v10, v12

    int-to-double v0, v0

    const-wide v12, 0x3fe3333333333333L    # 0.6

    mul-double/2addr v0, v12

    add-double/2addr v10, v0

    double-to-int v0, v10

    .line 95
    invoke-static {v0, v9}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 94
    :cond_9
    invoke-virtual {v8, v0}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->setLastEstimatedSegmentKbps(I)V

    .line 99
    invoke-virtual {v8, v2, v3}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->setWindowStartMs(J)V

    .line 100
    invoke-virtual {v8, v4, v5}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->setWindowBytes(J)V

    .line 103
    :cond_a
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 73
    monitor-exit v8

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v8

    throw v0

    :cond_b
    :goto_2
    move-object/from16 v6, p0

    return-void

    :cond_c
    :goto_3
    move-object/from16 v6, p0

    return-void
.end method

.method public final recordOpen(JLjava/lang/String;)V
    .locals 28

    move-object/from16 v0, p3

    const-wide/16 v1, 0x0

    cmp-long v1, p1, v1

    if-lez v1, :cond_7

    .line 48
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_6

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    .line 50
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 51
    sget-object v3, Lcom/gunes/tv/PlaybackNetworkTracker;->snapshots:Ljava/util/concurrent/ConcurrentHashMap;

    check-cast v3, Ljava/util/concurrent/ConcurrentMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    .line 170
    invoke-interface {v3, v4}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_2

    .line 51
    new-instance v6, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;

    const/16 v26, 0x3ff

    const/16 v27, 0x0

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    const-wide/16 v17, 0x0

    const-wide/16 v19, 0x0

    const-wide/16 v21, 0x0

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    invoke-direct/range {v6 .. v27}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;-><init>(JJJJJJJJJIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 171
    invoke-interface {v3, v4, v6}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_1

    move-object v5, v6

    goto :goto_0

    :cond_1
    move-object v5, v3

    .line 51
    :cond_2
    :goto_0
    check-cast v5, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;

    move-object/from16 v3, p0

    .line 52
    invoke-direct {v3, v0}, Lcom/gunes/tv/PlaybackNetworkTracker;->classify(Ljava/lang/String;)Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;

    move-result-object v0

    .line 53
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    monitor-enter v5

    .line 54
    :try_start_0
    invoke-virtual {v5, v1, v2}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->setLastAnyOpenAtMs(J)V

    .line 56
    sget-object v4, Lcom/gunes/tv/PlaybackNetworkTracker$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Lcom/gunes/tv/PlaybackNetworkTracker$ResourceKind;->ordinal()I

    move-result v0

    aget v0, v4, v0

    const/4 v4, 0x1

    if-eq v0, v4, :cond_5

    const/4 v4, 0x2

    if-eq v0, v4, :cond_4

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    goto :goto_1

    :cond_3
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 58
    :cond_4
    invoke-virtual {v5, v1, v2}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->setLastSegmentOpenAtMs(J)V

    goto :goto_1

    .line 57
    :cond_5
    invoke-virtual {v5, v1, v2}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->setLastPlaylistOpenAtMs(J)V

    .line 61
    :goto_1
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    monitor-exit v5

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v5

    throw v0

    :cond_6
    :goto_2
    move-object/from16 v3, p0

    return-void

    :cond_7
    move-object/from16 v3, p0

    return-void
.end method

.method public final snapshot(J)Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;
    .locals 18

    .line 107
    sget-object v0, Lcom/gunes/tv/PlaybackNetworkTracker;->snapshots:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;

    if-nez v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 108
    :cond_0
    monitor-enter v1

    .line 109
    :try_start_0
    new-instance v2, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;

    .line 110
    invoke-virtual {v1}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->getLastAnyOpenAtMs()J

    move-result-wide v3

    .line 111
    invoke-virtual {v1}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->getLastAnyByteAtMs()J

    move-result-wide v5

    .line 112
    invoke-virtual {v1}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->getLastPlaylistOpenAtMs()J

    move-result-wide v7

    .line 113
    invoke-virtual {v1}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->getLastPlaylistByteAtMs()J

    move-result-wide v9

    .line 114
    invoke-virtual {v1}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->getLastSegmentOpenAtMs()J

    move-result-wide v11

    .line 115
    invoke-virtual {v1}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->getLastSegmentByteAtMs()J

    move-result-wide v13

    .line 116
    invoke-virtual {v1}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->getLastEstimatedSegmentKbps()I

    move-result v15

    .line 117
    invoke-virtual {v1}, Lcom/gunes/tv/PlaybackNetworkTracker$MutableSnapshot;->getTotalSegmentBytes()J

    move-result-wide v16

    .line 109
    invoke-direct/range {v2 .. v17}, Lcom/gunes/tv/PlaybackNetworkTracker$Snapshot;-><init>(JJJJJJIJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 108
    monitor-exit v1

    return-object v2

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public final unwrapProxiedUrl$app_release(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 125
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const-string v2, "/proxy?"

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x7

    .line 129
    const-string/jumbo v2, "url="

    const/4 v3, 0x1

    invoke-static {p1, v2, v0, v3}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;IZ)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 131
    :cond_1
    const-string v2, "&url="

    invoke-static {v1, v2, v0, v3}, Lkotlin/text/StringsKt;->indexOf(Ljava/lang/CharSequence;Ljava/lang/String;IZ)I

    move-result v0

    if-ltz v0, :cond_2

    add-int/2addr v0, v3

    goto :goto_0

    :cond_2
    const/4 v0, -0x1

    :goto_0
    if-gez v0, :cond_3

    :goto_1
    return-object p1

    :cond_3
    add-int/lit8 v3, v0, 0x4

    .line 137
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/16 v2, 0x26

    const/4 v4, 0x0

    .line 138
    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v2

    if-ltz v2, :cond_4

    if-ge v2, v0, :cond_4

    move v0, v2

    :cond_4
    const/4 v5, 0x4

    const/4 v6, 0x0

    const/16 v2, 0x23

    const/4 v4, 0x0

    .line 140
    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v1

    if-ltz v1, :cond_5

    if-ge v1, v0, :cond_5

    move v0, v1

    .line 142
    :cond_5
    invoke-virtual {p1, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "substring(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 143
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/gunes/tv/PlaybackNetworkTracker;

    .line 144
    const-string v1, "UTF-8"

    invoke-static {v0, v1}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 143
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 145
    :goto_2
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_3

    :cond_6
    move-object p1, v0

    :goto_3
    check-cast p1, Ljava/lang/String;

    return-object p1
.end method
