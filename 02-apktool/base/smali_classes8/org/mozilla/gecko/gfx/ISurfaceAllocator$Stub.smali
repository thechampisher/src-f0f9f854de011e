.class public abstract Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub;
.super Landroid/os/Binder;
.source "ISurfaceAllocator.java"

# interfaces
.implements Lorg/mozilla/gecko/gfx/ISurfaceAllocator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub$Proxy;
    }
.end annotation


# static fields
.field static final TRANSACTION_acquireSurface:I = 0x1

.field static final TRANSACTION_configureSync:I = 0x3

.field static final TRANSACTION_releaseSurface:I = 0x2

.field static final TRANSACTION_sync:I = 0x4


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 36
    const-string v0, "org.mozilla.gecko.gfx.ISurfaceAllocator"

    invoke-virtual {p0, p0, v0}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lorg/mozilla/gecko/gfx/ISurfaceAllocator;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 47
    :cond_0
    const-string v0, "org.mozilla.gecko.gfx.ISurfaceAllocator"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 48
    instance-of v1, v0, Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    if-eqz v1, :cond_1

    .line 49
    check-cast v0, Lorg/mozilla/gecko/gfx/ISurfaceAllocator;

    return-object v0

    .line 51
    :cond_1
    new-instance v0, Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub$Proxy;

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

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

    .line 60
    const-string v0, "org.mozilla.gecko.gfx.ISurfaceAllocator"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_0

    const v2, 0xffffff

    if-gt p1, v2, :cond_0

    .line 61
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_0
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_1

    .line 64
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :cond_1
    if-eq p1, v1, :cond_5

    const/4 v0, 0x2

    if-eq p1, v0, :cond_4

    const/4 v0, 0x3

    if-eq p1, v0, :cond_3

    const/4 v0, 0x4

    if-eq p1, v0, :cond_2

    .line 108
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p1

    return p1

    .line 101
    :cond_2
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide p1

    .line 102
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub;->sync(J)V

    .line 103
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_1

    .line 93
    :cond_3
    sget-object p1, Lorg/mozilla/gecko/gfx/SyncConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator$_Parcel;->-$$Nest$smreadTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/gecko/gfx/SyncConfig;

    .line 94
    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub;->configureSync(Lorg/mozilla/gecko/gfx/SyncConfig;)V

    .line 95
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_1

    .line 85
    :cond_4
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide p1

    .line 86
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub;->releaseSurface(J)V

    .line 87
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_1

    .line 72
    :cond_5
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 74
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 76
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_6

    move p2, v1

    goto :goto_0

    :cond_6
    const/4 p2, 0x0

    .line 77
    :goto_0
    invoke-virtual {p0, p1, p4, p2}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator$Stub;->acquireSurface(IIZ)Lorg/mozilla/gecko/gfx/GeckoSurface;

    move-result-object p1

    .line 78
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 79
    invoke-static {p3, p1, v1}, Lorg/mozilla/gecko/gfx/ISurfaceAllocator$_Parcel;->-$$Nest$smwriteTypedObject(Landroid/os/Parcel;Landroid/os/Parcelable;I)V

    :goto_1
    return v1
.end method
