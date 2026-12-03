package com.google.android.gms.internal.ads;

import java.math.BigInteger;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhwh extends zzhwp {
    private final zzhwd zza;
    private final BigInteger zzb;
    private final zzhzy zzc;

    @Nullable
    private final Integer zzd;

    /* synthetic */ zzhwh(zzhwd zzhwdVar, BigInteger bigInteger, zzhzy zzhzyVar, Integer num, byte[] bArr) {
        this.zza = zzhwdVar;
        this.zzb = bigInteger;
        this.zzc = zzhzyVar;
        this.zzd = num;
    }

    public static zzhwg zzc() {
        return new zzhwg(null);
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

    public final zzhwd zzf() {
        return this.zza;
    }
}
