.class public interface abstract Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderFactory;
.super Ljava/lang/Object;
.source "SubtitleDecoderFactory.java"


# static fields
.field public static final DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderFactory;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 73
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderFactory$1;

    invoke-direct {v0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderFactory$1;-><init>()V

    sput-object v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderFactory;->DEFAULT:Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoderFactory;

    return-void
.end method


# virtual methods
.method public abstract createDecoder(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/text/SubtitleDecoder;
.end method

.method public abstract supportsFormat(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/Format;)Z
.end method
