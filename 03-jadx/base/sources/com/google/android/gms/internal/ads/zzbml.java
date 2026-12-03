package com.google.android.gms.internal.ads;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbml extends zzbdj implements zzbmn {
    zzbml(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.ads.internal.formats.client.IOnCustomTemplateAdLoadedListener");
    }

    @Override // com.google.android.gms.internal.ads.zzbmn
    public final void zze(zzbma zzbmaVar) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zze(parcelZza, zzbmaVar);
        zzda(1, parcelZza);
    }
}
