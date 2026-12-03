.class public final Landroidx/media3/cast/RemoteCastPlayer$Builder;
.super Ljava/lang/Object;
.source "RemoteCastPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/cast/RemoteCastPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private buildCalled:Z

.field private final context:Landroid/content/Context;

.field private maxSeekToPreviousPositionMs:J

.field private mediaItemConverter:Landroidx/media3/cast/MediaItemConverter;

.field private seekBackIncrementMs:J

.field private seekForwardIncrementMs:J

.field private trackSelector:Landroidx/media3/cast/CastTrackSelector;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 151
    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->context:Landroid/content/Context;

    .line 152
    new-instance p1, Landroidx/media3/cast/DefaultMediaItemConverter;

    invoke-direct {p1}, Landroidx/media3/cast/DefaultMediaItemConverter;-><init>()V

    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->mediaItemConverter:Landroidx/media3/cast/MediaItemConverter;

    const/4 p1, 0x0

    .line 153
    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->trackSelector:Landroidx/media3/cast/CastTrackSelector;

    const-wide/16 v0, 0x1388

    .line 154
    iput-wide v0, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->seekBackIncrementMs:J

    const-wide/16 v0, 0x3a98

    .line 155
    iput-wide v0, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->seekForwardIncrementMs:J

    const-wide/16 v0, 0xbb8

    .line 156
    iput-wide v0, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->maxSeekToPreviousPositionMs:J

    return-void
.end method

.method static synthetic access$100(Landroidx/media3/cast/RemoteCastPlayer$Builder;)Landroid/content/Context;
    .locals 0

    .line 120
    iget-object p0, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$200(Landroidx/media3/cast/RemoteCastPlayer$Builder;)Landroidx/media3/cast/MediaItemConverter;
    .locals 0

    .line 120
    iget-object p0, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->mediaItemConverter:Landroidx/media3/cast/MediaItemConverter;

    return-object p0
.end method

.method static synthetic access$300(Landroidx/media3/cast/RemoteCastPlayer$Builder;)Landroidx/media3/cast/CastTrackSelector;
    .locals 0

    .line 120
    iget-object p0, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->trackSelector:Landroidx/media3/cast/CastTrackSelector;

    return-object p0
.end method

.method static synthetic access$400(Landroidx/media3/cast/RemoteCastPlayer$Builder;)J
    .locals 2

    .line 120
    iget-wide v0, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->seekBackIncrementMs:J

    return-wide v0
.end method

.method static synthetic access$500(Landroidx/media3/cast/RemoteCastPlayer$Builder;)J
    .locals 2

    .line 120
    iget-wide v0, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->seekForwardIncrementMs:J

    return-wide v0
.end method

.method static synthetic access$600(Landroidx/media3/cast/RemoteCastPlayer$Builder;)J
    .locals 2

    .line 120
    iget-wide v0, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->maxSeekToPreviousPositionMs:J

    return-wide v0
.end method


# virtual methods
.method public build()Landroidx/media3/cast/RemoteCastPlayer;
    .locals 2

    .line 256
    iget-boolean v0, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->buildCalled:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 257
    iput-boolean v1, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->buildCalled:Z

    .line 258
    new-instance v0, Landroidx/media3/cast/RemoteCastPlayer;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/media3/cast/RemoteCastPlayer;-><init>(Landroidx/media3/cast/RemoteCastPlayer$Builder;Landroidx/media3/cast/RemoteCastPlayer$1;)V

    return-object v0
.end method

.method public setMaxSeekToPreviousPositionMs(J)Landroidx/media3/cast/RemoteCastPlayer$Builder;
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const/4 v1, 0x1

    if-ltz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 239
    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 240
    iget-boolean v0, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->buildCalled:Z

    xor-int/2addr v0, v1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 241
    iput-wide p1, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->maxSeekToPreviousPositionMs:J

    return-object p0
.end method

.method public setMediaItemConverter(Landroidx/media3/cast/MediaItemConverter;)Landroidx/media3/cast/RemoteCastPlayer$Builder;
    .locals 1

    .line 169
    iget-boolean v0, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->buildCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 170
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/cast/MediaItemConverter;

    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->mediaItemConverter:Landroidx/media3/cast/MediaItemConverter;

    return-object p0
.end method

.method public setSeekBackIncrementMs(J)Landroidx/media3/cast/RemoteCastPlayer$Builder;
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const/4 v1, 0x1

    if-lez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 205
    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 206
    iget-boolean v0, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->buildCalled:Z

    xor-int/2addr v0, v1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 207
    iput-wide p1, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->seekBackIncrementMs:J

    return-object p0
.end method

.method public setSeekForwardIncrementMs(J)Landroidx/media3/cast/RemoteCastPlayer$Builder;
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const/4 v1, 0x1

    if-lez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 221
    :goto_0
    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkArgument(Z)V

    .line 222
    iget-boolean v0, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->buildCalled:Z

    xor-int/2addr v0, v1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 223
    iput-wide p1, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->seekForwardIncrementMs:J

    return-object p0
.end method

.method public setTrackSelector(Landroidx/media3/cast/CastTrackSelector;)Landroidx/media3/cast/RemoteCastPlayer$Builder;
    .locals 1

    .line 190
    iget-boolean v0, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->buildCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V

    .line 191
    invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/cast/CastTrackSelector;

    iput-object p1, p0, Landroidx/media3/cast/RemoteCastPlayer$Builder;->trackSelector:Landroidx/media3/cast/CastTrackSelector;

    return-object p0
.end method
