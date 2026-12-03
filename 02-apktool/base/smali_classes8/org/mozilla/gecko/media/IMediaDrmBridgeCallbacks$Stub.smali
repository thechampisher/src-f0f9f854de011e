.class public abstract Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks$Stub;
.super Landroid/os/Binder;
.source "IMediaDrmBridgeCallbacks.java"

# interfaces
.implements Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_onRejectPromise:I = 0x7

.field static final TRANSACTION_onSessionBatchedKeyChanged:I = 0x6

.field static final TRANSACTION_onSessionClosed:I = 0x3

.field static final TRANSACTION_onSessionCreated:I = 0x1

.field static final TRANSACTION_onSessionError:I = 0x5

.field static final TRANSACTION_onSessionMessage:I = 0x4

.field static final TRANSACTION_onSessionUpdated:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 44
    const-string v0, "org.mozilla.gecko.media.IMediaDrmBridgeCallbacks"

    invoke-virtual {p0, p0, v0}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 55
    :cond_0
    const-string v0, "org.mozilla.gecko.media.IMediaDrmBridgeCallbacks"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 56
    instance-of v1, v0, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    if-eqz v1, :cond_1

    .line 57
    check-cast v0, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks;

    return-object v0

    .line 59
    :cond_1
    new-instance v0, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks$Stub$Proxy;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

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

    .line 68
    const-string v0, "org.mozilla.gecko.media.IMediaDrmBridgeCallbacks"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_0

    const v2, 0xffffff

    if-gt p1, v2, :cond_0

    .line 69
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_0
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_1

    .line 72
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :cond_1
    packed-switch p1, :pswitch_data_0

    .line 148
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 140
    :pswitch_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 142
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 143
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks$Stub;->onRejectPromise(ILjava/lang/String;)V

    goto :goto_0

    .line 131
    :pswitch_1
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p1

    .line 133
    sget-object p3, Lorg/mozilla/gecko/media/SessionKeyInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lorg/mozilla/gecko/media/SessionKeyInfo;

    .line 134
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks$Stub;->onSessionBatchedKeyChanged([B[Lorg/mozilla/gecko/media/SessionKeyInfo;)V

    goto :goto_0

    .line 122
    :pswitch_2
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p1

    .line 124
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 125
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks$Stub;->onSessionError([BLjava/lang/String;)V

    goto :goto_0

    .line 111
    :pswitch_3
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p1

    .line 113
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p3

    .line 115
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p2

    .line 116
    invoke-virtual {p0, p1, p3, p2}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks$Stub;->onSessionMessage([BI[B)V

    goto :goto_0

    .line 102
    :pswitch_4
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 104
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p2

    .line 105
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks$Stub;->onSessionClosed(I[B)V

    goto :goto_0

    .line 93
    :pswitch_5
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 95
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p2

    .line 96
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks$Stub;->onSessionUpdated(I[B)V

    goto :goto_0

    .line 80
    :pswitch_6
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 82
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p3

    .line 84
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p4

    .line 86
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p2

    .line 87
    invoke-virtual {p0, p1, p3, p4, p2}, Lorg/mozilla/gecko/media/IMediaDrmBridgeCallbacks$Stub;->onSessionCreated(II[B[B)V

    :goto_0
    return v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
