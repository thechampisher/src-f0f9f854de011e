.class public final synthetic Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/DefaultHlsPlaylistTracker$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker$Factory;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final createTracker(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistParserFactory;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;
    .locals 1

    .line 0
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/DefaultHlsPlaylistTracker;

    invoke-direct {v0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/DefaultHlsPlaylistTracker;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/HlsDataSourceFactory;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/upstream/LoadErrorHandlingPolicy;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistParserFactory;)V

    check-cast v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/hls/playlist/HlsPlaylistTracker;

    return-object v0
.end method
