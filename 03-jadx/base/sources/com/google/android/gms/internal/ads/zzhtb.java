package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhtb extends zzidd implements zziep {
    private static final zzhtb zzd;
    private static volatile zziew zze;
    private int zza;
    private int zzb;
    private int zzc;

    static {
        zzhtb zzhtbVar = new zzhtb();
        zzd = zzhtbVar;
        zzidd.zzbu(zzhtb.class, zzhtbVar);
    }

    private zzhtb() {
    }

    public static zzhta zzd() {
        return (zzhta) zzd.zzbn();
    }

    public static zzhtb zze() {
        return zzd;
    }

    public final zzhri zza() {
        zzhri zzhriVarZzb = zzhri.zzb(this.zza);
        return zzhriVarZzb == null ? zzhri.UNRECOGNIZED : zzhriVarZzb;
    }

    public final zzhri zzb() {
        zzhri zzhriVarZzb = zzhri.zzb(this.zzb);
        return zzhriVarZzb == null ? zzhri.UNRECOGNIZED : zzhriVarZzb;
    }

    public final int zzc() {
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
            return zzbv(zzd, "\u0000\u0003\u0000\u0000\u0001\u0003\u0003\u0000\u0000\u0000\u0001\f\u0002\f\u0003\u0004", new Object[]{"zza", "zzb", "zzc"});
        }
        if (iOrdinal == 3) {
            return new zzhtb();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhta(bArr);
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
        synchronized (zzhtb.class) {
            zzicyVar = zze;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzd);
                zze = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzg(zzhri zzhriVar) {
        this.zza = zzhriVar.zza();
    }

    final /* synthetic */ void zzh(zzhri zzhriVar) {
        this.zzb = zzhriVar.zza();
    }

    final /* synthetic */ void zzi(int i) {
        this.zzc = i;
    }
}
