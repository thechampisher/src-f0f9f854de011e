package com.google.android.gms.internal.ads;

import android.os.IBinder;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbmi extends zzbdj implements zzbmk {
    zzbmi(IBinder iBinder) {
        super(iBinder, "com.google.android.gms.ads.internal.formats.client.IOnCustomClickListener");
    }

    @Override // com.google.android.gms.internal.ads.zzbmk
    public final void zze(zzbma zzbmaVar, String str) throws RemoteException {
        Parcel parcelZza = zza();
        zzbdl.zze(parcelZza, zzbmaVar);
        parcelZza.writeString(str);
        zzda(1, parcelZza);
    }
}
