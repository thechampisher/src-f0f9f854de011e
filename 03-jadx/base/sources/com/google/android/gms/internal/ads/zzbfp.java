package com.google.android.gms.internal.ads;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbfp extends zzbdj implements zzbfr {
    zzbfp(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.ads.internal.appopen.client.IAppOpenAdLoadCallback");
    }

    @Override // com.google.android.gms.internal.ads.zzbfr
    public final void zzb(zzbfo zzbfoVar) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zze(parcelZza, zzbfoVar);
        zzda(1, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzbfr
    public final void zzc(int i) throws RemoteException {
        Parcel parcelZza = zza();
        parcelZza.writeInt(i);
        zzda(2, parcelZza);
    }

    @Override // com.google.android.gms.internal.ads.zzbfr
    public final void zzd(com.google.android.gms.ads.internal.client.zze zzeVar) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zzc(parcelZza, zzeVar);
        zzda(3, parcelZza);
    }
}
