package com.google.android.gms.internal.ads;

import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzbum extends zzbdk implements zzbun {
    public zzbum() {
        super("com.google.android.gms.ads.internal.mediation.client.IMediationAdapterListener");
    }

    public static zzbun zzb(IBinder iBinder) {
        if (iBinder == null) {
            return null;
        }
        IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.ads.internal.mediation.client.IMediationAdapterListener");
        return iInterfaceQueryLocalInterface instanceof zzbun ? (zzbun) iInterfaceQueryLocalInterface : new zzbul(iBinder);
    }

    @Override // com.google.android.gms.internal.ads.zzbdk
    protected final boolean zzdd(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        switch (i) {
            case 1:
                zze();
                break;
            case 2:
                zzf();
                break;
            case 3:
                int i3 = parcel.readInt();
                zzbdl.zzh(parcel);
                zzg(i3);
                break;
            case 4:
                zzh();
                break;
            case 5:
                zzi();
                break;
            case 6:
                zzj();
                break;
            case 7:
                IBinder strongBinder = parcel.readStrongBinder();
                if (strongBinder != null) {
                    IInterface iInterfaceQueryLocalInterface = strongBinder.queryLocalInterface("com.google.android.gms.ads.internal.mediation.client.IMediationResponseMetadata");
                    if (iInterfaceQueryLocalInterface instanceof zzbur) {
                    }
                }
                zzbdl.zzh(parcel);
                break;
            case 8:
                zzk();
                break;
            case 9:
                String string = parcel.readString();
                String string2 = parcel.readString();
                zzbdl.zzh(parcel);
                zzl(string, string2);
                break;
            case 10:
                zzblz.zzb(parcel.readStrongBinder());
                parcel.readString();
                zzbdl.zzh(parcel);
                break;
            case 11:
                zzn();
                break;
            case 12:
                parcel.readString();
                zzbdl.zzh(parcel);
                break;
            case 13:
                zzo();
                break;
            case 14:
                zzcbg zzcbgVar = (zzcbg) zzbdl.zzb(parcel, zzcbg.CREATOR);
                zzbdl.zzh(parcel);
                zzp(zzcbgVar);
                break;
            case 15:
                zzq();
                break;
            case 16:
                zzcbk zzcbkVarZzb = zzcbj.zzb(parcel.readStrongBinder());
                zzbdl.zzh(parcel);
                zzr(zzcbkVarZzb);
                break;
            case 17:
                int i4 = parcel.readInt();
                zzbdl.zzh(parcel);
                zzs(i4);
                break;
            case 18:
                zzt();
                break;
            case 19:
                zzbdl.zzh(parcel);
                break;
            case 20:
                zzu();
                break;
            case 21:
                String string3 = parcel.readString();
                zzbdl.zzh(parcel);
                zzv(string3);
                break;
            case 22:
                int i5 = parcel.readInt();
                String string4 = parcel.readString();
                zzbdl.zzh(parcel);
                zzw(i5, string4);
                break;
            case 23:
                com.google.android.gms.ads.internal.client.zze zzeVar = (com.google.android.gms.ads.internal.client.zze) zzbdl.zzb(parcel, com.google.android.gms.ads.internal.client.zze.CREATOR);
                zzbdl.zzh(parcel);
                zzx(zzeVar);
                break;
            case 24:
                com.google.android.gms.ads.internal.client.zze zzeVar2 = (com.google.android.gms.ads.internal.client.zze) zzbdl.zzb(parcel, com.google.android.gms.ads.internal.client.zze.CREATOR);
                zzbdl.zzh(parcel);
                zzy(zzeVar2);
                break;
            case 25:
                zzz();
                break;
            default:
                return false;
        }
        parcel2.writeNoException();
        return true;
    }
}
