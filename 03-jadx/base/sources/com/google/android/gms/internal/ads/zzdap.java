package com.google.android.gms.internal.ads;

import java.util.concurrent.Executor;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdap implements zzdbw, zzdji, zzdgy, zzdcm, zzbdv {
    private final zzdco zza;
    private final zzdep zzb;
    private final zzfjk zzc;
    private final ScheduledExecutorService zzd;
    private final Executor zze;
    private ScheduledFuture zzg;
    private final String zzi;
    private final zzhbo zzf = zzhbo.zze();
    private final AtomicBoolean zzh = new AtomicBoolean();

    zzdap(zzdco zzdcoVar, zzfjk zzfjkVar, ScheduledExecutorService scheduledExecutorService, Executor executor, String str, zzdep zzdepVar) {
        this.zza = zzdcoVar;
        this.zzc = zzfjkVar;
        this.zzd = scheduledExecutorService;
        this.zze = executor;
        this.zzi = str;
        this.zzb = zzdepVar;
    }

    private final boolean zzl() {
        return this.zzi.equals("com.google.ads.mediation.admob.AdMobAdapter");
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzd(zzcau zzcauVar, String str, String str2) {
    }

    @Override // com.google.android.gms.internal.ads.zzdgy
    public final synchronized void zzdH() {
        if (this.zzc.zze == 4) {
            this.zza.zza();
            return;
        }
        zzhbo zzhboVar = this.zzf;
        if (zzhboVar.isDone()) {
            return;
        }
        ScheduledFuture scheduledFuture = this.zzg;
        if (scheduledFuture != null) {
            scheduledFuture.cancel(true);
        }
        zzhboVar.zza((Object) true);
    }

    @Override // com.google.android.gms.internal.ads.zzdgy
    public final void zzdI() {
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzdK() {
    }

    @Override // com.google.android.gms.internal.ads.zzbdv
    public final void zzdj(zzbdu zzbduVar) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmT)).booleanValue() && zzl() && zzbduVar.zzj && this.zzh.compareAndSet(false, true) && this.zzc.zze != 3) {
            com.google.android.gms.ads.internal.util.zze.zza("Full screen 1px impression occurred");
            this.zza.zza();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzds() {
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzdt() {
        zzfjk zzfjkVar = this.zzc;
        if (zzfjkVar.zze == 3) {
            return;
        }
        int i = zzfjkVar.zzY;
        if (i == 0 || i == 1) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmT)).booleanValue() && zzl()) {
                return;
            }
            this.zza.zza();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zze() {
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzf() {
    }

    @Override // com.google.android.gms.internal.ads.zzdji
    public final void zzg() {
        zzfjk zzfjkVar = this.zzc;
        int i = zzfjkVar.zze;
        if (i == 3) {
            return;
        }
        if (i == 4) {
            this.zzb.zza();
            return;
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzch)).booleanValue() && zzfjkVar.zzY == 2) {
            int i2 = zzfjkVar.zzq;
            if (i2 == 0) {
                this.zza.zza();
            } else {
                zzhav.zzr(this.zzf, new zzdan(this), this.zze);
                this.zzg = this.zzd.schedule(new Runnable() { // from class: com.google.android.gms.internal.ads.zzdao
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        this.zza.zzi();
                    }
                }, i2, TimeUnit.MILLISECONDS);
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdji
    public final void zzh() {
    }

    final /* synthetic */ void zzi() {
        synchronized (this) {
            zzhbo zzhboVar = this.zzf;
            if (zzhboVar.isDone()) {
                return;
            }
            zzhboVar.zza((Object) true);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdcm
    public final synchronized void zzj(com.google.android.gms.ads.internal.client.zze zzeVar) {
        zzhbo zzhboVar = this.zzf;
        if (zzhboVar.isDone()) {
            return;
        }
        ScheduledFuture scheduledFuture = this.zzg;
        if (scheduledFuture != null) {
            scheduledFuture.cancel(true);
        }
        zzhboVar.zzb(new Exception());
    }

    final /* synthetic */ zzdco zzk() {
        return this.zza;
    }
}
