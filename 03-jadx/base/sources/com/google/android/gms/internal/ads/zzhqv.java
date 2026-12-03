package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhqv extends zzidd implements zziep {
    private static final zzhqv zzd;
    private static volatile zziew zze;
    private int zza;
    private int zzb;
    private int zzc;

    static {
        zzhqv zzhqvVar = new zzhqv();
        zzd = zzhqvVar;
        zzidd.zzbu(zzhqv.class, zzhqvVar);
    }

    private zzhqv() {
    }

    public static zzhqu zzb() {
        return (zzhqu) zzd.zzbn();
    }

    public static zzhqv zzc() {
        return zzd;
    }

    public final zzhri zza() {
        zzhri zzhriVarZzb = zzhri.zzb(this.zza);
        return zzhriVarZzb == null ? zzhri.UNRECOGNIZED : zzhriVarZzb;
    }

    final /* synthetic */ void zzd(zzhri zzhriVar) {
        this.zza = zzhriVar.zza();
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzd, "\u0000\u0003\u0000\u0000\u0001\u0003\u0003\u0000\u0000\u0000\u0001\f\u0002\f\u0003\f", new Object[]{"zza", "zzb", "zzc"});
        }
        if (iOrdinal == 3) {
            return new zzhqv();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhqu(bArr);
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
        synchronized (zzhqv.class) {
            zzicyVar = zze;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzd);
                zze = zzicyVar;
            }
        }
        return zzicyVar;
    }

    public final int zzg() {
        int i = this.zzb;
        int i2 = 2;
        if (i != 0) {
            if (i == 2) {
                i2 = 4;
            } else if (i == 3) {
                i2 = 5;
            } else if (i != 4) {
                i2 = i != 5 ? 0 : 7;
            } else {
                i2 = 6;
            }
        }
        if (i2 == 0) {
            return 1;
        }
        return i2;
    }

    public final int zzh() {
        int i = this.zzc;
        int i2 = 2;
        if (i != 0) {
            if (i != 1) {
                i2 = i != 2 ? 0 : 4;
            } else {
                i2 = 3;
            }
        }
        if (i2 == 0) {
            return 1;
        }
        return i2;
    }

    final /* synthetic */ void zzi(int i) {
        this.zzb = zzhrh.zza(i);
    }

    final /* synthetic */ void zzj(int i) {
        this.zzc = zzhra.zza(i);
    }
}
