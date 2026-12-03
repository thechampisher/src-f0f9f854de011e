package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.Arrays;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhug extends zzhwo {
    private final zzhum zza;
    private final zziaa zzb;

    private zzhug(zzhum zzhumVar, zziaa zziaaVar) {
        this.zza = zzhumVar;
        this.zzb = zziaaVar;
    }

    public static zzhug zzc(zzhum zzhumVar, zziaa zziaaVar) throws GeneralSecurityException {
        if (zziaaVar.zzd() == 32) {
            if (Arrays.equals(zzhumVar.zzd().zzc(), zzhkd.zza(zzhkd.zzb(zziaaVar.zzc(zzhcm.zza()))))) {
                return new zzhug(zzhumVar, zziaaVar);
            }
            throw new GeneralSecurityException("Ed25519 keys mismatch");
        }
        int iZzd = zziaaVar.zzd();
        StringBuilder sb = new StringBuilder(String.valueOf(iZzd).length() + 65);
        sb.append("Ed25519 key must be constructed with key of length 32 bytes, not ");
        sb.append(iZzd);
        throw new GeneralSecurityException(sb.toString());
    }

    @Override // com.google.android.gms.internal.ads.zzhwo, com.google.android.gms.internal.ads.zzhco
    public final /* synthetic */ zzhde zza() {
        return this.zza.zzf();
    }

    public final zzhuf zzd() {
        return this.zza.zzf();
    }

    public final zzhum zze() {
        return this.zza;
    }

    public final zziaa zzf() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzhwo
    public final /* synthetic */ zzhwp zzg() {
        return this.zza;
    }
}
