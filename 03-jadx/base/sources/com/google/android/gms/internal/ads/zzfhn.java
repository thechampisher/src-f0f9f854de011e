package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Bundle;
import android.util.Pair;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfhn implements zzesx {
    private final Context zza;
    private final Executor zzb;
    private final zzcmo zzc;
    private final zzesh zzd;
    private final zzfio zze;
    private zzbiq zzf;
    private final zzfpm zzg;
    private final zzfkc zzh;
    private ListenableFuture zzi;

    public zzfhn(Context context, Executor executor, zzcmo zzcmoVar, zzesh zzeshVar, zzfio zzfioVar, zzfkc zzfkcVar) {
        this.zza = context;
        this.zzb = executor;
        this.zzc = zzcmoVar;
        this.zzd = zzeshVar;
        this.zzh = zzfkcVar;
        this.zze = zzfioVar;
        this.zzg = zzcmoVar.zzx();
    }

    @Override // com.google.android.gms.internal.ads.zzesx
    public final boolean zza(com.google.android.gms.ads.internal.client.zzm zzmVar, String str, zzesv zzesvVar, zzesw zzeswVar) {
        zzdml zzdmlVarZzh;
        zzfpj zzfpjVarZzc;
        if (str == null) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzf("Ad unit ID should not be null for interstitial ad.");
            this.zzb.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfhm
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzd();
                }
            });
            return false;
        }
        if (zzb()) {
            return false;
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdi)).booleanValue()) {
            com.google.android.gms.ads.internal.client.zzay.zzc();
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkm)).booleanValue() && zzmVar.zzf) {
            this.zzc.zzw().zzc(true);
        }
        com.google.android.gms.ads.internal.client.zzr zzrVar = ((zzfhg) zzesvVar).zza;
        Bundle bundleZza = zzdyb.zza(new Pair(zzdxz.PUBLIC_API_CALL.zza(), Long.valueOf(zzmVar.zzz)), new Pair(zzdxz.DYNAMITE_ENTER.zza(), Long.valueOf(com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis())));
        zzfkc zzfkcVar = this.zzh;
        zzfkcVar.zzg(str);
        zzfkcVar.zzc(zzrVar);
        zzfkcVar.zza(zzmVar);
        zzfkcVar.zzv(bundleZza);
        Context context = this.zza;
        zzfkd zzfkdVarZzA = zzfkcVar.zzA();
        zzfoz zzfozVarZzo = zzfoz.zzo(context, zzfpi.zzg(zzfkdVarZzA), 4, zzmVar);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzju)).booleanValue()) {
            zzdmk zzdmkVarZzm = this.zzc.zzm();
            zzdbf zzdbfVar = new zzdbf();
            zzdbfVar.zza(context);
            zzdbfVar.zzb(zzfkdVarZzA);
            zzdmkVarZzm.zze(zzdbfVar.zze());
            zzdhv zzdhvVar = new zzdhv();
            zzesh zzeshVar = this.zzd;
            Executor executor = this.zzb;
            zzdhvVar.zzm(zzeshVar, executor);
            zzdhvVar.zze(zzeshVar, executor);
            zzdmkVarZzm.zzf(zzdhvVar.zzn());
            zzdmkVarZzm.zzd(new zzeqn(this.zzf));
            zzdmlVarZzh = zzdmkVarZzm.zzh();
        } else {
            zzdhv zzdhvVar2 = new zzdhv();
            zzfio zzfioVar = this.zze;
            if (zzfioVar != null) {
                Executor executor2 = this.zzb;
                zzdhvVar2.zza(zzfioVar, executor2);
                zzdhvVar2.zzb(zzfioVar, executor2);
                zzdhvVar2.zzc(zzfioVar, executor2);
            }
            zzdmk zzdmkVarZzm2 = this.zzc.zzm();
            zzdbf zzdbfVar2 = new zzdbf();
            zzdbfVar2.zza(context);
            zzdbfVar2.zzb(zzfkdVarZzA);
            zzdmkVarZzm2.zze(zzdbfVar2.zze());
            zzesh zzeshVar2 = this.zzd;
            Executor executor3 = this.zzb;
            zzdhvVar2.zzm(zzeshVar2, executor3);
            zzdhvVar2.zza(zzeshVar2, executor3);
            zzdhvVar2.zzb(zzeshVar2, executor3);
            zzdhvVar2.zzc(zzeshVar2, executor3);
            zzdhvVar2.zzf(zzeshVar2, executor3);
            zzdhvVar2.zzg(zzeshVar2, executor3);
            zzdhvVar2.zze(zzeshVar2, executor3);
            zzdhvVar2.zzk(zzeshVar2, executor3);
            zzdhvVar2.zzd(zzeshVar2, executor3);
            zzdmkVarZzm2.zzf(zzdhvVar2.zzn());
            zzdmkVarZzm2.zzd(new zzeqn(this.zzf));
            zzdmlVarZzh = zzdmkVarZzm2.zzh();
        }
        zzdml zzdmlVar = zzdmlVarZzh;
        if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
            zzfpjVarZzc = zzdmlVar.zzc();
            zzfpjVarZzc.zzi(4);
            zzfpjVarZzc.zzc(zzmVar.zzp);
            zzfpjVarZzc.zzd(zzmVar.zzm);
        } else {
            zzfpjVarZzc = null;
        }
        zzcyc zzcycVarZzb = zzdmlVar.zzb();
        ListenableFuture listenableFutureZzc = zzcycVarZzb.zzc(zzcycVarZzb.zzb());
        this.zzi = listenableFutureZzc;
        zzhav.zzr(listenableFutureZzc, new zzfhl(this, zzeswVar, zzfpjVarZzc, zzfozVarZzo, zzdmlVar), this.zzb);
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzesx
    public final boolean zzb() {
        ListenableFuture listenableFuture = this.zzi;
        return (listenableFuture == null || listenableFuture.isDone()) ? false : true;
    }

    public final void zzc(zzbiq zzbiqVar) {
        this.zzf = zzbiqVar;
    }

    final /* synthetic */ void zzd() {
        this.zzd.zzdJ(zzflf.zzd(6, null, null));
    }

    final /* synthetic */ Executor zze() {
        return this.zzb;
    }

    final /* synthetic */ zzesh zzf() {
        return this.zzd;
    }

    final /* synthetic */ zzfio zzg() {
        return this.zze;
    }

    final /* synthetic */ zzfpm zzh() {
        return this.zzg;
    }

    final /* synthetic */ void zzi(ListenableFuture listenableFuture) {
        this.zzi = null;
    }
}
