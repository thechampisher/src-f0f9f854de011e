package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzls {
    private long zza;
    private float zzb;
    private long zzc;

    public zzls() {
        this.zza = -9223372036854775807L;
        this.zzb = -3.4028235E38f;
        this.zzc = -9223372036854775807L;
    }

    /* synthetic */ zzls(zzlt zzltVar, byte[] bArr) {
        this.zza = zzltVar.zza;
        this.zzb = zzltVar.zzb;
        this.zzc = zzltVar.zzc;
    }

    public final zzls zza(long j) {
        this.zza = j;
        return this;
    }

    public final zzls zzb(float f) {
        boolean z = true;
        if (f <= 0.0f && f != -3.4028235E38f) {
            z = false;
        }
        zzgsj.zza(z);
        this.zzb = f;
        return this;
    }

    public final zzls zzc(long j) {
        boolean z = true;
        if (j < 0) {
            if (j == -9223372036854775807L) {
                j = -9223372036854775807L;
            } else {
                z = false;
            }
        }
        zzgsj.zza(z);
        this.zzc = j;
        return this;
    }

    public final zzlt zzd() {
        return new zzlt(this, null);
    }

    final /* synthetic */ long zze() {
        return this.zza;
    }

    final /* synthetic */ float zzf() {
        return this.zzb;
    }

    final /* synthetic */ long zzg() {
        return this.zzc;
    }
}
