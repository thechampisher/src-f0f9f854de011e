package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgem extends zzidd implements zziep {
    private static final zzgem zzd;
    private static volatile zziew zze;
    private int zza;
    private zzidp zzb = zzbM();
    private zzigr zzc;

    static {
        zzgem zzgemVar = new zzgem();
        zzd = zzgemVar;
        zzidd.zzbu(zzgem.class, zzgemVar);
    }

    private zzgem() {
    }

    public static zzgel zza() {
        return (zzgel) zzd.zzbn();
    }

    final /* synthetic */ void zzb(zzgek zzgekVar) {
        zzgekVar.getClass();
        zzidp zzidpVar = this.zzb;
        if (!zzidpVar.zza()) {
            this.zzb = zzidd.zzbN(zzidpVar);
        }
        this.zzb.add(zzgekVar);
    }

    final /* synthetic */ void zzc(zzigr zzigrVar) {
        zzigrVar.getClass();
        this.zzc = zzigrVar;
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
            return zzbv(zzd, "\u0004\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0001\u0000\u0001\u001b\u0002ဉ\u0000", new Object[]{"zza", "zzb", zzgek.class, "zzc"});
        }
        if (iOrdinal == 3) {
            return new zzgem();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzgel(bArr);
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
        synchronized (zzgem.class) {
            zzicyVar = zze;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzd);
                zze = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
