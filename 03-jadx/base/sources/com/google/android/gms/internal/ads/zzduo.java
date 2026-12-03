package com.google.android.gms.internal.ads;

import javax.annotation.ParametersAreNonnullByDefault;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzduo implements zzbpn {
    private final zzddd zza;
    private final zzcbg zzb;
    private final String zzc;
    private final String zzd;

    public zzduo(zzddd zzdddVar, zzfjk zzfjkVar) {
        this.zza = zzdddVar;
        this.zzb = zzfjkVar.zzl;
        this.zzc = zzfjkVar.zzj;
        this.zzd = zzfjkVar.zzk;
    }

    @Override // com.google.android.gms.internal.ads.zzbpn
    public final void zza() {
        this.zza.zzd();
    }

    @Override // com.google.android.gms.internal.ads.zzbpn
    @ParametersAreNonnullByDefault
    public final void zzb(zzcbg zzcbgVar) {
        int i;
        String str;
        zzcbg zzcbgVar2 = this.zzb;
        if (zzcbgVar2 != null) {
            zzcbgVar = zzcbgVar2;
        }
        if (zzcbgVar != null) {
            str = zzcbgVar.zza;
            i = zzcbgVar.zzb;
        } else {
            i = 1;
            str = "";
        }
        this.zza.zze(new zzcar(str, i), this.zzc, this.zzd);
    }

    @Override // com.google.android.gms.internal.ads.zzbpn
    public final void zzc() {
        this.zza.zzf();
    }
}
