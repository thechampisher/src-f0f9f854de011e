package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfqg extends zzidd implements zziep {
    private static final zzfqg zzc;
    private static volatile zziew zzd;
    private zzidp zza = zzbM();
    private long zzb;

    static {
        zzfqg zzfqgVar = new zzfqg();
        zzc = zzfqgVar;
        zzidd.zzbu(zzfqg.class, zzfqgVar);
    }

    private zzfqg() {
    }

    public static zzfqf zza() {
        return (zzfqf) zzc.zzbn();
    }

    final /* synthetic */ void zzb(zzfoy zzfoyVar) {
        zzfoyVar.getClass();
        zzidp zzidpVar = this.zza;
        if (!zzidpVar.zza()) {
            this.zza = zzidd.zzbN(zzidpVar);
        }
        this.zza.add(zzfoyVar);
    }

    final /* synthetic */ void zzc(long j) {
        this.zzb = j;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzc, "\u0004\u0002\u0000\u0000\u0001\u0002\u0002\u0000\u0001\u0000\u0001\u001b\u0002\u0002", new Object[]{"zza", zzfoy.class, "zzb"});
        }
        if (iOrdinal == 3) {
            return new zzfqg();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzfqf(bArr);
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
        synchronized (zzfqg.class) {
            zzicyVar = zzd;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzc);
                zzd = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
