package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbsj implements zzcfd {
    final /* synthetic */ zzbsy zza;
    final /* synthetic */ zzfoz zzb;
    final /* synthetic */ zzbsz zzc;

    zzbsj(zzbsz zzbszVar, zzbsy zzbsyVar, zzfoz zzfozVar) {
        this.zza = zzbsyVar;
        this.zzb = zzfozVar;
        Objects.requireNonNull(zzbszVar);
        this.zzc = zzbszVar;
    }

    @Override // com.google.android.gms.internal.ads.zzcfd
    public final void zza() {
        com.google.android.gms.ads.internal.util.zze.zza("loadNewJavascriptEngine (failure): Trying to acquire lock");
        zzbsz zzbszVar = this.zzc;
        synchronized (zzbszVar.zzg()) {
            com.google.android.gms.ads.internal.util.zze.zza("loadNewJavascriptEngine (failure): Lock acquired");
            zzbszVar.zzl(1);
            com.google.android.gms.ads.internal.util.zze.zza("Failed loading new engine. Marking new engine destroyable.");
            this.zza.zzc();
            if (((Boolean) zzbjo.zzd.zze()).booleanValue() && zzbszVar.zzh() != null) {
                zzfpm zzfpmVarZzh = zzbszVar.zzh();
                zzfoz zzfozVar = this.zzb;
                zzfozVar.zzk("Failed loading new engine");
                zzfozVar.zzd(false);
                zzfpmVarZzh.zzb(zzfozVar.zzm());
            }
        }
        com.google.android.gms.ads.internal.util.zze.zza("loadNewJavascriptEngine (failure): Lock released");
    }
}
