package com.google.android.gms.internal.ads;

import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhne extends zzhob {
    private final zzhnl zza;
    private final zziaa zzb;
    private final zzhzy zzc;

    @Nullable
    private final Integer zzd;

    /* synthetic */ zzhne(zzhnl zzhnlVar, zziaa zziaaVar, zzhzy zzhzyVar, Integer num, byte[] bArr) {
        this.zza = zzhnlVar;
        this.zzb = zziaaVar;
        this.zzc = zzhzyVar;
        this.zzd = num;
    }

    public static zzhnd zzc() {
        return new zzhnd(null);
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

    public final zzhnl zzf() {
        return this.zza;
    }
}
