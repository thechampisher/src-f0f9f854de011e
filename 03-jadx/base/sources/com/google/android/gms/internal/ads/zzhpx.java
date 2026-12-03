package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhpx extends zzidd implements zziep {
    private static final zzhpx zzd;
    private static volatile zziew zze;
    private int zza;
    private zzhpz zzb;
    private int zzc;

    static {
        zzhpx zzhpxVar = new zzhpx();
        zzd = zzhpxVar;
        zzidd.zzbu(zzhpx.class, zzhpxVar);
    }

    private zzhpx() {
    }

    public static zzhpw zzc() {
        return (zzhpw) zzd.zzbn();
    }

    public static zzhpx zzd() {
        return zzd;
    }

    public final zzhpz zza() {
        zzhpz zzhpzVar = this.zzb;
        return zzhpzVar == null ? zzhpz.zzc() : zzhpzVar;
    }

    public final int zzb() {
        return this.zzc;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzd, "\u0000\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001ဉ\u0000\u0002\u000b", new Object[]{"zza", "zzb", "zzc"});
        }
        if (iOrdinal == 3) {
            return new zzhpx();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhpw(bArr);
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
        synchronized (zzhpx.class) {
            zzicyVar = zze;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzd);
                zze = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zze(zzhpz zzhpzVar) {
        zzhpzVar.getClass();
        this.zzb = zzhpzVar;
        this.zza |= 1;
    }

    final /* synthetic */ void zzg(int i) {
        this.zzc = i;
    }
}
