package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdhc implements zzdfc {
    private int zza = ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbS)).intValue();
    private int zzb = ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzop)).intValue();

    public final synchronized int zzc() {
        return this.zza;
    }

    public final synchronized int zzd() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzdfc
    public final void zzdP(zzcai zzcaiVar) {
    }

    @Override // com.google.android.gms.internal.ads.zzdfc
    public final synchronized void zzdQ(zzfjv zzfjvVar) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbT)).booleanValue()) {
            try {
                zzfjn zzfjnVar = zzfjvVar.zzb.zzb;
                this.zza = zzfjnVar.zzc;
                this.zzb = zzfjnVar.zzd;
            } catch (NullPointerException unused) {
            }
        }
    }
}
