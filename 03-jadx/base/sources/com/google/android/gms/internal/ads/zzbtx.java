package com.google.android.gms.internal.ads;

import java.util.Objects;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbtx implements zzbpl {
    private final zzcfb zza;

    public zzbtx(zzbtz zzbtzVar, zzcfb zzcfbVar) {
        Objects.requireNonNull(zzbtzVar);
        this.zza = zzcfbVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbpl
    public final void zza(JSONObject jSONObject) {
        try {
            this.zza.zzc(jSONObject);
        } catch (IllegalStateException unused) {
        } catch (JSONException e) {
            this.zza.zzd(e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbpl
    public final void zzb(String str) {
        try {
            if (str == null) {
                this.zza.zzd(new zzbtc());
            } else {
                this.zza.zzd(new zzbtc(str));
            }
        } catch (IllegalStateException unused) {
        }
    }
}
