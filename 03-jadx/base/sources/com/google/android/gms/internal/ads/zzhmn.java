package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhmn {
    private final Map zza;
    private final Map zzb;

    /* synthetic */ zzhmn(zzhmk zzhmkVar, byte[] bArr) {
        this.zza = new HashMap(zzhmkVar.zzd());
        this.zzb = new HashMap(zzhmkVar.zze());
    }

    public static zzhmk zza() {
        return new zzhmk(null);
    }

    private final Object zzg(zzhco zzhcoVar, Class cls) throws GeneralSecurityException {
        zzhml zzhmlVar = new zzhml(zzhcoVar.getClass(), cls, null);
        Map map = this.zza;
        if (map.containsKey(zzhmlVar)) {
            return ((zzhmj) map.get(zzhmlVar)).zza(zzhcoVar);
        }
        String string = zzhmlVar.toString();
        StringBuilder sb = new StringBuilder(string.length() + 102);
        sb.append("No PrimitiveConstructor for ");
        sb.append(string);
        sb.append(" available, see https://developers.google.com/tink/faq/registration_errors");
        throw new GeneralSecurityException(sb.toString());
    }

    public final Object zzb(zzhco zzhcoVar, Class cls) throws GeneralSecurityException {
        return zzg(zzhcoVar, cls);
    }

    public final Object zzc(zzhky zzhkyVar, zzhlg zzhlgVar, Class cls) throws GeneralSecurityException {
        Map map = this.zzb;
        if (!map.containsKey(cls)) {
            throw new GeneralSecurityException("No wrapper found for ".concat(cls.toString()));
        }
        final zzhmp zzhmpVar = (zzhmp) map.get(cls);
        return zzhmpVar.zze(zzhkyVar, zzhlgVar, new zzhmo() { // from class: com.google.android.gms.internal.ads.zzhmm
            @Override // com.google.android.gms.internal.ads.zzhmo
            public final /* synthetic */ Object zza(zzhcx zzhcxVar) {
                return this.zza.zzf(zzhmpVar, zzhcxVar);
            }
        });
    }

    final /* synthetic */ Map zzd() {
        return this.zza;
    }

    final /* synthetic */ Map zze() {
        return this.zzb;
    }

    final /* synthetic */ Object zzf(zzhmp zzhmpVar, zzhcx zzhcxVar) {
        return zzg(zzhcxVar.zza(), zzhmpVar.zzb());
    }
}
