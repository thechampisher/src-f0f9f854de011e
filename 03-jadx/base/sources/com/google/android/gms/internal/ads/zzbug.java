package com.google.android.gms.internal.ads;

import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzbug extends zzbdk implements zzbuh {
    public zzbug() {
        super("com.google.android.gms.ads.internal.mediation.client.IAdapterCreator");
    }

    public static zzbuh zzf(IBinder iBinder) {
        if (iBinder == null) {
            return null;
        }
        IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.ads.internal.mediation.client.IAdapterCreator");
        return iInterfaceQueryLocalInterface instanceof zzbuh ? (zzbuh) iInterfaceQueryLocalInterface : new zzbuf(iBinder);
    }

    @Override // com.google.android.gms.internal.ads.zzbdk
    protected final boolean zzdd(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        if (i == 1) {
            String string = parcel.readString();
            zzbdl.zzh(parcel);
            zzbuk zzbukVarZzb = zzb(string);
            parcel2.writeNoException();
            zzbdl.zze(parcel2, zzbukVarZzb);
        } else if (i == 2) {
            String string2 = parcel.readString();
            zzbdl.zzh(parcel);
            boolean zZzc = zzc(string2);
            parcel2.writeNoException();
            parcel2.writeInt(zZzc ? 1 : 0);
        } else if (i == 3) {
            String string3 = parcel.readString();
            zzbdl.zzh(parcel);
            zzbwg zzbwgVarZze = zze(string3);
            parcel2.writeNoException();
            zzbdl.zze(parcel2, zzbwgVarZze);
        } else {
            if (i != 4) {
                return false;
            }
            String string4 = parcel.readString();
            zzbdl.zzh(parcel);
            boolean zZzd = zzd(string4);
            parcel2.writeNoException();
            parcel2.writeInt(zZzd ? 1 : 0);
        }
        return true;
    }
}
