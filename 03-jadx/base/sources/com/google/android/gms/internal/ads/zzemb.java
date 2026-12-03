package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.RemoteException;
import android.view.View;
import com.google.android.gms.dynamic.ObjectWrapper;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.Objects;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzemb implements zzeld {
    private final Context zza;
    private final zzcvv zzb;
    private final Executor zzc;

    public zzemb(Context context, zzcvv zzcvvVar, Executor executor) {
        this.zza = context;
        this.zzb = zzcvvVar;
        this.zzc = executor;
    }

    @Override // com.google.android.gms.internal.ads.zzeld
    public final void zza(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk {
        com.google.android.gms.ads.internal.client.zzr zzrVar;
        zzfkd zzfkdVar = zzfjvVar.zza.zza;
        com.google.android.gms.ads.internal.client.zzr zzrVar2 = zzfkdVar.zzf;
        if (zzrVar2.zzn) {
            zzrVar = new com.google.android.gms.ads.internal.client.zzr(this.zza, com.google.android.gms.ads.zzc.zzb(zzrVar2.zze, zzrVar2.zzb));
        } else {
            zzrVar = (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziZ)).booleanValue() && zzfjkVar.zzag) ? new com.google.android.gms.ads.internal.client.zzr(this.zza, com.google.android.gms.ads.zzc.zzc(zzrVar2.zze, zzrVar2.zzb)) : zzfkj.zza(this.zza, zzfjkVar.zzu);
        }
        com.google.android.gms.ads.internal.client.zzr zzrVar3 = zzrVar;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziZ)).booleanValue() && zzfjkVar.zzag) {
            ((zzflb) zzelaVar.zzb).zzb(this.zza, zzrVar3, zzfkdVar.zzd, zzfjkVar.zzv.toString(), com.google.android.gms.ads.internal.util.zzbp.zzm(zzfjkVar.zzs), (zzbun) zzelaVar.zzc);
        } else {
            ((zzflb) zzelaVar.zzb).zzg(this.zza, zzrVar3, zzfkdVar.zzd, zzfjkVar.zzv.toString(), com.google.android.gms.ads.internal.util.zzbp.zzm(zzfjkVar.zzs), (zzbun) zzelaVar.zzc);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.google.android.gms.internal.ads.zzeld
    public final /* bridge */ /* synthetic */ Object zzb(zzfjv zzfjvVar, final zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk, zzeom {
        final View viewZza;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziZ)).booleanValue() && zzfjkVar.zzag) {
            zzbuq zzbuqVarZzc = ((zzflb) zzelaVar.zzb).zzc();
            if (zzbuqVarZzc == null) {
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzf("getInterscrollerAd should not be null after loadInterscrollerAd loaded ad.");
                throw new zzfkk(new Exception("getInterscrollerAd should not be null after loadInterscrollerAd loaded ad."));
            }
            try {
                viewZza = (View) ObjectWrapper.unwrap(zzbuqVarZzc.zze());
                boolean zZzf = zzbuqVarZzc.zzf();
                if (viewZza == null) {
                    throw new zzfkk(new Exception("BannerAdapterWrapper interscrollerView should not be null"));
                }
                if (zZzf) {
                    try {
                        viewZza = (View) zzhav.zzj(zzhav.zza(null), new zzhad() { // from class: com.google.android.gms.internal.ads.zzelz
                            @Override // com.google.android.gms.internal.ads.zzhad
                            public final /* synthetic */ ListenableFuture zza(Object obj) {
                                return this.zza.zzc(viewZza, zzfjkVar, obj);
                            }
                        }, zzcew.zzf).get();
                    } catch (InterruptedException | ExecutionException e) {
                        throw new zzfkk(e);
                    }
                }
            } catch (RemoteException e2) {
                throw new zzfkk(e2);
            }
        } else {
            viewZza = ((zzflb) zzelaVar.zzb).zza();
        }
        zzcvv zzcvvVar = this.zzb;
        zzcxo zzcxoVar = new zzcxo(zzfjvVar, zzfjkVar, zzelaVar.zza);
        final zzflb zzflbVar = (zzflb) zzelaVar.zzb;
        Objects.requireNonNull(zzflbVar);
        zzcur zzcurVarZzf = zzcvvVar.zzf(zzcxoVar, new zzcux(viewZza, null, new zzcww() { // from class: com.google.android.gms.internal.ads.zzema
            @Override // com.google.android.gms.internal.ads.zzcww
            public final /* synthetic */ com.google.android.gms.ads.internal.client.zzea zza() {
                return zzflbVar.zzt();
            }
        }, (zzfjl) zzfjkVar.zzu.get(0)));
        zzcurVarZzf.zzk().zza(viewZza);
        zzcurVarZzf.zza().zzq(new zzcse(zzflbVar), this.zzc);
        ((zzemm) zzelaVar.zzc).zzc(zzcurVarZzf.zzf());
        return zzcurVarZzf.zzi();
    }

    final /* synthetic */ ListenableFuture zzc(View view, zzfjk zzfjkVar, Object obj) {
        return zzhav.zza(zzcwk.zza(this.zza, view, zzfjkVar));
    }
}
