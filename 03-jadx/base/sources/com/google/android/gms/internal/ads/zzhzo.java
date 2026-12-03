package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.Arrays;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhzo implements zzhdd {
    private static final byte[] zza = {0};
    private final zzhpe zzb;
    private final int zzc;
    private final byte[] zzd;
    private final byte[] zze;

    private zzhzo(zzhne zzhneVar) throws GeneralSecurityException {
        this.zzb = zzhzl.zzb(zzhpc.zzc(zzhpd.zzb(zzhneVar.zzf().zzc()), zzhneVar.zzd()));
        this.zzc = zzhneVar.zzf().zzd();
        this.zzd = zzhneVar.zze().zzc();
        if (zzhneVar.zzf().zzf().equals(zzhnk.zzc)) {
            this.zze = Arrays.copyOf(zza, 1);
        } else {
            this.zze = new byte[0];
        }
    }

    public static zzhdd zza(zzhne zzhneVar) throws GeneralSecurityException {
        return new zzhzo(zzhneVar);
    }

    public static zzhdd zzb(zzhnq zzhnqVar) throws GeneralSecurityException {
        return new zzhzo(zzhnqVar);
    }

    public final byte[] zzc(byte[] bArr) throws GeneralSecurityException {
        byte[] bArr2 = this.zze;
        return bArr2.length > 0 ? zzhyk.zza(this.zzd, this.zzb.zza(zzhyk.zza(bArr, bArr2), this.zzc)) : zzhyk.zza(this.zzd, this.zzb.zza(bArr, this.zzc));
    }

    private zzhzo(zzhnq zzhnqVar) throws GeneralSecurityException {
        String strValueOf = String.valueOf(zzhnqVar.zzf().zzg());
        String.valueOf(strValueOf);
        String strValueOf2 = String.valueOf(strValueOf);
        this.zzb = new zzhzn("HMAC".concat(strValueOf2), new SecretKeySpec(zzhnqVar.zzd().zzc(zzhcm.zza()), "HMAC"));
        this.zzc = zzhnqVar.zzf().zzd();
        this.zzd = zzhnqVar.zze().zzc();
        if (zzhnqVar.zzf().zzf().equals(zzhny.zzc)) {
            this.zze = Arrays.copyOf(zza, 1);
        } else {
            this.zze = new byte[0];
        }
    }

    public zzhzo(zzhpe zzhpeVar, int i) throws GeneralSecurityException {
        this.zzb = zzhpeVar;
        this.zzc = i;
        this.zzd = new byte[0];
        this.zze = new byte[0];
        zzhpeVar.zza(new byte[0], i);
    }
}
