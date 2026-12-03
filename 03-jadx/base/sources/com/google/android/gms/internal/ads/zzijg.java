package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzijg extends zzidd implements zziep {
    private static final zzijg zzd;
    private static volatile zziew zze;
    private int zza;
    private int zzb;
    private int zzc;

    static {
        zzijg zzijgVar = new zzijg();
        zzd = zzijgVar;
        zzidd.zzbu(zzijg.class, zzijgVar);
    }

    private zzijg() {
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            zzidj zzidjVar = zzijf.zza;
            return zzbv(zzd, "\u0001\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001᠌\u0000\u0002᠌\u0001", new Object[]{"zza", "zzb", zzidjVar, "zzc", zzidjVar});
        }
        if (iOrdinal == 3) {
            return new zzijg();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzije(bArr);
        }
        if (iOrdinal == 5) {
            return zzd;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zze;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzijg.class) {
            zzicyVar = zze;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzd);
                zze = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
