package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhcx {
    private static final zzhcv zza = zzhcw.zza;
    private final zzhco zzb;
    private final zzhcq zzc;
    private final int zzd;
    private final boolean zze;
    private final boolean zzf;
    private final zzhcv zzg;
    private final int zzh;

    /* synthetic */ zzhcx(zzhco zzhcoVar, int i, int i2, boolean z, boolean z2, zzhcv zzhcvVar, byte[] bArr) {
        this.zzb = zzhcoVar;
        this.zzh = i;
        int i3 = i - 2;
        this.zzc = i3 != 1 ? i3 != 3 ? zzhcq.zzb : zzhcq.zzc : zzhcq.zza;
        this.zzd = i2;
        this.zze = z;
        this.zzf = z2;
        this.zzg = zzhcvVar;
    }

    public final zzhco zza() {
        this.zzg.zza(this);
        return this.zzb;
    }

    public final zzhcq zzb() {
        return this.zzc;
    }

    public final int zzc() {
        return this.zzd;
    }

    public final boolean zzd() {
        return this.zze;
    }

    final /* synthetic */ zzhco zzf() {
        return this.zzb;
    }

    final /* synthetic */ int zzg() {
        return this.zzd;
    }

    final /* synthetic */ boolean zzh() {
        return this.zze;
    }

    final /* synthetic */ boolean zzi() {
        return this.zzf;
    }

    final /* synthetic */ int zzj() {
        return this.zzh;
    }
}
