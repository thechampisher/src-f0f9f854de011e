package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfoy extends zzidd implements zziep {
    private static final zzfoy zzc;
    private static volatile zziew zzd;
    private int zza;
    private long zzb;

    static {
        zzfoy zzfoyVar = new zzfoy();
        zzc = zzfoyVar;
        zzidd.zzbu(zzfoy.class, zzfoyVar);
    }

    private zzfoy() {
    }

    public static zzfox zza() {
        return (zzfox) zzc.zzbn();
    }

    final /* synthetic */ void zzb(long j) {
        this.zzb = j;
    }

    final /* synthetic */ void zzd(int i) {
        this.zza = i - 2;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzc, "\u0004\u0002\u0000\u0000\u0001\u0002\u0002\u0000\u0000\u0000\u0001\f\u0002\u0002", new Object[]{"zza", "zzb"});
        }
        if (iOrdinal == 3) {
            return new zzfoy();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzfox(bArr);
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
        synchronized (zzfoy.class) {
            zzicyVar = zzd;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzc);
                zzd = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
