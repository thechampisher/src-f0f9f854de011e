.class final Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;
.super Ljava/lang/Object;
.source "HlsVideoDownloader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/HlsVideoDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CachedManifestAnalysis"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0007H\u00c6\u0003J1\u0010\u0016\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u0017\u001a\u00020\u00182\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001a\u001a\u00020\u001bH\u00d6\u0001J\t\u0010\u001c\u001a\u00020\u0007H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0010\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;",
        "",
        "timestamp",
        "",
        "analysis",
        "Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;",
        "rawContent",
        "",
        "finalUrl",
        "<init>",
        "(JLcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;Ljava/lang/String;Ljava/lang/String;)V",
        "getTimestamp",
        "()J",
        "getAnalysis",
        "()Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;",
        "getRawContent",
        "()Ljava/lang/String;",
        "getFinalUrl",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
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


# instance fields
.field private final analysis:Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

.field private final finalUrl:Ljava/lang/String;

.field private final rawContent:Ljava/lang/String;

.field private final timestamp:J


# direct methods
.method public constructor <init>(JLcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "analysis"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "rawContent"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "finalUrl"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-wide p1, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->timestamp:J

    .line 61
    iput-object p3, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->analysis:Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    .line 62
    iput-object p4, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->rawContent:Ljava/lang/String;

    .line 63
    iput-object p5, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->finalUrl:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;JLcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;
    .locals 6

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-wide p1, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->timestamp:J

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p6, 0x2

    if-eqz p1, :cond_1

    iget-object p3, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->analysis:Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    :cond_1
    move-object v3, p3

    and-int/lit8 p1, p6, 0x4

    if-eqz p1, :cond_2

    iget-object p4, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->rawContent:Ljava/lang/String;

    :cond_2
    move-object v4, p4

    and-int/lit8 p1, p6, 0x8

    if-eqz p1, :cond_3

    iget-object p5, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->finalUrl:Ljava/lang/String;

    :cond_3
    move-object v0, p0

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->copy(JLcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->timestamp:J

    return-wide v0
.end method

.method public final component2()Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->analysis:Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->rawContent:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->finalUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(JLcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;Ljava/lang/String;Ljava/lang/String;)Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;
    .locals 7

    const-string v0, "analysis"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "rawContent"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "finalUrl"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;

    move-wide v2, p1

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;-><init>(JLcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;

    iget-wide v3, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->timestamp:J

    iget-wide v5, p1, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->timestamp:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->analysis:Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    iget-object v3, p1, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->analysis:Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->rawContent:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->rawContent:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->finalUrl:Ljava/lang/String;

    iget-object p1, p1, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->finalUrl:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getAnalysis()Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->analysis:Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    return-object v0
.end method

.method public final getFinalUrl()Ljava/lang/String;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->finalUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getRawContent()Ljava/lang/String;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->rawContent:Ljava/lang/String;

    return-object v0
.end method

.method public final getTimestamp()J
    .locals 2

    .line 60
    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->timestamp:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->timestamp:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->analysis:Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    invoke-virtual {v1}, Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->rawContent:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->finalUrl:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-wide v0, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->timestamp:J

    iget-object v2, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->analysis:Lcom/gunes/tv/HlsVideoDownloader$HlsManifestAnalysis;

    iget-object v3, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->rawContent:Ljava/lang/String;

    iget-object v4, p0, Lcom/gunes/tv/HlsVideoDownloader$CachedManifestAnalysis;->finalUrl:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "CachedManifestAnalysis(timestamp="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", analysis="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", rawContent="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", finalUrl="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
