package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcos implements zzeai {
    final zzimd zza;
    final zzimd zzb;
    final zzimd zzc;
    final zzimd zzd;
    private final Context zze;
    private final zzbpv zzf;
    private final zzcoc zzg;
    private final zzcos zzh = this;

    zzcos(zzcoc zzcocVar, Context context, zzbpv zzbpvVar) {
        this.zzg = zzcocVar;
        this.zze = context;
        this.zzf = zzbpvVar;
        zzilu zziluVarZza = zzilv.zza(this);
        this.zza = zziluVarZza;
        zzilu zziluVarZza2 = zzilv.zza(zzbpvVar);
        this.zzb = zziluVarZza2;
        zzeae zzeaeVarZzc = zzeae.zzc(zziluVarZza2);
        this.zzc = zzeaeVarZzc;
        this.zzd = zzilt.zza(zzeag.zza(zziluVarZza, zzeaeVarZzc));
    }

    final zzead zza() {
        return zzeae.zzd(this.zzf);
    }

    @Override // com.google.android.gms.internal.ads.zzeai
    public final zzeaf zzb() {
        return (zzeaf) this.zzd.zzb();
    }

    @Override // com.google.android.gms.internal.ads.zzeai
    public final zzeaa zzc() {
        return new zzcop(this.zzg, this.zzh, null);
    }

    final /* synthetic */ Context zzd() {
        return this.zze;
    }
}
