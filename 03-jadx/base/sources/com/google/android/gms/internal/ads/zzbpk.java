package com.google.android.gms.internal.ads;

import java.util.Objects;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbpk implements zzbpl {
    final /* synthetic */ zzcfb zza;

    zzbpk(zzbpm zzbpmVar, zzcfb zzcfbVar) {
        this.zza = zzcfbVar;
        Objects.requireNonNull(zzbpmVar);
    }

    @Override // com.google.android.gms.internal.ads.zzbpl
    public final void zza(JSONObject jSONObject) {
        this.zza.zzc(jSONObject);
    }

    @Override // com.google.android.gms.internal.ads.zzbpl
    public final void zzb(String str) {
        this.zza.zzd(new zzbtc(str));
    }
}
