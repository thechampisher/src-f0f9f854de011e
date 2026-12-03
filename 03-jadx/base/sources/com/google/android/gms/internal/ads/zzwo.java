package com.google.android.gms.internal.ads;

import android.util.Pair;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzwo extends zzyy {
    private final boolean zzb;
    private final zzbe zzc;
    private final zzbd zzd;
    private zzwm zze;
    private zzwl zzf;
    private boolean zzg;
    private boolean zzh;
    private boolean zzi;

    public zzwo(zzwv zzwvVar, boolean z) {
        boolean z2;
        super(zzwvVar);
        if (z) {
            zzwvVar.zzI();
            z2 = true;
        } else {
            z2 = false;
        }
        this.zzb = z2;
        this.zzc = new zzbe();
        this.zzd = new zzbd();
        zzwvVar.zzH();
        this.zze = zzwm.zzp(zzwvVar.zzJ());
    }

    private final Object zzK(Object obj) {
        return (this.zze.zzs() == null || !obj.equals(zzwm.zzc)) ? obj : this.zze.zzs();
    }

    @RequiresNonNull({"unpreparedMaskingMediaPeriod"})
    private final boolean zzL(long j) {
        zzwl zzwlVar = this.zzf;
        int iZze = this.zze.zze(zzwlVar.zza.zza);
        if (iZze == -1) {
            return false;
        }
        zzwm zzwmVar = this.zze;
        zzbd zzbdVar = this.zzd;
        zzwmVar.zzd(iZze, zzbdVar, false);
        long j2 = zzbdVar.zzd;
        if (j2 != -9223372036854775807L && j >= j2) {
            j = Math.max(0L, j2 - 1);
        }
        zzwlVar.zzo(j);
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzwv
    public final void zzA(zzak zzakVar) {
        if (this.zzi) {
            zzwm zzwmVar = this.zze;
            this.zze = zzwmVar.zzr(zzyu.zzp(zzwmVar.zzb, zzakVar));
        } else {
            this.zze = zzwm.zzp(zzakVar);
        }
        this.zza.zzA(zzakVar);
    }

    @Override // com.google.android.gms.internal.ads.zzyy
    public final void zzB() {
        if (this.zzb) {
            return;
        }
        this.zzg = true;
        zzv(null, ((zzyy) this).zza);
    }

    @Override // com.google.android.gms.internal.ads.zzyy, com.google.android.gms.internal.ads.zzwv
    /* JADX INFO: renamed from: zzC, reason: merged with bridge method [inline-methods] */
    public final zzwl zzG(zzwt zzwtVar, zzaaw zzaawVar, long j) {
        zzwl zzwlVar = new zzwl(zzwtVar, zzaawVar, j);
        zzwlVar.zzr(this.zza);
        if (this.zzh) {
            zzwlVar.zzt(zzwtVar.zza(zzK(zzwtVar.zza)));
            return zzwlVar;
        }
        this.zzf = zzwlVar;
        if (!this.zzg) {
            this.zzg = true;
            zzv(null, ((zzyy) this).zza);
        }
        return zzwlVar;
    }

    @Override // com.google.android.gms.internal.ads.zzyy, com.google.android.gms.internal.ads.zzwv
    public final void zzD(zzwr zzwrVar) {
        ((zzwl) zzwrVar).zzu();
        if (zzwrVar == this.zzf) {
            this.zzf = null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:19:0x005d  */
    @Override // com.google.android.gms.internal.ads.zzyy
    protected final void zzE(zzbf zzbfVar) {
        long jZza;
        zzwt zzwtVarZza = null;
        if (this.zzh) {
            this.zze = this.zze.zzr(zzbfVar);
            zzwl zzwlVar = this.zzf;
            if (zzwlVar != null) {
                zzL(zzwlVar.zzq());
            }
        } else if (zzbfVar.zzg()) {
            this.zze = this.zzi ? this.zze.zzr(zzbfVar) : zzwm.zzq(zzbfVar, zzbe.zza, zzwm.zzc);
        } else {
            zzbe zzbeVar = this.zzc;
            zzbfVar.zzb(0, zzbeVar, 0L);
            Object obj = zzbeVar.zzb;
            zzwl zzwlVar2 = this.zzf;
            if (zzwlVar2 != null) {
                jZza = zzwlVar2.zza();
                this.zze.zzo(zzwlVar2.zza.zza, this.zzd);
                this.zze.zzb(0, zzbeVar, 0L);
                if (jZza == 0) {
                    jZza = 0;
                }
            } else {
                jZza = 0;
            }
            Pair pairZzm = zzbfVar.zzm(zzbeVar, this.zzd, 0, jZza);
            Object obj2 = pairZzm.first;
            long jLongValue = ((Long) pairZzm.second).longValue();
            this.zze = this.zzi ? this.zze.zzr(zzbfVar) : zzwm.zzq(zzbfVar, obj, obj2);
            zzwl zzwlVar3 = this.zzf;
            if (zzwlVar3 != null && zzL(jLongValue)) {
                zzwt zzwtVar = zzwlVar3.zza;
                zzwtVarZza = zzwtVar.zza(zzK(zzwtVar.zza));
            }
        }
        this.zzi = true;
        this.zzh = true;
        zze(this.zze);
        if (zzwtVarZza != null) {
            zzwl zzwlVar4 = this.zzf;
            zzwlVar4.getClass();
            zzwlVar4.zzt(zzwtVarZza);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzyy
    protected final zzwt zzF(zzwt zzwtVar) {
        Object objZzs = this.zze.zzs();
        Object obj = zzwtVar.zza;
        if (objZzs != null && this.zze.zzs().equals(obj)) {
            obj = zzwm.zzc;
        }
        return zzwtVar.zza(obj);
    }

    @Override // com.google.android.gms.internal.ads.zzwb, com.google.android.gms.internal.ads.zzvs
    public final void zzd() {
        this.zzh = false;
        this.zzg = false;
        super.zzd();
    }

    public final zzbf zzz() {
        return this.zze;
    }
}
