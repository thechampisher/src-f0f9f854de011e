package com.google.android.gms.internal.ads;

import com.google.android.gms.ads.AdFormat;
import com.google.android.gms.common.util.Clock;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfrq {
    private final com.google.android.gms.ads.internal.util.zzg zzc;
    private ScheduledFuture zze;
    private final ScheduledExecutorService zzf;
    private final zzfsg zzg;
    private final Clock zzh;
    private final AtomicBoolean zzd = new AtomicBoolean(false);
    final Map zza = new LinkedHashMap();
    final AtomicBoolean zzb = new AtomicBoolean(false);

    public zzfrq(com.google.android.gms.ads.internal.util.zzg zzgVar, ScheduledExecutorService scheduledExecutorService, zzfsg zzfsgVar, Clock clock) {
        this.zzc = zzgVar;
        this.zzf = scheduledExecutorService;
        this.zzg = zzfsgVar;
        this.zzh = clock;
    }

    private final boolean zzA(zzftc zzftcVar) {
        if (this.zzd.get() || zzftcVar.zzp() != 0 || !zzftcVar.zzq()) {
            return false;
        }
        zzftcVar.zze();
        return true;
    }

    private final int zzq() {
        int iZzR = this.zzc.zzR();
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzO)).booleanValue() && iZzR > 0) {
            return iZzR;
        }
        return ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzY)).intValue();
    }

    private static String zzr(String str, AdFormat adFormat) {
        return String.format("%s:%s", str, adFormat);
    }

    private final void zzs(final zzftc zzftcVar) {
        if (zzftcVar.zzp() > 0 || zzftcVar.zzt()) {
            this.zzf.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfrh
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzi(zzftcVar);
                }
            });
        }
        this.zzd.set(true);
        synchronized (this) {
            ScheduledFuture scheduledFuture = this.zze;
            if (scheduledFuture != null) {
                scheduledFuture.cancel(false);
            }
            this.zze = null;
        }
        this.zzb.set(true);
    }

    private final boolean zzt(zzftc zzftcVar) {
        boolean z;
        AdFormat adFormatZzo = zzftcVar.zzo();
        if (adFormatZzo == null) {
            return true;
        }
        Map map = this.zza;
        synchronized (map) {
            z = !map.containsKey(zzr(zzftcVar.zzn(), adFormatZzo));
        }
        return z;
    }

    private final boolean zzu() {
        zzgvm zzgvmVarZzq;
        Map map = this.zza;
        synchronized (map) {
            zzgvmVarZzq = zzgvm.zzq(map.values());
        }
        int size = zzgvmVarZzq.size();
        for (int i = 0; i < size; i++) {
            zzftc zzftcVar = (zzftc) zzgvmVarZzq.get(i);
            if (zzftcVar.zzp() == 0 && zzftcVar.zzq()) {
                return true;
            }
        }
        return false;
    }

    private final void zzv(long j) {
        if (this.zzb.compareAndSet(false, true)) {
            synchronized (this) {
                try {
                    if (j > 0) {
                        this.zze = this.zzf.schedule(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfrk
                            @Override // java.lang.Runnable
                            public final /* synthetic */ void run() {
                                this.zza.zzl();
                            }
                        }, j, TimeUnit.MILLISECONDS);
                    } else {
                        this.zzf.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfrj
                            @Override // java.lang.Runnable
                            public final /* synthetic */ void run() {
                                this.zza.zzk();
                            }
                        });
                    }
                } catch (Throwable th) {
                    throw th;
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzw, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
    public final void zzn() {
        zzftc zzftcVar;
        zzgvm zzgvmVarZzq;
        if (this.zzd.get()) {
            return;
        }
        synchronized (this) {
            zzftcVar = null;
            this.zze = null;
        }
        int iZzq = zzq();
        if (zzg() < iZzq || zzu()) {
            Map map = this.zza;
            synchronized (map) {
                zzgvmVarZzq = zzgvm.zzq(map.values());
            }
            int size = zzgvmVarZzq.size();
            double d = Double.MAX_VALUE;
            for (int i = 0; i < size; i++) {
                zzftc zzftcVar2 = (zzftc) zzgvmVarZzq.get(i);
                if (zzftcVar2.zzq()) {
                    double dZzp = ((double) zzftcVar2.zzp()) / ((double) zzftcVar2.zze.zzd);
                    if (dZzp < d) {
                        d = dZzp;
                    }
                    if (dZzp < d) {
                        zzftcVar = zzftcVar2;
                    }
                }
            }
            if (zzftcVar != null) {
                zzftcVar.zze();
                if (zzftcVar.zzp() > 0) {
                    this.zzg.zzq(this.zzh.currentTimeMillis(), zzftcVar.zzn(), zzftcVar.zze.zza, zzftcVar.zzo(), zzftcVar.zze.zzd, zzftcVar.zzp(), zzg(), iZzq);
                }
            }
            if (zzg() >= iZzq) {
                zzy();
            }
            if (zzg() < iZzq || zzu()) {
                if (zzu()) {
                    this.zzf.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfrl
                        @Override // java.lang.Runnable
                        public final /* synthetic */ void run() {
                            this.zza.zzm();
                        }
                    });
                    return;
                }
                synchronized (this) {
                    this.zze = this.zzf.schedule(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfrm
                        @Override // java.lang.Runnable
                        public final /* synthetic */ void run() {
                            this.zza.zzn();
                        }
                    }, ((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzaa)).longValue(), TimeUnit.MILLISECONDS);
                }
                return;
            }
        } else {
            zzy();
        }
        this.zzb.set(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzx, reason: merged with bridge method [inline-methods] */
    public final void zzh() {
        this.zzd.set(false);
        zzn();
    }

    private final void zzy() {
        int size;
        Map map = this.zza;
        synchronized (map) {
            size = map.size();
        }
        this.zzg.zzs(this.zzh.currentTimeMillis(), zzq(), size);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzz, reason: merged with bridge method [inline-methods] */
    public final void zzj(zzftc zzftcVar, int i) {
        this.zzg.zzr(this.zzh.currentTimeMillis(), zzftcVar.zzn(), zzftcVar.zze.zza, zzftcVar.zzo(), zzftcVar.zze.zzd, zzftcVar.zzp(), i, zzg(), zzq());
    }

    public final void zza(zzftc zzftcVar) {
        int i = 1;
        if (zzftcVar.zzp() <= 0 && !zzftcVar.zzt()) {
            i = 0;
        }
        zzd(zzftcVar, i);
    }

    public final void zzb(zzftc zzftcVar) {
        if (zzt(zzftcVar)) {
            return;
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzU)).booleanValue()) {
            zzs(zzftcVar);
            return;
        }
        long jZzz = zzftcVar.zzz();
        if (jZzz <= 0) {
            zza(zzftcVar);
            return;
        }
        zzs(zzftcVar);
        synchronized (this) {
            this.zze = this.zzf.schedule(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfrp
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzh();
                }
            }, jZzz, TimeUnit.MILLISECONDS);
        }
    }

    public final void zzc() {
        zzh();
    }

    public final void zzd(final zzftc zzftcVar, final int i) {
        if (zzt(zzftcVar)) {
            return;
        }
        if (i > 0) {
            this.zzf.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfri
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzj(zzftcVar, i);
                }
            });
        }
        if (!zzA(zzftcVar)) {
            zzv(0L);
        } else {
            zzv(((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzZ)).longValue());
        }
    }

    public final void zze(String str, AdFormat adFormat, final zzftc zzftcVar) {
        Map map = this.zza;
        String strZzr = zzr(str, adFormat);
        synchronized (map) {
            if (map.containsKey(strZzr)) {
                return;
            }
            map.put(strZzr, zzftcVar);
            this.zzf.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfrn
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzo(zzftcVar);
                }
            });
        }
    }

    public final void zzf(final zzftc zzftcVar) {
        AdFormat adFormatZzo = zzftcVar.zzo();
        if (adFormatZzo == null) {
            return;
        }
        String strZzr = zzr(zzftcVar.zzn(), adFormatZzo);
        Map map = this.zza;
        synchronized (map) {
            if (map.containsKey(strZzr)) {
                map.remove(strZzr);
                final int iZzu = zzftcVar.zzu();
                this.zzf.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfro
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        this.zza.zzp(iZzu, zzftcVar);
                    }
                });
            }
        }
    }

    final int zzg() {
        zzgvm zzgvmVarZzq;
        Map map = this.zza;
        synchronized (map) {
            zzgvmVarZzq = zzgvm.zzq(map.values());
        }
        int size = zzgvmVarZzq.size();
        int iZzu = 0;
        for (int i = 0; i < size; i++) {
            iZzu += ((zzftc) zzgvmVarZzq.get(i)).zzu();
        }
        return iZzu;
    }

    final /* synthetic */ void zzi(zzftc zzftcVar) {
        zzj(zzftcVar, 1);
    }

    final /* synthetic */ void zzo(zzftc zzftcVar) {
        zzA(zzftcVar);
        zzv(((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzZ)).longValue());
    }

    final /* synthetic */ void zzp(int i, zzftc zzftcVar) {
        if (i > 0) {
            zzj(zzftcVar, i);
        }
        zzv(0L);
    }
}
