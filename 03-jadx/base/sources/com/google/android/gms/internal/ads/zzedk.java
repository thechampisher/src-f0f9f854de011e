package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzedk implements zzdfc, zzdkp, zzddk {
    private final Context zza;
    private final zzdyq zzb;

    zzedk(Context context, zzdyq zzdyqVar) {
        this.zza = context;
        this.zzb = zzdyqVar;
    }

    private final void zzf(final Context context) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfA)).booleanValue()) {
            zzcew.zza.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzedj
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzc(context);
                }
            });
        }
    }

    final /* synthetic */ void zzc(Context context) {
        com.google.android.gms.ads.internal.zzt.zzn().zza(context, this.zzb);
    }

    @Override // com.google.android.gms.internal.ads.zzdkp
    public final void zzd(com.google.android.gms.ads.nonagon.signalgeneration.zzbc zzbcVar) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfD)).booleanValue()) {
            zzf(this.zza);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdfc
    public final void zzdP(zzcai zzcaiVar) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfC)).booleanValue()) {
            zzf(this.zza);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdfc
    public final void zzdQ(zzfjv zzfjvVar) {
    }

    @Override // com.google.android.gms.internal.ads.zzdkp
    public final void zze(String str) {
    }

    @Override // com.google.android.gms.internal.ads.zzddk
    public final void zzg() {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfE)).booleanValue()) {
            zzf(this.zza);
        }
    }
}
