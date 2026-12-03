package com.google.android.gms.internal.ads;

import android.os.Parcel;
import android.os.ParcelFileDescriptor;
import android.os.RemoteException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzbzy extends zzbdk implements zzbzz {
    public zzbzy() {
        super("com.google.android.gms.ads.internal.request.INonagonStreamingResponseListener");
    }

    @Override // com.google.android.gms.internal.ads.zzbdk
    protected final boolean zzdd(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        if (i == 1) {
            ParcelFileDescriptor parcelFileDescriptor = (ParcelFileDescriptor) zzbdl.zzb(parcel, ParcelFileDescriptor.CREATOR);
            zzbdl.zzh(parcel);
            zze(parcelFileDescriptor);
        } else if (i == 2) {
            com.google.android.gms.ads.internal.util.zzba zzbaVar = (com.google.android.gms.ads.internal.util.zzba) zzbdl.zzb(parcel, com.google.android.gms.ads.internal.util.zzba.CREATOR);
            zzbdl.zzh(parcel);
            zzf(zzbaVar);
        } else {
            if (i != 3) {
                return false;
            }
            ParcelFileDescriptor parcelFileDescriptor2 = (ParcelFileDescriptor) zzbdl.zzb(parcel, ParcelFileDescriptor.CREATOR);
            zzcai zzcaiVar = (zzcai) zzbdl.zzb(parcel, zzcai.CREATOR);
            zzbdl.zzh(parcel);
            zzg(parcelFileDescriptor2, zzcaiVar);
        }
        parcel2.writeNoException();
        return true;
    }
}
