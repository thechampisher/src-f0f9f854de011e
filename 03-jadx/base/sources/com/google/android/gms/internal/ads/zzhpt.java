package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhpt extends zzidd implements zziep {
    private static final zzhpt zzd;
    private static volatile zziew zze;
    private int zza;
    private zzhpx zzb;
    private zzhrm zzc;

    static {
        zzhpt zzhptVar = new zzhpt();
        zzd = zzhptVar;
        zzidd.zzbu(zzhpt.class, zzhptVar);
    }

    private zzhpt() {
    }

    public static zzhpt zzc(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhpt) zzidd.zzbT(zzd, zzibzVar, zzicnVar);
    }

    public static zzhps zzd() {
        return (zzhps) zzd.zzbn();
    }

    public final zzhpx zza() {
        zzhpx zzhpxVar = this.zzb;
        return zzhpxVar == null ? zzhpx.zzd() : zzhpxVar;
    }

    public final zzhrm zzb() {
        zzhrm zzhrmVar = this.zzc;
        return zzhrmVar == null ? zzhrm.zzg() : zzhrmVar;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzd, "\u0000\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001ဉ\u0000\u0002ဉ\u0001", new Object[]{"zza", "zzb", "zzc"});
        }
        if (iOrdinal == 3) {
            return new zzhpt();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhps(bArr);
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
        synchronized (zzhpt.class) {
            zzicyVar = zze;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzd);
                zze = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zze(zzhpx zzhpxVar) {
        zzhpxVar.getClass();
        this.zzb = zzhpxVar;
        this.zza |= 1;
    }

    final /* synthetic */ void zzg(zzhrm zzhrmVar) {
        zzhrmVar.getClass();
        this.zzc = zzhrmVar;
        this.zza |= 2;
    }
}
