package com.google.android.gms.internal.ads;

import android.view.View;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeqf implements com.google.android.gms.ads.internal.zzg {
    final AtomicBoolean zza = new AtomicBoolean(false);
    private final zzdbu zzb;
    private final zzdco zzc;
    private final zzdkf zzd;
    private final zzdjx zze;
    private final zzctl zzf;

    zzeqf(zzdbu zzdbuVar, zzdco zzdcoVar, zzdkf zzdkfVar, zzdjx zzdjxVar, zzctl zzctlVar) {
        this.zzb = zzdbuVar;
        this.zzc = zzdcoVar;
        this.zzd = zzdkfVar;
        this.zze = zzdjxVar;
        this.zzf = zzctlVar;
    }

    @Override // com.google.android.gms.ads.internal.zzg
    public final synchronized void zza(View view) {
        if (this.zza.compareAndSet(false, true)) {
            this.zzf.zzdr();
            this.zze.zza(view);
        }
    }

    @Override // com.google.android.gms.ads.internal.zzg
    public final void zzb() {
        if (this.zza.get()) {
            this.zzb.onAdClicked();
        }
    }

    @Override // com.google.android.gms.ads.internal.zzg
    public final void zzc() {
        if (this.zza.get()) {
            this.zzc.zza();
            this.zzd.zza();
        }
    }
}
