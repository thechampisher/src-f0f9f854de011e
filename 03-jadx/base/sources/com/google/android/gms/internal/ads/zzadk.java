package com.google.android.gms.internal.ads;

import androidx.collection.SieveCacheKt;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzadk {
    private final zzadc zza;
    private final zzadd zzf;
    private long zzk;
    private final zzacc zzl;
    private final zzada zzb = new zzada();
    private final zzfg zzc = new zzfg(10);
    private final zzfg zzd = new zzfg(10);
    private final zzeh zze = new zzeh(16);
    private long zzg = -9223372036854775807L;
    private zzbv zzj = zzbv.zza;
    private long zzh = -9223372036854775807L;
    private long zzi = -9223372036854775807L;

    public zzadk(zzacc zzaccVar, zzadc zzadcVar, zzadd zzaddVar) {
        this.zzl = zzaccVar;
        this.zza = zzadcVar;
        this.zzf = zzaddVar;
    }

    private static Object zzh(zzfg zzfgVar) {
        zzgsj.zza(zzfgVar.zzc() > 0);
        while (zzfgVar.zzc() > 1) {
            zzfgVar.zzd();
        }
        Object objZzd = zzfgVar.zzd();
        objZzd.getClass();
        return objZzd;
    }

    public final void zza() {
        this.zze.zze();
        this.zzg = -9223372036854775807L;
        this.zzh = -9223372036854775807L;
        this.zzi = -9223372036854775807L;
        zzfg zzfgVar = this.zzd;
        if (zzfgVar.zzc() > 0) {
            this.zzk = ((Long) zzh(zzfgVar)).longValue();
        }
        zzfg zzfgVar2 = this.zzc;
        if (zzfgVar2.zzc() > 0) {
            zzfgVar2.zza(0L, (zzbv) zzh(zzfgVar2));
        }
    }

    public final void zzb(long j, long j2) throws zzjd {
        while (true) {
            zzeh zzehVar = this.zze;
            if (zzehVar.zzd()) {
                return;
            }
            zzfg zzfgVar = this.zzd;
            long jZzc = zzehVar.zzc();
            Long l = (Long) zzfgVar.zze(jZzc);
            if (l != null && l.longValue() != this.zzk) {
                this.zzk = l.longValue();
                this.zza.zza(2);
            }
            zzadc zzadcVar = this.zza;
            long j3 = this.zzk;
            zzada zzadaVar = this.zzb;
            int iZzk = zzadcVar.zzk(jZzc, j, j2, j3, false, false, zzadaVar);
            if (iZzk != 5 && iZzk != 4) {
                this.zzf.zza(jZzc, zzadaVar.zza());
            }
            if (iZzk == 0 || iZzk == 1) {
                this.zzh = jZzc;
                long jZzb = zzehVar.zzb();
                zzbv zzbvVar = (zzbv) this.zzc.zze(jZzb);
                if (zzbvVar != null && !zzbvVar.equals(zzbv.zza) && !zzbvVar.equals(this.zzj)) {
                    this.zzj = zzbvVar;
                    this.zzl.zza(zzbvVar);
                }
                this.zzl.zzb(iZzk == 0 ? System.nanoTime() : zzadaVar.zzb(), jZzb, zzadcVar.zzf());
            } else if (iZzk == 2 || iZzk == 3) {
                this.zzh = jZzc;
                zzehVar.zzb();
                final zzacc zzaccVar = this.zzl;
                Runnable runnable = new Runnable() { // from class: com.google.android.gms.internal.ads.zzaca
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        zzaccVar.zza.zzB().zzc();
                    }
                };
                zzacd zzacdVar = zzaccVar.zza;
                zzacdVar.zzC().execute(runnable);
                ((zzaea) zzacdVar.zzz().remove()).zzb();
            } else if (iZzk != 4) {
                return;
            } else {
                this.zzh = jZzc;
            }
        }
    }

    public final void zzc(int i, int i2) {
        long j = this.zzg;
        this.zzc.zza(j == -9223372036854775807L ? 0L : j + 1, new zzbv(i, i2, 1.0f));
    }

    public final void zzd(int i, long j) {
        if (this.zze.zzd()) {
            this.zza.zza(i);
            this.zzk = j;
        } else {
            zzfg zzfgVar = this.zzd;
            long j2 = this.zzg;
            zzfgVar.zza(j2 == -9223372036854775807L ? SieveCacheKt.NodeMetaMask : j2 + 1, Long.valueOf(j));
        }
    }

    public final void zze(long j) {
        this.zze.zza(j);
        this.zzg = j;
        this.zzi = -9223372036854775807L;
    }

    public final void zzf() {
        long j = this.zzg;
        if (j == -9223372036854775807L) {
            j = Long.MIN_VALUE;
            this.zzg = Long.MIN_VALUE;
            this.zzh = Long.MIN_VALUE;
        }
        this.zzi = j;
    }

    public final boolean zzg() {
        long j = this.zzi;
        return j != -9223372036854775807L && this.zzh == j;
    }
}
