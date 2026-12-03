package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfps extends zzidd implements zziep {
    private static final zzfps zzc;
    private static volatile zziew zzd;
    private int zza;
    private zzfpp zzb;

    static {
        zzfps zzfpsVar = new zzfps();
        zzc = zzfpsVar;
        zzidd.zzbu(zzfps.class, zzfpsVar);
    }

    private zzfps() {
    }

    public static zzfpr zza() {
        return (zzfpr) zzc.zzbn();
    }

    final /* synthetic */ void zzb(zzfpp zzfppVar) {
        zzfppVar.getClass();
        this.zzb = zzfppVar;
        this.zza |= 1;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzc, "\u0004\u0001\u0000\u0001\u0006\u0006\u0001\u0000\u0000\u0000\u0006ဉ\u0000", new Object[]{"zza", "zzb"});
        }
        if (iOrdinal == 3) {
            return new zzfps();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzfpr(bArr);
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
        synchronized (zzfps.class) {
            zzicyVar = zzd;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzc);
                zzd = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
