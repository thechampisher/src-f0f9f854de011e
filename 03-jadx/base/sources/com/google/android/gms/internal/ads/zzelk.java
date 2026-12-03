package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.overlay.AdOverlayInfoParcel;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzelk implements zzdmt {
    private final VersionInfoParcel zza;
    private final ListenableFuture zzb;
    private final zzfjk zzc;
    private final zzcjz zzd;
    private final zzfkd zze;
    private final zzboy zzf;
    private final boolean zzg;
    private final zzejw zzh;
    private final zzdyq zzi;

    zzelk(VersionInfoParcel versionInfoParcel, ListenableFuture listenableFuture, zzfjk zzfjkVar, zzcjz zzcjzVar, zzfkd zzfkdVar, boolean z, zzboy zzboyVar, zzejw zzejwVar, zzdyq zzdyqVar) {
        this.zza = versionInfoParcel;
        this.zzb = listenableFuture;
        this.zzc = zzfjkVar;
        this.zzd = zzcjzVar;
        this.zze = zzfkdVar;
        this.zzg = z;
        this.zzf = zzboyVar;
        this.zzh = zzejwVar;
        this.zzi = zzdyqVar;
    }

    /* JADX WARN: Code duplicated, block: B:30:0x006c  */
    @Override // com.google.android.gms.internal.ads.zzdmt
    public final void zza(boolean z, Context context, zzdcj zzdcjVar) {
        boolean z2;
        zzcub zzcubVar = (zzcub) zzhav.zzt(this.zzb);
        zzcjz zzcjzVar = this.zzd;
        zzcjzVar.zzag(true);
        boolean z3 = this.zzg;
        boolean zZzc = z3 ? this.zzf.zzc(true) : true;
        boolean z4 = false;
        if (!z3) {
            z2 = z4;
        } else if (this.zzf.zzd()) {
            z4 = true;
            z2 = z4;
        } else {
            z2 = false;
            z4 = true;
        }
        float fZze = z4 ? this.zzf.zze() : 0.0f;
        zzfjk zzfjkVar = this.zzc;
        com.google.android.gms.ads.internal.zzl zzlVar = new com.google.android.gms.ads.internal.zzl(zZzc, true, z2, fZze, -1, z, zzfjkVar.zzO, false);
        if (zzdcjVar != null) {
            zzdcjVar.zzb();
        }
        com.google.android.gms.ads.internal.zzt.zzb();
        zzdmi zzdmiVarZzj = zzcubVar.zzj();
        int i = zzfjkVar.zzQ;
        if (i == -1) {
            com.google.android.gms.ads.internal.client.zzx zzxVar = this.zze.zzk;
            if (zzxVar == null) {
                int i2 = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzd("Error setting app open orientation; no targeting orientation available.");
            } else {
                int i3 = zzxVar.zza;
                if (i3 == 1) {
                    i = 7;
                } else if (i3 == 2) {
                    i = 6;
                } else {
                    int i4 = com.google.android.gms.ads.internal.util.zze.zza;
                    com.google.android.gms.ads.internal.util.client.zzo.zzd("Error setting app open orientation; no targeting orientation available.");
                }
            }
        }
        VersionInfoParcel versionInfoParcel = this.zza;
        String str = zzfjkVar.zzB;
        zzfjp zzfjpVar = zzfjkVar.zzs;
        com.google.android.gms.ads.internal.overlay.zzn.zza(context, new AdOverlayInfoParcel(null, zzdmiVarZzj, null, zzcjzVar, i, versionInfoParcel, str, zzlVar, zzfjpVar.zzb, zzfjpVar.zza, this.zze.zzg, zzdcjVar, zzfjkVar.zzb() ? this.zzh : null, zzcjzVar.zzn()), true, this.zzi);
    }

    @Override // com.google.android.gms.internal.ads.zzdmt
    public final zzfjk zzb() {
        return this.zzc;
    }
}
