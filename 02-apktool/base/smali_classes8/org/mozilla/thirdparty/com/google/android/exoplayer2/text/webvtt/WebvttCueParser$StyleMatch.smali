.class final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCueParser$StyleMatch;
.super Ljava/lang/Object;
.source "WebvttCueParser.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCueParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "StyleMatch"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCueParser$StyleMatch;",
        ">;"
    }
.end annotation


# instance fields
.field public final score:I

.field public final style:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCssStyle;


# direct methods
.method public constructor <init>(ILorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCssStyle;)V
    .locals 0

    .line 494
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 495
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCueParser$StyleMatch;->score:I

    .line 496
    iput-object p2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCueParser$StyleMatch;->style:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCssStyle;

    return-void
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 489
    check-cast p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCueParser$StyleMatch;

    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCueParser$StyleMatch;->compareTo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCueParser$StyleMatch;)I

    move-result p1

    return p1
.end method

.method public compareTo(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCueParser$StyleMatch;)I
    .locals 1

    .line 501
    iget v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCueParser$StyleMatch;->score:I

    iget p1, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/webvtt/WebvttCueParser$StyleMatch;->score:I

    sub-int/2addr v0, p1

    return v0
.end method
