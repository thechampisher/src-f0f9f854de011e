package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzenr implements zzhas {
    final /* synthetic */ zzfjk zza;
    final /* synthetic */ zzens zzb;

    zzenr(zzens zzensVar, zzfjk zzfjkVar) {
        this.zza = zzfjkVar;
        Objects.requireNonNull(zzensVar);
        this.zzb = zzensVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        zzens zzensVar = this.zzb;
        synchronized (zzensVar) {
            zzent zzentVarZzc = zzensVar.zzc();
            zzfjk zzfjkVar = this.zza;
            zzentVarZzc.zzc(th, zzfjkVar);
            zzfjk zzfjkVarZza = zzensVar.zzc().zza();
            if (zzfjkVar.zzav) {
                while (zzfjkVarZza != null) {
                    zzensVar.zzb(zzfjkVarZza);
                    zzfjkVarZza = zzensVar.zzc().zza();
                }
            } else if (zzfjkVarZza != null) {
                zzensVar.zzb(zzfjkVarZza);
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        zzens zzensVar = this.zzb;
        zzeoj zzeojVar = (zzeoj) obj;
        synchronized (zzensVar) {
            zzensVar.zzc().zzb(zzeojVar, this.zza);
            zzfjk zzfjkVarZza = zzensVar.zzc().zza();
            if (zzfjkVarZza != null) {
                zzensVar.zzb(zzfjkVarZza);
            }
        }
    }
}
