.class public abstract Lorg/mozilla/gecko/IGeckoEditableParent$Stub;
.super Landroid/os/Binder;
.source "IGeckoEditableParent.java"

# interfaces
.implements Lorg/mozilla/gecko/IGeckoEditableParent;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/IGeckoEditableParent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/IGeckoEditableParent$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_notifyIME:I = 0x2

.field static final TRANSACTION_notifyIMEContext:I = 0x3

.field static final TRANSACTION_onDefaultKeyEvent:I = 0x6

.field static final TRANSACTION_onSelectionChange:I = 0x4

.field static final TRANSACTION_onTextChange:I = 0x5

.field static final TRANSACTION_setDefaultChild:I = 0x1

.field static final TRANSACTION_updateCompositionRects:I = 0x7


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 51
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 52
    const-string v0, "org.mozilla.gecko.IGeckoEditableParent"

    invoke-virtual {p0, p0, v0}, Lorg/mozilla/gecko/IGeckoEditableParent$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/IGeckoEditableParent;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 63
    :cond_0
    const-string v0, "org.mozilla.gecko.IGeckoEditableParent"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 64
    instance-of v1, v0, Lorg/mozilla/gecko/IGeckoEditableParent;

    if-eqz v1, :cond_1

    .line 65
    check-cast v0, Lorg/mozilla/gecko/IGeckoEditableParent;

    return-object v0

    .line 67
    :cond_1
    new-instance v0, Lorg/mozilla/gecko/IGeckoEditableParent$Stub$Proxy;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/IGeckoEditableParent$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 76
    const-string v3, "org.mozilla.gecko.IGeckoEditableParent"

    const/4 v9, 0x1

    if-lt p1, v9, :cond_0

    const v4, 0xffffff

    if-gt p1, v4, :cond_0

    .line 77
    invoke-virtual {p2, v3}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_0
    const v4, 0x5f4e5446

    if-ne p1, v4, :cond_1

    .line 80
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v9

    :cond_1
    const/4 v3, 0x0

    packed-switch p1, :pswitch_data_0

    .line 179
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 168
    :pswitch_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 170
    sget-object v3, Landroid/graphics/RectF;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Landroid/graphics/RectF;

    .line 172
    sget-object v4, Landroid/graphics/RectF;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, v4}, Lorg/mozilla/gecko/IGeckoEditableParent$_Parcel;->-$$Nest$smreadTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    .line 173
    invoke-virtual {p0, v1, v3, v2}, Lorg/mozilla/gecko/IGeckoEditableParent$Stub;->updateCompositionRects(Landroid/os/IBinder;[Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    .line 174
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_0

    .line 158
    :pswitch_1
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 160
    sget-object v3, Landroid/view/KeyEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, v3}, Lorg/mozilla/gecko/IGeckoEditableParent$_Parcel;->-$$Nest$smreadTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/KeyEvent;

    .line 161
    invoke-virtual {p0, v1, v2}, Lorg/mozilla/gecko/IGeckoEditableParent$Stub;->onDefaultKeyEvent(Landroid/os/IBinder;Landroid/view/KeyEvent;)V

    .line 162
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_0

    .line 142
    :pswitch_2
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 144
    sget-object v4, Landroid/text/TextUtils;->CHAR_SEQUENCE_CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, v4}, Lorg/mozilla/gecko/IGeckoEditableParent$_Parcel;->-$$Nest$smreadTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    move v5, v3

    .line 146
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    move-object v2, v4

    .line 148
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 150
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v6

    if-eqz v6, :cond_2

    move v5, v9

    :cond_2
    move-object v0, p0

    .line 151
    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/gecko/IGeckoEditableParent$Stub;->onTextChange(Landroid/os/IBinder;Ljava/lang/CharSequence;IIZ)V

    .line 152
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_0

    :pswitch_3
    move v5, v3

    .line 128
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 130
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 132
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 134
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    if-eqz v4, :cond_3

    move v5, v9

    .line 135
    :cond_3
    invoke-virtual {p0, v1, v2, v3, v5}, Lorg/mozilla/gecko/IGeckoEditableParent$Stub;->onSelectionChange(Landroid/os/IBinder;IIZ)V

    .line 136
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_0

    :pswitch_4
    move v5, v3

    .line 106
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 108
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 110
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 112
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    move v6, v5

    .line 114
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v5

    move v7, v6

    .line 116
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    .line 118
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    if-eqz v8, :cond_4

    move v7, v9

    .line 120
    :cond_4
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    move-object v0, p0

    .line 121
    invoke-virtual/range {v0 .. v8}, Lorg/mozilla/gecko/IGeckoEditableParent$Stub;->notifyIMEContext(Landroid/os/IBinder;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V

    .line 122
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_0

    .line 96
    :pswitch_5
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/IGeckoEditableChild;

    move-result-object v1

    .line 98
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 99
    invoke-virtual {p0, v1, v2}, Lorg/mozilla/gecko/IGeckoEditableParent$Stub;->notifyIME(Lorg/mozilla/gecko/IGeckoEditableChild;I)V

    .line 100
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_0

    .line 88
    :pswitch_6
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/IGeckoEditableChild;

    move-result-object v1

    .line 89
    invoke-virtual {p0, v1}, Lorg/mozilla/gecko/IGeckoEditableParent$Stub;->setDefaultChild(Lorg/mozilla/gecko/IGeckoEditableChild;)V

    .line 90
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    :goto_0
    return v9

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
