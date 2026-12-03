package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Bundle;
import android.os.RemoteException;
import android.util.Pair;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.FrameLayout;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.Objects;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzffx implements zzesx {
    private final Context zza;
    private final Executor zzb;
    private final zzcmo zzc;
    private final zzesh zzd;
    private final zzesl zze;
    private final ViewGroup zzf;
    private zzbiq zzg;
    private final zzdex zzh;
    private final zzfpm zzi;
    private final zzdhc zzj;
    private final zzfkc zzk;
    private ListenableFuture zzl;
    private boolean zzm;
    private com.google.android.gms.ads.internal.client.zze zzn;
    private zzesw zzo;

    public zzffx(Context context, Executor executor, com.google.android.gms.ads.internal.client.zzr zzrVar, zzcmo zzcmoVar, zzesh zzeshVar, zzesl zzeslVar, zzfkc zzfkcVar, zzdhc zzdhcVar) {
        this.zza = context;
        this.zzb = executor;
        this.zzc = zzcmoVar;
        this.zzd = zzeshVar;
        this.zze = zzeslVar;
        this.zzk = zzfkcVar;
        this.zzh = zzcmoVar.zzd();
        this.zzi = zzcmoVar.zzx();
        this.zzf = new FrameLayout(context);
        this.zzj = zzdhcVar;
        zzfkcVar.zzc(zzrVar);
        this.zzm = true;
        this.zzn = null;
        this.zzo = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzt, reason: merged with bridge method [inline-methods] */
    public final void zzn() {
        this.zzl = null;
        final com.google.android.gms.ads.internal.client.zze zzeVar = this.zzn;
        this.zzn = null;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzjs)).booleanValue() && zzeVar != null) {
            this.zzb.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzffu
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzm(zzeVar);
                }
            });
        }
        zzesw zzeswVar = this.zzo;
        if (zzeswVar != null) {
            zzeswVar.zza();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzesx
    public final boolean zza(com.google.android.gms.ads.internal.client.zzm zzmVar, String str, zzesv zzesvVar, zzesw zzeswVar) throws RemoteException {
        zzcvv zzcvvVarZza;
        if (str == null) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzf("Ad unit ID should not be null for banner ad.");
            this.zzb.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzffv
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzl();
                }
            });
            return false;
        }
        if (!zzb()) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdi)).booleanValue()) {
                com.google.android.gms.ads.internal.client.zzay.zzc();
            }
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkm)).booleanValue() && zzmVar.zzf) {
                this.zzc.zzw().zzc(true);
            }
            Bundle bundleZza = zzdyb.zza(new Pair(zzdxz.PUBLIC_API_CALL.zza(), Long.valueOf(zzmVar.zzz)), new Pair(zzdxz.DYNAMITE_ENTER.zza(), Long.valueOf(com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis())));
            zzfkc zzfkcVar = this.zzk;
            zzfkcVar.zzg(str);
            zzfkcVar.zza(zzmVar);
            zzfkcVar.zzv(bundleZza);
            Context context = this.zza;
            zzfkd zzfkdVarZzA = zzfkcVar.zzA();
            zzfoz zzfozVarZzo = zzfoz.zzo(context, zzfpi.zzg(zzfkdVarZzA), 3, zzmVar);
            zzfpj zzfpjVarZze = null;
            if (!((Boolean) zzbkb.zze.zze()).booleanValue() || !zzfkcVar.zzf().zzk) {
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzjs)).booleanValue()) {
                    zzcvu zzcvuVarZzi = this.zzc.zzi();
                    zzdbf zzdbfVar = new zzdbf();
                    zzdbfVar.zza(context);
                    zzdbfVar.zzb(zzfkdVarZzA);
                    zzcvuVarZzi.zzl(zzdbfVar.zze());
                    zzdhv zzdhvVar = new zzdhv();
                    zzesh zzeshVar = this.zzd;
                    Executor executor = this.zzb;
                    zzdhvVar.zzm(zzeshVar, executor);
                    zzdhvVar.zze(zzeshVar, executor);
                    zzcvuVarZzi.zzm(zzdhvVar.zzn());
                    zzcvuVarZzi.zzk(new zzeqn(this.zzg));
                    zzcvuVarZzi.zzd(new zzdnc(zzdpi.zza, null));
                    zzcvuVarZzi.zzg(new zzcwq(this.zzh, this.zzj));
                    zzcvuVarZzi.zze(new zzcun(this.zzf));
                    zzcvvVarZza = zzcvuVarZzi.zzh();
                } else {
                    zzcvu zzcvuVarZzi2 = this.zzc.zzi();
                    zzdbf zzdbfVar2 = new zzdbf();
                    zzdbfVar2.zza(context);
                    zzdbfVar2.zzb(zzfkdVarZzA);
                    zzcvuVarZzi2.zzl(zzdbfVar2.zze());
                    zzdhv zzdhvVar2 = new zzdhv();
                    zzesh zzeshVar2 = this.zzd;
                    Executor executor2 = this.zzb;
                    zzdhvVar2.zzm(zzeshVar2, executor2);
                    zzdhvVar2.zzf(zzeshVar2, executor2);
                    zzdhvVar2.zzf(this.zze, executor2);
                    zzdhvVar2.zzg(zzeshVar2, executor2);
                    zzdhvVar2.zzh(zzeshVar2, executor2);
                    zzdhvVar2.zza(zzeshVar2, executor2);
                    zzdhvVar2.zzb(zzeshVar2, executor2);
                    zzdhvVar2.zzc(zzeshVar2, executor2);
                    zzdhvVar2.zze(zzeshVar2, executor2);
                    zzdhvVar2.zzk(zzeshVar2, executor2);
                    zzcvuVarZzi2.zzm(zzdhvVar2.zzn());
                    zzcvuVarZzi2.zzk(new zzeqn(this.zzg));
                    zzcvuVarZzi2.zzd(new zzdnc(zzdpi.zza, null));
                    zzcvuVarZzi2.zzg(new zzcwq(this.zzh, this.zzj));
                    zzcvuVarZzi2.zze(new zzcun(this.zzf));
                    zzcvvVarZza = zzcvuVarZzi2.zzh();
                }
                if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
                    zzfpjVarZze = zzcvvVarZza.zze();
                    zzfpjVarZze.zzi(3);
                    zzfpjVarZze.zzc(zzmVar.zzp);
                    zzfpjVarZze.zzd(zzmVar.zzm);
                }
                this.zzo = zzeswVar;
                zzcyc zzcycVarZzc = zzcvvVarZza.zzc();
                ListenableFuture listenableFutureZzc = zzcycVarZzc.zzc(zzcycVarZzc.zzb());
                this.zzl = listenableFutureZzc;
                zzhav.zzr(listenableFutureZzc, new zzfft(this, zzfpjVarZze, zzfozVarZzo, zzcvvVarZza), this.zzb);
                return true;
            }
            zzesh zzeshVar3 = this.zzd;
            if (zzeshVar3 != null) {
                zzeshVar3.zzdJ(zzflf.zzd(7, null, null));
            }
        } else if (!this.zzk.zzB()) {
            this.zzm = true;
        }
        return false;
    }

    @Override // com.google.android.gms.internal.ads.zzesx
    public final boolean zzb() {
        ListenableFuture listenableFuture = this.zzl;
        return (listenableFuture == null || listenableFuture.isDone()) ? false : true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void zzc() {
        synchronized (this) {
            ListenableFuture listenableFuture = this.zzl;
            if (listenableFuture != null && listenableFuture.isDone()) {
                try {
                    zzcuq zzcuqVar = (zzcuq) this.zzl.get();
                    this.zzl = null;
                    ViewGroup viewGroup = this.zzf;
                    viewGroup.removeAllViews();
                    zzcuqVar.zza();
                    ViewParent parent = zzcuqVar.zza().getParent();
                    if (parent instanceof ViewGroup) {
                        String strZze = zzcuqVar.zzn() != null ? zzcuqVar.zzn().zze() : "";
                        StringBuilder sb = new StringBuilder(String.valueOf(strZze).length() + 78);
                        sb.append("Banner view provided from ");
                        sb.append(strZze);
                        sb.append(" already has a parent view. Removing its old parent.");
                        String string = sb.toString();
                        int i = com.google.android.gms.ads.internal.util.zze.zza;
                        com.google.android.gms.ads.internal.util.client.zzo.zzi(string);
                        ((ViewGroup) parent).removeView(zzcuqVar.zza());
                    }
                    zzbhm zzbhmVar = zzbhv.zzjs;
                    if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
                        zzdfm zzdfmVarZzq = zzcuqVar.zzq();
                        zzdfmVarZzq.zza(this.zzd);
                        zzdfmVarZzq.zzb(this.zze);
                    }
                    viewGroup.addView(zzcuqVar.zza());
                    zzesw zzeswVar = this.zzo;
                    if (zzeswVar != null) {
                        zzeswVar.zzb(zzcuqVar);
                    }
                    if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
                        Executor executor = this.zzb;
                        final zzesh zzeshVar = this.zzd;
                        Objects.requireNonNull(zzeshVar);
                        executor.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzffw
                            @Override // java.lang.Runnable
                            public final /* synthetic */ void run() {
                                zzeshVar.zzg();
                            }
                        });
                    }
                    if (zzcuqVar.zzh() >= 0) {
                        this.zzm = false;
                        zzdex zzdexVar = this.zzh;
                        zzdexVar.zzd(zzcuqVar.zzh());
                        zzdexVar.zze(zzcuqVar.zzg());
                    } else {
                        this.zzm = true;
                        this.zzh.zzd(zzcuqVar.zzg());
                    }
                } catch (InterruptedException | ExecutionException e) {
                    zzn();
                    com.google.android.gms.ads.internal.util.zze.zzb("Error occurred while refreshing the ad. Making a new ad request.", e);
                    this.zzm = true;
                    this.zzh.zzc();
                }
            } else if (this.zzl != null) {
                com.google.android.gms.ads.internal.util.zze.zza("Show timer went off but there is an ongoing ad request.");
                this.zzm = true;
            } else {
                com.google.android.gms.ads.internal.util.zze.zza("No ad request was in progress or an ad was cached when show timer went off. Hence requesting a new ad.");
                this.zzm = true;
                this.zzh.zzc();
            }
        }
    }

    public final ViewGroup zzd() {
        return this.zzf;
    }

    public final void zze(zzbiq zzbiqVar) {
        this.zzg = zzbiqVar;
    }

    public final void zzf(com.google.android.gms.ads.internal.client.zzbe zzbeVar) {
        this.zze.zza(zzbeVar);
    }

    public final zzfkc zzg() {
        return this.zzk;
    }

    public final boolean zzh() {
        Object parent = this.zzf.getParent();
        if (!(parent instanceof View)) {
            return false;
        }
        View view = (View) parent;
        com.google.android.gms.ads.internal.zzt.zzc();
        return com.google.android.gms.ads.internal.util.zzs.zzab(view, view.getContext());
    }

    public final void zzi(zzdes zzdesVar) {
        this.zzh.zzq(zzdesVar, this.zzb);
    }

    public final void zzj() {
        this.zzh.zzd(this.zzj.zzc());
    }

    public final void zzk() {
        this.zzh.zze(this.zzj.zzd());
    }

    final /* synthetic */ void zzl() {
        this.zzd.zzdJ(zzflf.zzd(6, null, null));
    }

    final /* synthetic */ void zzm(com.google.android.gms.ads.internal.client.zze zzeVar) {
        this.zzd.zzdJ(zzeVar);
    }

    final /* synthetic */ zzdex zzo() {
        return this.zzh;
    }

    final /* synthetic */ zzfpm zzp() {
        return this.zzi;
    }

    final /* synthetic */ zzdhc zzq() {
        return this.zzj;
    }

    final /* synthetic */ boolean zzr() {
        return this.zzm;
    }

    final /* synthetic */ void zzs(com.google.android.gms.ads.internal.client.zze zzeVar) {
        this.zzn = zzeVar;
    }
}
