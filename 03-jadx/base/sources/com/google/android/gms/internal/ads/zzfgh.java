package com.google.android.gms.internal.ads;

import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzfgh implements zzfmm {
    public final zzfha zza;
    public final zzfhc zzb;
    public final com.google.android.gms.ads.internal.client.zzm zzc;
    public final String zzd;
    public final Executor zze;
    public final com.google.android.gms.ads.internal.client.zzx zzf;
    public final zzfmc zzg;

    public zzfgh(zzfha zzfhaVar, zzfhc zzfhcVar, com.google.android.gms.ads.internal.client.zzm zzmVar, String str, Executor executor, com.google.android.gms.ads.internal.client.zzx zzxVar, zzfmc zzfmcVar) {
        this.zza = zzfhaVar;
        this.zzb = zzfhcVar;
        this.zzc = zzmVar;
        this.zzd = str;
        this.zze = executor;
        this.zzf = zzxVar;
        this.zzg = zzfmcVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfmm
    public final Executor zza() {
        return this.zze;
    }

    @Override // com.google.android.gms.internal.ads.zzfmm
    public final zzfmc zzb() {
        return this.zzg;
    }
}
