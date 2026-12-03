package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.HashMap;
import java.util.Map;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhlm {
    public static final /* synthetic */ int zza = 0;
    private static final zzhkq zzc = zzhll.zza;
    private static final zzhlm zzd = zzd();
    private final Map zzb = new HashMap();

    public static zzhlm zza() {
        return zzd;
    }

    private static zzhlm zzd() {
        zzhlm zzhlmVar = new zzhlm();
        try {
            zzhlmVar.zzb(zzc, zzhle.class);
            return zzhlmVar;
        } catch (GeneralSecurityException e) {
            throw new IllegalStateException("unexpected error.", e);
        }
    }

    private final synchronized zzhco zze(zzhde zzhdeVar, @Nullable Integer num) throws GeneralSecurityException {
        zzhkq zzhkqVar;
        zzhkqVar = (zzhkq) this.zzb.get(zzhdeVar.getClass());
        if (zzhkqVar == null) {
            String string = zzhdeVar.toString();
            StringBuilder sb = new StringBuilder(string.length() + 86);
            sb.append("Cannot create a new key for parameters ");
            sb.append(string);
            sb.append(": no key creator for this class was registered.");
            throw new GeneralSecurityException(sb.toString());
        }
        return zzhkqVar.zza(zzhdeVar, num);
    }

    public final synchronized void zzb(zzhkq zzhkqVar, Class cls) throws GeneralSecurityException {
        Map map = this.zzb;
        zzhkq zzhkqVar2 = (zzhkq) map.get(cls);
        if (zzhkqVar2 != null && !zzhkqVar2.equals(zzhkqVar)) {
            String string = cls.toString();
            StringBuilder sb = new StringBuilder(string.length() + 60);
            sb.append("Different key creator for parameters class ");
            sb.append(string);
            sb.append(" already inserted");
            throw new GeneralSecurityException(sb.toString());
        }
        map.put(cls, zzhkqVar);
    }

    public final zzhco zzc(zzhde zzhdeVar, @Nullable Integer num) throws GeneralSecurityException {
        return zze(zzhdeVar, num);
    }
}
