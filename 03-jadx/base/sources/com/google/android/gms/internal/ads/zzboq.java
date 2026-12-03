package com.google.android.gms.internal.ads;

import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzboq implements zzbov {
    static final /* synthetic */ zzboq zza = new zzboq();

    private /* synthetic */ zzboq() {
    }

    @Override // com.google.android.gms.internal.ads.zzbov
    public final /* synthetic */ void zza(Object obj, Map map) {
        zzcll zzcllVar = (zzcll) obj;
        zzbov zzbovVar = zzbou.zza;
        String str = (String) map.get("u");
        if (str == null) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("URL missing from httpTrack GMSG.");
            return;
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzg)).booleanValue() && str.isEmpty()) {
            int i2 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("URL is empty from httpTrack GMSG.");
        } else {
            zzcjq zzcjqVar = (zzcjq) zzcllVar;
            new com.google.android.gms.ads.internal.util.zzbt(zzcllVar.getContext(), ((zzclt) zzcllVar).zzs().afmaVersion, str, null, zzcjqVar.zzC() != null ? zzcjqVar.zzC().zzax : null).zzb();
        }
    }
}
