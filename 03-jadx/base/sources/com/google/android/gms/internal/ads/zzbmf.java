package com.google.android.gms.internal.ads;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbmf extends zzbdj implements zzbmh {
    zzbmf(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.ads.internal.formats.client.IOnContentAdLoadedListener");
    }

    @Override // com.google.android.gms.internal.ads.zzbmh
    public final void zze(zzblx zzblxVar) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zze(parcelZza, zzblxVar);
        zzda(1, parcelZza);
    }
}
