.class public final Landroidx/media3/cast/CastTimeline$ItemData;
.super Ljava/lang/Object;
.source "CastTimeline.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/cast/CastTimeline;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ItemData"
.end annotation


# static fields
.field public static final EMPTY:Landroidx/media3/cast/CastTimeline$ItemData;

.field static final UNKNOWN_CONTENT_ID:Ljava/lang/String; = "UNKNOWN_CONTENT_ID"


# instance fields
.field public final contentId:Ljava/lang/String;

.field public final defaultPositionUs:J

.field public final durationUs:J

.field public final isLive:Z

.field public final mediaItem:Landroidx/media3/common/MediaItem;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 37
    new-instance v0, Landroidx/media3/cast/CastTimeline$ItemData;

    sget-object v6, Landroidx/media3/common/MediaItem;->EMPTY:Landroidx/media3/common/MediaItem;

    const-string v7, "UNKNOWN_CONTENT_ID"

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v7}, Landroidx/media3/cast/CastTimeline$ItemData;-><init>(JJZLandroidx/media3/common/MediaItem;Ljava/lang/String;)V

    sput-object v0, Landroidx/media3/cast/CastTimeline$ItemData;->EMPTY:Landroidx/media3/cast/CastTimeline$ItemData;

    return-void
.end method

.method public constructor <init>(JJZLandroidx/media3/common/MediaItem;Ljava/lang/String;)V
    .locals 0

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    iput-wide p1, p0, Landroidx/media3/cast/CastTimeline$ItemData;->durationUs:J

    .line 78
    iput-wide p3, p0, Landroidx/media3/cast/CastTimeline$ItemData;->defaultPositionUs:J

    .line 79
    iput-boolean p5, p0, Landroidx/media3/cast/CastTimeline$ItemData;->isLive:Z

    .line 80
    iput-object p6, p0, Landroidx/media3/cast/CastTimeline$ItemData;->mediaItem:Landroidx/media3/common/MediaItem;

    .line 81
    iput-object p7, p0, Landroidx/media3/cast/CastTimeline$ItemData;->contentId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public copyWithNewValues(JJZLandroidx/media3/common/MediaItem;Ljava/lang/String;)Landroidx/media3/cast/CastTimeline$ItemData;
    .locals 9

    .line 100
    iget-wide v0, p0, Landroidx/media3/cast/CastTimeline$ItemData;->durationUs:J

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    iget-wide v0, p0, Landroidx/media3/cast/CastTimeline$ItemData;->defaultPositionUs:J

    cmp-long v0, p3, v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Landroidx/media3/cast/CastTimeline$ItemData;->isLive:Z

    if-ne p5, v0, :cond_0

    iget-object v0, p0, Landroidx/media3/cast/CastTimeline$ItemData;->contentId:Ljava/lang/String;

    move-object/from16 v8, p7

    .line 103
    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Landroidx/media3/cast/CastTimeline$ItemData;->mediaItem:Landroidx/media3/common/MediaItem;

    .line 104
    invoke-virtual {p6, v0}, Landroidx/media3/common/MediaItem;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p0

    :cond_0
    move-object/from16 v8, p7

    .line 107
    :cond_1
    new-instance v1, Landroidx/media3/cast/CastTimeline$ItemData;

    move-wide v2, p1

    move-wide v4, p3

    move v6, p5

    move-object v7, p6

    invoke-direct/range {v1 .. v8}, Landroidx/media3/cast/CastTimeline$ItemData;-><init>(JJZLandroidx/media3/common/MediaItem;Ljava/lang/String;)V

    return-object v1
.end method
