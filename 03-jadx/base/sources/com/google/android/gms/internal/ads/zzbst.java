package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbst extends zzcfi {
    private final Object zza = new Object();
    private final zzbsy zzb;
    private boolean zzc;

    public zzbst(zzbsy zzbsyVar) {
        this.zzb = zzbsyVar;
    }

    public final void zza() {
        com.google.android.gms.ads.internal.util.zze.zza("release: Trying to acquire lock");
        synchronized (this.zza) {
            com.google.android.gms.ads.internal.util.zze.zza("release: Lock acquired");
            if (this.zzc) {
                com.google.android.gms.ads.internal.util.zze.zza("release: Lock already released");
                return;
            }
            this.zzc = true;
            zze(new zzbsq(this), new zzcfe());
            zze(new zzbsr(this), new zzbss(this));
            com.google.android.gms.ads.internal.util.zze.zza("release: Lock released");
        }
    }

    final /* synthetic */ zzbsy zzb() {
        return this.zzb;
    }
}
