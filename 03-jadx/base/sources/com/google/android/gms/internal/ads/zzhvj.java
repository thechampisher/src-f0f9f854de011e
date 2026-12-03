package com.google.android.gms.internal.ads;

import com.google.android.gms.cast.MediaTrack;
import java.security.GeneralSecurityException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhvj implements zzhmp {
    private static final zzhvj zza = new zzhvj();
    private static final zzhmj zzb = zzhmj.zzd(zzhvg.zza, zzhld.class, zzhdg.class);

    zzhvj() {
    }

    public static void zzc() throws GeneralSecurityException {
        zzhls.zza().zzc(zza);
        zzhls.zza().zzb(zzb);
    }

    @Override // com.google.android.gms.internal.ads.zzhmp
    public final Class zza() {
        return zzhdg.class;
    }

    @Override // com.google.android.gms.internal.ads.zzhmp
    public final Class zzb() {
        return zzhdg.class;
    }

    @Override // com.google.android.gms.internal.ads.zzhmp
    public final /* bridge */ /* synthetic */ Object zze(zzhky zzhkyVar, zzhlg zzhlgVar, zzhmo zzhmoVar) throws GeneralSecurityException {
        zzhlh zzhlhVarZza = !zzhlgVar.zza() ? zzhlq.zza().zzb().zza(zzhkyVar, zzhlgVar, "public_key_sign", MediaTrack.ROLE_SIGN) : zzhlk.zza;
        zzhcz zzhczVar = (zzhcz) zzhkyVar;
        return new zzhvi(new zzhvh((zzhdg) zzhmoVar.zza(zzhczVar.zzc()), zzhczVar.zzc().zzc()), zzhlhVarZza);
    }
}
