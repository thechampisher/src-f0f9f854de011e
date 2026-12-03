package com.google.android.gms.internal.ads;

import android.os.RemoteException;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzenn extends zzbvz {
    final /* synthetic */ zzeno zza;
    private final zzela zzb;

    /* synthetic */ zzenn(zzeno zzenoVar, zzela zzelaVar, byte[] bArr) {
        Objects.requireNonNull(zzenoVar);
        this.zza = zzenoVar;
        this.zzb = zzelaVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbwa
    public final void zze(zzbuw zzbuwVar) throws RemoteException {
        this.zza.zzc(zzbuwVar);
        ((zzemm) this.zzb.zzc).zzj();
    }

    @Override // com.google.android.gms.internal.ads.zzbwa
    public final void zzf(String str) throws RemoteException {
        ((zzemm) this.zzb.zzc).zzw(0, str);
    }

    @Override // com.google.android.gms.internal.ads.zzbwa
    public final void zzg(com.google.android.gms.ads.internal.client.zze zzeVar) throws RemoteException {
        ((zzemm) this.zzb.zzc).zzx(zzeVar);
    }
}
