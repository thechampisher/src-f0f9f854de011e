package com.google.android.gms.internal.ads;

import android.os.Handler;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzrj {
    private final Handler zza;
    private final zzrk zzb;

    public zzrj(Handler handler, zzrk zzrkVar) {
        if (zzrkVar == null) {
            handler = null;
        }
        this.zza = handler;
        this.zzb = zzrkVar;
    }

    final /* synthetic */ void zzA(int i) {
        String str = zzfk.zza;
        this.zzb.zzx(i);
    }

    final /* synthetic */ void zzB(zzis zzisVar) {
        String str = zzfk.zza;
        this.zzb.zzy(zzisVar);
    }

    public final void zza(final zziu zziuVar) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzri
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzo(zziuVar);
                }
            });
        }
    }

    public final void zzb(final String str, final long j, final long j2) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzqv
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzp(str, j, j2);
                }
            });
        }
    }

    public final void zzc(final zzv zzvVar, final zziv zzivVar) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzqz
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzq(zzvVar, zzivVar);
                }
            });
        }
    }

    public final void zzd(final long j) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzra
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzr(j);
                }
            });
        }
    }

    public final void zze(final int i, final long j, final long j2) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzrb
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzs(i, j, j2);
                }
            });
        }
    }

    public final void zzf(final String str) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzrc
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzt(str);
                }
            });
        }
    }

    public final void zzg(final zziu zziuVar) {
        zziuVar.zza();
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzrd
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzu(zziuVar);
                }
            });
        }
    }

    public final void zzh(final boolean z) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzre
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzv(z);
                }
            });
        }
    }

    public final void zzi(final Exception exc) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzrf
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzw(exc);
                }
            });
        }
    }

    public final void zzj(final Exception exc) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzrg
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzx(exc);
                }
            });
        }
    }

    public final void zzk(final zzrl zzrlVar) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzrh
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzy(zzrlVar);
                }
            });
        }
    }

    public final void zzl(final zzrl zzrlVar) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzqw
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzz(zzrlVar);
                }
            });
        }
    }

    public final void zzm(final int i) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzqx
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzA(i);
                }
            });
        }
    }

    public final void zzn(final zzis zzisVar) {
        Handler handler = this.zza;
        if (handler != null) {
            handler.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzqy
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzB(zzisVar);
                }
            });
        }
    }

    final /* synthetic */ void zzo(zziu zziuVar) {
        String str = zzfk.zza;
        this.zzb.zzl(zziuVar);
    }

    final /* synthetic */ void zzp(String str, long j, long j2) {
        String str2 = zzfk.zza;
        this.zzb.zzm(str, j, j2);
    }

    final /* synthetic */ void zzq(zzv zzvVar, zziv zzivVar) {
        String str = zzfk.zza;
        this.zzb.zzn(zzvVar, zzivVar);
    }

    final /* synthetic */ void zzr(long j) {
        String str = zzfk.zza;
        this.zzb.zzo(j);
    }

    final /* synthetic */ void zzs(int i, long j, long j2) {
        String str = zzfk.zza;
        this.zzb.zzp(i, j, j2);
    }

    final /* synthetic */ void zzt(String str) {
        String str2 = zzfk.zza;
        this.zzb.zzq(str);
    }

    final /* synthetic */ void zzu(zziu zziuVar) {
        zziuVar.zza();
        String str = zzfk.zza;
        this.zzb.zzr(zziuVar);
    }

    final /* synthetic */ void zzv(boolean z) {
        String str = zzfk.zza;
        this.zzb.zzs(z);
    }

    final /* synthetic */ void zzw(Exception exc) {
        String str = zzfk.zza;
        this.zzb.zzt(exc);
    }

    final /* synthetic */ void zzx(Exception exc) {
        String str = zzfk.zza;
        this.zzb.zzu(exc);
    }

    final /* synthetic */ void zzy(zzrl zzrlVar) {
        String str = zzfk.zza;
        this.zzb.zzv(zzrlVar);
    }

    final /* synthetic */ void zzz(zzrl zzrlVar) {
        String str = zzfk.zza;
        this.zzb.zzw(zzrlVar);
    }
}
