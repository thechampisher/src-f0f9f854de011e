.class public abstract Lorg/mozilla/gecko/media/ICodecCallbacks$Stub;
.super Landroid/os/Binder;
.source "ICodecCallbacks.java"

# interfaces
.implements Lorg/mozilla/gecko/media/ICodecCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/ICodecCallbacks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/ICodecCallbacks$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_onError:I = 0x5

.field static final TRANSACTION_onInputPending:I = 0x2

.field static final TRANSACTION_onInputQueued:I = 0x1

.field static final TRANSACTION_onOutput:I = 0x4

.field static final TRANSACTION_onOutputFormatChanged:I = 0x3


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 38
    const-string v0, "org.mozilla.gecko.media.ICodecCallbacks"

    invoke-virtual {p0, p0, v0}, Lorg/mozilla/gecko/media/ICodecCallbacks$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/media/ICodecCallbacks;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 49
    :cond_0
    const-string v0, "org.mozilla.gecko.media.ICodecCallbacks"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 50
    instance-of v1, v0, Lorg/mozilla/gecko/media/ICodecCallbacks;

    if-eqz v1, :cond_1

    .line 51
    check-cast v0, Lorg/mozilla/gecko/media/ICodecCallbacks;

    return-object v0

    .line 53
    :cond_1
    new-instance v0, Lorg/mozilla/gecko/media/ICodecCallbacks$Stub$Proxy;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/media/ICodecCallbacks$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 62
    const-string v0, "org.mozilla.gecko.media.ICodecCallbacks"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_0

    const v2, 0xffffff

    if-gt p1, v2, :cond_0

    .line 63
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_0
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_1

    .line 66
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :cond_1
    if-eq p1, v1, :cond_7

    const/4 v0, 0x2

    if-eq p1, v0, :cond_6

    const/4 v0, 0x3

    if-eq p1, v0, :cond_5

    const/4 v0, 0x4

    if-eq p1, v0, :cond_4

    const/4 v0, 0x5

    if-eq p1, v0, :cond_2

    .line 108
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 102
    :cond_2
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_3

    move p1, v1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    .line 103
    :goto_0
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/ICodecCallbacks$Stub;->onError(Z)V

    goto :goto_1

    .line 95
    :cond_4
    sget-object p1, Lorg/mozilla/gecko/media/Sample;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lorg/mozilla/gecko/media/ICodecCallbacks$_Parcel;->-$$Nest$smreadTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/media/Sample;

    .line 96
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/ICodecCallbacks$Stub;->onOutput(Lorg/mozilla/gecko/media/Sample;)V

    goto :goto_1

    .line 88
    :cond_5
    sget-object p1, Lorg/mozilla/gecko/media/FormatParam;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lorg/mozilla/gecko/media/ICodecCallbacks$_Parcel;->-$$Nest$smreadTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/media/FormatParam;

    .line 89
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/ICodecCallbacks$Stub;->onOutputFormatChanged(Lorg/mozilla/gecko/media/FormatParam;)V

    goto :goto_1

    .line 81
    :cond_6
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide p1

    .line 82
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/ICodecCallbacks$Stub;->onInputPending(J)V

    goto :goto_1

    .line 74
    :cond_7
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide p1

    .line 75
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/ICodecCallbacks$Stub;->onInputQueued(J)V

    :goto_1
    return v1
.end method
