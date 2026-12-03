package com.google.android.gms.internal.ads;

import java.security.spec.ECPoint;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhtz extends zzhwp {
    private final zzhtv zza;
    private final ECPoint zzb;
    private final zzhzy zzc;

    @Nullable
    private final Integer zzd;

    /* synthetic */ zzhtz(zzhtv zzhtvVar, ECPoint eCPoint, zzhzy zzhzyVar, Integer num, byte[] bArr) {
        this.zza = zzhtvVar;
        this.zzb = eCPoint;
        this.zzc = zzhzyVar;
        this.zzd = num;
    }

    public static zzhty zzc() {
        return new zzhty(null);
    }

    @Override // com.google.android.gms.internal.ads.zzhwp, com.google.android.gms.internal.ads.zzhco
    public final /* synthetic */ zzhde zza() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzhco
    @Nullable
    public final Integer zzb() {
        return this.zzd;
    }

    public final ECPoint zzd() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzhwp
    public final zzhzy zze() {
        return this.zzc;
    }

    public final zzhtv zzf() {
        return this.zza;
    }
}
