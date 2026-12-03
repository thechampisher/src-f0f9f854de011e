package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.overlay.AdOverlayInfoParcel;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzemr implements zzdmt {
    private final Context zza;
    private final VersionInfoParcel zzb;
    private final ListenableFuture zzc;
    private final zzfjk zzd;
    private final zzcjz zze;
    private final zzfkd zzf;
    private final zzboy zzg;
    private final boolean zzh;
    private final zzejw zzi;
    private final zzdyq zzj;

    zzemr(Context context, VersionInfoParcel versionInfoParcel, ListenableFuture listenableFuture, zzfjk zzfjkVar, zzcjz zzcjzVar, zzfkd zzfkdVar, boolean z, zzboy zzboyVar, zzejw zzejwVar, zzdyq zzdyqVar) {
        this.zza = context;
        this.zzb = versionInfoParcel;
        this.zzc = listenableFuture;
        this.zzd = zzfjkVar;
        this.zze = zzcjzVar;
        this.zzf = zzfkdVar;
        this.zzg = zzboyVar;
        this.zzh = z;
        this.zzi = zzejwVar;
        this.zzj = zzdyqVar;
    }

    @Override // com.google.android.gms.internal.ads.zzdmt
    public final void zza(boolean z, Context context, zzdcj zzdcjVar) {
        boolean z2;
        zzdlf zzdlfVar = (zzdlf) zzhav.zzt(this.zzc);
        zzcjz zzcjzVar = this.zze;
        zzcjzVar.zzag(true);
        boolean z3 = this.zzh;
        boolean z4 = false;
        boolean zZzc = z3 ? this.zzg.zzc(false) : false;
        com.google.android.gms.ads.internal.zzt.zzc();
        boolean zZzL = com.google.android.gms.ads.internal.util.zzs.zzL(this.zza);
        if (!z3) {
            z2 = z4;
        } else if (this.zzg.zzd()) {
            z4 = true;
            z2 = z4;
        } else {
            z2 = false;
            z4 = true;
        }
        float fZze = z4 ? this.zzg.zze() : 0.0f;
        zzfjk zzfjkVar = this.zzd;
        com.google.android.gms.ads.internal.zzl zzlVar = new com.google.android.gms.ads.internal.zzl(zZzc, zZzL, z2, fZze, -1, z, zzfjkVar.zzO, false);
        if (zzdcjVar != null) {
            zzdcjVar.zzb();
        }
        com.google.android.gms.ads.internal.zzt.zzb();
        zzdmi zzdmiVarZzj = zzdlfVar.zzj();
        int i = zzfjkVar.zzQ;
        VersionInfoParcel versionInfoParcel = this.zzb;
        String str = zzfjkVar.zzB;
        zzfjp zzfjpVar = zzfjkVar.zzs;
        com.google.android.gms.ads.internal.overlay.zzn.zza(context, new AdOverlayInfoParcel(null, zzdmiVarZzj, null, zzcjzVar, i, versionInfoParcel, str, zzlVar, zzfjpVar.zzb, zzfjpVar.zza, this.zzf.zzg, zzdcjVar, zzfjkVar.zzb() ? this.zzi : null, zzcjzVar.zzn()), true, this.zzj);
    }

    @Override // com.google.android.gms.internal.ads.zzdmt
    public final zzfjk zzb() {
        return this.zzd;
    }
}
