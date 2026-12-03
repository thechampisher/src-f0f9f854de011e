package com.google.android.gms.internal.ads;

import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzbor implements zzbov {
    static final /* synthetic */ zzbor zza = new zzbor();

    private /* synthetic */ zzbor() {
    }

    @Override // com.google.android.gms.internal.ads.zzbov
    public final /* synthetic */ void zza(Object obj, Map map) {
        zzcls zzclsVar = (zzcls) obj;
        zzbov zzbovVar = zzbou.zza;
        String str = (String) map.get("tx");
        String str2 = (String) map.get("ty");
        String str3 = (String) map.get("td");
        try {
            int i = Integer.parseInt(str);
            int i2 = Integer.parseInt(str2);
            int i3 = Integer.parseInt(str3);
            zzazz zzazzVarZzS = zzclsVar.zzS();
            if (zzazzVarZzS != null) {
                zzazzVarZzS.zzb().zze(i, i2, i3);
            }
        } catch (NumberFormatException unused) {
            int i4 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Could not parse touch parameters from gmsg.");
        }
    }
}
