package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhcf extends zzidd implements zziep {
    private static final zzhcf zzf;
    private static volatile zziew zzg;
    private int zza;
    private zzhcc zzb;
    private zzifr zzc;
    private zzidp zzd = zzbM();
    private zzido zze = zzbE();

    static {
        zzhcf zzhcfVar = new zzhcf();
        zzf = zzhcfVar;
        zzidd.zzbu(zzhcf.class, zzhcfVar);
    }

    private zzhcf() {
    }

    public static zzhce zza() {
        return (zzhce) zzf.zzbn();
    }

    final /* synthetic */ void zzb(zzhcc zzhccVar) {
        zzhccVar.getClass();
        this.zzb = zzhccVar;
        this.zza |= 1;
    }

    final /* synthetic */ void zzc(Iterable iterable) {
        zzido zzidoVar = this.zze;
        if (!zzidoVar.zza()) {
            this.zze = zzidd.zzbF(zzidoVar);
        }
        zzibi.zzaW(iterable, this.zze);
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzf, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0002\u0000\u0001ဉ\u0000\u0002ဉ\u0001\u0003\u001b\u0004%", new Object[]{"zza", "zzb", "zzc", "zzd", zzifr.class, "zze"});
        }
        if (iOrdinal == 3) {
            return new zzhcf();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhce(bArr);
        }
        if (iOrdinal == 5) {
            return zzf;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzg;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzhcf.class) {
            zzicyVar = zzg;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzf);
                zzg = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
