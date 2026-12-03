.class public abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;
.super Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;
.source "SimpleSubtitleDecoder.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder<",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;",
        ">;",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;"
    }
.end annotation


# instance fields
.field private final name:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x2

    .line 36
    new-array v1, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;

    new-array v0, v0, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    invoke-direct {p0, v1, v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;)V

    .line 37
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;->name:Ljava/lang/String;

    const/16 p1, 0x400

    .line 38
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;->setInitialInputBufferSize(I)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic createInputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;
    .locals 1

    .line 27
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;->createInputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;

    move-result-object v0

    return-object v0
.end method

.method protected final createInputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;
    .locals 1

    .line 53
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;-><init>()V

    return-object v0
.end method

.method protected bridge synthetic createOutputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;
    .locals 1

    .line 27
    invoke-virtual {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;->createOutputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    move-result-object v0

    return-object v0
.end method

.method protected final createOutputBuffer()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;
    .locals 1

    .line 58
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleOutputBuffer;

    invoke-direct {v0, p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleOutputBuffer;-><init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;)V

    return-object v0
.end method

.method protected bridge synthetic createUnexpectedDecodeException(Ljava/lang/Throwable;)Ljava/lang/Exception;
    .locals 0

    .line 27
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;->createUnexpectedDecodeException(Ljava/lang/Throwable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;

    move-result-object p1

    return-object p1
.end method

.method protected final createUnexpectedDecodeException(Ljava/lang/Throwable;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
    .locals 2

    .line 63
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;

    const-string v1, "Unexpected decode error"

    invoke-direct {v0, v1, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method protected bridge synthetic decode(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/DecoderInputBuffer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;Z)Ljava/lang/Exception;
    .locals 0

    .line 27
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;

    check-cast p2, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    invoke-virtual {p0, p1, p2, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;->decode(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;

    move-result-object p1

    return-object p1
.end method

.method protected abstract decode([BIZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
        }
    .end annotation
.end method

.method protected final decode(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException;
    .locals 8

    .line 77
    :try_start_0
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 78
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    invoke-virtual {p0, v1, v0, p3}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;->decode([BIZ)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;

    move-result-object v5

    .line 79
    iget-wide v3, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;->timeUs:J

    iget-wide v6, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleInputBuffer;->subsampleOffsetUs:J

    move-object v2, p2

    invoke-virtual/range {v2 .. v7}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->setContent(JLorg/mozilla/thirdparty/com/google/android/exoplayer2/text/Subtitle;J)V

    const/high16 p1, -0x80000000

    .line 81
    invoke-virtual {v2, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;->clearFlag(I)V
    :try_end_0
    .catch Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x0

    return-object p1

    :catch_0
    move-exception v0

    move-object p1, v0

    return-object p1
.end method

.method public final getName()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;->name:Ljava/lang/String;

    return-object v0
.end method

.method protected bridge synthetic releaseOutputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;)V
    .locals 0

    .line 27
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;

    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SimpleSubtitleDecoder;->releaseOutputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;)V

    return-void
.end method

.method protected final releaseOutputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleOutputBuffer;)V
    .locals 0

    .line 68
    invoke-super {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/SimpleDecoder;->releaseOutputBuffer(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/decoder/OutputBuffer;)V

    return-void
.end method

.method public setPositionUs(J)V
    .locals 0

    return-void
.end method
