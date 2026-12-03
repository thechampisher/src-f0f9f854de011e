.class public final Lcom/gunes/tv/BackupImportResult;
.super Ljava/lang/Object;
.source "AppBackupManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B)\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0007H\u00c6\u0003J1\u0010\u0014\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0018\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0019\u001a\u00020\u001aH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/gunes/tv/BackupImportResult;",
        "",
        "preferenceFileCount",
        "",
        "vodSourceCount",
        "restoredFileCount",
        "restoreMode",
        "Lcom/gunes/tv/RestoreMode;",
        "<init>",
        "(IIILcom/gunes/tv/RestoreMode;)V",
        "getPreferenceFileCount",
        "()I",
        "getVodSourceCount",
        "getRestoredFileCount",
        "getRestoreMode",
        "()Lcom/gunes/tv/RestoreMode;",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "",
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
.field private final preferenceFileCount:I

.field private final restoreMode:Lcom/gunes/tv/RestoreMode;

.field private final restoredFileCount:I

.field private final vodSourceCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(IIILcom/gunes/tv/RestoreMode;)V
    .locals 1

    const-string/jumbo v0, "restoreMode"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput p1, p0, Lcom/gunes/tv/BackupImportResult;->preferenceFileCount:I

    .line 64
    iput p2, p0, Lcom/gunes/tv/BackupImportResult;->vodSourceCount:I

    .line 65
    iput p3, p0, Lcom/gunes/tv/BackupImportResult;->restoredFileCount:I

    .line 66
    iput-object p4, p0, Lcom/gunes/tv/BackupImportResult;->restoreMode:Lcom/gunes/tv/RestoreMode;

    return-void
.end method

.method public synthetic constructor <init>(IIILcom/gunes/tv/RestoreMode;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    .line 66
    sget-object p4, Lcom/gunes/tv/RestoreMode;->OVERWRITE:Lcom/gunes/tv/RestoreMode;

    .line 62
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/gunes/tv/BackupImportResult;-><init>(IIILcom/gunes/tv/RestoreMode;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/BackupImportResult;IIILcom/gunes/tv/RestoreMode;ILjava/lang/Object;)Lcom/gunes/tv/BackupImportResult;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget p1, p0, Lcom/gunes/tv/BackupImportResult;->preferenceFileCount:I

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget p2, p0, Lcom/gunes/tv/BackupImportResult;->vodSourceCount:I

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget p3, p0, Lcom/gunes/tv/BackupImportResult;->restoredFileCount:I

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-object p4, p0, Lcom/gunes/tv/BackupImportResult;->restoreMode:Lcom/gunes/tv/RestoreMode;

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/gunes/tv/BackupImportResult;->copy(IIILcom/gunes/tv/RestoreMode;)Lcom/gunes/tv/BackupImportResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/BackupImportResult;->preferenceFileCount:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/BackupImportResult;->vodSourceCount:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/gunes/tv/BackupImportResult;->restoredFileCount:I

    return v0
.end method

.method public final component4()Lcom/gunes/tv/RestoreMode;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/BackupImportResult;->restoreMode:Lcom/gunes/tv/RestoreMode;

    return-object v0
.end method

.method public final copy(IIILcom/gunes/tv/RestoreMode;)Lcom/gunes/tv/BackupImportResult;
    .locals 1

    const-string/jumbo v0, "restoreMode"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/gunes/tv/BackupImportResult;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/gunes/tv/BackupImportResult;-><init>(IIILcom/gunes/tv/RestoreMode;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/BackupImportResult;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/BackupImportResult;

    iget v1, p0, Lcom/gunes/tv/BackupImportResult;->preferenceFileCount:I

    iget v3, p1, Lcom/gunes/tv/BackupImportResult;->preferenceFileCount:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/gunes/tv/BackupImportResult;->vodSourceCount:I

    iget v3, p1, Lcom/gunes/tv/BackupImportResult;->vodSourceCount:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/gunes/tv/BackupImportResult;->restoredFileCount:I

    iget v3, p1, Lcom/gunes/tv/BackupImportResult;->restoredFileCount:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/BackupImportResult;->restoreMode:Lcom/gunes/tv/RestoreMode;

    iget-object p1, p1, Lcom/gunes/tv/BackupImportResult;->restoreMode:Lcom/gunes/tv/RestoreMode;

    if-eq v1, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getPreferenceFileCount()I
    .locals 1

    .line 63
    iget v0, p0, Lcom/gunes/tv/BackupImportResult;->preferenceFileCount:I

    return v0
.end method

.method public final getRestoreMode()Lcom/gunes/tv/RestoreMode;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/gunes/tv/BackupImportResult;->restoreMode:Lcom/gunes/tv/RestoreMode;

    return-object v0
.end method

.method public final getRestoredFileCount()I
    .locals 1

    .line 65
    iget v0, p0, Lcom/gunes/tv/BackupImportResult;->restoredFileCount:I

    return v0
.end method

.method public final getVodSourceCount()I
    .locals 1

    .line 64
    iget v0, p0, Lcom/gunes/tv/BackupImportResult;->vodSourceCount:I

    return v0
.end method

.method public hashCode()I
    .locals 2

    iget v0, p0, Lcom/gunes/tv/BackupImportResult;->preferenceFileCount:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/BackupImportResult;->vodSourceCount:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/gunes/tv/BackupImportResult;->restoredFileCount:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/BackupImportResult;->restoreMode:Lcom/gunes/tv/RestoreMode;

    invoke-virtual {v1}, Lcom/gunes/tv/RestoreMode;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lcom/gunes/tv/BackupImportResult;->preferenceFileCount:I

    iget v1, p0, Lcom/gunes/tv/BackupImportResult;->vodSourceCount:I

    iget v2, p0, Lcom/gunes/tv/BackupImportResult;->restoredFileCount:I

    iget-object v3, p0, Lcom/gunes/tv/BackupImportResult;->restoreMode:Lcom/gunes/tv/RestoreMode;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "BackupImportResult(preferenceFileCount="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", vodSourceCount="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", restoredFileCount="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", restoreMode="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
