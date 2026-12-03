package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhmk {
    private final Map zza;
    private final Map zzb;

    private zzhmk() {
        this.zza = new HashMap();
        this.zzb = new HashMap();
    }

    public final zzhmk zza(zzhmj zzhmjVar) throws GeneralSecurityException {
        if (zzhmjVar == null) {
            throw new NullPointerException("primitive constructor must be non-null");
        }
        zzhml zzhmlVar = new zzhml(zzhmjVar.zzb(), zzhmjVar.zzc(), null);
        Map map = this.zza;
        if (!map.containsKey(zzhmlVar)) {
            map.put(zzhmlVar, zzhmjVar);
            return this;
        }
        zzhmj zzhmjVar2 = (zzhmj) map.get(zzhmlVar);
        if (zzhmjVar2.equals(zzhmjVar) && zzhmjVar.equals(zzhmjVar2)) {
            return this;
        }
        throw new GeneralSecurityException("Attempt to register non-equal PrimitiveConstructor object for already existing object of type: ".concat(zzhmlVar.toString()));
    }

    public final zzhmk zzb(zzhmp zzhmpVar) throws GeneralSecurityException {
        Map map = this.zzb;
        Class clsZza = zzhmpVar.zza();
        if (!map.containsKey(clsZza)) {
            map.put(clsZza, zzhmpVar);
            return this;
        }
        zzhmp zzhmpVar2 = (zzhmp) map.get(clsZza);
        if (zzhmpVar2.equals(zzhmpVar) && zzhmpVar.equals(zzhmpVar2)) {
            return this;
        }
        throw new GeneralSecurityException("Attempt to register non-equal PrimitiveWrapper object or input class object for already existing object of type".concat(clsZza.toString()));
    }

    public final zzhmn zzc() {
        return new zzhmn(this, null);
    }

    final /* synthetic */ Map zzd() {
        return this.zza;
    }

    final /* synthetic */ Map zze() {
        return this.zzb;
    }

    /* synthetic */ zzhmk(zzhmn zzhmnVar, byte[] bArr) {
        this.zza = new HashMap(zzhmnVar.zzd());
        this.zzb = new HashMap(zzhmnVar.zze());
    }

    /* synthetic */ zzhmk(byte[] bArr) {
        this.zza = new HashMap();
        this.zzb = new HashMap();
    }
}
