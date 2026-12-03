package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfqi extends zzidd implements zziep {
    private static final zzfqi zzg;
    private static volatile zziew zzh;
    private int zzb;
    private int zzc;
    private boolean zzd;
    private boolean zzf;
    private String zza = "";
    private String zze = "";

    static {
        zzfqi zzfqiVar = new zzfqi();
        zzg = zzfqiVar;
        zzidd.zzbu(zzfqi.class, zzfqiVar);
    }

    private zzfqi() {
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzg, "\u0004\u0006\u0000\u0000\u0001\u0006\u0006\u0000\u0000\u0000\u0001Ȉ\u0002\u0004\u0003\u0004\u0004\u0007\u0005Ȉ\u0006\u0007", new Object[]{"zza", "zzb", "zzc", "zzd", "zze", "zzf"});
        }
        if (iOrdinal == 3) {
            return new zzfqi();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzfqh(bArr);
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
        synchronized (zzfqi.class) {
            zzicyVar = zzh;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzg);
                zzh = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
