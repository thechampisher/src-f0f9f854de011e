package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhqt extends zzidd implements zziep {
    private static final zzhqt zzd;
    private static volatile zziew zze;
    private int zza;
    private zzhqv zzb;
    private int zzc;

    static {
        zzhqt zzhqtVar = new zzhqt();
        zzd = zzhqtVar;
        zzidd.zzbu(zzhqt.class, zzhqtVar);
    }

    private zzhqt() {
    }

    public static zzhqt zzb(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhqt) zzidd.zzbT(zzd, zzibzVar, zzicnVar);
    }

    public static zzhqs zzc() {
        return (zzhqs) zzd.zzbn();
    }

    public final zzhqv zza() {
        zzhqv zzhqvVar = this.zzb;
        return zzhqvVar == null ? zzhqv.zzc() : zzhqvVar;
    }

    final /* synthetic */ void zzd(zzhqv zzhqvVar) {
        zzhqvVar.getClass();
        this.zzb = zzhqvVar;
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
            return zzbv(zzd, "\u0000\u0002\u0000\u0001\u0002\u0003\u0002\u0000\u0000\u0000\u0002ဉ\u0000\u0003\u000b", new Object[]{"zza", "zzb", "zzc"});
        }
        if (iOrdinal == 3) {
            return new zzhqt();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhqs(bArr);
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
        synchronized (zzhqt.class) {
            zzicyVar = zze;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzd);
                zze = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
