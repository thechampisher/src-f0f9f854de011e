package com.google.android.gms.internal.ads;

import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzheu extends zzhdv {
    private final zzhfb zza;
    private final zziaa zzb;
    private final zzhzy zzc;

    @Nullable
    private final Integer zzd;

    /* synthetic */ zzheu(zzhfb zzhfbVar, zziaa zziaaVar, zzhzy zzhzyVar, Integer num, byte[] bArr) {
        this.zza = zzhfbVar;
        this.zzb = zziaaVar;
        this.zzc = zzhzyVar;
        this.zzd = num;
    }

    public static zzhet zzd() {
        return new zzhet(null);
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

    public final zzhfb zzf() {
        return this.zza;
    }
}
