package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhro extends zzidd implements zziep {
    private static final zzhro zzc;
    private static volatile zziew zzd;
    private int zza;
    private int zzb;

    static {
        zzhro zzhroVar = new zzhro();
        zzc = zzhroVar;
        zzidd.zzbu(zzhro.class, zzhroVar);
    }

    private zzhro() {
    }

    public static zzhrn zzc() {
        return (zzhrn) zzc.zzbn();
    }

    public static zzhro zzd() {
        return zzc;
    }

    public final zzhri zza() {
        zzhri zzhriVarZzb = zzhri.zzb(this.zza);
        return zzhriVarZzb == null ? zzhri.UNRECOGNIZED : zzhriVarZzb;
    }

    public final int zzb() {
        return this.zzb;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzc, "\u0000\u0002\u0000\u0000\u0001\u0002\u0002\u0000\u0000\u0000\u0001\f\u0002\u000b", new Object[]{"zza", "zzb"});
        }
        if (iOrdinal == 3) {
            return new zzhro();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhrn(bArr);
        }
        if (iOrdinal == 5) {
            return zzc;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzd;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzhro.class) {
            zzicyVar = zzd;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzc);
                zzd = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zze(zzhri zzhriVar) {
        this.zza = zzhriVar.zza();
    }

    final /* synthetic */ void zzg(int i) {
        this.zzb = i;
    }
}
