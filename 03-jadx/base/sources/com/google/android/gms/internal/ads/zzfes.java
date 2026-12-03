package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Bundle;
import android.util.Pair;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.android.gms.common.internal.Preconditions;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Executor;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzfes implements zzesx {
    protected final zzcmo zza;
    private final Context zzb;
    private final Executor zzc;
    private final zzffj zzd;
    private final zzfhb zze;
    private final VersionInfoParcel zzf;
    private final ViewGroup zzg;
    private final zzfpm zzh;
    private final zzfkc zzi;

    @Nullable
    private ListenableFuture zzj;

    protected zzfes(Context context, Executor executor, zzcmo zzcmoVar, zzfhb zzfhbVar, zzffj zzffjVar, zzfkc zzfkcVar, VersionInfoParcel versionInfoParcel) {
        this.zzb = context;
        this.zzc = executor;
        this.zza = zzcmoVar;
        this.zze = zzfhbVar;
        this.zzd = zzffjVar;
        this.zzi = zzfkcVar;
        this.zzf = versionInfoParcel;
        this.zzg = new FrameLayout(context);
        this.zzh = zzcmoVar.zzx();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzm, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public final synchronized zzdbd zzg(zzfgz zzfgzVar) {
        zzfep zzfepVar = (zzfep) zzfgzVar;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzjt)).booleanValue()) {
            zzcun zzcunVar = new zzcun(this.zzg);
            zzdbf zzdbfVar = new zzdbf();
            zzdbfVar.zza(this.zzb);
            zzdbfVar.zzb(zzfepVar.zza);
            zzdbg zzdbgVarZze = zzdbfVar.zze();
            zzdhv zzdhvVar = new zzdhv();
            zzffj zzffjVar = this.zzd;
            Executor executor = this.zzc;
            zzdhvVar.zzd(zzffjVar, executor);
            zzdhvVar.zzg(zzffjVar, executor);
            return zzc(zzcunVar, zzdbgVarZze, zzdhvVar.zzn());
        }
        zzffj zzffjVarZzn = zzffj.zzn(this.zzd);
        zzdhv zzdhvVar2 = new zzdhv();
        Executor executor2 = this.zzc;
        zzdhvVar2.zzc(zzffjVarZzn, executor2);
        zzdhvVar2.zzi(zzffjVarZzn, executor2);
        zzdhvVar2.zzj(zzffjVarZzn, executor2);
        zzdhvVar2.zzk(zzffjVarZzn, executor2);
        zzdhvVar2.zzd(zzffjVarZzn, executor2);
        zzdhvVar2.zzg(zzffjVarZzn, executor2);
        zzdhvVar2.zzl(zzffjVarZzn);
        zzcun zzcunVar2 = new zzcun(this.zzg);
        zzdbf zzdbfVar2 = new zzdbf();
        zzdbfVar2.zza(this.zzb);
        zzdbfVar2.zzb(zzfepVar.zza);
        return zzc(zzcunVar2, zzdbfVar2.zze(), zzdhvVar2.zzn());
    }

    /* JADX WARN: Code duplicated, block: B:11:0x002c  */
    @Override // com.google.android.gms.internal.ads.zzesx
    public final synchronized boolean zza(com.google.android.gms.ads.internal.client.zzm zzmVar, String str, zzesv zzesvVar, zzesw zzeswVar) throws Throwable {
        Throwable th;
        boolean z;
        zzfpj zzfpjVar;
        zzcua zzcuaVar;
        try {
            try {
                if (!zzmVar.zzb()) {
                    if (((Boolean) zzbjt.zzd.zze()).booleanValue()) {
                        try {
                            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmB)).booleanValue()) {
                                z = true;
                            } else {
                                z = false;
                            }
                        } catch (Throwable th2) {
                            th = th2;
                        }
                    } else {
                        z = false;
                    }
                    if (this.zzf.clientJarVersion < ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmC)).intValue() || !z) {
                        Preconditions.checkMainThread("loadAd must be called on the main UI thread.");
                    }
                }
                if (str == null) {
                    int i = com.google.android.gms.ads.internal.util.zze.zza;
                    com.google.android.gms.ads.internal.util.client.zzo.zzf("Ad unit ID should not be null for app open ad.");
                    this.zzc.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfer
                        @Override // java.lang.Runnable
                        public final /* synthetic */ void run() {
                            this.zza.zze();
                        }
                    });
                    return false;
                }
                if (this.zzj != null) {
                    return false;
                }
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdi)).booleanValue()) {
                    com.google.android.gms.ads.internal.client.zzay.zzc();
                }
                if (!((Boolean) zzbjo.zzc.zze()).booleanValue() || (zzcuaVar = (zzcua) this.zze.zzd()) == null) {
                    zzfpjVar = null;
                } else {
                    zzfpj zzfpjVarZzd = zzcuaVar.zzd();
                    zzfpjVarZzd.zzi(7);
                    zzfpjVarZzd.zzc(zzmVar.zzp);
                    zzfpjVarZzd.zzd(zzmVar.zzm);
                    zzfpjVar = zzfpjVarZzd;
                }
                Context context = this.zzb;
                boolean z2 = zzmVar.zzf;
                zzfla.zzb(context, z2);
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkm)).booleanValue() && z2) {
                    this.zza.zzw().zzc(true);
                }
                Bundle bundleZza = zzdyb.zza(new Pair(zzdxz.PUBLIC_API_CALL.zza(), Long.valueOf(zzmVar.zzz)), new Pair(zzdxz.DYNAMITE_ENTER.zza(), Long.valueOf(com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis())));
                zzfkc zzfkcVar = this.zzi;
                zzfkcVar.zzg(str);
                zzfkcVar.zzc(com.google.android.gms.ads.internal.client.zzr.zzd());
                zzfkcVar.zza(zzmVar);
                zzfkcVar.zzv(bundleZza);
                zzfkd zzfkdVarZzA = zzfkcVar.zzA();
                zzfoz zzfozVarZzo = zzfoz.zzo(context, zzfpi.zzg(zzfkdVarZzA), 7, zzmVar);
                zzfep zzfepVar = new zzfep(null);
                zzfepVar.zza = zzfkdVarZzA;
                ListenableFuture listenableFutureZzc = this.zze.zzc(new zzfhc(zzfepVar, null), new zzfha() { // from class: com.google.android.gms.internal.ads.zzfeq
                    @Override // com.google.android.gms.internal.ads.zzfha
                    public final /* synthetic */ zzdbd zza(zzfgz zzfgzVar) {
                        return this.zza.zzf(zzfgzVar);
                    }
                }, null);
                this.zzj = listenableFutureZzc;
                zzhav.zzr(listenableFutureZzc, new zzfeo(this, zzeswVar, zzfpjVar, zzfozVarZzo, zzfepVar), this.zzc);
                return true;
            } catch (Throwable th3) {
                th = th3;
                th = th;
            }
        } catch (Throwable th4) {
            th = th4;
        }
        throw th;
    }

    @Override // com.google.android.gms.internal.ads.zzesx
    public final boolean zzb() {
        ListenableFuture listenableFuture = this.zzj;
        return (listenableFuture == null || listenableFuture.isDone()) ? false : true;
    }

    protected abstract zzdbd zzc(zzcun zzcunVar, zzdbg zzdbgVar, zzdhw zzdhwVar);

    public final void zzd(com.google.android.gms.ads.internal.client.zzx zzxVar) {
        this.zzi.zzp(zzxVar);
    }

    final /* synthetic */ void zze() {
        this.zzd.zzdJ(zzflf.zzd(6, null, null));
    }

    final /* synthetic */ Executor zzh() {
        return this.zzc;
    }

    final /* synthetic */ zzffj zzi() {
        return this.zzd;
    }

    final /* synthetic */ zzfhb zzj() {
        return this.zze;
    }

    final /* synthetic */ zzfpm zzk() {
        return this.zzh;
    }

    final /* synthetic */ void zzl(ListenableFuture listenableFuture) {
        this.zzj = null;
    }
}
