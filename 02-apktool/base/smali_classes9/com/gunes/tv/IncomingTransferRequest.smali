.class public final Lcom/gunes/tv/IncomingTransferRequest;
.super Ljava/lang/Object;
.source "WifiTransferManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0014\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001B7\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\t\u0010\u0018\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u001b\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001c\u001a\u00020\tH\u00c6\u0003J\t\u0010\u001d\u001a\u00020\u000bH\u00c6\u0003JE\u0010\u001e\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\u000bH\u00c6\u0001J\u0013\u0010\u001f\u001a\u00020 2\u0008\u0010!\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\"\u001a\u00020#H\u00d6\u0001J\t\u0010$\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000fR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u000fR\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u0011\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017\u00a8\u0006%"
    }
    d2 = {
        "Lcom/gunes/tv/IncomingTransferRequest;",
        "",
        "transferId",
        "",
        "fileName",
        "fileSize",
        "",
        "senderName",
        "fileType",
        "Lcom/gunes/tv/TransferredFileType;",
        "tempFile",
        "Ljava/io/File;",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lcom/gunes/tv/TransferredFileType;Ljava/io/File;)V",
        "getTransferId",
        "()Ljava/lang/String;",
        "getFileName",
        "getFileSize",
        "()J",
        "getSenderName",
        "getFileType",
        "()Lcom/gunes/tv/TransferredFileType;",
        "getTempFile",
        "()Ljava/io/File;",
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
.field private final fileName:Ljava/lang/String;

.field private final fileSize:J

.field private final fileType:Lcom/gunes/tv/TransferredFileType;

.field private final senderName:Ljava/lang/String;

.field private final tempFile:Ljava/io/File;

.field private final transferId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lcom/gunes/tv/TransferredFileType;Ljava/io/File;)V
    .locals 1

    const-string/jumbo v0, "transferId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fileName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "senderName"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fileType"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "tempFile"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/gunes/tv/IncomingTransferRequest;->transferId:Ljava/lang/String;

    .line 52
    iput-object p2, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileName:Ljava/lang/String;

    .line 53
    iput-wide p3, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileSize:J

    .line 54
    iput-object p5, p0, Lcom/gunes/tv/IncomingTransferRequest;->senderName:Ljava/lang/String;

    .line 55
    iput-object p6, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileType:Lcom/gunes/tv/TransferredFileType;

    .line 56
    iput-object p7, p0, Lcom/gunes/tv/IncomingTransferRequest;->tempFile:Ljava/io/File;

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/IncomingTransferRequest;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lcom/gunes/tv/TransferredFileType;Ljava/io/File;ILjava/lang/Object;)Lcom/gunes/tv/IncomingTransferRequest;
    .locals 0

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/IncomingTransferRequest;->transferId:Ljava/lang/String;

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget-object p2, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileName:Ljava/lang/String;

    :cond_1
    and-int/lit8 p9, p8, 0x4

    if-eqz p9, :cond_2

    iget-wide p3, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileSize:J

    :cond_2
    and-int/lit8 p9, p8, 0x8

    if-eqz p9, :cond_3

    iget-object p5, p0, Lcom/gunes/tv/IncomingTransferRequest;->senderName:Ljava/lang/String;

    :cond_3
    and-int/lit8 p9, p8, 0x10

    if-eqz p9, :cond_4

    iget-object p6, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileType:Lcom/gunes/tv/TransferredFileType;

    :cond_4
    and-int/lit8 p8, p8, 0x20

    if-eqz p8, :cond_5

    iget-object p7, p0, Lcom/gunes/tv/IncomingTransferRequest;->tempFile:Ljava/io/File;

    :cond_5
    move-object p8, p6

    move-object p9, p7

    move-object p7, p5

    move-wide p5, p3

    move-object p3, p1

    move-object p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p9}, Lcom/gunes/tv/IncomingTransferRequest;->copy(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lcom/gunes/tv/TransferredFileType;Ljava/io/File;)Lcom/gunes/tv/IncomingTransferRequest;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/IncomingTransferRequest;->transferId:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileName:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileSize:J

    return-wide v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/IncomingTransferRequest;->senderName:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()Lcom/gunes/tv/TransferredFileType;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileType:Lcom/gunes/tv/TransferredFileType;

    return-object v0
.end method

.method public final component6()Ljava/io/File;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/IncomingTransferRequest;->tempFile:Ljava/io/File;

    return-object v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lcom/gunes/tv/TransferredFileType;Ljava/io/File;)Lcom/gunes/tv/IncomingTransferRequest;
    .locals 9

    const-string/jumbo v0, "transferId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fileName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "senderName"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fileType"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "tempFile"

    move-object/from16 v8, p7

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/gunes/tv/IncomingTransferRequest;

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v1 .. v8}, Lcom/gunes/tv/IncomingTransferRequest;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lcom/gunes/tv/TransferredFileType;Ljava/io/File;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/IncomingTransferRequest;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/IncomingTransferRequest;

    iget-object v1, p0, Lcom/gunes/tv/IncomingTransferRequest;->transferId:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/IncomingTransferRequest;->transferId:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileName:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/IncomingTransferRequest;->fileName:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileSize:J

    iget-wide v5, p1, Lcom/gunes/tv/IncomingTransferRequest;->fileSize:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/gunes/tv/IncomingTransferRequest;->senderName:Ljava/lang/String;

    iget-object v3, p1, Lcom/gunes/tv/IncomingTransferRequest;->senderName:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileType:Lcom/gunes/tv/TransferredFileType;

    iget-object v3, p1, Lcom/gunes/tv/IncomingTransferRequest;->fileType:Lcom/gunes/tv/TransferredFileType;

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/gunes/tv/IncomingTransferRequest;->tempFile:Ljava/io/File;

    iget-object p1, p1, Lcom/gunes/tv/IncomingTransferRequest;->tempFile:Ljava/io/File;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getFileName()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileName:Ljava/lang/String;

    return-object v0
.end method

.method public final getFileSize()J
    .locals 2

    .line 53
    iget-wide v0, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileSize:J

    return-wide v0
.end method

.method public final getFileType()Lcom/gunes/tv/TransferredFileType;
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileType:Lcom/gunes/tv/TransferredFileType;

    return-object v0
.end method

.method public final getSenderName()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/gunes/tv/IncomingTransferRequest;->senderName:Ljava/lang/String;

    return-object v0
.end method

.method public final getTempFile()Ljava/io/File;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/gunes/tv/IncomingTransferRequest;->tempFile:Ljava/io/File;

    return-object v0
.end method

.method public final getTransferId()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/gunes/tv/IncomingTransferRequest;->transferId:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/gunes/tv/IncomingTransferRequest;->transferId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileSize:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/IncomingTransferRequest;->senderName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileType:Lcom/gunes/tv/TransferredFileType;

    invoke-virtual {v1}, Lcom/gunes/tv/TransferredFileType;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/IncomingTransferRequest;->tempFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget-object v0, p0, Lcom/gunes/tv/IncomingTransferRequest;->transferId:Ljava/lang/String;

    iget-object v1, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileName:Ljava/lang/String;

    iget-wide v2, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileSize:J

    iget-object v4, p0, Lcom/gunes/tv/IncomingTransferRequest;->senderName:Ljava/lang/String;

    iget-object v5, p0, Lcom/gunes/tv/IncomingTransferRequest;->fileType:Lcom/gunes/tv/TransferredFileType;

    iget-object v6, p0, Lcom/gunes/tv/IncomingTransferRequest;->tempFile:Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "IncomingTransferRequest(transferId="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", fileName="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", fileSize="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", senderName="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", fileType="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", tempFile="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
