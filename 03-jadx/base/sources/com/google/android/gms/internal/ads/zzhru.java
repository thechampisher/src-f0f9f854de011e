package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhru extends zzidd implements zziep {
    private static final zzhru zzd;
    private static volatile zziew zze;
    private String zza = "";
    private zzibz zzb = zzibz.zza;
    private int zzc;

    static {
        zzhru zzhruVar = new zzhru();
        zzd = zzhruVar;
        zzidd.zzbu(zzhru.class, zzhruVar);
    }

    private zzhru() {
    }

    public static zzhru zzd(byte[] bArr, zzicn zzicnVar) throws zzids {
        return (zzhru) zzidd.zzbV(zzd, bArr, zzicnVar);
    }

    public static zzhrt zze() {
        return (zzhrt) zzd.zzbn();
    }

    public static zzhrt zzg(zzhru zzhruVar) {
        return (zzhrt) zzd.zzbo(zzhruVar);
    }

    public static zzhru zzh() {
        return zzd;
    }

    public final String zza() {
        return this.zza;
    }

    public final zzibz zzb() {
        return this.zzb;
    }

    public final zzhsn zzc() {
        zzhsn zzhsnVarZzb = zzhsn.zzb(this.zzc);
        return zzhsnVarZzb == null ? zzhsn.UNRECOGNIZED : zzhsnVarZzb;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzd, "\u0000\u0003\u0000\u0000\u0001\u0003\u0003\u0000\u0000\u0000\u0001Ȉ\u0002\n\u0003\f", new Object[]{"zza", "zzb", "zzc"});
        }
        if (iOrdinal == 3) {
            return new zzhru();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhrt(bArr);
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
        synchronized (zzhru.class) {
            zzicyVar = zze;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzd);
                zze = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzi(String str) {
        str.getClass();
        this.zza = str;
    }

    final /* synthetic */ void zzj(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zzb = zzibzVar;
    }

    final /* synthetic */ void zzk(zzhsn zzhsnVar) {
        this.zzc = zzhsnVar.zza();
    }
}
