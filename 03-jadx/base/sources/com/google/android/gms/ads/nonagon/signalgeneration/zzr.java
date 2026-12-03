package com.google.android.gms.ads.nonagon.signalgeneration;

import com.google.android.gms.internal.ads.zzdkp;
import com.google.android.gms.internal.ads.zzdyl;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzr implements zzdkp {
    private final zzdyl zza;
    private final zzq zzb;
    private final String zzc;

    public zzr(zzdyl zzdylVar, zzq zzqVar, String str) {
        this.zza = zzdylVar;
        this.zzb = zzqVar;
        this.zzc = str;
    }

    @Override // com.google.android.gms.internal.ads.zzdkp
    public final void zzd(zzbc zzbcVar) {
        if (zzbcVar == null) {
            return;
        }
        this.zzb.zza(this.zzc, zzbcVar.zzb, this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzdkp
    public final void zze(String str) {
    }
}
