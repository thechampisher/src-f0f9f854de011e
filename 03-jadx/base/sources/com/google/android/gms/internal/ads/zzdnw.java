package com.google.android.gms.internal.ads;

import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdnw implements zzilu {
    private final zzdnu zza;

    private zzdnw(zzdnu zzdnuVar) {
        this.zza = zzdnuVar;
    }

    public static zzdnw zzc(zzdnu zzdnuVar) {
        return new zzdnw(zzdnuVar);
    }

    public static JSONObject zzd(zzdnu zzdnuVar) {
        JSONObject jSONObjectZzc = zzdnuVar.zzc();
        zzimc.zzb(jSONObjectZzc);
        return jSONObjectZzc;
    }

    public final JSONObject zza() {
        return zzd(this.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return zzd(this.zza);
    }
}
