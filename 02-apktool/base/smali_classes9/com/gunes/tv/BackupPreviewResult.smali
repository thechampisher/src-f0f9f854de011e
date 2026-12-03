.class public final Lcom/gunes/tv/BackupPreviewResult;
.super Ljava/lang/Object;
.source "AppBackupManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\"\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0011\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001B/\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\n\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\u000f\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0008H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\nH\u00c6\u0003J7\u0010\u0018\u001a\u00020\u00002\u000e\u0008\u0002\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\nH\u00c6\u0001J\u0013\u0010\u0019\u001a\u00020\n2\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001b\u001a\u00020\u001cH\u00d6\u0001J\t\u0010\u001d\u001a\u00020\u0008H\u00d6\u0001R\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0013\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/gunes/tv/BackupPreviewResult;",
        "",
        "availableSections",
        "",
        "Lcom/gunes/tv/BackupSection;",
        "createdAtEpochMs",
        "",
        "appVersionName",
        "",
        "isPasswordProtected",
        "",
        "<init>",
        "(Ljava/util/Set;JLjava/lang/String;Z)V",
        "getAvailableSections",
        "()Ljava/util/Set;",
        "getCreatedAtEpochMs",
        "()J",
        "getAppVersionName",
        "()Ljava/lang/String;",
        "()Z",
        "component1",
        "component2",
        "component3",
        "component4",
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
.field private final appVersionName:Ljava/lang/String;

.field private final availableSections:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/gunes/tv/BackupSection;",
            ">;"
        }
    .end annotation
.end field

.field private final createdAtEpochMs:J

.field private final isPasswordProtected:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/util/Set;JLjava/lang/String;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "+",
            "Lcom/gunes/tv/BackupSection;",
            ">;J",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    const-string v0, "availableSections"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appVersionName"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput-object p1, p0, Lcom/gunes/tv/BackupPreviewResult;->availableSections:Ljava/util/Set;

    .line 71
    iput-wide p2, p0, Lcom/gunes/tv/BackupPreviewResult;->createdAtEpochMs:J

    .line 72
    iput-object p4, p0, Lcom/gunes/tv/BackupPreviewResult;->appVersionName:Ljava/lang/String;

    .line 73
    iput-boolean p5, p0, Lcom/gunes/tv/BackupPreviewResult;->isPasswordProtected:Z

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/Set;JLjava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 6

    and-int/lit8 p6, p6, 0x8

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-object v4, p4

    move v5, p5

    .line 69
    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/BackupPreviewResult;-><init>(Ljava/util/Set;JLjava/lang/String;Z)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/BackupPreviewResult;Ljava/util/Set;JLjava/lang/String;ZILjava/lang/Object;)Lcom/gunes/tv/BackupPreviewResult;
    .locals 0

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/BackupPreviewResult;->availableSections:Ljava/util/Set;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-wide p2, p0, Lcom/gunes/tv/BackupPreviewResult;->createdAtEpochMs:J

    :cond_1
    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_2

    iget-object p4, p0, Lcom/gunes/tv/BackupPreviewResult;->appVersionName:Ljava/lang/String;

    :cond_2
    and-int/lit8 p6, p6, 0x8

    if-eqz p6, :cond_3

    iget-boolean p5, p0, Lcom/gunes/tv/BackupPreviewResult;->isPasswordProtected:Z

    :cond_3
    move-object p6, p4

    move p7, p5

    move-wide p4, p2

    move-object p2, p0

    move-object p3, p1

    invoke-virtual/range {p2 .. p7}, Lcom/gunes/tv/BackupPreviewResult;->copy(Ljava/util/Set;JLjava/lang/String;Z)Lcom/gunes/tv/BackupPreviewResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/gunes/tv/BackupSection;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/gunes/tv/BackupPreviewResult;->availableSections:Ljava/util/Set;

    return-object v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/BackupPreviewResult;->createdAtEpochMs:J

    return-wide v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/BackupPreviewResult;->appVersionName:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/BackupPreviewResult;->isPasswordProtected:Z

    return v0
.end method

.method public final copy(Ljava/util/Set;JLjava/lang/String;Z)Lcom/gunes/tv/BackupPreviewResult;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "+",
            "Lcom/gunes/tv/BackupSection;",
            ">;J",
            "Ljava/lang/String;",
            "Z)",
            "Lcom/gunes/tv/BackupPreviewResult;"
        }
    .end annotation

    const-string v0, "availableSections"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appVersionName"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/BackupPreviewResult;

    move-object v2, p1

    move-wide v3, p2

    move-object v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/gunes/tv/BackupPreviewResult;-><init>(Ljava/util/Set;JLjava/lang/String;Z)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/BackupPreviewResult;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/BackupPreviewResult;

    iget-object v1, p0, Lcom/gunes/tv/BackupPreviewResult;->availableSections:Ljava/util/Set;

    iget-object v3, p1, Lcom/gunes/tv/BackupPreviewResult;->availableSections:Ljava/util/Set;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/gunes/tv/BackupPreviewResult;->createdAtEpochMs:J

    iget-wide v5, p1, Lcom/gunes/tv/BackupPreviewResult;->createdAtEpochMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/BackupPreviewResult;->appVersionName:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/BackupPreviewResult;->appVersionName:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-boolean v1, p0, Lcom/gunes/tv/BackupPreviewResult;->isPasswordProtected:Z

    iget-boolean p1, p1, Lcom/gunes/tv/BackupPreviewResult;->isPasswordProtected:Z

    if-eq v1, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getAppVersionName()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/gunes/tv/BackupPreviewResult;->appVersionName:Ljava/lang/String;

    return-object v0
.end method

.method public final getAvailableSections()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/gunes/tv/BackupSection;",
            ">;"
        }
    .end annotation

    .line 70
    iget-object v0, p0, Lcom/gunes/tv/BackupPreviewResult;->availableSections:Ljava/util/Set;

    return-object v0
.end method

.method public final getCreatedAtEpochMs()J
    .locals 2

    .line 71
    iget-wide v0, p0, Lcom/gunes/tv/BackupPreviewResult;->createdAtEpochMs:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/gunes/tv/BackupPreviewResult;->availableSections:Ljava/util/Set;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/BackupPreviewResult;->createdAtEpochMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/BackupPreviewResult;->appVersionName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/BackupPreviewResult;->isPasswordProtected:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final isPasswordProtected()Z
    .locals 1

    .line 73
    iget-boolean v0, p0, Lcom/gunes/tv/BackupPreviewResult;->isPasswordProtected:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/gunes/tv/BackupPreviewResult;->availableSections:Ljava/util/Set;

    iget-wide v1, p0, Lcom/gunes/tv/BackupPreviewResult;->createdAtEpochMs:J

    iget-object v3, p0, Lcom/gunes/tv/BackupPreviewResult;->appVersionName:Ljava/lang/String;

    iget-boolean v4, p0, Lcom/gunes/tv/BackupPreviewResult;->isPasswordProtected:Z

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "BackupPreviewResult(availableSections="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", createdAtEpochMs="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", appVersionName="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", isPasswordProtected="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
