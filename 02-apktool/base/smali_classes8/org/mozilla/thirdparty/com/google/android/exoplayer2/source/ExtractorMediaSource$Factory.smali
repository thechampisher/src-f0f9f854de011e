.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;
.super Ljava/lang/Object;
.source "ExtractorMediaSource.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Factory"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private continueLoadingCheckIntervalBytes:I

.field private customCacheKey:Ljava/lang/String;

.field private final dataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

.field private extractorsFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

.field private isCreateCalled:Z

.field private loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

.field private tag:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;)V
    .locals 0

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->dataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

    .line 81
    new-instance p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultLoadErrorHandlingPolicy;

    invoke-direct {p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultLoadErrorHandlingPolicy;-><init>()V

    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    const/high16 p1, 0x100000

    .line 82
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->continueLoadingCheckIntervalBytes:I

    return-void
.end method


# virtual methods
.method public createMediaSource(Landroid/net/Uri;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;
    .locals 10

    const/4 v0, 0x1

    .line 197
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->isCreateCalled:Z

    .line 198
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->extractorsFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

    if-nez v0, :cond_0

    .line 199
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/DefaultExtractorsFactory;-><init>()V

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->extractorsFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

    .line 201
    :cond_0
    new-instance v1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;

    iget-object v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->dataSourceFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;

    iget-object v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->extractorsFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

    iget-object v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    iget-object v6, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->customCacheKey:Ljava/lang/String;

    iget v7, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->continueLoadingCheckIntervalBytes:I

    iget-object v8, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->tag:Ljava/lang/Object;

    const/4 v9, 0x0

    move-object v2, p1

    invoke-direct/range {v1 .. v9}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;-><init>(Landroid/net/Uri;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DataSource$Factory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Ljava/lang/String;ILjava/lang/Object;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$1;)V

    return-object v1
.end method

.method public createMediaSource(Landroid/net/Uri;Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 218
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->createMediaSource(Landroid/net/Uri;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;

    move-result-object p1

    if-eqz p2, :cond_0

    if-eqz p3, :cond_0

    .line 220
    invoke-virtual {p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;->addEventListener(Landroid/os/Handler;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceEventListener;)V

    :cond_0
    return-object p1
.end method

.method public bridge synthetic createMediaSource(Landroid/net/Uri;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSource;
    .locals 0

    .line 62
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->createMediaSource(Landroid/net/Uri;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource;

    move-result-object p1

    return-object p1
.end method

.method public getSupportedTypes()[I
    .locals 1

    const/4 v0, 0x3

    .line 227
    filled-new-array {v0}, [I

    move-result-object v0

    return-object v0
.end method

.method public setContinueLoadingCheckIntervalBytes(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;
    .locals 1

    .line 177
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->isCreateCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 178
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->continueLoadingCheckIntervalBytes:I

    return-object p0
.end method

.method public setCustomCacheKey(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;
    .locals 1

    .line 111
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->isCreateCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 112
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->customCacheKey:Ljava/lang/String;

    return-object p0
.end method

.method public setDrmSessionManager(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager<",
            "*>;)",
            "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 186
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public bridge synthetic setDrmSessionManager(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/MediaSourceFactory;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 62
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->setDrmSessionManager(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/drm/DrmSessionManager;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;

    move-result-object p1

    return-object p1
.end method

.method public setExtractorsFactory(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;
    .locals 1

    .line 96
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->isCreateCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 97
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->extractorsFactory:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ExtractorsFactory;

    return-object p0
.end method

.method public setLoadErrorHandlingPolicy(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;
    .locals 1

    .line 160
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->isCreateCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 161
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->loadErrorHandlingPolicy:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;

    return-object p0
.end method

.method public setMinLoadableRetryCount(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 146
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultLoadErrorHandlingPolicy;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/DefaultLoadErrorHandlingPolicy;-><init>(I)V

    invoke-virtual {p0, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->setLoadErrorHandlingPolicy(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;

    move-result-object p1

    return-object p1
.end method

.method public setTag(Ljava/lang/Object;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;
    .locals 1

    .line 126
    iget-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->isCreateCalled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkState(Z)V

    .line 127
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/ExtractorMediaSource$Factory;->tag:Ljava/lang/Object;

    return-object p0
.end method
