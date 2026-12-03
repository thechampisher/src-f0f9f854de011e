package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcvg implements zzilu {
    private final zzcux zza;
    private final zzimd zzb;
    private final zzimd zzc;
    private final zzimd zzd;
    private final zzimd zze;

    private zzcvg(zzcux zzcuxVar, zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        this.zza = zzcuxVar;
        this.zzb = zzimdVar;
        this.zzc = zzimdVar2;
        this.zzd = zzimdVar3;
        this.zze = zzimdVar4;
    }

    public static zzcvg zza(zzcux zzcuxVar, zzimd zzimdVar, zzimd zzimdVar2, zzimd zzimdVar3, zzimd zzimdVar4) {
        return new zzcvg(zzcuxVar, zzimdVar, zzimdVar2, zzimdVar3, zzimdVar4);
    }

    public static zzdjv zzc(zzcux zzcuxVar, final Context context, final VersionInfoParcel versionInfoParcel, final zzfjk zzfjkVar, final zzfkd zzfkdVar) {
        return new zzdjv(new zzddk() { // from class: com.google.android.gms.internal.ads.zzcuw
            @Override // com.google.android.gms.internal.ads.zzddk
            public final /* synthetic */ void zzg() {
                zzfkd zzfkdVar2 = zzfkdVar;
                JSONObject jSONObject = zzfjkVar.zzC;
                com.google.android.gms.ads.internal.zzt.zzo().zzg(context, versionInfoParcel.afmaVersion, jSONObject.toString(), zzfkdVar2.zzg);
            }
        }, zzcew.zzh);
    }

    @Override // com.google.android.gms.internal.ads.zzimj, com.google.android.gms.internal.ads.zzimi
    public final /* bridge */ /* synthetic */ Object zzb() {
        return zzc(this.zza, (Context) this.zzb.zzb(), ((zzcnn) this.zzc).zza(), ((zzcxp) this.zzd).zza(), ((zzdbn) this.zze).zza());
    }
}
