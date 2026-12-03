.class public final Landroidx/media3/effect/GlTextureFrame$Builder;
.super Ljava/lang/Object;
.source "GlTextureFrame.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/effect/GlTextureFrame;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private fenceSync:J

.field private format:Landroidx/media3/common/Format;

.field private final glTextureInfo:Landroidx/media3/common/GlTextureInfo;

.field private metadata:Lcom/google/common/collect/ImmutableMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private presentationTimeUs:J

.field private final releaseTextureCallback:Landroidx/media3/common/util/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/media3/common/util/Consumer<",
            "Landroidx/media3/common/GlTextureInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final releaseTextureExecutor:Ljava/util/concurrent/Executor;

.field private releaseTimeNs:J


# direct methods
.method public constructor <init>(Landroidx/media3/common/GlTextureInfo;Ljava/util/concurrent/Executor;Landroidx/media3/common/util/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/common/GlTextureInfo;",
            "Ljava/util/concurrent/Executor;",
            "Landroidx/media3/common/util/Consumer<",
            "Landroidx/media3/common/GlTextureInfo;",
            ">;)V"
        }
    .end annotation

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    iput-object p1, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->glTextureInfo:Landroidx/media3/common/GlTextureInfo;

    .line 113
    iput-object p2, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->releaseTextureExecutor:Ljava/util/concurrent/Executor;

    .line 114
    iput-object p3, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->releaseTextureCallback:Landroidx/media3/common/util/Consumer;

    .line 115
    invoke-static {}, Lcom/google/common/collect/ImmutableMap;->of()Lcom/google/common/collect/ImmutableMap;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->metadata:Lcom/google/common/collect/ImmutableMap;

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 116
    iput-wide p1, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->presentationTimeUs:J

    .line 117
    new-instance p3, Landroidx/media3/common/Format$Builder;

    invoke-direct {p3}, Landroidx/media3/common/Format$Builder;-><init>()V

    invoke-virtual {p3}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object p3

    iput-object p3, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->format:Landroidx/media3/common/Format;

    .line 118
    iput-wide p1, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->releaseTimeNs:J

    const-wide/16 p1, -0x1

    .line 119
    iput-wide p1, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->fenceSync:J

    return-void
.end method

.method private constructor <init>(Landroidx/media3/effect/GlTextureFrame;)V
    .locals 3

    .line 123
    iget-object v0, p1, Landroidx/media3/effect/GlTextureFrame;->glTextureInfo:Landroidx/media3/common/GlTextureInfo;

    iget-object v1, p1, Landroidx/media3/effect/GlTextureFrame;->releaseTextureExecutor:Ljava/util/concurrent/Executor;

    iget-object v2, p1, Landroidx/media3/effect/GlTextureFrame;->releaseTextureCallback:Landroidx/media3/common/util/Consumer;

    invoke-direct {p0, v0, v1, v2}, Landroidx/media3/effect/GlTextureFrame$Builder;-><init>(Landroidx/media3/common/GlTextureInfo;Ljava/util/concurrent/Executor;Landroidx/media3/common/util/Consumer;)V

    .line 124
    invoke-static {p1}, Landroidx/media3/effect/GlTextureFrame;->access$000(Landroidx/media3/effect/GlTextureFrame;)Lcom/google/common/collect/ImmutableMap;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->metadata:Lcom/google/common/collect/ImmutableMap;

    .line 125
    iget-wide v0, p1, Landroidx/media3/effect/GlTextureFrame;->presentationTimeUs:J

    iput-wide v0, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->presentationTimeUs:J

    .line 126
    iget-object v0, p1, Landroidx/media3/effect/GlTextureFrame;->format:Landroidx/media3/common/Format;

    iput-object v0, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->format:Landroidx/media3/common/Format;

    .line 127
    iget-wide v0, p1, Landroidx/media3/effect/GlTextureFrame;->releaseTimeNs:J

    iput-wide v0, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->releaseTimeNs:J

    .line 128
    iget-wide v0, p1, Landroidx/media3/effect/GlTextureFrame;->fenceSync:J

    iput-wide v0, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->fenceSync:J

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/effect/GlTextureFrame;Landroidx/media3/effect/GlTextureFrame$1;)V
    .locals 0

    .line 89
    invoke-direct {p0, p1}, Landroidx/media3/effect/GlTextureFrame$Builder;-><init>(Landroidx/media3/effect/GlTextureFrame;)V

    return-void
