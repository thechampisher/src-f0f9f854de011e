package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcee extends com.google.android.gms.ads.internal.util.zzb {
    final /* synthetic */ zzcei zza;

    zzcee(zzcei zzceiVar) {
        Objects.requireNonNull(zzceiVar);
        this.zza = zzceiVar;
    }

    @Override // com.google.android.gms.ads.internal.util.zzb
    public final void zza() {
        zzcei zzceiVar = this.zza;
        zzbhy zzbhyVar = new zzbhy(zzceiVar.zzz(), zzceiVar.zzA().afmaVersion);
        synchronized (zzceiVar.zzy()) {
            try {
                com.google.android.gms.ads.internal.zzt.zzm();
                zzbib.zza(zzceiVar.zzB(), zzbhyVar);
            } catch (IllegalArgumentException e) {
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzj("Cannot config CSI reporter.", e);
            }
        }
    }
}
