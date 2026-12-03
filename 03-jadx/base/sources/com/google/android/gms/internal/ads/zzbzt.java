package com.google.android.gms.internal.ads;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbzt extends zzbdj implements zzbzv {
    zzbzt(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.ads.internal.request.IAdRequestService");
    }

    @Override // com.google.android.gms.internal.ads.zzbzv
    public final void zze(zzcai zzcaiVar, zzbzz zzbzzVar) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zzc(parcelZza, zzcaiVar);
        zzbdl.zze(parcelZza, zzbzzVar);
        zzda(4, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzbzv
    public final void zzf(zzcai zzcaiVar, zzbzz zzbzzVar) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zzc(parcelZza, zzcaiVar);
        zzbdl.zze(parcelZza, zzbzzVar);
        zzda(5, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzbzv
    public final void zzg(zzcai zzcaiVar, zzbzz zzbzzVar) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zzc(parcelZza, zzcaiVar);
        zzbdl.zze(parcelZza, zzbzzVar);
        zzda(6, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzbzv
    public final void zzh(String str, zzbzz zzbzzVar) throws RemoteException {
        Parcel parcelZza = zza();
        parcelZza.writeString(str);
        zzbdl.zze(parcelZza, zzbzzVar);
        zzda(7, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzbzv
    public final void zzi(String str) throws RemoteException {
        Parcel parcelZza = zza();
        parcelZza.writeString(str);
        zzda(9, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzbzv
    public final void zzj(zzbzr zzbzrVar, zzcaa zzcaaVar) throws RemoteException {
        throw null;
    }
}
