.class Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo$1;
.super Ljava/lang/Object;
.source "ColorInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 139
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo$1;->createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;
    .locals 1

    .line 142
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    invoke-direct {v0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;-><init>(Landroid/os/Parcel;)V

    return-object v0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 139
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo$1;->newArray(I)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;
    .locals 0

    .line 147
    new-array p1, p1, [Lorg/mozilla/thirdparty/com/google/android/exoplayer2/video/ColorInfo;

    return-object p1
.end method
