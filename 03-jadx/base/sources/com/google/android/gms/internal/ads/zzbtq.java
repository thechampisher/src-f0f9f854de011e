package com.google.android.gms.internal.ads;

import java.util.Objects;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbtq implements zzbpl {
    final /* synthetic */ zzbtr zza;
    private final zzbst zzb;
    private final zzcfb zzc;

    public zzbtq(zzbtr zzbtrVar, zzbst zzbstVar, zzcfb zzcfbVar) {
        Objects.requireNonNull(zzbtrVar);
        this.zza = zzbtrVar;
        this.zzb = zzbstVar;
        this.zzc = zzcfbVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbpl
    public final void zza(JSONObject jSONObject) {
        try {
            try {
                this.zzc.zzc(this.zza.zzd().zza(jSONObject));
            } catch (IllegalStateException unused) {
            } catch (JSONException e) {
                this.zzc.zzd(e);
            }
        } finally {
            this.zzb.zza();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbpl
    public final void zzb(String str) {
        try {
            if (str == null) {
                this.zzc.zzd(new zzbtc());
            } else {
                this.zzc.zzd(new zzbtc(str));
            }
        } catch (IllegalStateException unused) {
        } finally {
            this.zzb.zza();
        }
    }
}
