package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcoz implements zzego {
    final zzimd zza;
    final zzimd zzb;
    private final zzcoc zzc;
    private final zzcoz zzd = this;

    zzcoz(zzcoc zzcocVar, Context context) {
        this.zzc = zzcocVar;
        zzehw zzehwVarZzc = zzehw.zzc(zzcocVar.zzaG);
        this.zza = zzehwVarZzc;
        this.zzb = zzeho.zza(zzcocVar.zzf, zzfnf.zza(), zzcnw.zza, zzcocVar.zzaF, zzehwVarZzc, zzcocVar.zzaH, zzcnt.zza, zzcocVar.zzG);
    }

    @Override // com.google.android.gms.internal.ads.zzego
    public final zzegs zza() {
        zzcoc zzcocVar = this.zzc;
        zzimd zzimdVar = zzcocVar.zzp;
        zzcmq zzcmqVarZzI = zzcocVar.zzI();
        return zzegt.zza(zzcmx.zzd(zzcocVar.zzI()), zzfnl.zzc(), zzfnf.zzc(), zzilt.zzc(this.zzb), zzcnn.zzd(zzcmqVarZzI), this, (zzdyq) zzimdVar.zzb());
    }

    @Override // com.google.android.gms.internal.ads.zzego
    public final zzegu zzb() {
        return new zzcpa(this.zzc, this.zzd, null);
    }
}
