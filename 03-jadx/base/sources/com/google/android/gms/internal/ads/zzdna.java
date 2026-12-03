package com.google.android.gms.internal.ads;

import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzdna implements zzcxb {
    private final Map zza;
    private final Map zzb;
    private final Map zzc;
    private final zzimj zzd;
    private final zzdpi zze;

    zzdna(Map map, Map map2, Map map3, zzimj zzimjVar, zzdpi zzdpiVar) {
        this.zza = map;
        this.zzb = map2;
        this.zzc = map3;
        this.zzd = zzimjVar;
        this.zze = zzdpiVar;
    }

    @Override // com.google.android.gms.internal.ads.zzcxb
    public final zzekx zza(int i, String str) {
        zzekx zzekxVarZza;
        zzekx zzekxVar = (zzekx) this.zza.get(str);
        if (zzekxVar != null) {
            return zzekxVar;
        }
        if (i != 1) {
            if (i != 4) {
                return null;
            }
            zzend zzendVar = (zzend) this.zzc.get(str);
            if (zzendVar != null) {
                return zzcxg.zza(zzendVar);
            }
            zzekxVarZza = (zzekx) this.zzb.get(str);
            if (zzekxVarZza == null) {
                return null;
            }
        } else if (this.zze.zzd() == null || (zzekxVarZza = ((zzcxb) this.zzd.zzb()).zza(i, str)) == null) {
            return null;
        }
        return zzcxg.zzb(zzekxVarZza);
    }
}
