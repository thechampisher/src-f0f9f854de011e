package com.google.android.gms.internal.ads;

import android.content.Context;
import android.view.View;
import androidx.collection.ArrayMap;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import java.util.Iterator;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdmu implements zzddk, com.google.android.gms.ads.internal.overlay.zzr, zzdcq {
    zzeks zza;
    private final Context zzb;
    private final zzcjz zzc;
    private final zzfjk zzd;
    private final VersionInfoParcel zze;
    private final zzekq zzf;

    public zzdmu(Context context, zzcjz zzcjzVar, zzfjk zzfjkVar, VersionInfoParcel versionInfoParcel, zzekq zzekqVar) {
        this.zzb = context;
        this.zzc = zzcjzVar;
        this.zzd = zzfjkVar;
        this.zze = versionInfoParcel;
        this.zzf = zzekqVar;
    }

    private final boolean zzl() {
        return ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgn)).booleanValue() && this.zzf.zzb();
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdT() {
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdU(int i) {
        this.zza = null;
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdo() {
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdp() {
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdq() {
    }

    @Override // com.google.android.gms.internal.ads.zzdcq
    public final void zzdr() {
        zzcjz zzcjzVar;
        if (zzl()) {
            this.zzf.zzd();
        } else {
            if (this.zza == null || (zzcjzVar = this.zzc) == null) {
                return;
            }
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgq)).booleanValue()) {
                zzcjzVar.zze("onSdkImpression", new ArrayMap());
            }
        }
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdv() {
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdw() {
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdx() {
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdy() {
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzdz() {
    }

    @Override // com.google.android.gms.internal.ads.zzddk
    public final void zzg() {
        zzcjz zzcjzVar;
        zzekp zzekpVar;
        zzeko zzekoVar;
        zzfjk zzfjkVar = this.zzd;
        if (!zzfjkVar.zzT || (zzcjzVar = this.zzc) == null) {
            return;
        }
        if (com.google.android.gms.ads.internal.zzt.zzu().zza(this.zzb)) {
            if (zzl()) {
                this.zzf.zzc();
                return;
            }
            VersionInfoParcel versionInfoParcel = this.zze;
            int i = versionInfoParcel.buddyApkVersion;
            int i2 = versionInfoParcel.clientJarVersion;
            StringBuilder sb = new StringBuilder(String.valueOf(i).length() + 1 + String.valueOf(i2).length());
            sb.append(i);
            sb.append(".");
            sb.append(i2);
            String string = sb.toString();
            zzfkg zzfkgVar = zzfjkVar.zzV;
            String strZza = zzfkgVar.zza();
            if (zzfkgVar.zzc() == 1) {
                zzekoVar = zzeko.VIDEO;
                zzekpVar = zzekp.DEFINED_BY_JAVASCRIPT;
            } else {
                zzekpVar = zzfjkVar.zzY == 2 ? zzekp.UNSPECIFIED : zzekp.BEGIN_TO_RENDER;
                zzekoVar = zzeko.HTML_DISPLAY;
            }
            zzeks zzeksVarZzc = com.google.android.gms.ads.internal.zzt.zzu().zzc(string, zzcjzVar.zzD(), "", "javascript", strZza, zzekpVar, zzekoVar, zzfjkVar.zzal);
            this.zza = zzeksVarZzc;
            if (zzeksVarZzc != null) {
                zzftl zzftlVarZza = zzeksVarZzc.zza();
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgm)).booleanValue()) {
                    com.google.android.gms.ads.internal.zzt.zzu().zzh(zzftlVarZza, zzcjzVar.zzD());
                    Iterator it = zzcjzVar.zzF().iterator();
                    while (it.hasNext()) {
                        com.google.android.gms.ads.internal.zzt.zzu().zzg(zzftlVarZza, (View) it.next());
                    }
                } else {
                    com.google.android.gms.ads.internal.zzt.zzu().zzh(zzftlVarZza, zzcjzVar.zzE());
                }
                zzcjzVar.zzak(this.zza);
                com.google.android.gms.ads.internal.zzt.zzu().zze(zzftlVarZza);
                zzcjzVar.zze("onSdkLoaded", new ArrayMap());
            }
        }
    }

    @Override // com.google.android.gms.ads.internal.overlay.zzr
    public final void zzh() {
        zzcjz zzcjzVar;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgq)).booleanValue() || (zzcjzVar = this.zzc) == null) {
            return;
        }
        if (this.zza != null || zzl()) {
            if (this.zza != null) {
                zzcjzVar.zze("onSdkImpression", new ArrayMap());
            } else {
                this.zzf.zzd();
            }
        }
    }
}
