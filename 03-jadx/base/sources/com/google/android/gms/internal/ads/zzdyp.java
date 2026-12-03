package com.google.android.gms.internal.ads;

import android.text.TextUtils;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.Map;
import java.util.Objects;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdyp {
    final /* synthetic */ zzdyq zza;
    private final Map zzb;

    zzdyp(zzdyq zzdyqVar) {
        Objects.requireNonNull(zzdyqVar);
        this.zza = zzdyqVar;
        this.zzb = new ConcurrentHashMap();
    }

    public final zzdyp zza(zzfjn zzfjnVar) {
        zzc("gqi", zzfjnVar.zzb);
        return this;
    }

    public final zzdyp zzb(zzfjk zzfjkVar) {
        zzc("aai", zzfjkVar.zzw);
        zzc("request_id", zzfjkVar.zzan);
        zzc(FirebaseAnalytics.Param.AD_FORMAT, zzfjk.zza(zzfjkVar.zzb));
        return this;
    }

    public final zzdyp zzc(String str, String str2) {
        if (!TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2)) {
            this.zzb.put(str, str2);
        }
        return this;
    }

    public final void zzd() {
        this.zza.zzd().execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzdyo
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzh();
            }
        });
    }

    public final com.google.android.gms.ads.internal.util.client.zzt zze() {
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpH)).booleanValue()) {
            zzd();
            return com.google.android.gms.ads.internal.util.client.zzt.SUCCESS;
        }
        zzdyq zzdyqVar = this.zza;
        return zzdyqVar.zzc().zze(this.zzb);
    }

    public final void zzf() {
        this.zza.zzd().execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzdyn
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzi();
            }
        });
    }

    public final String zzg() {
        return this.zza.zzc().zzc(this.zzb);
    }

    final /* synthetic */ void zzh() {
        this.zza.zzc().zzb(this.zzb);
    }

    final /* synthetic */ void zzi() {
        this.zza.zzc().zzf(this.zzb);
    }

    final /* synthetic */ zzdyp zzj() {
        this.zzb.putAll(this.zza.zze());
        return this;
    }
}
