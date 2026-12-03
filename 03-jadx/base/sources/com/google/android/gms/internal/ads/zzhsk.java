package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhsk extends zzidd implements zziep {
    private static final zzhsk zzd;
    private static volatile zziew zze;
    private int zza;
    private int zzb;
    private zzhsm zzc;

    static {
        zzhsk zzhskVar = new zzhsk();
        zzd = zzhskVar;
        zzidd.zzbu(zzhsk.class, zzhskVar);
    }

    private zzhsk() {
    }

    public static zzhsk zzc(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhsk) zzidd.zzbT(zzd, zzibzVar, zzicnVar);
    }

    public static zzhsj zzd() {
        return (zzhsj) zzd.zzbn();
    }

    public static zziew zze() {
        return zzd.zzbd();
    }

    public final int zza() {
        return this.zzb;
    }

    public final zzhsm zzb() {
        zzhsm zzhsmVar = this.zzc;
        return zzhsmVar == null ? zzhsm.zze() : zzhsmVar;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzd, "\u0000\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u000b\u0002ဉ\u0000", new Object[]{"zza", "zzb", "zzc"});
        }
        if (iOrdinal == 3) {
            return new zzhsk();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhsj(bArr);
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
        synchronized (zzhsk.class) {
            zzicyVar = zze;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzd);
                zze = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzg(zzhsm zzhsmVar) {
        zzhsmVar.getClass();
        this.zzc = zzhsmVar;
        this.zza |= 1;
    }
}
