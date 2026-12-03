package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzemt implements zzekx {
    private final Context zza;
    private final zzdvn zzb;
    private final zzdml zzc;
    private final zzfkd zzd;
    private final Executor zze;
    private final VersionInfoParcel zzf;
    private final zzboy zzg;
    private final boolean zzh = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkl)).booleanValue();
    private final zzejw zzi;
    private final zzdyl zzj;
    private final zzdyq zzk;

    public zzemt(Context context, VersionInfoParcel versionInfoParcel, zzfkd zzfkdVar, Executor executor, zzdml zzdmlVar, zzdvn zzdvnVar, zzboy zzboyVar, zzejw zzejwVar, zzdyl zzdylVar, zzdyq zzdyqVar) {
        this.zza = context;
        this.zzd = zzfkdVar;
        this.zzc = zzdmlVar;
        this.zze = executor;
        this.zzf = versionInfoParcel;
        this.zzb = zzdvnVar;
        this.zzg = zzboyVar;
        this.zzi = zzejwVar;
        this.zzj = zzdylVar;
        this.zzk = zzdyqVar;
    }

    @Override // com.google.android.gms.internal.ads.zzekx
    public final boolean zza(zzfjv zzfjvVar, zzfjk zzfjkVar) {
        zzfjp zzfjpVar = zzfjkVar.zzs;
        return (zzfjpVar == null || zzfjpVar.zza == null) ? false : true;
    }

    @Override // com.google.android.gms.internal.ads.zzekx
    public final ListenableFuture zzb(final zzfjv zzfjvVar, final zzfjk zzfjkVar) {
        final zzdvr zzdvrVar = new zzdvr();
        ListenableFuture listenableFutureZza = zzhav.zza(null);
        zzhad zzhadVar = new zzhad() { // from class: com.google.android.gms.internal.ads.zzemq
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzc(zzfjkVar, zzfjvVar, zzdvrVar, obj);
            }
        };
        Executor executor = this.zze;
        ListenableFuture listenableFutureZzj = zzhav.zzj(listenableFutureZza, zzhadVar, executor);
        listenableFutureZzj.addListener(new Runnable(zzdvrVar) { // from class: com.google.android.gms.internal.ads.zzems
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
            }
        }, executor);
        return listenableFutureZzj;
    }

    final /* synthetic */ ListenableFuture zzc(final zzfjk zzfjkVar, zzfjv zzfjvVar, zzdvr zzdvrVar, Object obj) throws zzcko {
        zzbhm zzbhmVar = zzbhv.zzcQ;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
            this.zzj.zzf(zzdxz.RENDERING_WEBVIEW_CREATION_START.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        zzdvn zzdvnVar = this.zzb;
        zzfkd zzfkdVar = this.zzd;
        final zzcjz zzcjzVarZza = zzdvnVar.zza(zzfkdVar.zzf, zzfjkVar, zzfjvVar.zzb.zzb);
        zzcjzVarZza.zzaw(zzfjkVar.zzW);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
            this.zzj.zzf(zzdxz.RENDERING_WEBVIEW_CREATION_END.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        zzcfb zzcfbVar = new zzcfb();
        zzdml zzdmlVar = this.zzc;
        zzcxo zzcxoVar = new zzcxo(zzfjvVar, zzfjkVar, null);
        Context context = this.zza;
        VersionInfoParcel versionInfoParcel = this.zzf;
        boolean z = this.zzh;
        zzboy zzboyVar = this.zzg;
        final zzdlf zzdlfVarZzd = zzdmlVar.zzd(zzcxoVar, new zzdli(new zzemr(context, versionInfoParcel, zzcfbVar, zzfjkVar, zzcjzVarZza, zzfkdVar, z, zzboyVar, this.zzi, this.zzk), zzcjzVarZza));
        zzcfbVar.zzc(zzdlfVarZzd);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
            this.zzj.zzf(zzdxz.RENDERING_AD_COMPONENT_CREATION_END.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        zzdlfVarZzd.zzd().zzq(new zzdcq() { // from class: com.google.android.gms.internal.ads.zzemo
            @Override // com.google.android.gms.internal.ads.zzdcq
            public final /* synthetic */ void zzdr() {
                zzcjz zzcjzVar = zzcjzVarZza;
                if (zzcjzVar.zzP() != null) {
                    zzcjzVar.zzP().zzq();
                }
            }
        }, zzcew.zzh);
        zzfjp zzfjpVar = zzfjkVar.zzs;
        String strZza = zzfjpVar.zza;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgn)).booleanValue() && zzdlfVarZzd.zzl().zza(true)) {
            strZza = zzclq.zza(strZza, zzclq.zzb(zzfjkVar));
        }
        zzdvm zzdvmVarZzk = zzdlfVarZzd.zzk();
        zzboy zzboyVar2 = true != z ? null : zzboyVar;
        zzdyl zzdylVar = this.zzj;
        zzdvmVarZzk.zzi(zzcjzVarZza, true, zzboyVar2, zzdylVar);
        zzdlfVarZzd.zzk();
        return zzhav.zzk(zzdvm.zzj(zzcjzVarZza, zzfjpVar.zzb, strZza, zzdylVar, zzdmlVar.zzc()), new zzgsa(this) { // from class: com.google.android.gms.internal.ads.zzemp
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj2) {
                zzcjz zzcjzVar = zzcjzVarZza;
                if (zzfjkVar.zzM) {
                    zzcjzVar.zzav();
                }
                zzdlf zzdlfVar = zzdlfVarZzd;
                zzcjzVar.zzJ();
                zzcjzVar.onPause();
                return zzdlfVar.zzh();
            }
        }, this.zze);
    }
}
