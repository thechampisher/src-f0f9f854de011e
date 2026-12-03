.class final Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;
.super Ljava/lang/Object;
.source "IframeResolverPipeline.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/IframeResolverPipeline;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CachedExtraction"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0012\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0082\u0008\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0006\u0010\t\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0008H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0008H\u00c6\u0003J;\u0010\u0019\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\u0008H\u00c6\u0001J\u0013\u0010\u001a\u001a\u00020\u001b2\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001d\u001a\u00020\u001eH\u00d6\u0001J\t\u0010\u001f\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\rR\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\t\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0012\u00a8\u0006 "
    }
    d2 = {
        "Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;",
        "",
        "iframeUrl",
        "",
        "result",
        "Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;",
        "resolverTier",
        "cachedAtMs",
        "",
        "expiresAtMs",
        "<init>",
        "(Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;Ljava/lang/String;JJ)V",
        "getIframeUrl",
        "()Ljava/lang/String;",
        "getResult",
        "()Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;",
        "getResolverTier",
        "getCachedAtMs",
        "()J",
        "getExpiresAtMs",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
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
.field private final cachedAtMs:J

.field private final expiresAtMs:J

.field private final iframeUrl:Ljava/lang/String;

.field private final resolverTier:Ljava/lang/String;

.field private final result:Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;Ljava/lang/String;JJ)V
    .locals 1

    const-string v0, "iframeUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "result"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "resolverTier"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 663
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 664
    iput-object p1, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->iframeUrl:Ljava/lang/String;

    .line 665
    iput-object p2, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->result:Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    .line 666
    iput-object p3, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->resolverTier:Ljava/lang/String;

    .line 667
    iput-wide p4, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->cachedAtMs:J

    .line 668
    iput-wide p6, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->expiresAtMs:J

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;Ljava/lang/String;JJILjava/lang/Object;)Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;
    .locals 0

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->iframeUrl:Ljava/lang/String;

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget-object p2, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->result:Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    :cond_1
    and-int/lit8 p9, p8, 0x4

    if-eqz p9, :cond_2

    iget-object p3, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->resolverTier:Ljava/lang/String;

    :cond_2
    and-int/lit8 p9, p8, 0x8

    if-eqz p9, :cond_3

    iget-wide p4, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->cachedAtMs:J

    :cond_3
    and-int/lit8 p8, p8, 0x10

    if-eqz p8, :cond_4

    iget-wide p6, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->expiresAtMs:J

    :cond_4
    move-wide p8, p6

    move-wide p6, p4

    move-object p4, p2

    move-object p5, p3

    move-object p2, p0

    move-object p3, p1

    invoke-virtual/range {p2 .. p9}, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->copy(Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;Ljava/lang/String;JJ)Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->iframeUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->result:Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->resolverTier:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->cachedAtMs:J

    return-wide v0
.end method

.method public final component5()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->expiresAtMs:J

    return-wide v0
.end method

.method public final copy(Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;Ljava/lang/String;JJ)Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;
    .locals 9

    const-string v0, "iframeUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "result"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "resolverTier"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-wide v5, p4

    move-wide v7, p6

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;-><init>(Ljava/lang/String;Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;Ljava/lang/String;JJ)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;

    iget-object v1, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->iframeUrl:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->iframeUrl:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->result:Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    iget-object v3, p1, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->result:Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->resolverTier:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->resolverTier:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->cachedAtMs:J

    iget-wide v5, p1, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->cachedAtMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_5

    return v2

    :cond_5
    iget-wide v3, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->expiresAtMs:J

    iget-wide v5, p1, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->expiresAtMs:J

    cmp-long p1, v3, v5

    if-eqz p1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getCachedAtMs()J
    .locals 2

    .line 667
    iget-wide v0, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->cachedAtMs:J

    return-wide v0
.end method

.method public final getExpiresAtMs()J
    .locals 2

    .line 668
    iget-wide v0, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->expiresAtMs:J

    return-wide v0
.end method

.method public final getIframeUrl()Ljava/lang/String;
    .locals 1

    .line 664
    iget-object v0, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->iframeUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final getResolverTier()Ljava/lang/String;
    .locals 1

    .line 666
    iget-object v0, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->resolverTier:Ljava/lang/String;

    return-object v0
.end method

.method public final getResult()Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;
    .locals 1

    .line 665
    iget-object v0, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->result:Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->iframeUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->result:Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    invoke-virtual {v1}, Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->resolverTier:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->cachedAtMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->expiresAtMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget-object v0, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->iframeUrl:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->result:Lcom/gunes/tv/IframeVideoExtractor$ExtractionResult$Success;

    iget-object v2, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->resolverTier:Ljava/lang/String;

    iget-wide v3, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->cachedAtMs:J

    iget-wide v5, p0, Lcom/gunes/tv/IframeResolverPipeline$CachedExtraction;->expiresAtMs:J

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "CachedExtraction(iframeUrl="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", result="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", resolverTier="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", cachedAtMs="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", expiresAtMs="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
