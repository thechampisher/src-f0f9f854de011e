.class final Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;
.super Ljava/lang/Object;
.source "HlsVideoDownloader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gunes/tv/HlsVideoDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "OutputTarget"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHlsVideoDownloader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HlsVideoDownloader.kt\ncom/gunes/tv/HlsVideoDownloader$OutputTarget\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1798:1\n1#2:1799\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\u0008\u0002\u0018\u00002\u00020\u0001B5\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\u0008\u0010\u0008\u001a\u0004\u0018\u00010\t\u0012\u0008\u0010\n\u001a\u0004\u0018\u00010\u000b\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0019J\u0006\u0010\u001a\u001a\u00020\u001bJ\u0016\u0010\u001c\u001a\u00020\u001b2\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020 R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0013\u0010\u0008\u001a\u0004\u0018\u00010\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u0013\u0010\n\u001a\u0004\u0018\u00010\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017\u00a8\u0006!"
    }
    d2 = {
        "Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;",
        "",
        "stream",
        "Ljava/io/OutputStream;",
        "displayPath",
        "",
        "mediaUri",
        "Landroid/net/Uri;",
        "file",
        "Ljava/io/File;",
        "pfd",
        "Landroid/os/ParcelFileDescriptor;",
        "<init>",
        "(Ljava/io/OutputStream;Ljava/lang/String;Landroid/net/Uri;Ljava/io/File;Landroid/os/ParcelFileDescriptor;)V",
        "getStream",
        "()Ljava/io/OutputStream;",
        "getDisplayPath",
        "()Ljava/lang/String;",
        "getMediaUri",
        "()Landroid/net/Uri;",
        "getFile",
        "()Ljava/io/File;",
        "getPfd",
        "()Landroid/os/ParcelFileDescriptor;",
        "getFd",
        "Ljava/io/FileDescriptor;",
        "flushAndClose",
        "",
        "finish",
        "context",
        "Landroid/content/Context;",
        "success",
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
.field private final displayPath:Ljava/lang/String;

.field private final file:Ljava/io/File;

.field private final mediaUri:Landroid/net/Uri;

.field private final pfd:Landroid/os/ParcelFileDescriptor;

.field private final stream:Ljava/io/OutputStream;


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;Ljava/lang/String;Landroid/net/Uri;Ljava/io/File;Landroid/os/ParcelFileDescriptor;)V
    .locals 1

    const-string/jumbo v0, "stream"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "displayPath"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1481
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1482
    iput-object p1, p0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->stream:Ljava/io/OutputStream;

    .line 1483
    iput-object p2, p0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->displayPath:Ljava/lang/String;

    .line 1484
    iput-object p3, p0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->mediaUri:Landroid/net/Uri;

    .line 1485
    iput-object p4, p0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->file:Ljava/io/File;

    .line 1486
    iput-object p5, p0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->pfd:Landroid/os/ParcelFileDescriptor;

    return-void
.end method


# virtual methods
.method public final finish(Landroid/content/Context;Z)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1499
    invoke-virtual {p0}, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->flushAndClose()V

    .line 1501
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->mediaUri:Landroid/net/Uri;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1502
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    if-eqz p2, :cond_0

    .line 1504
    new-instance p2, Landroid/content/ContentValues;

    invoke-direct {p2}, Landroid/content/ContentValues;-><init>()V

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v2, "is_pending"

    invoke-virtual {p2, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1505
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->mediaUri:Landroid/net/Uri;

    invoke-virtual {p1, v0, p2, v1, v1}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    return-void

    .line 1507
    :cond_0
    iget-object p2, p0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->mediaUri:Landroid/net/Uri;

    invoke-virtual {p1, p2, v1, v1}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    return-void

    .line 1509
    :cond_1
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->file:Ljava/io/File;

    if-eqz v0, :cond_3

    if-eqz p2, :cond_2

    .line 1511
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    const-string/jumbo v0, "video/mp4"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2, v0, v1}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    return-void

    .line 1513
    :cond_2
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_3
    return-void
.end method

.method public final flushAndClose()V
    .locals 1

    .line 1493
    :try_start_0
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->stream:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1494
    :catch_0
    :try_start_1
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->stream:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 1495
    :catch_1
    :try_start_2
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->pfd:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_0
    return-void
.end method

.method public final getDisplayPath()Ljava/lang/String;
    .locals 1

    .line 1483
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->displayPath:Ljava/lang/String;

    return-object v0
.end method

.method public final getFd()Ljava/io/FileDescriptor;
    .locals 3

    .line 1489
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->pfd:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->stream:Ljava/io/OutputStream;

    instance-of v1, v0, Ljava/io/FileOutputStream;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    check-cast v0, Ljava/io/FileOutputStream;

    goto :goto_1

    :cond_2
    move-object v0, v2

    :goto_1
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    return-object v0

    :cond_3
    return-object v2
.end method

.method public final getFile()Ljava/io/File;
    .locals 1

    .line 1485
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->file:Ljava/io/File;

    return-object v0
.end method

.method public final getMediaUri()Landroid/net/Uri;
    .locals 1

    .line 1484
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->mediaUri:Landroid/net/Uri;

    return-object v0
.end method

.method public final getPfd()Landroid/os/ParcelFileDescriptor;
    .locals 1

    .line 1486
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->pfd:Landroid/os/ParcelFileDescriptor;

    return-object v0
.end method

.method public final getStream()Ljava/io/OutputStream;
    .locals 1

    .line 1482
    iget-object v0, p0, Lcom/gunes/tv/HlsVideoDownloader$OutputTarget;->stream:Ljava/io/OutputStream;

    return-object v0
.end method
