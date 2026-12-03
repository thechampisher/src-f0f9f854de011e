package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhqd extends zzidd implements zziep {
    private static final zzhqd zzd;
    private static volatile zziew zze;
    private int zza;
    private zzhqf zzb;
    private int zzc;

    static {
        zzhqd zzhqdVar = new zzhqd();
        zzd = zzhqdVar;
        zzidd.zzbu(zzhqd.class, zzhqdVar);
    }

    private zzhqd() {
    }

    public static zzhqd zzc(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhqd) zzidd.zzbT(zzd, zzibzVar, zzicnVar);
    }

    public static zzhqc zzd() {
        return (zzhqc) zzd.zzbn();
    }

    public final zzhqf zza() {
        zzhqf zzhqfVar = this.zzb;
        return zzhqfVar == null ? zzhqf.zzc() : zzhqfVar;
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
            return new zzhqd();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhqc(bArr);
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
        synchronized (zzhqd.class) {
            zzicyVar = zze;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzd);
                zze = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zze(zzhqf zzhqfVar) {
        zzhqfVar.getClass();
        this.zzb = zzhqfVar;
        this.zza |= 1;
    }

    final /* synthetic */ void zzg(int i) {
        this.zzc = i;
    }
}
