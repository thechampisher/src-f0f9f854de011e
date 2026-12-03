package com.google.android.gms.internal.ads;

import android.os.RemoteException;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzeox extends zzbwc {
    private final zzela zza;

    /* synthetic */ zzeox(zzeoy zzeoyVar, zzela zzelaVar, byte[] bArr) {
        Objects.requireNonNull(zzeoyVar);
        this.zza = zzelaVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbwd
    public final void zze() throws RemoteException {
        ((zzemm) this.zza.zzc).zzj();
    }

    @Override // com.google.android.gms.internal.ads.zzbwd
    public final void zzf(String str) throws RemoteException {
        ((zzemm) this.zza.zzc).zzw(0, str);
    }

    @Override // com.google.android.gms.internal.ads.zzbwd
    public final void zzg(com.google.android.gms.ads.internal.client.zze zzeVar) throws RemoteException {
        ((zzemm) this.zza.zzc).zzx(zzeVar);
    }
}
