.class public final Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;
.super Ljava/lang/Object;
.source "LoadEventInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/exoplayer/source/LoadEventInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private bytesLoaded:J

.field private dataSpec:Landroidx/media3/datasource/DataSpec;

.field private elapsedRealtimeMs:J

.field private loadDurationMs:J

.field private loadTaskId:J

.field private responseHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private steeredPathwayId:Ljava/lang/String;

.field private uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(JLandroidx/media3/datasource/DataSpec;J)V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-wide p1, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->loadTaskId:J

    .line 53
    iput-object p3, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->dataSpec:Landroidx/media3/datasource/DataSpec;

    .line 54
    iget-object p1, p3, Landroidx/media3/datasource/DataSpec;->uri:Landroid/net/Uri;

    iput-object p1, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->uri:Landroid/net/Uri;

    .line 55
    iput-wide p4, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->elapsedRealtimeMs:J

    .line 56
    invoke-static {}, Lcom/google/common/collect/ImmutableMap;->of()Lcom/google/common/collect/ImmutableMap;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->responseHeaders:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>(Landroidx/media3/exoplayer/source/LoadEventInfo;)V
    .locals 2

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iget-wide v0, p1, Landroidx/media3/exoplayer/source/LoadEventInfo;->loadTaskId:J

    iput-wide v0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->loadTaskId:J

    .line 66
    iget-object v0, p1, Landroidx/media3/exoplayer/source/LoadEventInfo;->dataSpec:Landroidx/media3/datasource/DataSpec;

    iput-object v0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->dataSpec:Landroidx/media3/datasource/DataSpec;

    .line 67
    iget-object v0, p1, Landroidx/media3/exoplayer/source/LoadEventInfo;->uri:Landroid/net/Uri;

    iput-object v0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->uri:Landroid/net/Uri;

    .line 68
    iget-object v0, p1, Landroidx/media3/exoplayer/source/LoadEventInfo;->responseHeaders:Ljava/util/Map;

    iput-object v0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->responseHeaders:Ljava/util/Map;

    .line 69
    iget-wide v0, p1, Landroidx/media3/exoplayer/source/LoadEventInfo;->elapsedRealtimeMs:J

    iput-wide v0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->elapsedRealtimeMs:J

    .line 70
    iget-wide v0, p1, Landroidx/media3/exoplayer/source/LoadEventInfo;->loadDurationMs:J

    iput-wide v0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->loadDurationMs:J

    .line 71
    iget-wide v0, p1, Landroidx/media3/exoplayer/source/LoadEventInfo;->bytesLoaded:J

    iput-wide v0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->bytesLoaded:J

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/exoplayer/source/LoadEventInfo;Landroidx/media3/exoplayer/source/LoadEventInfo$1;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;-><init>(Landroidx/media3/exoplayer/source/LoadEventInfo;)V

    return-void
.end method

.method static synthetic access$100(Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;)J
    .locals 2

    .line 34
    iget-wide v0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->loadTaskId:J

    return-wide v0
.end method

.method static synthetic access$200(Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;)Landroidx/media3/datasource/DataSpec;
    .locals 0

    .line 34
    iget-object p0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->dataSpec:Landroidx/media3/datasource/DataSpec;

    return-object p0
.end method

.method static synthetic access$300(Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;)Landroid/net/Uri;
    .locals 0

    .line 34
    iget-object p0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->uri:Landroid/net/Uri;

    return-object p0
.end method

.method static synthetic access$400(Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;)Ljava/lang/String;
    .locals 0

    .line 34
    iget-object p0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->steeredPathwayId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;)Ljava/util/Map;
    .locals 0

    .line 34
    iget-object p0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->responseHeaders:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$600(Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;)J
    .locals 2

    .line 34
    iget-wide v0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->elapsedRealtimeMs:J

    return-wide v0
.end method

.method static synthetic access$700(Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;)J
    .locals 2

    .line 34
    iget-wide v0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->loadDurationMs:J

    return-wide v0
.end method

.method static synthetic access$800(Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;)J
    .locals 2

    .line 34
    iget-wide v0, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->bytesLoaded:J

    return-wide v0
.end method


# virtual methods
.method public build()Landroidx/media3/exoplayer/source/LoadEventInfo;
    .locals 2

    .line 178
    new-instance v0, Landroidx/media3/exoplayer/source/LoadEventInfo;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/media3/exoplayer/source/LoadEventInfo;-><init>(Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;Landroidx/media3/exoplayer/source/LoadEventInfo$1;)V

    return-object v0
.end method

.method public setBytesLoaded(J)Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;
    .locals 0

    .line 172
    iput-wide p1, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->bytesLoaded:J

    return-object p0
.end method

.method public setDataSpec(Landroidx/media3/datasource/DataSpec;)Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;
    .locals 0

    .line 98
    iput-object p1, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->dataSpec:Landroidx/media3/datasource/DataSpec;

    .line 99
    iget-object p1, p1, Landroidx/media3/datasource/DataSpec;->uri:Landroid/net/Uri;

    iput-object p1, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->uri:Landroid/net/Uri;

    return-object p0
.end method

.method public setElapsedRealtimeMs(J)Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;
    .locals 0

    .line 111
    iput-wide p1, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->elapsedRealtimeMs:J

    return-object p0
.end method

.method public setLoadDurationMs(J)Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;
    .locals 0

    .line 160
    iput-wide p1, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->loadDurationMs:J

    return-object p0
.end method

.method public setLoadTaskId(J)Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;
    .locals 0

    .line 82
    iput-wide p1, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->loadTaskId:J

    return-object p0
.end method

.method public setResponseHeaders(Ljava/util/Map;)Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)",
            "Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;"
        }
    .end annotation

    .line 148
    iput-object p1, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->responseHeaders:Ljava/util/Map;

    return-object p0
.end method

.method public setSteeredPathwayId(Ljava/lang/String;)Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;
    .locals 0

    .line 136
    iput-object p1, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->steeredPathwayId:Ljava/lang/String;

    return-object p0
.end method

.method public setUri(Landroid/net/Uri;)Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;
    .locals 0

    .line 124
    iput-object p1, p0, Landroidx/media3/exoplayer/source/LoadEventInfo$Builder;->uri:Landroid/net/Uri;

    return-object p0
.end method
