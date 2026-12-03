.class public final Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;
.super Ljava/lang/Object;
.source "QualityAndMasterStreamResolver.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/QualityAndMasterStreamResolver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ResolutionResult"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010 \n\u0002\u0008\u000e\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u000f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0005H\u00c6\u0003J\u000f\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0007H\u00c6\u0003J-\u0010\u0012\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u000e\u0008\u0002\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0007H\u00c6\u0001J\u0013\u0010\u0013\u001a\u00020\u00052\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0015\u001a\u00020\u0016H\u00d6\u0001J\t\u0010\u0017\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0004\u0010\u000cR\u0017\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00030\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000e\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;",
        "",
        "playUrl",
        "",
        "isMasterOrSynthetic",
        "",
        "detectedQualities",
        "",
        "<init>",
        "(Ljava/lang/String;ZLjava/util/List;)V",
        "getPlayUrl",
        "()Ljava/lang/String;",
        "()Z",
        "getDetectedQualities",
        "()Ljava/util/List;",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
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


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private final detectedQualities:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final isMasterOrSynthetic:Z

.field private final playUrl:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZLjava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "playUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "detectedQualities"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->playUrl:Ljava/lang/String;

    .line 16
    iput-boolean p2, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->isMasterOrSynthetic:Z

    .line 17
    iput-object p3, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->detectedQualities:Ljava/util/List;

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;Ljava/lang/String;ZLjava/util/List;ILjava/lang/Object;)Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->playUrl:Ljava/lang/String;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-boolean p2, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->isMasterOrSynthetic:Z

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->detectedQualities:Ljava/util/List;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->copy(Ljava/lang/String;ZLjava/util/List;)Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->playUrl:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->isMasterOrSynthetic:Z

    return v0
.end method

.method public final component3()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->detectedQualities:Ljava/util/List;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;ZLjava/util/List;)Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;"
        }
    .end annotation

    const-string v0, "playUrl"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "detectedQualities"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;

    invoke-direct {v0, p1, p2, p3}, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;-><init>(Ljava/lang/String;ZLjava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;

    iget-object v1, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->playUrl:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->playUrl:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-boolean v1, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->isMasterOrSynthetic:Z

    iget-boolean v3, p1, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->isMasterOrSynthetic:Z

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->detectedQualities:Ljava/util/List;

    iget-object p1, p1, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->detectedQualities:Ljava/util/List;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getDetectedQualities()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 17
    iget-object v0, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->detectedQualities:Ljava/util/List;

    return-object v0
.end method

.method public final getPlayUrl()Ljava/lang/String;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->playUrl:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->playUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->isMasterOrSynthetic:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->detectedQualities:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final isMasterOrSynthetic()Z
    .locals 1

    .line 16
    iget-boolean v0, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->isMasterOrSynthetic:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->playUrl:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->isMasterOrSynthetic:Z

    iget-object v2, p0, Lcom/gunes/tv/QualityAndMasterStreamResolver$ResolutionResult;->detectedQualities:Ljava/util/List;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ResolutionResult(playUrl="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", isMasterOrSynthetic="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", detectedQualities="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
