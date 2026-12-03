package com.google.android.gms.internal.ads;

import android.os.Bundle;
import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgpk extends zzbdj implements zzgpm {
    zzgpk(IBinder iBinder) {
        super(iBinder, "com.google.android.play.core.lmd.protocol.ILmdOverlayService");
    }

    @Override // com.google.android.gms.internal.ads.zzgpm
    public final void zze(String str, Bundle bundle, zzgpo zzgpoVar) throws RemoteException {
        Parcel parcelZza = zza();
        parcelZza.writeString(str);
        zzbdl.zzc(parcelZza, bundle);
        zzbdl.zze(parcelZza, zzgpoVar);
        zzdb(1, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzgpm
    public final void zzf(Bundle bundle, zzgpo zzgpoVar) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zzc(parcelZza, bundle);
        zzbdl.zze(parcelZza, zzgpoVar);
        zzdb(2, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzgpm
    public final void zzg(Bundle bundle, zzgpo zzgpoVar) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zzc(parcelZza, bundle);
        zzbdl.zze(parcelZza, zzgpoVar);
        zzdb(3, parcelZza);
    }
}
