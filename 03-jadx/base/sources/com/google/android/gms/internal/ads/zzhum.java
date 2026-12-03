package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhum extends zzhwp {
    private final zzhuf zza;
    private final zzhzy zzb;
    private final zzhzy zzc;

    @Nullable
    private final Integer zzd;

    private zzhum(zzhuf zzhufVar, zzhzy zzhzyVar, zzhzy zzhzyVar2, @Nullable Integer num) {
        this.zza = zzhufVar;
        this.zzb = zzhzyVar;
        this.zzc = zzhzyVar2;
        this.zzd = num;
    }

    public static zzhum zzc(zzhue zzhueVar, zzhzy zzhzyVar, @Nullable Integer num) throws GeneralSecurityException {
        zzhzy zzhzyVarZza;
        zzhuf zzhufVarZzb = zzhuf.zzb(zzhueVar);
        zzhue zzhueVar2 = zzhue.zzd;
        if (!zzhueVar.equals(zzhueVar2) && num == null) {
            String string = zzhueVar.toString();
            StringBuilder sb = new StringBuilder(string.length() + 62);
            sb.append("For given Variant ");
            sb.append(string);
            sb.append(" the value of idRequirement must be non-null");
            throw new GeneralSecurityException(sb.toString());
        }
        if (zzhueVar.equals(zzhueVar2) && num != null) {
            throw new GeneralSecurityException("For given Variant NO_PREFIX the value of idRequirement must be null");
        }
        if (zzhzyVar.zzd() != 32) {
            int iZzd = zzhzyVar.zzd();
            StringBuilder sb2 = new StringBuilder(String.valueOf(iZzd).length() + 65);
            sb2.append("Ed25519 key must be constructed with key of length 32 bytes, not ");
            sb2.append(iZzd);
            throw new GeneralSecurityException(sb2.toString());
        }
        if (zzhufVarZzb.zzc() == zzhueVar2) {
            zzhzyVarZza = zzhlw.zza;
        } else if (zzhufVarZzb.zzc() == zzhue.zzb || zzhufVarZzb.zzc() == zzhue.zzc) {
            zzhzyVarZza = zzhlw.zza(num.intValue());
        } else {
            if (zzhufVarZzb.zzc() != zzhue.zza) {
                throw new IllegalStateException("Unknown Variant: ".concat(zzhufVarZzb.zzc().toString()));
            }
            zzhzyVarZza = zzhlw.zzb(num.intValue());
        }
        return new zzhum(zzhufVarZzb, zzhzyVar, zzhzyVarZza, num);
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

    public final zzhzy zzd() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzhwp
    public final zzhzy zze() {
        return this.zzc;
    }

    public final zzhuf zzf() {
        return this.zza;
    }
}
