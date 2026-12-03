.class public final Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;
.super Ljava/lang/Object;
.source "IframeResolverPipeline.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/IframeResolverPipeline;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DomainRecipe"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0014\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0087\u0008\u0018\u00002\u00020\u0001B7\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0006\u0012\u0006\u0010\u0008\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\t\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\tH\u00c6\u0003J\t\u0010\u001b\u001a\u00020\tH\u00c6\u0003JE\u0010\u001c\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\tH\u00c6\u0001J\u0013\u0010\u001d\u001a\u00020\u001e2\u0008\u0010\u001f\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010 \u001a\u00020\u0006H\u00d6\u0001J\t\u0010!\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000eR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0007\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0011R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0011\u0010\n\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0014\u00a8\u0006\""
    }
    d2 = {
        "Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;",
        "",
        "host",
        "",
        "preferredTier",
        "successCount",
        "",
        "failureCount",
        "avgDurationMs",
        "",
        "lastUpdatedMs",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;IIJJ)V",
        "getHost",
        "()Ljava/lang/String;",
        "getPreferredTier",
        "getSuccessCount",
        "()I",
        "getFailureCount",
        "getAvgDurationMs",
        "()J",
        "getLastUpdatedMs",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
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


# static fields
.field public static final $stable:I


# instance fields
.field private final avgDurationMs:J

.field private final failureCount:I

.field private final host:Ljava/lang/String;

.field private final lastUpdatedMs:J

.field private final preferredTier:Ljava/lang/String;

.field private final successCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IIJJ)V
    .locals 1

    const-string v0, "host"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferredTier"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 654
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 655
    iput-object p1, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->host:Ljava/lang/String;

    .line 656
    iput-object p2, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->preferredTier:Ljava/lang/String;

    .line 657
    iput p3, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->successCount:I

    .line 658
    iput p4, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->failureCount:I

    .line 659
    iput-wide p5, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->avgDurationMs:J

    .line 660
    iput-wide p7, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->lastUpdatedMs:J

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;Ljava/lang/String;Ljava/lang/String;IIJJILjava/lang/Object;)Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;
    .locals 0

    and-int/lit8 p10, p9, 0x1

    if-eqz p10, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->host:Ljava/lang/String;

    :cond_0
    and-int/lit8 p10, p9, 0x2

    if-eqz p10, :cond_1

    iget-object p2, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->preferredTier:Ljava/lang/String;

    :cond_1
    and-int/lit8 p10, p9, 0x4

    if-eqz p10, :cond_2

    iget p3, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->successCount:I

    :cond_2
    and-int/lit8 p10, p9, 0x8

    if-eqz p10, :cond_3

    iget p4, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->failureCount:I

    :cond_3
    and-int/lit8 p10, p9, 0x10

    if-eqz p10, :cond_4

    iget-wide p5, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->avgDurationMs:J

    :cond_4
    and-int/lit8 p9, p9, 0x20

    if-eqz p9, :cond_5

    iget-wide p7, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->lastUpdatedMs:J

    :cond_5
    move-wide p9, p7

    move-wide p7, p5

    move p5, p3

    move p6, p4

    move-object p3, p1

    move-object p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p10}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->copy(Ljava/lang/String;Ljava/lang/String;IIJJ)Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->host:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->preferredTier:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->successCount:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->failureCount:I

    return v0
.end method

.method public final component5()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->avgDurationMs:J

    return-wide v0
.end method

.method public final component6()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->lastUpdatedMs:J

    return-wide v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;IIJJ)Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;
    .locals 10

    const-string v0, "host"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferredTier"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move-wide v6, p5

    move-wide/from16 v8, p7

    invoke-direct/range {v1 .. v9}, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;-><init>(Ljava/lang/String;Ljava/lang/String;IIJJ)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;

    iget-object v1, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->host:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->host:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->preferredTier:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->preferredTier:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->successCount:I

    iget v3, p1, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->successCount:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->failureCount:I

    iget v3, p1, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->failureCount:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-wide v3, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->avgDurationMs:J

    iget-wide v5, p1, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->avgDurationMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_6

    return v2

    :cond_6
    iget-wide v3, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->lastUpdatedMs:J

    iget-wide v5, p1, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->lastUpdatedMs:J

    cmp-long p1, v3, v5

    if-eqz p1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getAvgDurationMs()J
    .locals 2

    .line 659
    iget-wide v0, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->avgDurationMs:J

    return-wide v0
.end method

.method public final getFailureCount()I
    .locals 1

    .line 658
    iget v0, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->failureCount:I

    return v0
.end method

.method public final getHost()Ljava/lang/String;
    .locals 1

    .line 655
    iget-object v0, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->host:Ljava/lang/String;

    return-object v0
.end method

.method public final getLastUpdatedMs()J
    .locals 2

    .line 660
    iget-wide v0, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->lastUpdatedMs:J

    return-wide v0
.end method

.method public final getPreferredTier()Ljava/lang/String;
    .locals 1

    .line 656
    iget-object v0, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->preferredTier:Ljava/lang/String;

    return-object v0
.end method

.method public final getSuccessCount()I
    .locals 1

    .line 657
    iget v0, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->successCount:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->host:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->preferredTier:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->successCount:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->failureCount:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->avgDurationMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->lastUpdatedMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 10

    iget-object v0, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->host:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->preferredTier:Ljava/lang/String;

    iget v2, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->successCount:I

    iget v3, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->failureCount:I

    iget-wide v4, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->avgDurationMs:J

    iget-wide v6, p0, Lcom/gunes/tv/IframeResolverPipeline$DomainRecipe;->lastUpdatedMs:J

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "DomainRecipe(host="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", preferredTier="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", successCount="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", failureCount="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", avgDurationMs="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", lastUpdatedMs="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
