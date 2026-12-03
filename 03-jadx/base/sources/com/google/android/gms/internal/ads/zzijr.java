package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzijr extends zzidd implements zziep {
    private static final zzijr zzh;
    private static volatile zziew zzi;
    private int zza;
    private int zzb;
    private int zze;
    private String zzc = "";
    private zzidl zzd = zzbC();
    private zzidp zzf = zzbM();
    private zzibz zzg = zzibz.zza;

    static {
        zzijr zzijrVar = new zzijr();
        zzh = zzijrVar;
        zzidd.zzbu(zzijr.class, zzijrVar);
    }

    private zzijr() {
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzh, "\u0001\u0006\u0000\u0001\u0001\u0007\u0006\u0000\u0002\u0000\u0001င\u0000\u0002ဈ\u0001\u0003\u0016\u0005င\u0002\u0006\u001b\u0007ည\u0003", new Object[]{"zza", "zzb", "zzc", "zzd", "zze", "zzf", zzijp.class, "zzg"});
        }
        if (iOrdinal == 3) {
            return new zzijr();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzijq(bArr);
        }
        if (iOrdinal == 5) {
            return zzh;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzi;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzijr.class) {
            zzicyVar = zzi;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzh);
                zzi = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
