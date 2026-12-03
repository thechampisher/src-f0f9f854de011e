package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeli implements zzekx {
    private final zzcue zza;
    private final zzdvn zzb;
    private final zzfkd zzc;
    private final Executor zzd;
    private final VersionInfoParcel zze;
    private final zzboy zzf;
    private final boolean zzg = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkl)).booleanValue();
    private final zzejw zzh;
    private final zzdyl zzi;
    private final zzdyq zzj;

    public zzeli(zzcue zzcueVar, Context context, Executor executor, zzdvn zzdvnVar, zzfkd zzfkdVar, VersionInfoParcel versionInfoParcel, zzboy zzboyVar, zzejw zzejwVar, zzdyl zzdylVar, zzdyq zzdyqVar) {
        this.zza = zzcueVar;
        this.zzd = executor;
        this.zzb = zzdvnVar;
        this.zzc = zzfkdVar;
        this.zze = versionInfoParcel;
        this.zzf = zzboyVar;
        this.zzh = zzejwVar;
        this.zzi = zzdylVar;
        this.zzj = zzdyqVar;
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
        zzhad zzhadVar = new zzhad() { // from class: com.google.android.gms.internal.ads.zzelg
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzc(zzfjkVar, zzfjvVar, zzdvrVar, obj);
            }
        };
        Executor executor = this.zzd;
        ListenableFuture listenableFutureZzj = zzhav.zzj(listenableFutureZza, zzhadVar, executor);
        listenableFutureZzj.addListener(new Runnable(zzdvrVar) { // from class: com.google.android.gms.internal.ads.zzelh
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
            }
        }, executor);
        return listenableFutureZzj;
    }

    final /* synthetic */ ListenableFuture zzc(final zzfjk zzfjkVar, zzfjv zzfjvVar, zzdvr zzdvrVar, Object obj) throws zzcko {
        zzbhm zzbhmVar = zzbhv.zzcQ;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
            this.zzi.zzf(zzdxz.RENDERING_WEBVIEW_CREATION_START.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        zzdvn zzdvnVar = this.zzb;
        zzfkd zzfkdVar = this.zzc;
        final zzcjz zzcjzVarZza = zzdvnVar.zza(zzfkdVar.zzf, zzfjkVar, zzfjvVar.zzb.zzb);
        zzcjzVarZza.zzaw(zzfjkVar.zzW);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
            this.zzi.zzf(zzdxz.RENDERING_WEBVIEW_CREATION_END.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        zzcfb zzcfbVar = new zzcfb();
        zzcue zzcueVar = this.zza;
        zzcxo zzcxoVar = new zzcxo(zzfjvVar, zzfjkVar, null);
        VersionInfoParcel versionInfoParcel = this.zze;
        boolean z = this.zzg;
        zzboy zzboyVar = this.zzf;
        final zzcub zzcubVarZzf = zzcueVar.zzf(zzcxoVar, new zzdli(new zzelk(versionInfoParcel, zzcfbVar, zzfjkVar, zzcjzVarZza, zzfkdVar, z, zzboyVar, this.zzh, this.zzj), zzcjzVarZza), new zzcuc(zzfjkVar.zzaa));
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
            this.zzi.zzf(zzdxz.RENDERING_AD_COMPONENT_CREATION_END.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        zzdvm zzdvmVarZzi = zzcubVarZzf.zzi();
        zzboy zzboyVar2 = true == z ? zzboyVar : null;
        zzdyl zzdylVar = this.zzi;
        zzdvmVarZzi.zzi(zzcjzVarZza, false, zzboyVar2, zzdylVar);
        zzcfbVar.zzc(zzcubVarZzf);
        zzcubVarZzf.zzd().zzq(new zzdcq() { // from class: com.google.android.gms.internal.ads.zzele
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
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgn)).booleanValue() && zzcubVarZzf.zzk().zza(true)) {
            strZza = zzclq.zza(strZza, zzclq.zzb(zzfjkVar));
        }
        zzcubVarZzf.zzi();
        return zzhav.zzk(zzdvm.zzj(zzcjzVarZza, zzfjpVar.zzb, strZza, zzdylVar, zzcueVar.zzd()), new zzgsa(this) { // from class: com.google.android.gms.internal.ads.zzelf
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj2) {
                zzcjz zzcjzVar = zzcjzVarZza;
                if (zzfjkVar.zzM) {
                    zzcjzVar.zzav();
                }
                zzcub zzcubVar = zzcubVarZzf;
                zzcjzVar.zzJ();
                zzcjzVar.onPause();
                return zzcubVar.zzh();
            }
        }, this.zzd);
    }
}
