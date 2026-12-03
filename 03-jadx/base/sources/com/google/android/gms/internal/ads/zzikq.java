package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzikq extends zzidd implements zziep {
    private static final zzikq zzl;
    private static volatile zziew zzm;
    private int zza;
    private long zzd;
    private zziks zzi;
    private zziku zzj;
    private zziac zzk;
    private zzibz zzb = zzibz.zza;
    private zzidl zzc = zzbC();
    private zzidl zze = zzbC();
    private zzidp zzf = zzidd.zzbM();
    private String zzg = "";
    private zzidp zzh = zzbM();

    static {
        zzikq zzikqVar = new zzikq();
        zzl = zzikqVar;
        zzidd.zzbu(zzikq.class, zzikqVar);
    }

    private zzikq() {
    }

    public static zzikq zzc(byte[] bArr, zzicn zzicnVar) throws zzids {
        return (zzikq) zzidd.zzbV(zzl, bArr, zzicnVar);
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzl, "\u0001\n\u0000\u0001\u0001\u000f\n\u0000\u0004\u0000\u0001'\u0002ဂ\u0001\u0003'\u0004\u001b\u0005ဉ\u0003\u0007ဈ\u0002\tဉ\u0004\n\u001a\rည\u0000\u000fဉ\u0005", new Object[]{"zza", "zzc", "zzd", "zze", "zzh", zzikf.class, "zzi", "zzg", "zzj", "zzf", "zzb", "zzk"});
        }
        if (iOrdinal == 3) {
            return new zzikq();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzikp(bArr);
        }
        if (iOrdinal == 5) {
            return zzl;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzm;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzikq.class) {
            zzicyVar = zzm;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzl);
                zzm = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
