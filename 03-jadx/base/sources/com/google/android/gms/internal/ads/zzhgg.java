package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhgg extends zzhdv {
    private final zzhgk zza;
    private final zzhzy zzb;

    @Nullable
    private final Integer zzc;

    private zzhgg(zzhgk zzhgkVar, zzhzy zzhzyVar, @Nullable Integer num) {
        this.zza = zzhgkVar;
        this.zzb = zzhzyVar;
        this.zzc = num;
    }

    public static zzhgg zzd(zzhgk zzhgkVar, @Nullable Integer num) throws GeneralSecurityException {
        zzhzy zzhzyVarZzb;
        if (zzhgkVar.zzc() == zzhgj.zzb) {
            if (num != null) {
                throw new GeneralSecurityException("For given Variant NO_PREFIX the value of idRequirement must be null");
            }
            zzhzyVarZzb = zzhlw.zza;
        } else {
            if (zzhgkVar.zzc() != zzhgj.zza) {
                String strValueOf = String.valueOf(zzhgkVar.zzc());
                String.valueOf(strValueOf);
                throw new GeneralSecurityException("Unknown Variant: ".concat(String.valueOf(strValueOf)));
            }
            if (num == null) {
                throw new GeneralSecurityException("For given Variant TINK the value of idRequirement must be non-null");
            }
            zzhzyVarZzb = zzhlw.zzb(num.intValue());
        }
        return new zzhgg(zzhgkVar, zzhzyVarZzb, num);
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

    public final zzhgk zze() {
        return this.zza;
    }
}
