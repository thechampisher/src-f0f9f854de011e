package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Bundle;
import android.os.RemoteException;
import android.util.Pair;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfix implements zzesx {
    private final Context zza;
    private final Executor zzb;
    private final zzcmo zzc;
    private final zzfio zzd;
    private final zzfhb zze;
    private final zzfjw zzf;
    private final zzfpm zzg;
    private final zzfkc zzh;
    private ListenableFuture zzi;

    public zzfix(Context context, Executor executor, zzcmo zzcmoVar, zzfhb zzfhbVar, zzfio zzfioVar, zzfkc zzfkcVar, zzfjw zzfjwVar) {
        this.zza = context;
        this.zzb = executor;
        this.zzc = zzcmoVar;
        this.zze = zzfhbVar;
        this.zzd = zzfioVar;
        this.zzh = zzfkcVar;
        this.zzf = zzfjwVar;
        this.zzg = zzcmoVar.zzx();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzk, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public final zzduv zze(zzfgz zzfgzVar) {
        zzduv zzduvVarZzp = this.zzc.zzp();
        zzdbf zzdbfVar = new zzdbf();
        zzdbfVar.zza(this.zza);
        zzdbfVar.zzb(((zzfiw) zzfgzVar).zza);
        zzdbfVar.zzf(this.zzf);
        zzduvVarZzp.zzd(zzdbfVar.zze());
        zzduvVarZzp.zze(new zzdhv().zzn());
        return zzduvVarZzp;
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0071  */
    @Override // com.google.android.gms.internal.ads.zzesx
    public final boolean zza(com.google.android.gms.ads.internal.client.zzm zzmVar, String str, zzesv zzesvVar, zzesw zzeswVar) throws RemoteException {
        zzfpj zzfpjVar;
        zzcbb zzcbbVar = new zzcbb(zzmVar, str);
        String str2 = zzcbbVar.zzb;
        if (str2 == null) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzf("Ad unit ID should not be null for rewarded video ad.");
            this.zzb.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfiv
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzc();
                }
            });
            return false;
        }
        ListenableFuture listenableFuture = this.zzi;
        if (listenableFuture != null && !listenableFuture.isDone()) {
            return false;
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdi)).booleanValue()) {
            com.google.android.gms.ads.internal.client.zzay.zzc();
        }
        if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
            zzfhb zzfhbVar = this.zze;
            if (zzfhbVar.zzd() != null) {
                zzfpj zzfpjVarZzd = ((zzduw) zzfhbVar.zzd()).zzd();
                zzfpjVarZzd.zzi(5);
                com.google.android.gms.ads.internal.client.zzm zzmVar2 = zzcbbVar.zza;
                zzfpjVarZzd.zzc(zzmVar2.zzp);
                zzfpjVarZzd.zzd(zzmVar2.zzm);
                zzfpjVar = zzfpjVarZzd;
            } else {
                zzfpjVar = null;
            }
        } else {
            zzfpjVar = null;
        }
        Context context = this.zza;
        com.google.android.gms.ads.internal.client.zzm zzmVar3 = zzcbbVar.zza;
        boolean z = zzmVar3.zzf;
        zzfla.zzb(context, z);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkm)).booleanValue() && z) {
            this.zzc.zzw().zzc(true);
        }
        Bundle bundleZza = zzdyb.zza(new Pair(zzdxz.PUBLIC_API_CALL.zza(), Long.valueOf(zzmVar3.zzz)), new Pair(zzdxz.DYNAMITE_ENTER.zza(), Long.valueOf(com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis())));
        zzfkc zzfkcVar = this.zzh;
        zzfkcVar.zzg(str2);
        zzfkcVar.zzc(com.google.android.gms.ads.internal.client.zzr.zzc());
        zzfkcVar.zza(zzmVar3);
        zzfkcVar.zzv(bundleZza);
        zzfkd zzfkdVarZzA = zzfkcVar.zzA();
        zzfoz zzfozVarZzo = zzfoz.zzo(context, zzfpi.zzg(zzfkdVarZzA), 5, zzmVar3);
        zzfiw zzfiwVar = new zzfiw(null);
        zzfiwVar.zza = zzfkdVarZzA;
        ListenableFuture listenableFutureZzc = this.zze.zzc(new zzfhc(zzfiwVar, null), new zzfha() { // from class: com.google.android.gms.internal.ads.zzfiu
            @Override // com.google.android.gms.internal.ads.zzfha
            public final /* synthetic */ zzdbd zza(zzfgz zzfgzVar) {
                return this.zza.zzd(zzfgzVar);
            }
        }, null);
        this.zzi = listenableFutureZzc;
        zzhav.zzr(listenableFutureZzc, new zzfit(this, zzeswVar, zzfpjVar, zzfozVarZzo, zzfiwVar), this.zzb);
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzesx
    public final boolean zzb() {
        throw null;
    }

    final /* synthetic */ void zzc() {
        this.zzd.zzdJ(zzflf.zzd(6, null, null));
    }

    final /* synthetic */ Executor zzf() {
        return this.zzb;
    }

    final /* synthetic */ zzfio zzg() {
        return this.zzd;
    }

    final /* synthetic */ zzfhb zzh() {
        return this.zze;
    }

    final /* synthetic */ zzfpm zzi() {
        return this.zzg;
    }

    final void zzj(int i) {
        this.zzh.zzj().zza(i);
    }
}
