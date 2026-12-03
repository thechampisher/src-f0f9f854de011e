package com.google.android.gms.internal.ads;

import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhfd extends zzhdv {
    private final zzhfk zza;
    private final zziaa zzb;
    private final zzhzy zzc;

    @Nullable
    private final Integer zzd;

    /* synthetic */ zzhfd(zzhfk zzhfkVar, zziaa zziaaVar, zzhzy zzhzyVar, Integer num, byte[] bArr) {
        this.zza = zzhfkVar;
        this.zzb = zziaaVar;
        this.zzc = zzhzyVar;
        this.zzd = num;
    }

    public static zzhfc zzd() {
        return new zzhfc(null);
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

    public final zzhfk zzf() {
        return this.zza;
    }
}
