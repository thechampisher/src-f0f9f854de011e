package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfnb implements zzilu {
    public static zzfnb zza() {
        return zzfna.zza;
    }

    public static zzhbf zzc() {
        zzhbf zzhbfVar;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgK)).booleanValue()) {
            zzhbfVar = zzcew.zzc;
        } else {
            zzhbfVar = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgJ)).booleanValue() ? zzcew.zza : zzcew.zzf;
        }
        zzimc.zzb(zzhbfVar);
        return zzhbfVar;
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* synthetic */ Object zzb() {
        return zzc();
    }
}
