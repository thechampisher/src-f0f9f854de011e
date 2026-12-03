package com.google.android.gms.internal.ads;

import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhem extends zzhdv {
    private final zzhes zza;
    private final zziaa zzb;
    private final zzhzy zzc;

    @Nullable
    private final Integer zzd;

    /* synthetic */ zzhem(zzhes zzhesVar, zziaa zziaaVar, zzhzy zzhzyVar, Integer num, byte[] bArr) {
        this.zza = zzhesVar;
        this.zzb = zziaaVar;
        this.zzc = zzhzyVar;
        this.zzd = num;
    }

    public static zzhel zzd() {
        return new zzhel(null);
    }

    @Override // com.google.android.gms.internal.ads.zzhdv, com.google.android.gms.internal.ads.zzhco
    public final /* synthetic */ zzhde zza() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzhco
    @Nullable
    public final Integer zzb() {
        return this.zzd;
    }

    @Override // com.google.android.gms.internal.ads.zzhdv
    public final zzhzy zzc() {
        return this.zzc;
    }

    public final zziaa zze() {
        return this.zzb;
    }

    public final zzhes zzf() {
        return this.zza;
    }
}
