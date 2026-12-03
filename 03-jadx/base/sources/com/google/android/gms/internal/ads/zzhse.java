package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhse extends zzidd implements zziep {
    private static final zzhse zzc;
    private static volatile zziew zzd;
    private int zza;
    private zzidp zzb = zzbM();

    static {
        zzhse zzhseVar = new zzhse();
        zzc = zzhseVar;
        zzidd.zzbu(zzhse.class, zzhseVar);
    }

    private zzhse() {
    }

    public static zzhsb zza() {
        return (zzhsb) zzc.zzbn();
    }

    final /* synthetic */ void zzb(int i) {
        this.zza = i;
    }

    final /* synthetic */ void zzc(zzhsd zzhsdVar) {
        zzhsdVar.getClass();
        zzidp zzidpVar = this.zzb;
        if (!zzidpVar.zza()) {
            this.zzb = zzidd.zzbN(zzidpVar);
        }
        this.zzb.add(zzhsdVar);
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzc, "\u0000\u0002\u0000\u0000\u0001\u0002\u0002\u0000\u0001\u0000\u0001\u000b\u0002\u001b", new Object[]{"zza", "zzb", zzhsd.class});
        }
        if (iOrdinal == 3) {
            return new zzhse();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhsb(bArr);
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
        synchronized (zzhse.class) {
            zzicyVar = zzd;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzc);
                zzd = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
