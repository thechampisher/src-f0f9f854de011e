.class final Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;
.super Ljava/lang/Object;
.source "HlsVideoDownloader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/HlsVideoDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DownloadedAudioTrackResult"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0007H\u00c6\u0003J\'\u0010\u0013\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u0014\u001a\u00020\u00152\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0017\u001a\u00020\u0018H\u00d6\u0001J\t\u0010\u0019\u001a\u00020\u001aH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;",
        "",
        "track",
        "Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;",
        "file",
        "Ljava/io/File;",
        "result",
        "Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;",
        "<init>",
        "(Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;Ljava/io/File;Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;)V",
        "getTrack",
        "()Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;",
        "getFile",
        "()Ljava/io/File;",
        "getResult",
        "()Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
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


# instance fields
.field private final file:Ljava/io/File;

.field private final result:Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;

.field private final track:Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;


# direct methods
.method public constructor <init>(Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;Ljava/io/File;Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;)V
    .locals 1

    const-string/jumbo v0, "track"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "file"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "result"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 159
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 160
    iput-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->track:Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;

    .line 161
    iput-object p2, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->file:Ljava/io/File;

    .line 162
    iput-object p3, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->result:Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;

    return-void
.end method

.method public static synthetic copy$default(Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;Ljava/io/File;Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;ILjava/lang/Object;)Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->track:Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->file:Ljava/io/File;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->result:Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->copy(Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;Ljava/io/File;Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;)Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->track:Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;

    return-object v0
.end method

.method public final component2()Ljava/io/File;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->file:Ljava/io/File;

    return-object v0
.end method

.method public final component3()Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;
    .locals 1

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->result:Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;

    return-object v0
.end method

.method public final copy(Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;Ljava/io/File;Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;)Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;
    .locals 1

    const-string/jumbo v0, "track"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "file"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "result"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;

    invoke-direct {v0, p1, p2, p3}, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;-><init>(Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;Ljava/io/File;Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->track:Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;

    iget-object v3, p1, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->track:Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->file:Ljava/io/File;

    iget-object v3, p1, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->file:Ljava/io/File;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->result:Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;

    iget-object p1, p1, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->result:Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getFile()Ljava/io/File;
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->file:Ljava/io/File;

    return-object v0
.end method

.method public final getResult()Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;
    .locals 1

    .line 162
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->result:Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;

    return-object v0
.end method

.method public final getTrack()Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->track:Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->track:Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;

    invoke-virtual {v0}, Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->result:Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;

    invoke-virtual {v1}, Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->track:Lcom/gunes/tv/HlsVideoDownloader$AudioTrackOption;

    iget-object v1, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->file:Ljava/io/File;

    iget-object v2, p0, Lcom/gunes/tv/HlsVideoDownloader$DownloadedAudioTrackResult;->result:Lcom/gunes/tv/HlsVideoDownloader$PlaylistDownloadResult;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "DownloadedAudioTrackResult(track="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", file="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", result="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
