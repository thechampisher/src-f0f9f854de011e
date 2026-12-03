package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.common.util.Clock;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcda extends zzcdf {
    final zzimd zza;
    final zzimd zzb;
    final zzimd zzc;
    final zzimd zzd;
    final zzimd zze;
    final zzimd zzf;
    final zzimd zzg;
    final zzimd zzh;
    private final Clock zzj;

    zzcda(Context context, Clock clock, com.google.android.gms.ads.internal.util.zzg zzgVar, zzcde zzcdeVar) {
        this.zzj = clock;
        zzilu zziluVarZza = zzilv.zza(context);
        this.zza = zziluVarZza;
        zzilu zziluVarZza2 = zzilv.zza(zzgVar);
        this.zzb = zziluVarZza2;
        this.zzc = zzilt.zza(zzccu.zza(zziluVarZza, zziluVarZza2));
        zzilu zziluVarZza3 = zzilv.zza(clock);
        this.zzd = zziluVarZza3;
        zzilu zziluVarZza4 = zzilv.zza(zzcdeVar);
        this.zze = zziluVarZza4;
        zzimd zzimdVarZza = zzilt.zza(zzccw.zza(zziluVarZza3, zziluVarZza2, zziluVarZza4));
        this.zzf = zzimdVarZza;
        zzccy zzccyVarZzc = zzccy.zzc(zziluVarZza3, zzimdVarZza);
        this.zzg = zzccyVarZzc;
        this.zzh = zzilt.zza(zzcdl.zza(zziluVarZza, zzccyVarZzc));
    }

    @Override // com.google.android.gms.internal.ads.zzcdf
    final zzccx zza() {
        return new zzccx(this.zzj, (zzccv) this.zzf.zzb());
    }
}
