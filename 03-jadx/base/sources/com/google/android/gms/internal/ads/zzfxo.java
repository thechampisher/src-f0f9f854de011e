package com.google.android.gms.internal.ads;

import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfxo extends zzbdj implements IInterface {
    zzfxo(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.gass.internal.IGassService");
    }

    public final zzfxm zze(zzfxk zzfxkVar) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zzc(parcelZza, zzfxkVar);
        Parcel parcelZzcZ = zzcZ(1, parcelZza);
        zzfxm zzfxmVar = (zzfxm) zzbdl.zzb(parcelZzcZ, zzfxm.CREATOR);
        parcelZzcZ.recycle();
        return zzfxmVar;
    }

    public final void zzf(zzfxh zzfxhVar) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zzc(parcelZza, zzfxhVar);
        zzda(2, parcelZza);
    }

    public final zzfxv zzg(zzfxt zzfxtVar) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zzc(parcelZza, zzfxtVar);
        Parcel parcelZzcZ = zzcZ(3, parcelZza);
        zzfxv zzfxvVar = (zzfxv) zzbdl.zzb(parcelZzcZ, zzfxv.CREATOR);
        parcelZzcZ.recycle();
        return zzfxvVar;
    }
}
