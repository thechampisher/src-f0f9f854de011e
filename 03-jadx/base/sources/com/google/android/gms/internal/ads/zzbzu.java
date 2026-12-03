package com.google.android.gms.internal.ads;

import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzbzu extends zzbdk implements zzbzv {
    public zzbzu() {
        super("com.google.android.gms.ads.internal.request.IAdRequestService");
    }

    @Override // com.google.android.gms.internal.ads.zzbdk
    protected final boolean zzdd(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        zzbzz zzbzxVar = null;
        zzcaa zzcaaVar = null;
        zzbzz zzbzxVar2 = null;
        zzbzz zzbzxVar3 = null;
        zzbzz zzbzxVar4 = null;
        switch (i) {
            case 1:
                zzbdl.zzh(parcel);
                parcel2.writeNoException();
                zzbdl.zzd(parcel2, null);
                return true;
            case 2:
                IBinder strongBinder = parcel.readStrongBinder();
                if (strongBinder != null) {
                    IInterface iInterfaceQueryLocalInterface = strongBinder.queryLocalInterface("com.google.android.gms.ads.internal.request.IAdResponseListener");
                    if (iInterfaceQueryLocalInterface instanceof zzbzw) {
                    }
                }
                zzbdl.zzh(parcel);
                parcel2.writeNoException();
                return true;
            case 3:
            default:
                return false;
            case 4:
                zzcai zzcaiVar = (zzcai) zzbdl.zzb(parcel, zzcai.CREATOR);
                IBinder strongBinder2 = parcel.readStrongBinder();
                if (strongBinder2 != null) {
                    IInterface iInterfaceQueryLocalInterface2 = strongBinder2.queryLocalInterface("com.google.android.gms.ads.internal.request.INonagonStreamingResponseListener");
                    zzbzxVar = iInterfaceQueryLocalInterface2 instanceof zzbzz ? (zzbzz) iInterfaceQueryLocalInterface2 : new zzbzx(strongBinder2);
                }
                zzbdl.zzh(parcel);
                zze(zzcaiVar, zzbzxVar);
                parcel2.writeNoException();
                return true;
            case 5:
                zzcai zzcaiVar2 = (zzcai) zzbdl.zzb(parcel, zzcai.CREATOR);
                IBinder strongBinder3 = parcel.readStrongBinder();
                if (strongBinder3 != null) {
                    IInterface iInterfaceQueryLocalInterface3 = strongBinder3.queryLocalInterface("com.google.android.gms.ads.internal.request.INonagonStreamingResponseListener");
                    zzbzxVar4 = iInterfaceQueryLocalInterface3 instanceof zzbzz ? (zzbzz) iInterfaceQueryLocalInterface3 : new zzbzx(strongBinder3);
                }
                zzbdl.zzh(parcel);
                zzf(zzcaiVar2, zzbzxVar4);
                parcel2.writeNoException();
                return true;
            case 6:
                zzcai zzcaiVar3 = (zzcai) zzbdl.zzb(parcel, zzcai.CREATOR);
                IBinder strongBinder4 = parcel.readStrongBinder();
                if (strongBinder4 != null) {
                    IInterface iInterfaceQueryLocalInterface4 = strongBinder4.queryLocalInterface("com.google.android.gms.ads.internal.request.INonagonStreamingResponseListener");
                    zzbzxVar3 = iInterfaceQueryLocalInterface4 instanceof zzbzz ? (zzbzz) iInterfaceQueryLocalInterface4 : new zzbzx(strongBinder4);
                }
                zzbdl.zzh(parcel);
                zzg(zzcaiVar3, zzbzxVar3);
                parcel2.writeNoException();
                return true;
            case 7:
                String string = parcel.readString();
                IBinder strongBinder5 = parcel.readStrongBinder();
                if (strongBinder5 != null) {
                    IInterface iInterfaceQueryLocalInterface5 = strongBinder5.queryLocalInterface("com.google.android.gms.ads.internal.request.INonagonStreamingResponseListener");
                    zzbzxVar2 = iInterfaceQueryLocalInterface5 instanceof zzbzz ? (zzbzz) iInterfaceQueryLocalInterface5 : new zzbzx(strongBinder5);
                }
                zzbdl.zzh(parcel);
                zzh(string, zzbzxVar2);
                parcel2.writeNoException();
                return true;
            case 8:
                zzbzr zzbzrVar = (zzbzr) zzbdl.zzb(parcel, zzbzr.CREATOR);
                IBinder strongBinder6 = parcel.readStrongBinder();
                if (strongBinder6 != null) {
                    IInterface iInterfaceQueryLocalInterface6 = strongBinder6.queryLocalInterface("com.google.android.gms.ads.internal.request.ITrustlessTokenListener");
                    zzcaaVar = iInterfaceQueryLocalInterface6 instanceof zzcaa ? (zzcaa) iInterfaceQueryLocalInterface6 : new zzcaa(strongBinder6);
                }
                zzbdl.zzh(parcel);
                zzj(zzbzrVar, zzcaaVar);
                parcel2.writeNoException();
                return true;
            case 9:
                String string2 = parcel.readString();
                zzbdl.zzh(parcel);
                zzi(string2);
                parcel2.writeNoException();
                return true;
        }
    }
}
