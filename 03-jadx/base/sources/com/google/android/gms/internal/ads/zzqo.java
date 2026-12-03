package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzqo {
    private boolean zza;
    private boolean zzb;
    private boolean zzc;
    private int zzd = 0;

    public final zzqo zza(boolean z) {
        this.zza = z;
        return this;
    }

    public final zzqo zzb(boolean z) {
        this.zzb = z;
        return this;
    }

    public final zzqo zzc(boolean z) {
        this.zzc = z;
        return this;
    }

    public final zzqo zzd(int i) {
        this.zzd = i;
        return this;
    }

    public final zzqp zze() {
        if (this.zza || !(this.zzb || this.zzc)) {
            return new zzqp(this, null);
        }
        throw new IllegalStateException("Secondary offload attribute fields are true but primary isFormatSupportedForOffload is false");
    }

    final /* synthetic */ boolean zzf() {
        return this.zza;
    }

    final /* synthetic */ boolean zzg() {
        return this.zzb;
    }

    final /* synthetic */ boolean zzh() {
        return this.zzc;
    }

    final /* synthetic */ int zzi() {
        return this.zzd;
    }
}
