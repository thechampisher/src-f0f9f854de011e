.class public abstract Lorg/mozilla/gecko/media/ICodec$Stub;
.super Landroid/os/Binder;
.source "ICodec.java"

# interfaces
.implements Lorg/mozilla/gecko/media/ICodec;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/media/ICodec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/media/ICodec$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_configure:I = 0x2

.field static final TRANSACTION_dequeueInput:I = 0xa

.field static final TRANSACTION_flush:I = 0x8

.field static final TRANSACTION_getInputBuffer:I = 0xc

.field static final TRANSACTION_getOutputBuffer:I = 0xd

.field static final TRANSACTION_isAdaptivePlaybackSupported:I = 0x3

.field static final TRANSACTION_isHardwareAccelerated:I = 0x4

.field static final TRANSACTION_isTunneledPlaybackSupported:I = 0x5

.field static final TRANSACTION_queueInput:I = 0xb

.field static final TRANSACTION_release:I = 0x9

.field static final TRANSACTION_releaseOutput:I = 0xe

.field static final TRANSACTION_setBitrate:I = 0xf

.field static final TRANSACTION_setCallbacks:I = 0x1

.field static final TRANSACTION_start:I = 0x6

.field static final TRANSACTION_stop:I = 0x7


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 74
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 75
    const-string v0, "org.mozilla.gecko.media.ICodec"

    invoke-virtual {p0, p0, v0}, Lorg/mozilla/gecko/media/ICodec$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/media/ICodec;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 86
    :cond_0
    const-string v0, "org.mozilla.gecko.media.ICodec"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 87
    instance-of v1, v0, Lorg/mozilla/gecko/media/ICodec;

    if-eqz v1, :cond_1

    .line 88
    check-cast v0, Lorg/mozilla/gecko/media/ICodec;

    return-object v0

    .line 90
    :cond_1
    new-instance v0, Lorg/mozilla/gecko/media/ICodec$Stub$Proxy;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/media/ICodec$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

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

    .line 99
    const-string v0, "org.mozilla.gecko.media.ICodec"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_0

    const v2, 0xffffff

    if-gt p1, v2, :cond_0

    .line 100
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_0
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_1

    .line 103
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :cond_1
    packed-switch p1, :pswitch_data_0

    .line 230
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 224
    :pswitch_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 225
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/ICodec$Stub;->setBitrate(I)V

    goto/16 :goto_1

    .line 214
    :pswitch_1
    sget-object p1, Lorg/mozilla/gecko/media/Sample;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lorg/mozilla/gecko/media/ICodec$_Parcel;->-$$Nest$smreadTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/media/Sample;

    .line 216
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_2

    move p2, v1

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    .line 217
    :goto_0
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/media/ICodec$Stub;->releaseOutput(Lorg/mozilla/gecko/media/Sample;Z)V

    .line 218
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_1

    .line 205
    :pswitch_2
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 206
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/ICodec$Stub;->getOutputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;

    move-result-object p1

    .line 207
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 208
    invoke-static {p3, p1, v1}, Lorg/mozilla/gecko/media/ICodec$_Parcel;->-$$Nest$smwriteTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable;I)V

    goto/16 :goto_1

    .line 196
    :pswitch_3
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 197
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/ICodec$Stub;->getInputBuffer(I)Lorg/mozilla/gecko/media/SampleBuffer;

    move-result-object p1

    .line 198
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 199
    invoke-static {p3, p1, v1}, Lorg/mozilla/gecko/media/ICodec$_Parcel;->-$$Nest$smwriteTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable;I)V

    goto/16 :goto_1

    .line 189
    :pswitch_4
    sget-object p1, Lorg/mozilla/gecko/media/Sample;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lorg/mozilla/gecko/media/ICodec$_Parcel;->-$$Nest$smreadTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/media/Sample;

    .line 190
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/ICodec$Stub;->queueInput(Lorg/mozilla/gecko/media/Sample;)V

    goto/16 :goto_1

    .line 180
    :pswitch_5
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 181
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/ICodec$Stub;->dequeueInput(I)Lorg/mozilla/gecko/media/Sample;

    move-result-object p1

    .line 182
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 183
    invoke-static {p3, p1, v1}, Lorg/mozilla/gecko/media/ICodec$_Parcel;->-$$Nest$smwriteTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable;I)V

    goto/16 :goto_1

    .line 173
    :pswitch_6
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/ICodec$Stub;->release()V

    .line 174
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_1

    .line 167
    :pswitch_7
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/ICodec$Stub;->flush()V

    .line 168
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_1

    .line 161
    :pswitch_8
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/ICodec$Stub;->stop()V

    .line 162
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_1

    .line 155
    :pswitch_9
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/ICodec$Stub;->start()V

    .line 156
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_1

    .line 148
    :pswitch_a
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/ICodec$Stub;->isTunneledPlaybackSupported()Z

    move-result p1

    .line 149
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 150
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_1

    .line 141
    :pswitch_b
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/ICodec$Stub;->isHardwareAccelerated()Z

    move-result p1

    .line 142
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 143
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_1

    .line 134
    :pswitch_c
    invoke-virtual {p0}, Lorg/mozilla/gecko/media/ICodec$Stub;->isAdaptivePlaybackSupported()Z

    move-result p1

    .line 135
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 136
    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_1

    .line 119
    :pswitch_d
    sget-object p1, Lorg/mozilla/gecko/media/FormatParam;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lorg/mozilla/gecko/media/ICodec$_Parcel;->-$$Nest$smreadTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/media/FormatParam;

    .line 121
    sget-object p4, Lorg/mozilla/gecko/gfx/GeckoSurface;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p4}, Lorg/mozilla/gecko/media/ICodec$_Parcel;->-$$Nest$smreadTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lorg/mozilla/gecko/gfx/GeckoSurface;

    .line 123
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 125
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 126
    invoke-virtual {p0, p1, p4, v0, p2}, Lorg/mozilla/gecko/media/ICodec$Stub;->configure(Lorg/mozilla/gecko/media/FormatParam;Lorg/mozilla/gecko/gfx/GeckoSurface;ILjava/lang/String;)Z

    move-result p2

    .line 127
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 128
    invoke-virtual {p3, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 129
    invoke-static {p3, p1, v1}, Lorg/mozilla/gecko/media/ICodec$_Parcel;->-$$Nest$smwriteTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable;I)V

    goto :goto_1

    .line 111
    :pswitch_e
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/gecko/media/ICodecCallbacks$Stub;->asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/media/ICodecCallbacks;

    move-result-object p1

    .line 112
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/media/ICodec$Stub;->setCallbacks(Lorg/mozilla/gecko/media/ICodecCallbacks;)V

    .line 113
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    :goto_1
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
