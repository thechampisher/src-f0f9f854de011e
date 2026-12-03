package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdwb {
    private final zzdyq zza;

    zzdwb(zzdyq zzdyqVar) {
        this.zza = zzdyqVar;
    }

    public final boolean zza(zzfzu zzfzuVar) {
        if (zzfzuVar.zzj()) {
            zzdyp zzdypVarZza = this.zza.zza();
            zzdypVarZza.zzc("action", "aq_ad_closed");
            zzdypVarZza.zzc("gqi", zzfzuVar.zza());
            zzdypVarZza.zzc("aq_ad_duration", String.valueOf(zzfzuVar.zzb()));
            zzdypVarZza.zzc("aq_ad_bounce_cnt", String.valueOf(zzfzuVar.zzc()));
            zzdypVarZza.zzc("aq_time_away", String.valueOf(zzfzuVar.zzg()));
            boolean zEquals = zzdypVarZza.zze().equals(com.google.android.gms.ads.internal.util.client.zzt.SUCCESS);
            Boolean.valueOf(zEquals).getClass();
            return zEquals;
        }
        zzdyp zzdypVarZza2 = this.zza.zza();
        zzdypVarZza2.zzc("action", "aq_ad_kill");
        zzdypVarZza2.zzc("gqi", zzfzuVar.zza());
        zzdypVarZza2.zzc("aq_ad_duration", String.valueOf(zzfzuVar.zzb()));
        zzdypVarZza2.zzc("aq_ad_bounce_cnt", String.valueOf(zzfzuVar.zzc()));
        zzdypVarZza2.zzc("aq_time_away", String.valueOf(zzfzuVar.zzg()));
        zzdypVarZza2.zzc("aq_is_os_kill", String.valueOf(zzfzuVar.zze()));
        boolean zEquals2 = zzdypVarZza2.zze().equals(com.google.android.gms.ads.internal.util.client.zzt.SUCCESS);
        Boolean.valueOf(zEquals2).getClass();
        return zEquals2;
    }
}
