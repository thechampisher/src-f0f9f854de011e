package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhle extends zzhde {
    private final zzhmr zza;

    public zzhle(zzhmr zzhmrVar) {
        this.zza = zzhmrVar;
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof zzhle)) {
            return false;
        }
        zzhmr zzhmrVar = ((zzhle) obj).zza;
        zzhmr zzhmrVar2 = this.zza;
        return zzhmrVar2.zzc().zzc().equals(zzhmrVar.zzc().zzc()) && zzhmrVar2.zzc().zza().equals(zzhmrVar.zzc().zza()) && zzhmrVar2.zzc().zzb().equals(zzhmrVar.zzc().zzb());
    }

    public final int hashCode() {
        zzhmr zzhmrVar = this.zza;
        return Objects.hash(zzhmrVar.zzc(), zzhmrVar.zzf());
    }

    public final String toString() {
        String str;
        zzhmr zzhmrVar = this.zza;
        String strZza = zzhmrVar.zzc().zza();
        int iOrdinal = zzhmrVar.zzc().zzc().ordinal();
        if (iOrdinal == 1) {
            str = "TINK";
        } else if (iOrdinal == 2) {
            str = "LEGACY";
        } else if (iOrdinal != 3) {
            str = iOrdinal != 4 ? "UNKNOWN" : "CRUNCHY";
        } else {
            str = "RAW";
        }
        return String.format("(typeUrl=%s, outputPrefixType=%s)", strZza, str);
    }

    @Override // com.google.android.gms.internal.ads.zzhde
    public final boolean zza() {
        return this.zza.zzc().zzc() != zzhsn.RAW;
    }

    public final zzhmr zzb() {
        return this.zza;
    }
}
