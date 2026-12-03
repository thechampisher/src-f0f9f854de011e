.class public final Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;
.super Ljava/lang/Object;
.source "SharedPlaybackSegmentCache.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/SharedPlaybackSegmentCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CachedResource"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u000b\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u0007\u0018\u00002\u00020\u0001B)\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\t\u0010\nJ\u0010\u0010\u0012\u001a\u00020\u00132\u0008\u0008\u0002\u0010\u0014\u001a\u00020\u0007R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0010\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;",
        "",
        "data",
        "",
        "contentType",
        "",
        "createdAtElapsedMs",
        "",
        "ttlMs",
        "<init>",
        "([BLjava/lang/String;JJ)V",
        "getData",
        "()[B",
        "getContentType",
        "()Ljava/lang/String;",
        "getCreatedAtElapsedMs",
        "()J",
        "getTtlMs",
        "isExpired",
        "",
        "nowElapsedMs",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final contentType:Ljava/lang/String;

.field private final createdAtElapsedMs:J

.field private final data:[B

.field private final ttlMs:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>([BLjava/lang/String;JJ)V
    .locals 1

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->data:[B

    .line 61
    iput-object p2, p0, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->contentType:Ljava/lang/String;

    .line 62
    iput-wide p3, p0, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->createdAtElapsedMs:J

    .line 63
    iput-wide p5, p0, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->ttlMs:J

    return-void
.end method

.method public static synthetic isExpired$default(Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;JILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    .line 65
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->isExpired(J)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final getContentType()Ljava/lang/String;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->contentType:Ljava/lang/String;

    return-object v0
.end method

.method public final getCreatedAtElapsedMs()J
    .locals 2

    .line 62
    iget-wide v0, p0, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->createdAtElapsedMs:J

    return-wide v0
.end method

.method public final getData()[B
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->data:[B

    return-object v0
.end method

.method public final getTtlMs()J
    .locals 2

    .line 63
    iget-wide v0, p0, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->ttlMs:J

    return-wide v0
.end method

.method public final isExpired(J)Z
    .locals 2

    .line 66
    iget-wide v0, p0, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->createdAtElapsedMs:J

    sub-long/2addr p1, v0

    iget-wide v0, p0, Lcom/gunes/tv/SharedPlaybackSegmentCache$CachedResource;->ttlMs:J

    cmp-long p1, p1, v0

    if-lez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
