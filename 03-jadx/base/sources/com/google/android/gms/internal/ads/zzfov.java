package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfov implements zzdji, zzdcm, zzdjm {
    private final zzfpj zza;
    private final zzfoz zzb;

    zzfov(Context context, zzfpj zzfpjVar) {
        this.zza = zzfpjVar;
        this.zzb = zzfoz.zzn(context, 13);
    }

    @Override // com.google.android.gms.internal.ads.zzdjm
    public final void zza() {
        if (((Boolean) zzbjo.zzd.zze()).booleanValue()) {
            zzfpj zzfpjVar = this.zza;
            zzfoz zzfozVar = this.zzb;
            zzfozVar.zzd(true);
            zzfpjVar.zza(zzfozVar);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdjm
    public final void zzb() {
    }

    @Override // com.google.android.gms.internal.ads.zzdji
    public final void zzg() {
    }

    @Override // com.google.android.gms.internal.ads.zzdji
    public final void zzh() {
        if (((Boolean) zzbjo.zzd.zze()).booleanValue()) {
            this.zzb.zza();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdcm
    public final void zzj(com.google.android.gms.ads.internal.client.zze zzeVar) {
        if (((Boolean) zzbjo.zzd.zze()).booleanValue()) {
            zzfpj zzfpjVar = this.zza;
            zzfoz zzfozVar = this.zzb;
            zzfozVar.zzk(zzeVar.zza().toString());
            zzfozVar.zzd(false);
            zzfpjVar.zza(zzfozVar);
        }
    }
}
