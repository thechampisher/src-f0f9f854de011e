package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcgu implements Runnable {
    private final zzcgg zza;
    private boolean zzb = false;

    zzcgu(zzcgg zzcggVar) {
        this.zza = zzcggVar;
    }

    private final void zzc() {
        zzfzn zzfznVar = com.google.android.gms.ads.internal.util.zzs.zza;
        zzfznVar.removeCallbacks(this);
        zzfznVar.postDelayed(this, 250L);
    }

    @Override // java.lang.Runnable
    public final void run() {
        if (this.zzb) {
            return;
        }
        this.zza.zzF();
        zzc();
    }

    public final void zza() {
        this.zzb = true;
        this.zza.zzF();
    }

    public final void zzb() {
        this.zzb = false;
        zzc();
    }
}
