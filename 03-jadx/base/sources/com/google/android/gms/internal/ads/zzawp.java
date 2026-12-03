package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzawp extends zzidd implements zziep {
    private static final zzawp zzg;
    private static volatile zziew zzh;
    private int zza;
    private boolean zzb;
    private int zzc = 5000;
    private boolean zzd;
    private boolean zze;
    private boolean zzf;

    static {
        zzawp zzawpVar = new zzawp();
        zzg = zzawpVar;
        zzidd.zzbu(zzawp.class, zzawpVar);
    }

    private zzawp() {
    }

    public static zzawp zzd() {
        return zzg;
    }

    public final boolean zza() {
        return this.zzb;
    }

    public final int zzb() {
        return this.zzc;
    }

    public final boolean zzc() {
        return this.zze;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzg, "\u0004\u0005\u0000\u0001\u0001\u0006\u0005\u0000\u0000\u0000\u0001ဇ\u0000\u0003င\u0001\u0004ဇ\u0002\u0005ဇ\u0003\u0006ဇ\u0004", new Object[]{"zza", "zzb", "zzc", "zzd", "zze", "zzf"});
        }
        if (iOrdinal == 3) {
            return new zzawp();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzawo(bArr);
        }
        if (iOrdinal == 5) {
            return zzg;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzh;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzawp.class) {
            zzicyVar = zzh;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzg);
                zzh = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
