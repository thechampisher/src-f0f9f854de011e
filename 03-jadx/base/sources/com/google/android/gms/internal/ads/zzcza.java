package com.google.android.gms.internal.ads;

import com.google.android.gms.common.util.Clock;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcza implements zzdhr, zzddk {
    private final Clock zza;
    private final zzczc zzb;
    private final zzfkd zzc;
    private final String zzd;

    zzcza(Clock clock, zzczc zzczcVar, zzfkd zzfkdVar, String str) {
        this.zza = clock;
        this.zzb = zzczcVar;
        this.zzc = zzfkdVar;
        this.zzd = str;
    }

    @Override // com.google.android.gms.internal.ads.zzdhr
    public final void zza() {
        this.zzb.zzd(this.zzd, this.zza.elapsedRealtime());
    }

    @Override // com.google.android.gms.internal.ads.zzddk
    public final void zzg() {
        Clock clock = this.zza;
        this.zzb.zze(this.zzc.zzg, this.zzd, clock.elapsedRealtime());
    }
}
