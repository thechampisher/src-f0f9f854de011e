package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.security.spec.ECPoint;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhty {

    @Nullable
    private zzhtv zza = null;

    @Nullable
    private ECPoint zzb = null;

    @Nullable
    private Integer zzc = null;

    private zzhty() {
    }

    /* synthetic */ zzhty(byte[] bArr) {
    }

    public final zzhty zza(zzhtv zzhtvVar) {
        this.zza = zzhtvVar;
        return this;
    }

    public final zzhty zzb(ECPoint eCPoint) {
        this.zzb = eCPoint;
        return this;
    }

    public final zzhty zzc(@Nullable Integer num) {
        this.zzc = num;
        return this;
    }

    public final zzhtz zzd() throws GeneralSecurityException {
        zzhzy zzhzyVarZza;
        zzhtv zzhtvVar = this.zza;
        if (zzhtvVar == null) {
            throw new GeneralSecurityException("Cannot build without parameters");
        }
        ECPoint eCPoint = this.zzb;
        if (eCPoint == null) {
            throw new GeneralSecurityException("Cannot build without public point");
        }
        zzhkh.zza(eCPoint, zzhtvVar.zzd().zza().getCurve());
        if (this.zza.zza() && this.zzc == null) {
            throw new GeneralSecurityException("Cannot create key without ID requirement with parameters with ID requirement");
        }
        if (!this.zza.zza() && this.zzc != null) {
            throw new GeneralSecurityException("Cannot create key with ID requirement with parameters without ID requirement");
        }
        if (this.zza.zzf() == zzhtu.zzd) {
            zzhzyVarZza = zzhlw.zza;
        } else if (this.zza.zzf() == zzhtu.zzc || this.zza.zzf() == zzhtu.zzb) {
            zzhzyVarZza = zzhlw.zza(this.zzc.intValue());
        } else {
            if (this.zza.zzf() != zzhtu.zza) {
                throw new IllegalStateException("Unknown EcdsaParameters.Variant: ".concat(this.zza.zzf().toString()));
            }
            zzhzyVarZza = zzhlw.zzb(this.zzc.intValue());
        }
        return new zzhtz(this.zza, this.zzb, zzhzyVarZza, this.zzc, null);
    }
}
