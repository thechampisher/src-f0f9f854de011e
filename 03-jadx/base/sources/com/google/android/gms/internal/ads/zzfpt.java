package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfpt extends zzidd implements zziep {
    private static final zzfpt zzd;
    private static volatile zziew zze;
    private int zza;
    private zzidp zzb = zzbM();
    private zzigr zzc;

    static {
        zzfpt zzfptVar = new zzfpt();
        zzd = zzfptVar;
        zzidd.zzbu(zzfpt.class, zzfptVar);
    }

    private zzfpt() {
    }

    public static zzfpq zzb() {
        return (zzfpq) zzd.zzbn();
    }

    public final int zza() {
        return this.zzb.size();
    }

    final /* synthetic */ void zzc(zzfps zzfpsVar) {
        zzfpsVar.getClass();
        zzidp zzidpVar = this.zzb;
        if (!zzidpVar.zza()) {
            this.zzb = zzidd.zzbN(zzidpVar);
        }
        this.zzb.add(zzfpsVar);
    }

    final /* synthetic */ void zzd() {
        this.zzb = zzbM();
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzd, "\u0004\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0001\u0000\u0001\u001b\u0002ဉ\u0000", new Object[]{"zza", "zzb", zzfps.class, "zzc"});
        }
        if (iOrdinal == 3) {
            return new zzfpt();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzfpq(bArr);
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
        synchronized (zzfpt.class) {
            zzicyVar = zze;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzd);
                zze = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
