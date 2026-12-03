package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzjb implements zzlu {
    private final zzne zza;
    private final zzja zzb;
    private zzmt zzc;
    private zzlu zzd;
    private boolean zze = true;
    private boolean zzf;

    public zzjb(zzja zzjaVar, zzdo zzdoVar) {
        this.zzb = zzjaVar;
        this.zza = new zzne(zzdoVar);
    }

    public final void zza() {
        this.zzf = true;
        this.zza.zza();
    }

    public final void zzb() {
        this.zzf = false;
        this.zza.zzb();
    }

    public final void zzc(long j) {
        this.zza.zzc(j);
    }

    public final void zzd(zzmt zzmtVar) throws zzjd {
        zzlu zzluVar;
        zzlu zzluVarZzd = zzmtVar.zzd();
        if (zzluVarZzd == null || zzluVarZzd == (zzluVar = this.zzd)) {
            return;
        }
        if (zzluVar != null) {
            throw zzjd.zzc(new IllegalStateException("Multiple renderer media clocks enabled."), 1000);
        }
        this.zzd = zzluVarZzd;
        this.zzc = zzmtVar;
        zzluVarZzd.zzi(this.zza.zzj());
    }

    public final void zze(zzmt zzmtVar) {
        if (zzmtVar == this.zzc) {
            this.zzd = null;
            this.zzc = null;
            this.zze = true;
        }
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0063  */
    public final long zzf(boolean z) {
        zzne zzneVar;
        zzav zzavVarZzj;
        zzmt zzmtVar = this.zzc;
        if (zzmtVar == null || zzmtVar.zzab() || ((z && this.zzc.zze() != 2) || (!this.zzc.zzaa() && (z || this.zzc.zzcW())))) {
            this.zze = true;
            if (this.zzf) {
                this.zza.zza();
            }
        } else {
            zzlu zzluVar = this.zzd;
            zzluVar.getClass();
            long jZzg = zzluVar.zzg();
            if (this.zze) {
                zzne zzneVar2 = this.zza;
                if (jZzg < zzneVar2.zzg()) {
                    zzneVar2.zzb();
                } else {
                    this.zze = false;
                    if (this.zzf) {
                        zzneVar2.zza();
                    }
                    zzneVar = this.zza;
                    zzneVar.zzc(jZzg);
                    zzavVarZzj = zzluVar.zzj();
                    if (!zzavVarZzj.equals(zzneVar.zzj())) {
                        zzneVar.zzi(zzavVarZzj);
                        this.zzb.zzc(zzavVarZzj);
                    }
                }
            } else {
                zzneVar = this.zza;
                zzneVar.zzc(jZzg);
                zzavVarZzj = zzluVar.zzj();
                if (!zzavVarZzj.equals(zzneVar.zzj())) {
                    zzneVar.zzi(zzavVarZzj);
                    this.zzb.zzc(zzavVarZzj);
                }
            }
        }
        return zzg();
    }

    @Override // com.google.android.gms.internal.ads.zzlu
    public final long zzg() {
        if (this.zze) {
            return this.zza.zzg();
        }
        zzlu zzluVar = this.zzd;
        zzluVar.getClass();
        return zzluVar.zzg();
    }

    @Override // com.google.android.gms.internal.ads.zzlu
    public final void zzi(zzav zzavVar) {
        zzlu zzluVar = this.zzd;
        if (zzluVar != null) {
            zzluVar.zzi(zzavVar);
            zzavVar = this.zzd.zzj();
        }
        this.zza.zzi(zzavVar);
    }

    @Override // com.google.android.gms.internal.ads.zzlu
    public final zzav zzj() {
        zzlu zzluVar = this.zzd;
        return zzluVar != null ? zzluVar.zzj() : this.zza.zzj();
    }

    @Override // com.google.android.gms.internal.ads.zzlu
    public final boolean zzh() {
        if (this.zze) {
            return false;
        }
        zzlu zzluVar = this.zzd;
        zzluVar.getClass();
        return zzluVar.zzh();
    }
}
