package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhrc extends zzidd implements zziep {
    private static final zzhrc zzb;
    private static volatile zziew zzc;
    private int zza;

    static {
        zzhrc zzhrcVar = new zzhrc();
        zzb = zzhrcVar;
        zzidd.zzbu(zzhrc.class, zzhrcVar);
    }

    private zzhrc() {
    }

    public static zzhrc zzb(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhrc) zzidd.zzbT(zzb, zzibzVar, zzicnVar);
    }

    public static zzhrc zzc() {
        return zzb;
    }

    public final int zza() {
        return this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzb, "\u0000\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0000\u0000\u0001\u000b", new Object[]{"zza"});
        }
        if (iOrdinal == 3) {
            return new zzhrc();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhrb(bArr);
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
        synchronized (zzhrc.class) {
            zzicyVar = zzc;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzb);
                zzc = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
