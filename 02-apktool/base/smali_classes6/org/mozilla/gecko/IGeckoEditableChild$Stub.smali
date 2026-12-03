.class public abstract Lorg/mozilla/gecko/IGeckoEditableChild$Stub;
.super Landroid/os/Binder;
.source "IGeckoEditableChild.java"

# interfaces
.implements Lorg/mozilla/gecko/IGeckoEditableChild;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/IGeckoEditableChild;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/IGeckoEditableChild$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_onImeAddCompositionRange:I = 0x5

.field static final TRANSACTION_onImeInsertImage:I = 0x9

.field static final TRANSACTION_onImeReplaceText:I = 0x4

.field static final TRANSACTION_onImeRequestCommit:I = 0x8

.field static final TRANSACTION_onImeRequestCursorUpdates:I = 0x7

.field static final TRANSACTION_onImeSynchronize:I = 0x3

.field static final TRANSACTION_onImeUpdateComposition:I = 0x6

.field static final TRANSACTION_onKeyEvent:I = 0x2

.field static final TRANSACTION_transferParent:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 59
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 60
    const-string v0, "org.mozilla.gecko.IGeckoEditableChild"

    invoke-virtual {p0, p0, v0}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/IGeckoEditableChild;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 71
    :cond_0
    const-string v0, "org.mozilla.gecko.IGeckoEditableChild"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 72
    instance-of v1, v0, Lorg/mozilla/gecko/IGeckoEditableChild;

    if-eqz v1, :cond_1

    .line 73
    check-cast v0, Lorg/mozilla/gecko/IGeckoEditableChild;

    return-object v0

    .line 75
    :cond_1
    new-instance v0, Lorg/mozilla/gecko/IGeckoEditableChild$Stub$Proxy;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    .line 84
    const-string v3, "org.mozilla.gecko.IGeckoEditableChild"

    const/4 v13, 0x1

    if-lt v1, v13, :cond_0

    const v4, 0xffffff

    if-gt v1, v4, :cond_0

    .line 85
    invoke-virtual {v2, v3}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_0
    const v4, 0x5f4e5446

    if-ne v1, v4, :cond_1

    move-object/from16 v14, p3

    .line 88
    invoke-virtual {v14, v3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v13

    :cond_1
    move-object/from16 v14, p3

    const/4 v3, 0x0

    packed-switch v1, :pswitch_data_0

    move-object v9, v2

    .line 209
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 200
    :pswitch_0
    invoke-virtual {v2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v1

    .line 202
    invoke-virtual {v2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 203
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->onImeInsertImage([BLjava/lang/String;)V

    .line 204
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_1

    .line 193
    :pswitch_1
    invoke-virtual {v0}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->onImeRequestCommit()V

    .line 194
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_1

    .line 186
    :pswitch_2
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 187
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->onImeRequestCursorUpdates(I)V

    .line 188
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_1

    .line 174
    :pswitch_3
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 176
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 178
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 179
    invoke-virtual {v0, v1, v3, v2}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->onImeUpdateComposition(III)V

    .line 180
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_1

    .line 150
    :pswitch_4
    invoke-virtual {v2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 152
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    move v5, v3

    .line 154
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 156
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    move v7, v5

    .line 158
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 160
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v8

    if-eqz v8, :cond_2

    move v6, v13

    goto :goto_0

    :cond_2
    move v6, v7

    .line 162
    :goto_0
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v7

    move-object/from16 v9, p2

    .line 164
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 166
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    move-result v9

    .line 167
    invoke-virtual/range {v0 .. v9}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->onImeAddCompositionRange(IIIIIZIII)V

    .line 168
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_1

    :pswitch_5
    move-object v9, v2

    .line 138
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 140
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 142
    invoke-virtual {v9}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 143
    invoke-virtual {v0, v1, v2, v3}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->onImeReplaceText(IILjava/lang/String;)V

    .line 144
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_1

    .line 131
    :pswitch_6
    invoke-virtual {v0}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->onImeSynchronize()V

    .line 132
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_1

    :pswitch_7
    move-object v9, v2

    move v7, v3

    .line 104
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 106
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 108
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 110
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 112
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    move-result v5

    move v8, v7

    .line 114
    invoke-virtual {v9}, Landroid/os/Parcel;->readLong()J

    move-result-wide v6

    move v10, v8

    .line 116
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    move-result v8

    .line 118
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    move-result v11

    move v12, v10

    .line 120
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    move-result v10

    .line 122
    invoke-virtual {v9}, Landroid/os/Parcel;->readInt()I

    move-result v15

    if-eqz v15, :cond_3

    move v12, v13

    .line 124
    :cond_3
    sget-object v15, Landroid/view/KeyEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {v9, v15}, Lorg/mozilla/gecko/IGeckoEditableChild$_Parcel;->-$$Nest$smreadTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/KeyEvent;

    move/from16 v16, v12

    move-object v12, v9

    move v9, v11

    move/from16 v11, v16

    .line 125
    invoke-virtual/range {v0 .. v12}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->onKeyEvent(IIIIIJIIIZLandroid/view/KeyEvent;)V

    .line 126
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_1

    :pswitch_8
    move-object v9, v2

    .line 96
    invoke-virtual {v9}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/gecko/IGeckoEditableParent$Stub;->asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/IGeckoEditableParent;

    move-result-object v1

    .line 97
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/IGeckoEditableChild$Stub;->transferParent(Lorg/mozilla/gecko/IGeckoEditableParent;)V

    .line 98
    invoke-virtual {v14}, Landroid/os/Parcel;->writeNoException()V

    :goto_1
    return v13

    nop

    :pswitch_data_0
    .packed-switch 0x1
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
