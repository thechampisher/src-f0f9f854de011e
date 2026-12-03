package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbtp implements zzcfd {
    final /* synthetic */ zzcfb zza;
    final /* synthetic */ zzbst zzb;

    zzbtp(zzbtr zzbtrVar, zzcfb zzcfbVar, zzbst zzbstVar) {
        this.zza = zzcfbVar;
        this.zzb = zzbstVar;
        Objects.requireNonNull(zzbtrVar);
    }

    @Override // com.google.android.gms.internal.ads.zzcfd
    public final void zza() {
        com.google.android.gms.ads.internal.util.zze.zza("callJs > getEngine: Promise rejected");
        this.zza.zzd(new zzbtc("Unable to obtain a JavascriptEngine."));
        this.zzb.zza();
    }
}
