package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzigr extends zzidd implements zziep {
    private static final zzigr zzd;
    private static volatile zziew zze;
    private int zza;
    private String zzb = "";
    private zzidl zzc = zzbC();

    static {
        zzigr zzigrVar = new zzigr();
        zzd = zzigrVar;
        zzidd.zzbu(zzigr.class, zzigrVar);
    }

    private zzigr() {
    }

    public static zzigq zzc() {
        return (zzigq) zzd.zzbn();
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzd, "\u0004\u0003\u0000\u0000\u0001\u0003\u0003\u0000\u0001\u0000\u0001\f\u0002Ȉ\u0003'", new Object[]{"zza", "zzb", "zzc"});
        }
        if (iOrdinal == 3) {
            return new zzigr();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzigq(bArr);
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
        synchronized (zzigr.class) {
            zzicyVar = zze;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzd);
                zze = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zze(int i) {
        this.zza = 15;
    }
}
