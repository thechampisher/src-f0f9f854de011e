package com.google.android.gms.internal.ads;

import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzbvz extends zzbdk implements zzbwa {
    public zzbvz() {
        super("com.google.android.gms.ads.internal.mediation.client.rtb.INativeCallback");
    }

    @Override // com.google.android.gms.internal.ads.zzbdk
    protected final boolean zzdd(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
        if (i == 1) {
            zzbuw zzbuwVarZzb = zzbuv.zzb(parcel.readStrongBinder());
            zzbdl.zzh(parcel);
            zze(zzbuwVarZzb);
        } else if (i == 2) {
            String string = parcel.readString();
            zzbdl.zzh(parcel);
            zzf(string);
        } else {
            if (i != 3) {
                return false;
            }
            com.google.android.gms.ads.internal.client.zze zzeVar = (com.google.android.gms.ads.internal.client.zze) zzbdl.zzb(parcel, com.google.android.gms.ads.internal.client.zze.CREATOR);
            zzbdl.zzh(parcel);
            zzg(zzeVar);
        }
        parcel2.writeNoException();
        return true;
    }
}
