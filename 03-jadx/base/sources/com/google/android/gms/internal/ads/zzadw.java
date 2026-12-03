package com.google.android.gms.internal.ads;

import android.os.Handler;
import android.os.SystemClock;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzadw {
    private final Handler zza;
    private final zzadx zzb;

    public zzadw(Handler handler, zzadx zzadxVar) {
        if (zzadxVar != null) {
            handler.getClass();
        } else {
            handler = null;
        }
        this.zza = handler;
        this.zzb = zzadxVar;
    }

    public final void zza(final zziu zziuVar) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzadv
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzl(zziuVar);
                }
            });
        }
    }

    public final void zzb(final String str, final long j, final long j2) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzadl
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzm(str, j, j2);
                }
            });
        }
    }

    public final void zzc(final zzv zzvVar, final zziv zzivVar) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzadm
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzn(zzvVar, zzivVar);
                }
            });
        }
    }

    public final void zzd(final int i, final long j) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzadn
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzo(i, j);
                }
            });
        }
    }

    public final void zze(final long j, final int i) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzado
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzp(j, i);
                }
            });
        }
    }

    public final void zzf(final zzbv zzbvVar) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzadp
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzq(zzbvVar);
                }
            });
        }
    }

    public final void zzg(final Object obj) {
        Handler handler = this.zza;
        if (handler != null) {
            final long jElapsedRealtime = SystemClock.elapsedRealtime();
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzadq
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzr(obj, jElapsedRealtime);
                }
            });
        }
    }

    public final void zzh(final String str) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzadr
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzs(str);
                }
            });
        }
    }

    public final void zzi(final zziu zziuVar) {
        zziuVar.zza();
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzads
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzt(zziuVar);
                }
            });
        }
    }

    public final void zzj(final Exception exc) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzadt
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzu(exc);
                }
            });
        }
    }

    public final void zzk(final zzis zzisVar) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzadu
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzv(zzisVar);
                }
            });
        }
    }

    final /* synthetic */ void zzl(zziu zziuVar) {
        String str = zzfk.zza;
        this.zzb.zzb(zziuVar);
    }

    final /* synthetic */ void zzm(String str, long j, long j2) {
        String str2 = zzfk.zza;
        this.zzb.zzc(str, j, j2);
    }

    final /* synthetic */ void zzn(zzv zzvVar, zziv zzivVar) {
        String str = zzfk.zza;
        this.zzb.zzd(zzvVar, zzivVar);
    }

    final /* synthetic */ void zzo(int i, long j) {
        String str = zzfk.zza;
        this.zzb.zze(i, j);
    }

    final /* synthetic */ void zzp(long j, int i) {
        String str = zzfk.zza;
        this.zzb.zzj(j, i);
    }

    final /* synthetic */ void zzq(zzbv zzbvVar) {
        String str = zzfk.zza;
        this.zzb.zzf(zzbvVar);
    }

    final /* synthetic */ void zzr(Object obj, long j) {
        String str = zzfk.zza;
        this.zzb.zzg(obj, j);
    }

    final /* synthetic */ void zzs(String str) {
        String str2 = zzfk.zza;
        this.zzb.zzh(str);
    }

    final /* synthetic */ void zzt(zziu zziuVar) {
        zziuVar.zza();
        String str = zzfk.zza;
        this.zzb.zzi(zziuVar);
    }

    final /* synthetic */ void zzu(Exception exc) {
        String str = zzfk.zza;
        this.zzb.zzk(exc);
    }

    final /* synthetic */ void zzv(zzis zzisVar) {
        String str = zzfk.zza;
        this.zzb.zzz(zzisVar);
    }
}
