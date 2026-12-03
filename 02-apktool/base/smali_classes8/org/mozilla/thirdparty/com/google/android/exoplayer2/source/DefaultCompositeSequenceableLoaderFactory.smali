.class public final Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/DefaultCompositeSequenceableLoaderFactory;
.super Ljava/lang/Object;
.source "DefaultCompositeSequenceableLoaderFactory.java"

# interfaces
.implements Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoaderFactory;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs createCompositeSequenceableLoader([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;
    .locals 1

    .line 26
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoader;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/CompositeSequenceableLoader;-><init>([Lorg/mozilla/thirdparty/com/google/android/exoplayer2/source/SequenceableLoader;)V

    return-object v0
.end method
