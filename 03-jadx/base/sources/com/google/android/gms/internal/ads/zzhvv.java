package com.google.android.gms.internal.ads;

import java.math.BigInteger;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhvv extends zzhwp {
    private final zzhvr zza;
    private final BigInteger zzb;
    private final zzhzy zzc;

    @Nullable
    private final Integer zzd;

    /* synthetic */ zzhvv(zzhvr zzhvrVar, BigInteger bigInteger, zzhzy zzhzyVar, Integer num, byte[] bArr) {
        this.zza = zzhvrVar;
        this.zzb = bigInteger;
        this.zzc = zzhzyVar;
        this.zzd = num;
    }

    public static zzhvu zzc() {
        return new zzhvu(null);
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

    public final BigInteger zzd() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzhwp
    public final zzhzy zze() {
        return this.zzc;
    }

    public final zzhvr zzf() {
        return this.zza;
    }
}
