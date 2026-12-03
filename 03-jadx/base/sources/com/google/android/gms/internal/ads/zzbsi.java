package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbsi implements zzcff {
    final /* synthetic */ zzbsy zza;
    final /* synthetic */ zzfoz zzb;
    final /* synthetic */ zzbsz zzc;

    zzbsi(zzbsz zzbszVar, zzbsy zzbsyVar, zzfoz zzfozVar) {
        this.zza = zzbsyVar;
        this.zzb = zzfozVar;
        Objects.requireNonNull(zzbszVar);
        this.zzc = zzbszVar;
    }

    @Override // com.google.android.gms.internal.ads.zzcff
    public final /* bridge */ /* synthetic */ void zza(Object obj) {
        com.google.android.gms.ads.internal.util.zze.zza("loadNewJavascriptEngine (success): Trying to acquire lock");
        zzbsz zzbszVar = this.zzc;
        synchronized (zzbszVar.zzg()) {
            com.google.android.gms.ads.internal.util.zze.zza("loadNewJavascriptEngine (success): Lock acquired");
            zzbszVar.zzl(0);
            if (zzbszVar.zzi() != null && this.zza != zzbszVar.zzi()) {
                com.google.android.gms.ads.internal.util.zze.zza("New JS engine is loaded, marking previous one as destroyable.");
                zzbszVar.zzi().zzc();
            }
            zzbszVar.zzj(this.zza);
            if (((Boolean) zzbjo.zzd.zze()).booleanValue() && zzbszVar.zzh() != null) {
                zzfpm zzfpmVarZzh = zzbszVar.zzh();
                zzfoz zzfozVar = this.zzb;
                zzfozVar.zzd(true);
                zzfpmVarZzh.zzb(zzfozVar.zzm());
            }
        }
        com.google.android.gms.ads.internal.util.zze.zza("loadNewJavascriptEngine (success): Lock released");
    }
}
