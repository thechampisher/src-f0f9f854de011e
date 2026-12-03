package com.google.android.gms.internal.ads;

import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfko {
    public static zzbov zza(final zzejl zzejlVar, final zzfrf zzfrfVar, final zzcso zzcsoVar, final zzdkd zzdkdVar) {
        return new zzbov() { // from class: com.google.android.gms.internal.ads.zzfkn
            @Override // com.google.android.gms.internal.ads.zzbov
            public final /* synthetic */ void zza(Object obj, Map map) {
                zzcjz zzcjzVar = (zzcjz) obj;
                zzbou.zzc(map, zzdkdVar);
                String str = (String) map.get("u");
                if (str == null) {
                    int i = com.google.android.gms.ads.internal.util.zze.zza;
                    com.google.android.gms.ads.internal.util.client.zzo.zzi("URL missing from click GMSG.");
                } else {
                    zzejl zzejlVar2 = zzejlVar;
                    zzfrf zzfrfVar2 = zzfrfVar;
                    zzhav.zzr(zzbou.zza(zzcjzVar, str), new zzfkl(zzcjzVar, zzcsoVar, zzfrfVar2, zzejlVar2), zzcew.zza);
                }
            }
        };
    }

    public static zzbov zzb(final zzejl zzejlVar, final zzfrf zzfrfVar) {
        return new zzbov() { // from class: com.google.android.gms.internal.ads.zzfkm
            @Override // com.google.android.gms.internal.ads.zzbov
            public final /* synthetic */ void zza(Object obj, Map map) {
                zzcjq zzcjqVar = (zzcjq) obj;
                String str = (String) map.get("u");
                if (str == null) {
                    int i = com.google.android.gms.ads.internal.util.zze.zza;
                    com.google.android.gms.ads.internal.util.client.zzo.zzi("URL missing from httpTrack GMSG.");
                    return;
                }
                zzfjk zzfjkVarZzC = zzcjqVar.zzC();
                if (zzfjkVarZzC != null && !zzfjkVarZzC.zzai) {
                    zzfrfVar.zzb(str, zzfjkVarZzC.zzax, null, null);
                    return;
                }
                zzfjn zzfjnVarZzaC = ((zzclg) zzcjqVar).zzaC();
                if (zzfjnVarZzaC != null) {
                    zzejlVar.zze(new zzejn(com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis(), zzfjnVarZzaC.zzb, str, 2));
                } else {
                    com.google.android.gms.ads.internal.zzt.zzh().zzg(new IllegalArgumentException("Common configuration cannot be null"), "BufferingGmsgHandlers.getBufferingHttpTrackGmsgHandler");
                }
            }
        };
    }
}
