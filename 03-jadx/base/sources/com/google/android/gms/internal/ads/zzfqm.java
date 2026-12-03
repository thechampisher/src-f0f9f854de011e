package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfqm extends zzidd implements zziep {
    private static final zzfqm zzb;
    private static volatile zziew zzc;
    private zzidp zza = zzbM();

    static {
        zzfqm zzfqmVar = new zzfqm();
        zzb = zzfqmVar;
        zzidd.zzbu(zzfqm.class, zzfqmVar);
    }

    private zzfqm() {
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzb, "\u0004\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0000\u0001\u001b", new Object[]{"zza", zzfqk.class});
        }
        if (iOrdinal == 3) {
            return new zzfqm();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzfql(bArr);
        }
        if (iOrdinal == 5) {
            return zzb;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzc;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzfqm.class) {
            zzicyVar = zzc;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzb);
                zzc = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
