package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhmq implements zzhmv {
    private final String zza;
    private final zzhzy zzb;
    private final zzibz zzc;
    private final zzhrq zzd;
    private final zzhsn zze;

    @Nullable
    private final Integer zzf;

    private zzhmq(String str, zzhzy zzhzyVar, zzibz zzibzVar, zzhrq zzhrqVar, zzhsn zzhsnVar, @Nullable Integer num) {
        this.zza = str;
        this.zzb = zzhzyVar;
        this.zzc = zzibzVar;
        this.zzd = zzhrqVar;
        this.zze = zzhsnVar;
        this.zzf = num;
    }

    public static zzhmq zza(String str, zzibz zzibzVar, zzhrq zzhrqVar, zzhsn zzhsnVar, @Nullable Integer num) throws GeneralSecurityException {
        if (zzhsnVar == zzhsn.RAW) {
            if (num != null) {
                throw new GeneralSecurityException("Keys with output prefix type raw should not have an id requirement.");
            }
        } else if (num == null) {
            throw new GeneralSecurityException("Keys with output prefix type different from raw should have an id requirement.");
        }
        return new zzhmq(str, zzhnc.zzb(str), zzibzVar, zzhrqVar, zzhsnVar, num);
    }

    public final zzibz zzb() {
        return this.zzc;
    }

    public final zzhrq zzc() {
        return this.zzd;
    }

    public final zzhsn zzd() {
        return this.zze;
    }

    @Nullable
    public final Integer zze() {
        return this.zzf;
    }

    @Override // com.google.android.gms.internal.ads.zzhmv
    public final zzhzy zzf() {
        return this.zzb;
    }

    public final String zzg() {
        return this.zza;
    }
}
