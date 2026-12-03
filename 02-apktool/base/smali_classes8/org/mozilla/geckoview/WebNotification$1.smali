.class Lorg/mozilla/geckoview/WebNotification$1;
.super Ljava/lang/Object;
.source "WebNotification.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/WebNotification;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Lorg/mozilla/geckoview/WebNotification;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 217
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 217
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebNotification$1;->createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/geckoview/WebNotification;

    move-result-object p1

    return-object p1
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lorg/mozilla/geckoview/WebNotification;
    .locals 3

    .line 220
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 225
    new-instance v0, Lorg/mozilla/geckoview/WebNotification;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lorg/mozilla/geckoview/WebNotification;-><init>(Landroid/os/Parcel;Lorg/mozilla/geckoview/WebNotification-IA;)V

    return-object v0

    .line 222
    :cond_0
    new-instance p1, Landroid/os/ParcelFormatException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Mismatched version: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " expected: 1"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/ParcelFormatException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 217
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebNotification$1;->newArray(I)[Lorg/mozilla/geckoview/WebNotification;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Lorg/mozilla/geckoview/WebNotification;
    .locals 0

    .line 230
    new-array p1, p1, [Lorg/mozilla/geckoview/WebNotification;

    return-object p1
.end method
