package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhsm extends zzidd implements zziep {
    private static final zzhsm zzd;
    private static volatile zziew zze;
    private int zza;
    private String zzb = "";
    private zzhru zzc;

    static {
        zzhsm zzhsmVar = new zzhsm();
        zzd = zzhsmVar;
        zzidd.zzbu(zzhsm.class, zzhsmVar);
    }

    private zzhsm() {
    }

    public static zzhsm zzc(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhsm) zzidd.zzbT(zzd, zzibzVar, zzicnVar);
    }

    public static zzhsl zzd() {
        return (zzhsl) zzd.zzbn();
    }

    public static zzhsm zze() {
        return zzd;
    }

    public final String zza() {
        return this.zzb;
    }

    public final zzhru zzb() {
        zzhru zzhruVar = this.zzc;
        return zzhruVar == null ? zzhru.zzh() : zzhruVar;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzd, "\u0000\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001Ȉ\u0002ဉ\u0000", new Object[]{"zza", "zzb", "zzc"});
        }
        if (iOrdinal == 3) {
            return new zzhsm();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhsl(bArr);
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
        synchronized (zzhsm.class) {
            zzicyVar = zze;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzd);
                zze = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzg(String str) {
        str.getClass();
        this.zzb = str;
    }

    final /* synthetic */ void zzh(zzhru zzhruVar) {
        zzhruVar.getClass();
        this.zzc = zzhruVar;
        this.zza |= 1;
    }
}
