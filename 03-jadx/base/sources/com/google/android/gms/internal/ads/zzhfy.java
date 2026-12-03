package com.google.android.gms.internal.ads;

import java.nio.ByteBuffer;
import java.security.GeneralSecurityException;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhfy extends zzhdv {
    private final zzhga zza;
    private final zzhzy zzb;

    @Nullable
    private final Integer zzc;

    private zzhfy(zzhga zzhgaVar, zzhzy zzhzyVar, @Nullable Integer num) {
        this.zza = zzhgaVar;
        this.zzb = zzhzyVar;
        this.zzc = num;
    }

    public static zzhfy zzd(zzhga zzhgaVar, @Nullable Integer num) throws GeneralSecurityException {
        zzhzy zzhzyVarZza;
        if (zzhgaVar.zzd() == zzhfz.zza) {
            if (num == null) {
                throw new GeneralSecurityException("For given Variant TINK the value of idRequirement must be non-null");
            }
            zzhzyVarZza = zzhzy.zza(ByteBuffer.allocate(5).put((byte) 1).putInt(num.intValue()).array());
        } else {
            if (zzhgaVar.zzd() != zzhfz.zzb) {
                throw new GeneralSecurityException("Unknown Variant: ".concat(zzhgaVar.zzd().toString()));
            }
            if (num != null) {
                throw new GeneralSecurityException("For given Variant NO_PREFIX the value of idRequirement must be null");
            }
            zzhzyVarZza = zzhzy.zza(new byte[0]);
        }
        return new zzhfy(zzhgaVar, zzhzyVarZza, num);
    }

    @Override // com.google.android.gms.internal.ads.zzhdv, com.google.android.gms.internal.ads.zzhco
    public final /* synthetic */ zzhde zza() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzhco
    public final Integer zzb() {
        return this.zzc;
    }

    @Override // com.google.android.gms.internal.ads.zzhdv
    public final zzhzy zzc() {
        return this.zzb;
    }

    public final zzhga zze() {
        return this.zza;
    }
}
