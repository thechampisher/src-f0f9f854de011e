package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzedd {
    zzbzf zza;
    zzbzf zzb;
    private final Context zzc;
    private final zzeda zzd;
    private final zzdyq zze;
    private final com.google.android.gms.ads.internal.util.zzg zzf;

    zzedd(zzeda zzedaVar, zzdyq zzdyqVar, Context context, com.google.android.gms.ads.internal.util.zzg zzgVar) {
        this.zzd = zzedaVar;
        this.zze = zzdyqVar;
        this.zzc = context;
        this.zzf = zzgVar;
    }

    public final void zza() {
        try {
            if (this.zzf.zzP()) {
                return;
            }
            zzeda zzedaVar = this.zzd;
            zzedaVar.zza();
            zzedaVar.zzb(new zzedc(this));
        } catch (Exception e) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfQ)).booleanValue()) {
                if (this.zzb == null) {
                    this.zzb = zzbzd.zzc(this.zzc);
                }
                this.zzb.zzh(e, "InstallReferrerUnsampled.initializeAndReport");
            } else {
                if (this.zza == null) {
                    this.zza = zzbzd.zza(this.zzc);
                }
                this.zza.zzh(e, "InstallReferrer.initializeAndReport");
            }
        }
    }

    final /* synthetic */ Context zzb() {
        return this.zzc;
    }

    final /* synthetic */ zzeda zzc() {
        return this.zzd;
    }

    final /* synthetic */ zzdyq zzd() {
        return this.zze;
    }

    final /* synthetic */ com.google.android.gms.ads.internal.util.zzg zze() {
        return this.zzf;
    }
}
