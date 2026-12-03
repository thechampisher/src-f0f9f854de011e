package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfqq extends zzidd implements zziep {
    private static final zzfqq zzc;
    private static volatile zziew zzd;
    private boolean zza;
    private boolean zzb;

    static {
        zzfqq zzfqqVar = new zzfqq();
        zzc = zzfqqVar;
        zzidd.zzbu(zzfqq.class, zzfqqVar);
    }

    private zzfqq() {
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzc, "\u0004\u0002\u0000\u0000\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u0007\u0002\u0007", new Object[]{"zza", "zzb"});
        }
        if (iOrdinal == 3) {
            return new zzfqq();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzfqp(bArr);
        }
        if (iOrdinal == 5) {
            return zzc;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzd;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzfqq.class) {
            zzicyVar = zzd;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzc);
                zzd = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
