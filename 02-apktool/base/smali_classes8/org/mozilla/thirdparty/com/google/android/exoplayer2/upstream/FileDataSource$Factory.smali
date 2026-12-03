.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/FileDataSource$Factory;
.super Ljava/lang/Object;
.source "FileDataSource.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/FileDataSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Factory"
.end annotation


# instance fields
.field private listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic createDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource;
    .locals 1

    .line 46
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/FileDataSource$Factory;->createDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/FileDataSource;

    move-result-object v0

    return-object v0
.end method

.method public createDataSource()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/FileDataSource;
    .locals 2

    .line 63
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/FileDataSource;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/FileDataSource;-><init>()V

    .line 64
    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/FileDataSource$Factory;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    if-eqz v1, :cond_0

    .line 65
    invoke-virtual {v0, v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/FileDataSource;->addTransferListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)V

    :cond_0
    return-object v0
.end method

.method public setListener(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/FileDataSource$Factory;
    .locals 0

    .line 57
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/FileDataSource$Factory;->listener:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/TransferListener;

    return-object p0
.end method
