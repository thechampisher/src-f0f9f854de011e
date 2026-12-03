package com.google.android.gms.internal.ads;

import java.util.Map;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdyq {
    private final zzdyv zza;
    private final Executor zzb;
    private final Map zzc;

    public zzdyq(zzdyv zzdyvVar, Executor executor) {
        this.zza = zzdyvVar;
        this.zzc = zzdyvVar.zza();
        this.zzb = executor;
    }

    public final zzdyp zza() {
        zzdyp zzdypVar = new zzdyp(this);
        zzdypVar.zzj();
        return zzdypVar;
    }

    public final void zzb() {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzna)).booleanValue()) {
            zzdyp zzdypVarZza = zza();
            zzdypVarZza.zzc("action", "pecr");
            zzdypVarZza.zzd();
        }
    }

    final /* synthetic */ zzdyv zzc() {
        return this.zza;
    }

    final /* synthetic */ Executor zzd() {
        return this.zzb;
    }

    final /* synthetic */ Map zze() {
        return this.zzc;
    }
}
