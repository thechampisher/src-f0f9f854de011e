.class public final Lcom/gunes/tv/BackupExportResult;
.super Ljava/lang/Object;
.source "AppBackupManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0012\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0008H\u00c6\u0003J;\u0010\u0016\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008H\u00c6\u0001J\u0013\u0010\u0017\u001a\u00020\u00082\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0019\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u001a\u001a\u00020\u001bH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000cR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000cR\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0010\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/gunes/tv/BackupExportResult;",
        "",
        "preferenceFileCount",
        "",
        "vodSourceCount",
        "backedUpFileCount",
        "skippedFileCount",
        "isEncrypted",
        "",
        "<init>",
        "(IIIIZ)V",
        "getPreferenceFileCount",
        "()I",
        "getVodSourceCount",
        "getBackedUpFileCount",
        "getSkippedFileCount",
        "()Z",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "equals",
        "other",
        "hashCode",
        "toString",
        "",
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
.field private final backedUpFileCount:I

.field private final isEncrypted:Z

.field private final preferenceFileCount:I

.field private final skippedFileCount:I

.field private final vodSourceCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(IIIIZ)V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput p1, p0, Lcom/gunes/tv/BackupExportResult;->preferenceFileCount:I

    .line 56
    iput p2, p0, Lcom/gunes/tv/BackupExportResult;->vodSourceCount:I

    .line 57
    iput p3, p0, Lcom/gunes/tv/BackupExportResult;->backedUpFileCount:I

    .line 58
    iput p4, p0, Lcom/gunes/tv/BackupExportResult;->skippedFileCount:I

    .line 59
    iput-boolean p5, p0, Lcom/gunes/tv/BackupExportResult;->isEncrypted:Z

    return-void
.end method

.method public synthetic constructor <init>(IIIIZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 6

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    .line 54
    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/BackupExportResult;-><init>(IIIIZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/BackupExportResult;IIIIZILjava/lang/Object;)Lcom/gunes/tv/BackupExportResult;
    .locals 0

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget p1, p0, Lcom/gunes/tv/BackupExportResult;->preferenceFileCount:I

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget p2, p0, Lcom/gunes/tv/BackupExportResult;->vodSourceCount:I

    :cond_1
    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_2

    iget p3, p0, Lcom/gunes/tv/BackupExportResult;->backedUpFileCount:I

    :cond_2
    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_3

    iget p4, p0, Lcom/gunes/tv/BackupExportResult;->skippedFileCount:I

    :cond_3
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_4

    iget-boolean p5, p0, Lcom/gunes/tv/BackupExportResult;->isEncrypted:Z

    :cond_4
    move p6, p4

    move p7, p5

    move p4, p2

    move p5, p3

    move-object p2, p0

    move p3, p1

    invoke-virtual/range {p2 .. p7}, Lcom/gunes/tv/BackupExportResult;->copy(IIIIZ)Lcom/gunes/tv/BackupExportResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/BackupExportResult;->preferenceFileCount:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/BackupExportResult;->vodSourceCount:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/BackupExportResult;->backedUpFileCount:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/BackupExportResult;->skippedFileCount:I

    return v0
.end method

.method public final component5()Z
    .locals 1

    iget-boolean v0, p0, Lcom/gunes/tv/BackupExportResult;->isEncrypted:Z

    return v0
.end method

.method public final copy(IIIIZ)Lcom/gunes/tv/BackupExportResult;
    .locals 6

    new-instance v0, Lcom/gunes/tv/BackupExportResult;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/gunes/tv/BackupExportResult;-><init>(IIIIZ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/BackupExportResult;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/BackupExportResult;

    iget v1, p0, Lcom/gunes/tv/BackupExportResult;->preferenceFileCount:I

    iget v3, p1, Lcom/gunes/tv/BackupExportResult;->preferenceFileCount:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/gunes/tv/BackupExportResult;->vodSourceCount:I

    iget v3, p1, Lcom/gunes/tv/BackupExportResult;->vodSourceCount:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/gunes/tv/BackupExportResult;->backedUpFileCount:I

    iget v3, p1, Lcom/gunes/tv/BackupExportResult;->backedUpFileCount:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/gunes/tv/BackupExportResult;->skippedFileCount:I

    iget v3, p1, Lcom/gunes/tv/BackupExportResult;->skippedFileCount:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-boolean v1, p0, Lcom/gunes/tv/BackupExportResult;->isEncrypted:Z

    iget-boolean p1, p1, Lcom/gunes/tv/BackupExportResult;->isEncrypted:Z

    if-eq v1, p1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getBackedUpFileCount()I
    .locals 1

    .line 57
    iget v0, p0, Lcom/gunes/tv/BackupExportResult;->backedUpFileCount:I

    return v0
.end method

.method public final getPreferenceFileCount()I
    .locals 1

    .line 55
    iget v0, p0, Lcom/gunes/tv/BackupExportResult;->preferenceFileCount:I

    return v0
.end method

.method public final getSkippedFileCount()I
    .locals 1

    .line 58
    iget v0, p0, Lcom/gunes/tv/BackupExportResult;->skippedFileCount:I

    return v0
.end method

.method public final getVodSourceCount()I
    .locals 1

    .line 56
    iget v0, p0, Lcom/gunes/tv/BackupExportResult;->vodSourceCount:I

    return v0
.end method

.method public hashCode()I
    .locals 2

    iget v0, p0, Lcom/gunes/tv/BackupExportResult;->preferenceFileCount:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/BackupExportResult;->vodSourceCount:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/BackupExportResult;->backedUpFileCount:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/BackupExportResult;->skippedFileCount:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/gunes/tv/BackupExportResult;->isEncrypted:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public final isEncrypted()Z
    .locals 1

    .line 59
    iget-boolean v0, p0, Lcom/gunes/tv/BackupExportResult;->isEncrypted:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget v0, p0, Lcom/gunes/tv/BackupExportResult;->preferenceFileCount:I

    iget v1, p0, Lcom/gunes/tv/BackupExportResult;->vodSourceCount:I

    iget v2, p0, Lcom/gunes/tv/BackupExportResult;->backedUpFileCount:I

    iget v3, p0, Lcom/gunes/tv/BackupExportResult;->skippedFileCount:I

    iget-boolean v4, p0, Lcom/gunes/tv/BackupExportResult;->isEncrypted:Z

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "BackupExportResult(preferenceFileCount="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", vodSourceCount="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", backedUpFileCount="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", skippedFileCount="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", isEncrypted="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
