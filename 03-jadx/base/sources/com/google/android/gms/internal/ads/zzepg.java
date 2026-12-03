package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.overlay.AdOverlayInfoParcel;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzepg implements zzdmt {
    private final Context zza;
    private final zzdvn zzb;
    private final zzfkd zzc;
    private final VersionInfoParcel zzd;
    private final zzfjk zze;
    private final ListenableFuture zzf;
    private final zzcjz zzg;
    private final zzboy zzh;
    private final boolean zzi;
    private final zzejw zzj;
    private final zzdyl zzk;
    private final zzdyq zzl;

    zzepg(Context context, zzdvn zzdvnVar, zzfkd zzfkdVar, VersionInfoParcel versionInfoParcel, zzfjk zzfjkVar, ListenableFuture listenableFuture, zzcjz zzcjzVar, zzboy zzboyVar, boolean z, zzejw zzejwVar, zzdyl zzdylVar, zzdyq zzdyqVar) {
        this.zza = context;
        this.zzb = zzdvnVar;
        this.zzc = zzfkdVar;
        this.zzd = versionInfoParcel;
        this.zze = zzfjkVar;
        this.zzf = listenableFuture;
        this.zzg = zzcjzVar;
        this.zzh = zzboyVar;
        this.zzi = z;
        this.zzj = zzejwVar;
        this.zzk = zzdylVar;
        this.zzl = zzdyqVar;
    }

    @Override // com.google.android.gms.internal.ads.zzdmt
    public final void zza(boolean z, Context context, zzdcj zzdcjVar) {
        boolean z2;
        zzdus zzdusVar = (zzdus) zzhav.zzt(this.zzf);
        try {
            zzfjk zzfjkVar = this.zze;
            final zzcjz zzcjzVarZza = this.zzg;
            if (zzcjzVarZza.zzaB()) {
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzby)).booleanValue()) {
                    zzcjzVarZza = this.zzb.zza(this.zzc.zzf, null, null);
                    zzbpo.zzb(zzcjzVarZza, zzdusVar.zzk());
                    final zzdvr zzdvrVar = new zzdvr();
                    zzdusVar.zzl().zzi(zzcjzVarZza, true, this.zzi ? this.zzh : null, this.zzk);
                    zzcjzVarZza.zzP().zzG(new zzclv(zzdvrVar, zzcjzVarZza) { // from class: com.google.android.gms.internal.ads.zzepf
                        private final /* synthetic */ zzcjz zza;

                        {
                            this.zza = zzcjzVarZza;
                        }

                        @Override // com.google.android.gms.internal.ads.zzclv
                        public final /* synthetic */ void zza(boolean z3, int i, String str, String str2) {
                            zzcjz zzcjzVar = this.zza;
                            zzcjzVar.zzJ();
                            zzcjzVar.zzP().zzq();
                        }
                    });
                    zzclx zzclxVarZzP = zzcjzVarZza.zzP();
                    Objects.requireNonNull(zzcjzVarZza);
                    zzclxVarZzP.zzH(new zzclw() { // from class: com.google.android.gms.internal.ads.zzepe
                        @Override // com.google.android.gms.internal.ads.zzclw
                        public final /* synthetic */ void zza() {
                            zzcjzVarZza.zzI();
                        }
                    });
                    zzfjp zzfjpVar = zzfjkVar.zzs;
                    zzcjzVarZza.zzau(zzfjpVar.zzb, zzfjpVar.zza, null);
                }
            }
            zzcjz zzcjzVar = zzcjzVarZza;
            zzcjzVar.zzag(true);
            boolean z3 = this.zzi;
            boolean z4 = false;
            boolean zZzc = z3 ? this.zzh.zzc(false) : false;
            com.google.android.gms.ads.internal.zzt.zzc();
            boolean zZzL = com.google.android.gms.ads.internal.util.zzs.zzL(this.zza);
            if (!z3) {
                z2 = z4;
            } else if (this.zzh.zzd()) {
                z4 = true;
                z2 = z4;
            } else {
                z2 = false;
                z4 = true;
            }
            float fZze = z4 ? this.zzh.zze() : 0.0f;
            zzfjk zzfjkVar2 = this.zze;
            com.google.android.gms.ads.internal.zzl zzlVar = new com.google.android.gms.ads.internal.zzl(zZzc, zZzL, z2, fZze, -1, z, zzfjkVar2.zzO, zzfjkVar2.zzP);
            if (zzdcjVar != null) {
                zzdcjVar.zzb();
            }
            com.google.android.gms.ads.internal.zzt.zzb();
            zzdmi zzdmiVarZzj = zzdusVar.zzj();
            int i = zzfjkVar2.zzQ;
            VersionInfoParcel versionInfoParcel = this.zzd;
            String str = zzfjkVar2.zzB;
            zzfjp zzfjpVar2 = zzfjkVar2.zzs;
            com.google.android.gms.ads.internal.overlay.zzn.zza(context, new AdOverlayInfoParcel(null, zzdmiVarZzj, null, zzcjzVar, i, versionInfoParcel, str, zzlVar, zzfjpVar2.zzb, zzfjpVar2.zza, this.zzc.zzg, zzdcjVar, zzfjkVar2.zzb() ? this.zzj : null, zzcjzVar.zzn()), true, this.zzl);
        } catch (zzcko e) {
            int i2 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzg("", e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdmt
    public final zzfjk zzb() {
        return this.zze;
    }
}
