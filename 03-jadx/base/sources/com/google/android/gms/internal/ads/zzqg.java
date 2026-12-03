package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzqg {
    private boolean zza;
    private boolean zzb;
    private boolean zzc;

    public final zzqg zza(boolean z) {
        this.zza = z;
        return this;
    }

    public final zzqg zzb(boolean z) {
        this.zzb = z;
        return this;
    }

    public final zzqg zzc(boolean z) {
        this.zzc = z;
        return this;
    }

    public final zzqh zzd() {
        if (this.zza || !(this.zzb || this.zzc)) {
            return new zzqh(this, null);
        }
        throw new IllegalStateException("Secondary offload attribute fields are true but primary isFormatSupported is false");
    }

    final /* synthetic */ boolean zze() {
        return this.zza;
    }

    final /* synthetic */ boolean zzf() {
        return this.zzb;
    }

    final /* synthetic */ boolean zzg() {
        return this.zzc;
    }
}
