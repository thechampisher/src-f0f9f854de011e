package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhha extends zzhdv {
    private final zzhhf zza;
    private final zziaa zzb;
    private final zzhzy zzc;

    @Nullable
    private final Integer zzd;

    private zzhha(zzhhf zzhhfVar, zziaa zziaaVar, zzhzy zzhzyVar, @Nullable Integer num) {
        this.zza = zzhhfVar;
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

    public final zzhhf zzf() {
        return this.zza;
    }

    public static zzhha zzd(zzhhf zzhhfVar, zziaa zziaaVar, @Nullable Integer num) throws GeneralSecurityException {
        zzhzy zzhzyVarZzb;
        zzhhe zzhheVarZzc = zzhhfVar.zzc();
        zzhhe zzhheVar = zzhhe.zzb;
        if (zzhheVarZzc != zzhheVar && num == null) {
            String string = zzhhfVar.zzc().toString();
            StringBuilder sb = new StringBuilder(string.length() + 62);
            sb.append("For given Variant ");
            sb.append(string);
            sb.append(" the value of idRequirement must be non-null");
            throw new GeneralSecurityException(sb.toString());
        }
        if (zzhhfVar.zzc() == zzhheVar && num != null) {
            throw new GeneralSecurityException("For given Variant NO_PREFIX the value of idRequirement must be null");
        }
        if (zziaaVar.zzd() != 32) {
            int iZzd = zziaaVar.zzd();
            StringBuilder sb2 = new StringBuilder(String.valueOf(iZzd).length() + 68);
            sb2.append("XAesGcmKey key must be constructed with key of length 32 bytes, not ");
            sb2.append(iZzd);
            throw new GeneralSecurityException(sb2.toString());
        }
        if (zzhhfVar.zzc() == zzhheVar) {
            zzhzyVarZzb = zzhlw.zza;
        } else {
            if (zzhhfVar.zzc() != zzhhe.zza) {
                throw new IllegalStateException("Unknown Variant: ".concat(zzhhfVar.zzc().toString()));
            }
            zzhzyVarZzb = zzhlw.zzb(num.intValue());
        }
        return new zzhha(zzhhfVar, zziaaVar, zzhzyVarZzb, num);
    }
}
