package com.google.android.gms.internal.ads;

import android.content.Context;
import android.net.Uri;
import android.view.View;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.concurrent.Executor;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzcta implements zzdbw, zzddk, zzdcq, com.google.android.gms.ads.internal.client.zza, zzdcm, zzdju, zzder {
    private final Context zza;
    private final Executor zzb;
    private final Executor zzc;
    private final ScheduledExecutorService zzd;
    private final zzfjv zze;
    private final zzfjk zzf;
    private final zzfrb zzg;
    private final zzfkq zzh;
    private final zzazz zzi;
    private final zzbjc zzj;
    private final WeakReference zzk;
    private final WeakReference zzl;
    private final zzdaz zzm;
    private final zzdel zzn;
    private final zzdas zzo;
    private final Set zzp;
    private boolean zzq;
    private final AtomicBoolean zzr = new AtomicBoolean();
    private zzcej zzs = null;

    zzcta(Context context, Executor executor, Executor executor2, ScheduledExecutorService scheduledExecutorService, zzfjv zzfjvVar, zzfjk zzfjkVar, zzfrb zzfrbVar, zzfkq zzfkqVar, View view, zzcjz zzcjzVar, zzazz zzazzVar, zzbjc zzbjcVar, zzbje zzbjeVar, zzfpj zzfpjVar, zzdaz zzdazVar, zzdel zzdelVar, zzdas zzdasVar, Set set) {
        this.zza = context;
        this.zzb = executor;
        this.zzc = executor2;
        this.zzd = scheduledExecutorService;
        this.zze = zzfjvVar;
        this.zzf = zzfjkVar;
        this.zzg = zzfrbVar;
        this.zzh = zzfkqVar;
        this.zzi = zzazzVar;
        this.zzk = new WeakReference(view);
        this.zzl = new WeakReference(zzcjzVar);
        this.zzj = zzbjcVar;
        this.zzm = zzdazVar;
        this.zzn = zzdelVar;
        this.zzo = zzdasVar;
        this.zzp = set;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzA, reason: merged with bridge method [inline-methods] */
    public final List zzp() {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmM)).booleanValue()) {
            com.google.android.gms.ads.internal.zzt.zzc();
            Context context = this.zza;
            if (com.google.android.gms.ads.internal.util.zzs.zzE(context)) {
                com.google.android.gms.ads.internal.zzt.zzc();
                Integer numZzu = com.google.android.gms.ads.internal.util.zzs.zzu(context);
                if (numZzu != null) {
                    int iMin = Math.min(numZzu.intValue(), 20);
                    Integer numValueOf = Integer.valueOf(iMin);
                    ArrayList arrayList = new ArrayList();
                    Iterator it = this.zzf.zzd.iterator();
                    while (it.hasNext()) {
                        Uri.Builder builderBuildUpon = Uri.parse((String) it.next()).buildUpon();
                        numValueOf.getClass();
                        arrayList.add(builderBuildUpon.appendQueryParameter("dspct", Integer.toString(iMin)).toString());
                    }
                    return arrayList;
                }
            }
        }
        return this.zzf.zzd;
    }

    private final void zzy(final int i, final int i2) {
        View view;
        if (i <= 0 || !((view = (View) this.zzk.get()) == null || view.getHeight() == 0 || view.getWidth() == 0)) {
            zzo();
        } else {
            this.zzd.schedule(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcsw
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzm(i, i2);
                }
            }, i2, TimeUnit.MILLISECONDS);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzz, reason: merged with bridge method [inline-methods] */
    public final void zzo() {
        String strZzj;
        int i;
        zzfjk zzfjkVar = this.zzf;
        List list = zzfjkVar.zzd;
        if (list == null || list.isEmpty()) {
            return;
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpi)).booleanValue() && this.zzs == null) {
            this.zzs = com.google.android.gms.ads.internal.zzt.zzh().zzr().zzm(this.zzp, this.zze.zza.zza.zzg);
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzet)).booleanValue()) {
            strZzj = this.zzi.zzb().zzj(this.zza, (View) this.zzk.get(), null);
        } else {
            strZzj = null;
        }
        if ((((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbe)).booleanValue() && this.zze.zzb.zzb.zzh) || !((Boolean) zzbju.zzh.zze()).booleanValue()) {
            this.zzh.zza(this.zzg.zzb(this.zze, zzfjkVar, false, strZzj, null, zzp(), this.zzo, this.zzs), this.zzn);
            return;
        }
        if (((Boolean) zzbju.zzg.zze()).booleanValue() && ((i = zzfjkVar.zzb) == 1 || i == 2 || i == 5)) {
        }
        zzhav.zzr((zzhan) zzhav.zzi(zzhan.zzw(zzhav.zza(null)), ((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbH)).longValue(), TimeUnit.MILLISECONDS, this.zzd), new zzcsu(this, strZzj), this.zzb);
    }

    @Override // com.google.android.gms.ads.internal.client.zza
    public final void onAdClicked() {
        if (!(((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzbe)).booleanValue() && this.zze.zzb.zzb.zzh) && ((Boolean) zzbju.zzd.zze()).booleanValue()) {
            zzhav.zzr((zzhan) zzhav.zzg(zzhan.zzw(this.zzj.zzb()), Throwable.class, zzcsz.zza, zzcew.zzh), new zzcst(this), this.zzb);
            return;
        }
        zzfkq zzfkqVar = this.zzh;
        zzfrb zzfrbVar = this.zzg;
        zzfjv zzfjvVar = this.zze;
        zzfjk zzfjkVar = this.zzf;
        zzfkqVar.zzb(zzfrbVar.zza(zzfjvVar, zzfjkVar, zzfjkVar.zzc), true == com.google.android.gms.ads.internal.zzt.zzh().zzs(this.zza) ? 2 : 1);
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzd(zzcau zzcauVar, String str, String str2) {
        zzfrb zzfrbVar = this.zzg;
        zzfkq zzfkqVar = this.zzh;
        zzfjk zzfjkVar = this.zzf;
        zzfkqVar.zza(zzfrbVar.zzc(zzfjkVar, zzfjkVar.zzh, zzcauVar), null);
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzdK() {
    }

    @Override // com.google.android.gms.internal.ads.zzdcq
    public final void zzdr() {
        if (this.zzr.compareAndSet(false, true)) {
            int iIntValue = ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeC)).intValue();
            if (iIntValue > 0) {
                zzy(iIntValue, ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeD)).intValue());
                return;
            }
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeB)).booleanValue()) {
                this.zzc.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcsv
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        this.zza.zzl();
                    }
                });
            } else {
                zzo();
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzds() {
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzdt() {
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zze() {
        zzfrb zzfrbVar = this.zzg;
        zzfjv zzfjvVar = this.zze;
        zzfkq zzfkqVar = this.zzh;
        zzfjk zzfjkVar = this.zzf;
        zzfkqVar.zza(zzfrbVar.zza(zzfjvVar, zzfjkVar, zzfjkVar.zzg), null);
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzf() {
        zzfrb zzfrbVar = this.zzg;
        zzfjv zzfjvVar = this.zze;
        zzfkq zzfkqVar = this.zzh;
        zzfjk zzfjkVar = this.zzf;
        zzfkqVar.zza(zzfrbVar.zza(zzfjvVar, zzfjkVar, zzfjkVar.zzi), null);
    }

    @Override // com.google.android.gms.internal.ads.zzddk
    public final synchronized void zzg() {
        zzdaz zzdazVar;
        if (this.zzq) {
            ArrayList arrayList = new ArrayList(zzp());
            zzfjk zzfjkVar = this.zzf;
            arrayList.addAll(zzfjkVar.zzf);
            this.zzh.zza(this.zzg.zzb(this.zze, zzfjkVar, true, null, null, arrayList, null, null), null);
        } else {
            zzfkq zzfkqVar = this.zzh;
            zzfrb zzfrbVar = this.zzg;
            zzfjv zzfjvVar = this.zze;
            zzfjk zzfjkVar2 = this.zzf;
            zzfkqVar.zza(zzfrbVar.zza(zzfjvVar, zzfjkVar2, zzfjkVar2.zzm), null);
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzey)).booleanValue() && (zzdazVar = this.zzm) != null) {
                List list = zzdazVar.zzb().zzm;
                String strZzg = zzdazVar.zzc().zzg();
                ArrayList arrayList2 = new ArrayList();
                Iterator it = list.iterator();
                while (it.hasNext()) {
                    arrayList2.add(zzfrb.zzd((String) it.next(), "@gw_adnetstatus@", strZzg));
                }
                long jZzh = zzdazVar.zzc().zzh();
                ArrayList arrayList3 = new ArrayList();
                Iterator it2 = arrayList2.iterator();
                while (it2.hasNext()) {
                    arrayList3.add(zzfrb.zzd((String) it2.next(), "@gw_ttr@", Long.toString(jZzh, 10)));
                }
                zzfkqVar.zza(zzfrbVar.zza(zzdazVar.zza(), zzdazVar.zzb(), arrayList3), null);
            }
            zzfkqVar.zza(zzfrbVar.zza(zzfjvVar, zzfjkVar2, zzfjkVar2.zzf), null);
        }
        this.zzq = true;
    }

    @Override // com.google.android.gms.internal.ads.zzdju
    public final void zzi() {
        zzfrb zzfrbVar = this.zzg;
        zzfjv zzfjvVar = this.zze;
        zzfkq zzfkqVar = this.zzh;
        zzfjk zzfjkVar = this.zzf;
        zzfkqVar.zza(zzfrbVar.zza(zzfjvVar, zzfjkVar, zzfjkVar.zzau), null);
    }

    @Override // com.google.android.gms.internal.ads.zzdcm
    public final void zzj(com.google.android.gms.ads.internal.client.zze zzeVar) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcg)).booleanValue()) {
            int i = zzeVar.zza;
            zzfjk zzfjkVar = this.zzf;
            ArrayList arrayList = new ArrayList();
            for (String str : zzfjkVar.zzo) {
                StringBuilder sb = new StringBuilder(String.valueOf(i).length() + 2);
                sb.append("2.");
                sb.append(i);
                arrayList.add(zzfrb.zzd(str, "@gw_mpe@", sb.toString()));
            }
            this.zzh.zza(this.zzg.zza(this.zze, zzfjkVar, arrayList), null);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzder
    public final void zzk() {
        zzfjk zzfjkVar = this.zzf;
        if (zzfjkVar.zze == 4) {
            this.zzh.zza(this.zzg.zza(this.zze, zzfjkVar, zzfjkVar.zzaA), null);
        }
    }

    final /* synthetic */ void zzl() {
        this.zzb.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcsy
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzo();
            }
        });
    }

    final /* synthetic */ void zzm(final int i, final int i2) {
        this.zzb.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcsx
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzn(i, i2);
            }
        });
    }

    final /* synthetic */ void zzn(int i, int i2) {
        zzy(i - 1, i2);
    }

    final /* synthetic */ Context zzq() {
        return this.zza;
    }

    final /* synthetic */ zzfjv zzr() {
        return this.zze;
    }

    final /* synthetic */ zzfjk zzs() {
        return this.zzf;
    }

    final /* synthetic */ zzfrb zzt() {
        return this.zzg;
    }

    final /* synthetic */ zzfkq zzu() {
        return this.zzh;
    }

    final /* synthetic */ zzdel zzv() {
        return this.zzn;
    }

    final /* synthetic */ zzdas zzw() {
        return this.zzo;
    }

    final /* synthetic */ zzcej zzx() {
        return this.zzs;
    }
}
