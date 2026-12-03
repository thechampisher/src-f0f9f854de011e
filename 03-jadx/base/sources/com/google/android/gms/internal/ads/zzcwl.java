package com.google.android.gms.internal.ads;

import android.content.Context;
import android.view.View;
import androidx.collection.ArrayMap;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import java.util.Iterator;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcwl implements zzddk, zzdcq {
    private final Context zza;
    private final zzcjz zzb;
    private final zzfjk zzc;
    private final VersionInfoParcel zzd;
    private zzeks zze;
    private boolean zzf;
    private final zzekq zzg;

    public zzcwl(Context context, zzcjz zzcjzVar, zzfjk zzfjkVar, VersionInfoParcel versionInfoParcel, zzekq zzekqVar) {
        this.zza = context;
        this.zzb = zzcjzVar;
        this.zzc = zzfjkVar;
        this.zzd = versionInfoParcel;
        this.zzg = zzekqVar;
    }

    private final synchronized void zza() {
        zzcjz zzcjzVar;
        zzekp zzekpVar;
        zzeko zzekoVar;
        zzfjk zzfjkVar = this.zzc;
        if (zzfjkVar.zzT && (zzcjzVar = this.zzb) != null) {
            if (com.google.android.gms.ads.internal.zzt.zzu().zza(this.zza)) {
                VersionInfoParcel versionInfoParcel = this.zzd;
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
                    int i3 = zzfjkVar.zze;
                    zzeko zzekoVar2 = zzeko.HTML_DISPLAY;
                    zzekpVar = i3 == 1 ? zzekp.ONE_PIXEL : zzekp.BEGIN_TO_RENDER;
                    zzekoVar = zzekoVar2;
                }
                zzeks zzeksVarZzc = com.google.android.gms.ads.internal.zzt.zzu().zzc(string, zzcjzVar.zzD(), "", "javascript", strZza, zzekpVar, zzekoVar, zzfjkVar.zzal);
                this.zze = zzeksVarZzc;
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
                    zzcjzVar.zzak(this.zze);
                    com.google.android.gms.ads.internal.zzt.zzu().zze(zzftlVarZza);
                    this.zzf = true;
                    zzcjzVar.zze("onSdkLoaded", new ArrayMap());
                }
            }
        }
    }

    private final boolean zzb() {
        return ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgn)).booleanValue() && this.zzg.zzb();
    }

    @Override // com.google.android.gms.internal.ads.zzdcq
    public final synchronized void zzdr() {
        zzcjz zzcjzVar;
        if (zzb()) {
            this.zzg.zzd();
            return;
        }
        if (!this.zzf) {
            zza();
        }
        if (!this.zzc.zzT || this.zze == null || (zzcjzVar = this.zzb) == null) {
            return;
        }
        zzcjzVar.zze("onSdkImpression", new ArrayMap());
    }

    @Override // com.google.android.gms.internal.ads.zzddk
    public final synchronized void zzg() {
        if (zzb()) {
            this.zzg.zzc();
        } else {
            if (this.zzf) {
                return;
            }
            zza();
        }
    }
}
