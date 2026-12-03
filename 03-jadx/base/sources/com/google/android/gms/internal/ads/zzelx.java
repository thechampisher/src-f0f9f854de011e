package com.google.android.gms.internal.ads;

import android.content.Context;
import android.view.View;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.Objects;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzelx implements zzekx {
    private final zzcvv zza;
    private final Context zzb;
    private final zzdvn zzc;
    private final zzfkd zzd;
    private final Executor zze;
    private final zzgsa zzf;
    private final zzdyl zzg;

    public zzelx(zzcvv zzcvvVar, Context context, Executor executor, zzdvn zzdvnVar, zzfkd zzfkdVar, zzgsa zzgsaVar, zzdyl zzdylVar) {
        this.zzb = context;
        this.zza = zzcvvVar;
        this.zze = executor;
        this.zzc = zzdvnVar;
        this.zzd = zzfkdVar;
        this.zzf = zzgsaVar;
        this.zzg = zzdylVar;
    }

    @Override // com.google.android.gms.internal.ads.zzekx
    public final boolean zza(zzfjv zzfjvVar, zzfjk zzfjkVar) {
        zzfjp zzfjpVar = zzfjkVar.zzs;
        return (zzfjpVar == null || zzfjpVar.zza == null) ? false : true;
    }

    @Override // com.google.android.gms.internal.ads.zzekx
    public final ListenableFuture zzb(final zzfjv zzfjvVar, final zzfjk zzfjkVar) {
        return zzhav.zzj(zzhav.zza(null), new zzhad() { // from class: com.google.android.gms.internal.ads.zzelw
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzc(zzfjvVar, zzfjkVar, obj);
            }
        }, this.zze);
    }

    final /* synthetic */ ListenableFuture zzc(zzfjv zzfjvVar, zzfjk zzfjkVar, Object obj) throws zzcko {
        zzbhm zzbhmVar = zzbhv.zzcQ;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
            this.zzg.zzf(zzdxz.RENDERING_WEBVIEW_CREATION_START.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        Context context = this.zzb;
        com.google.android.gms.ads.internal.client.zzr zzrVarZza = zzfkj.zza(context, zzfjkVar.zzu);
        final zzcjz zzcjzVarZza = this.zzc.zza(zzrVarZza, zzfjkVar, zzfjvVar.zzb.zzb);
        zzcjzVarZza.zzaw(zzfjkVar.zzW);
        View viewZza = (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziZ)).booleanValue() && zzfjkVar.zzag) ? zzcwk.zza(context, zzcjzVarZza.zzE(), zzfjkVar) : new zzdvq(context, zzcjzVarZza.zzE(), (com.google.android.gms.ads.internal.util.zzat) this.zzf.apply(zzfjkVar));
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
            this.zzg.zzf(zzdxz.RENDERING_WEBVIEW_CREATION_END.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        zzcvv zzcvvVar = this.zza;
        zzcxo zzcxoVar = new zzcxo(zzfjvVar, zzfjkVar, null);
        Objects.requireNonNull(zzcjzVarZza);
        final zzcur zzcurVarZzf = zzcvvVar.zzf(zzcxoVar, new zzcux(viewZza, zzcjzVarZza, new zzcww() { // from class: com.google.android.gms.internal.ads.zzels
            @Override // com.google.android.gms.internal.ads.zzcww
            public final /* synthetic */ com.google.android.gms.ads.internal.client.zzea zza() {
                return zzcjzVarZza.zzh();
            }
        }, zzfkj.zzb(zzrVarZza)));
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
            this.zzg.zzf(zzdxz.RENDERING_AD_COMPONENT_CREATION_END.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        zzdvm zzdvmVarZzj = zzcurVarZzf.zzj();
        zzdyl zzdylVar = this.zzg;
        zzdvmVarZzj.zzi(zzcjzVarZza, false, null, zzdylVar);
        zzdco zzdcoVarZzd = zzcurVarZzf.zzd();
        zzdcq zzdcqVar = new zzdcq() { // from class: com.google.android.gms.internal.ads.zzelt
            @Override // com.google.android.gms.internal.ads.zzdcq
            public final /* synthetic */ void zzdr() {
                zzcjz zzcjzVar = zzcjzVarZza;
                if (zzcjzVar.zzP() != null) {
                    zzcjzVar.zzP().zzq();
                }
            }
        };
        zzhbf zzhbfVar = zzcew.zzh;
        zzdcoVarZzd.zzq(zzdcqVar, zzhbfVar);
        zzfjp zzfjpVar = zzfjkVar.zzs;
        String strZza = zzfjpVar.zza;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgn)).booleanValue() && zzcurVarZzf.zzm().zza(true)) {
            strZza = zzclq.zza(strZza, zzclq.zzb(zzfjkVar));
        }
        zzcurVarZzf.zzj();
        ListenableFuture listenableFutureZzj = zzdvm.zzj(zzcjzVarZza, zzfjpVar.zzb, strZza, zzdylVar, zzcvvVar.zze());
        if (zzfjkVar.zzM) {
            Objects.requireNonNull(zzcjzVarZza);
            listenableFutureZzj.addListener(new Runnable() { // from class: com.google.android.gms.internal.ads.zzelr
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    zzcjzVarZza.zzav();
                }
            }, this.zze);
        }
        listenableFutureZzj.addListener(new Runnable() { // from class: com.google.android.gms.internal.ads.zzelu
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzd(zzcjzVarZza);
            }
        }, this.zze);
        return zzhav.zzk(listenableFutureZzj, new zzgsa() { // from class: com.google.android.gms.internal.ads.zzelv
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj2) {
                return zzcurVarZzf.zzi();
            }
        }, zzhbfVar);
    }

    final /* synthetic */ void zzd(zzcjz zzcjzVar) {
        zzcjzVar.zzJ();
        zzfkd zzfkdVar = this.zzd;
        zzclf zzclfVarZzh = zzcjzVar.zzh();
        com.google.android.gms.ads.internal.client.zzfw zzfwVar = zzfkdVar.zza;
        if (zzfwVar != null && zzclfVarZzh != null) {
            zzclfVarZzh.zzc(zzfwVar);
        }
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbU)).booleanValue() || zzcjzVar.isAttachedToWindow()) {
            return;
        }
        zzcjzVar.onPause();
        zzcjzVar.zzaG(true);
    }
}
