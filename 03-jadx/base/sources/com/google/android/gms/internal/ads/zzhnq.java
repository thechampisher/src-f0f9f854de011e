package com.google.android.gms.internal.ads;

import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhnq extends zzhob {
    private final zzhnz zza;
    private final zziaa zzb;
    private final zzhzy zzc;

    @Nullable
    private final Integer zzd;

    /* synthetic */ zzhnq(zzhnz zzhnzVar, zziaa zziaaVar, zzhzy zzhzyVar, Integer num, byte[] bArr) {
        this.zza = zzhnzVar;
        this.zzb = zziaaVar;
        this.zzc = zzhzyVar;
        this.zzd = num;
    }

    public static zzhnp zzc() {
        return new zzhnp(null);
    }

    @Override // com.google.android.gms.internal.ads.zzhob, com.google.android.gms.internal.ads.zzhco
    public final /* synthetic */ zzhde zza() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzhco
    @Nullable
    public final Integer zzb() {
        return this.zzd;
    }

    public final zziaa zzd() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzhob
    public final zzhzy zze() {
        return this.zzc;
    }

    public final zzhnz zzf() {
        return this.zza;
    }
}
