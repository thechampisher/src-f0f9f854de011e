.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;
.super Ljava/lang/Object;
.source "VorbisReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "VorbisSetup"
.end annotation


# instance fields
.field public final commentHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CommentHeader;

.field public final iLogModes:I

.field public final idHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;

.field public final modes:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$Mode;

.field public final setupHeaderData:[B


# direct methods
.method public constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CommentHeader;[B[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$Mode;I)V
    .locals 0

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 189
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;->idHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$VorbisIdHeader;

    .line 190
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;->commentHeader:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$CommentHeader;

    .line 191
    iput-object p3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;->setupHeaderData:[B

    .line 192
    iput-object p4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;->modes:[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/VorbisUtil$Mode;

    .line 193
    iput p5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/extractor/ogg/VorbisReader$VorbisSetup;->iLogModes:I

    return-void
.end method
