package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;
import java.util.logging.Level;
import java.util.logging.Logger;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhkr {
    private static final Logger zza = Logger.getLogger(zzhkr.class.getName());
    private static final zzhkr zzd = new zzhkr();
    private final ConcurrentMap zzb = new ConcurrentHashMap();
    private final ConcurrentMap zzc = new ConcurrentHashMap();

    public static zzhkr zza() {
        return zzd;
    }

    private final synchronized zzhcp zzg(String str) throws GeneralSecurityException {
        ConcurrentMap concurrentMap;
        concurrentMap = this.zzb;
        if (!concurrentMap.containsKey(str)) {
            StringBuilder sb = new StringBuilder(String.valueOf(str).length() + 98);
            sb.append("No key manager found for key type ");
            sb.append(str);
            sb.append(", see https://developers.google.com/tink/faq/registration_errors");
            throw new GeneralSecurityException(sb.toString());
        }
        return (zzhcp) concurrentMap.get(str);
    }

    private final synchronized void zzh(zzhcp zzhcpVar, boolean z, boolean z2) throws GeneralSecurityException {
        String strZzb = zzhcpVar.zzb();
        if (z2) {
            ConcurrentMap concurrentMap = this.zzc;
            if (concurrentMap.containsKey(strZzb) && !((Boolean) concurrentMap.get(strZzb)).booleanValue()) {
                throw new GeneralSecurityException("New keys are already disallowed for key type ".concat(strZzb));
            }
        }
        ConcurrentMap concurrentMap2 = this.zzb;
        zzhcp zzhcpVar2 = (zzhcp) concurrentMap2.get(strZzb);
        if (zzhcpVar2 != null && !zzhcpVar2.getClass().equals(zzhcpVar.getClass())) {
            zza.logp(Level.WARNING, "com.google.crypto.tink.internal.KeyManagerRegistry", "insertKeyManager", "Attempted overwrite of a registered key manager for key type ".concat(strZzb));
            throw new GeneralSecurityException(String.format("typeUrl (%s) is already registered with %s, cannot be re-registered with %s", strZzb, zzhcpVar2.getClass().getName(), zzhcpVar.getClass().getName()));
        }
        concurrentMap2.putIfAbsent(strZzb, zzhcpVar);
        this.zzc.put(strZzb, Boolean.valueOf(z2));
    }

    public final synchronized void zzb(zzhcp zzhcpVar, boolean z) throws GeneralSecurityException {
        zzf(zzhcpVar, 1, z);
    }

    public final zzhcp zzc(String str, Class cls) throws GeneralSecurityException {
        zzhcp zzhcpVarZzg = zzg(str);
        if (zzhcpVarZzg.zzc().equals(cls)) {
            return zzhcpVarZzg;
        }
        String name = cls.getName();
        String strValueOf = String.valueOf(zzhcpVarZzg.getClass());
        String string = zzhcpVarZzg.zzc().toString();
        StringBuilder sb = new StringBuilder(String.valueOf(name).length() + 53 + String.valueOf(strValueOf).length() + 23 + string.length());
        sb.append("Primitive type ");
        sb.append(name);
        sb.append(" not supported by key manager of type ");
        sb.append(strValueOf);
        sb.append(", which only supports: ");
        sb.append(string);
        throw new GeneralSecurityException(sb.toString());
    }

    public final zzhcp zzd(String str) throws GeneralSecurityException {
        return zzg(str);
    }

    public final boolean zze(String str) {
        return ((Boolean) this.zzc.get(str)).booleanValue();
    }

    public final synchronized void zzf(zzhcp zzhcpVar, int i, boolean z) throws GeneralSecurityException {
        if (!zzhjs.zza(i)) {
            throw new GeneralSecurityException("Cannot register key manager: FIPS compatibility insufficient");
        }
        zzh(zzhcpVar, false, z);
    }
}
