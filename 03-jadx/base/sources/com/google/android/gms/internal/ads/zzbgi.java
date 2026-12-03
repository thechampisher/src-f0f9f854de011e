package com.google.android.gms.internal.ads;

import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbgi extends zzbdj implements IInterface {
    zzbgi(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.ads.internal.cache.ICacheService");
    }

    public final zzbgd zze(zzbgg zzbggVar) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zzc(parcelZza, zzbggVar);
        Parcel parcelZzcZ = zzcZ(1, parcelZza);
        zzbgd zzbgdVar = (zzbgd) zzbdl.zzb(parcelZzcZ, zzbgd.CREATOR);
        parcelZzcZ.recycle();
        return zzbgdVar;
    }

    public final zzbgd zzf(zzbgg zzbggVar) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zzc(parcelZza, zzbggVar);
        Parcel parcelZzcZ = zzcZ(2, parcelZza);
        zzbgd zzbgdVar = (zzbgd) zzbdl.zzb(parcelZzcZ, zzbgd.CREATOR);
        parcelZzcZ.recycle();
        return zzbgdVar;
    }

    public final long zzg(zzbgg zzbggVar) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zzc(parcelZza, zzbggVar);
        Parcel parcelZzcZ = zzcZ(3, parcelZza);
        long j = parcelZzcZ.readLong();
        parcelZzcZ.recycle();
        return j;
    }
}
