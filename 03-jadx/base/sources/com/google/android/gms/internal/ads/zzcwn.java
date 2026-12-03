package com.google.android.gms.internal.ads;

import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcwn implements zzddk, zzbdv, zzdgy {
    private final zzfjk zza;
    private final zzdco zzb;
    private final zzddt zzc;
    private final zzdep zzf;
    private final AtomicBoolean zzd = new AtomicBoolean();
    private final AtomicBoolean zze = new AtomicBoolean();
    private final AtomicBoolean zzg = new AtomicBoolean();

    public zzcwn(zzfjk zzfjkVar, zzdco zzdcoVar, zzddt zzddtVar, zzdep zzdepVar) {
        this.zza = zzfjkVar;
        this.zzb = zzdcoVar;
        this.zzc = zzddtVar;
        this.zzf = zzdepVar;
    }

    private final void zzd() {
        if (this.zzd.compareAndSet(false, true)) {
            this.zzb.zza();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdgy
    public final void zzdH() {
        if (this.zza.zze == 4) {
            zzd();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdgy
    public final void zzdI() {
    }

    @Override // com.google.android.gms.internal.ads.zzddk
    public final synchronized void zzg() {
        int i = this.zza.zze;
        if (i == 1 || i == 4) {
            return;
        }
        zzd();
    }

    @Override // com.google.android.gms.internal.ads.zzbdv
    public final void zzdj(zzbdu zzbduVar) {
        int i = this.zza.zze;
        if (i == 1) {
            if (zzbduVar.zzj) {
                zzd();
            }
        } else if (i == 4 && zzbduVar.zzj && this.zzg.compareAndSet(false, true)) {
            this.zzf.zza();
        }
        if (zzbduVar.zzj && this.zze.compareAndSet(false, true)) {
            this.zzc.zza();
        }
    }
}
