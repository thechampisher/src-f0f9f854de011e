.class public interface abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadIndex;
.super Ljava/lang/Object;
.source "DownloadIndex.java"


# virtual methods
.method public abstract getDownload(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/Download;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public varargs abstract getDownloads([I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/offline/DownloadCursor;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
