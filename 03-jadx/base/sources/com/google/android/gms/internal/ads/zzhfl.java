package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhfl extends zzhdv {
    private final zzhfq zza;
    private final zziaa zzb;
    private final zzhzy zzc;

    @Nullable
    private final Integer zzd;

    private zzhfl(zzhfq zzhfqVar, zziaa zziaaVar, zzhzy zzhzyVar, @Nullable Integer num) {
        this.zza = zzhfqVar;
        this.zzb = zziaaVar;
        this.zzc = zzhzyVar;
        this.zzd = num;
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

    public final zzhfq zzf() {
        return this.zza;
    }

    public static zzhfl zzd(zzhfp zzhfpVar, zziaa zziaaVar, @Nullable Integer num) throws GeneralSecurityException {
        zzhzy zzhzyVarZzb;
        zzhfp zzhfpVar2 = zzhfp.zzc;
        if (zzhfpVar != zzhfpVar2 && num == null) {
            String string = zzhfpVar.toString();
            StringBuilder sb = new StringBuilder(string.length() + 62);
            sb.append("For given Variant ");
            sb.append(string);
            sb.append(" the value of idRequirement must be non-null");
            throw new GeneralSecurityException(sb.toString());
        }
        if (zzhfpVar == zzhfpVar2 && num != null) {
            throw new GeneralSecurityException("For given Variant NO_PREFIX the value of idRequirement must be null");
        }
        if (zziaaVar.zzd() != 32) {
            int iZzd = zziaaVar.zzd();
            StringBuilder sb2 = new StringBuilder(String.valueOf(iZzd).length() + 74);
            sb2.append("ChaCha20Poly1305 key must be constructed with key of length 32 bytes, not ");
            sb2.append(iZzd);
            throw new GeneralSecurityException(sb2.toString());
        }
        zzhfq zzhfqVarZzb = zzhfq.zzb(zzhfpVar);
        if (zzhfqVarZzb.zzc() == zzhfpVar2) {
            zzhzyVarZzb = zzhlw.zza;
        } else if (zzhfqVarZzb.zzc() == zzhfp.zzb) {
            zzhzyVarZzb = zzhlw.zza(num.intValue());
        } else {
            if (zzhfqVarZzb.zzc() != zzhfp.zza) {
                throw new IllegalStateException("Unknown Variant: ".concat(zzhfqVarZzb.zzc().toString()));
            }
            zzhzyVarZzb = zzhlw.zzb(num.intValue());
        }
        return new zzhfl(zzhfqVarZzb, zziaaVar, zzhzyVarZzb, num);
    }
}