.end method

.method static synthetic access$200(Landroidx/media3/effect/GlTextureFrame$Builder;)Landroidx/media3/common/GlTextureInfo;
    .locals 0

    .line 89
    iget-object p0, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->glTextureInfo:Landroidx/media3/common/GlTextureInfo;

    return-object p0
.end method

.method static synthetic access$300(Landroidx/media3/effect/GlTextureFrame$Builder;)J
    .locals 2

    .line 89
    iget-wide v0, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->presentationTimeUs:J

    return-wide v0
.end method

.method static synthetic access$400(Landroidx/media3/effect/GlTextureFrame$Builder;)J
    .locals 2

    .line 89
    iget-wide v0, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->releaseTimeNs:J

    return-wide v0
.end method

.method static synthetic access$500(Landroidx/media3/effect/GlTextureFrame$Builder;)Landroidx/media3/common/Format;
    .locals 0

    .line 89
    iget-object p0, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->format:Landroidx/media3/common/Format;

    return-object p0
.end method

.method static synthetic access$600(Landroidx/media3/effect/GlTextureFrame$Builder;)Lcom/google/common/collect/ImmutableMap;
    .locals 0

    .line 89
    iget-object p0, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->metadata:Lcom/google/common/collect/ImmutableMap;

    return-object p0
.end method

.method static synthetic access$700(Landroidx/media3/effect/GlTextureFrame$Builder;)Ljava/util/concurrent/Executor;
    .locals 0

    .line 89
    iget-object p0, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->releaseTextureExecutor:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method static synthetic access$800(Landroidx/media3/effect/GlTextureFrame$Builder;)Landroidx/media3/common/util/Consumer;
    .locals 0

    .line 89
    iget-object p0, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->releaseTextureCallback:Landroidx/media3/common/util/Consumer;

    return-object p0
.end method

.method static synthetic access$900(Landroidx/media3/effect/GlTextureFrame$Builder;)J
    .locals 2

    .line 89
    iget-wide v0, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->fenceSync:J

    return-wide v0
.end method


# virtual methods
.method public build()Landroidx/media3/effect/GlTextureFrame;
    .locals 2

    .line 178
    new-instance v0, Landroidx/media3/effect/GlTextureFrame;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/media3/effect/GlTextureFrame;-><init>(Landroidx/media3/effect/GlTextureFrame$Builder;Landroidx/media3/effect/GlTextureFrame$1;)V

    return-object v0
.end method

.method public setFenceSync(J)Landroidx/media3/effect/GlTextureFrame$Builder;
    .locals 0

    .line 172
    iput-wide p1, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->fenceSync:J

    return-object p0
.end method

.method public setFormat(Landroidx/media3/common/Format;)Landroidx/media3/effect/GlTextureFrame$Builder;
    .locals 0

    .line 141
    iput-object p1, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->format:Landroidx/media3/common/Format;

    return-object p0
.end method

.method public setMetadata(Ljava/util/Map;)Landroidx/media3/effect/GlTextureFrame$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Landroidx/media3/effect/GlTextureFrame$Builder;"
        }
    .end annotation

    .line 155
    invoke-static {p1}, Lcom/google/common/collect/ImmutableMap;->copyOf(Ljava/util/Map;)Lcom/google/common/collect/ImmutableMap;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->metadata:Lcom/google/common/collect/ImmutableMap;

    return-object p0
.end method

.method public setPresentationTimeUs(J)Landroidx/media3/effect/GlTextureFrame$Builder;
    .locals 0

    .line 134
    iput-wide p1, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->presentationTimeUs:J

    return-object p0
.end method

.method public setReleaseTimeNs(J)Landroidx/media3/effect/GlTextureFrame$Builder;
    .locals 0

    .line 148
    iput-wide p1, p0, Landroidx/media3/effect/GlTextureFrame$Builder;->releaseTimeNs:J

    return-object p0
.end method
