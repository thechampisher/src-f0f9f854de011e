package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhrm extends zzidd implements zziep {
    private static final zzhrm zze;
    private static volatile zziew zzf;
    private int zza;
    private zzhro zzb;
    private int zzc;
    private int zzd;

    static {
        zzhrm zzhrmVar = new zzhrm();
        zze = zzhrmVar;
        zzidd.zzbu(zzhrm.class, zzhrmVar);
    }

    private zzhrm() {
    }

    public static zzhrm zzd(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhrm) zzidd.zzbT(zze, zzibzVar, zzicnVar);
    }

    public static zzhrl zze() {
        return (zzhrl) zze.zzbn();
    }

    public static zzhrm zzg() {
        return zze;
    }

    public final zzhro zza() {
        zzhro zzhroVar = this.zzb;
        return zzhroVar == null ? zzhro.zzd() : zzhroVar;
    }

    public final int zzb() {
        return this.zzc;
    }

    public final int zzc() {
        return this.zzd;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zze, "\u0000\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001ဉ\u0000\u0002\u000b\u0003\u000b", new Object[]{"zza", "zzb", "zzc", "zzd"});
        }
        if (iOrdinal == 3) {
            return new zzhrm();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhrl(bArr);
        }
        if (iOrdinal == 5) {
            return zze;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzf;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzhrm.class) {
            zzicyVar = zzf;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zze);
                zzf = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzh(zzhro zzhroVar) {
        zzhroVar.getClass();
        this.zzb = zzhroVar;
        this.zza |= 1;
    }

    final /* synthetic */ void zzi(int i) {
        this.zzc = i;
    }
}
