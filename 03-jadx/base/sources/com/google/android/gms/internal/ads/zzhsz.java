package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhsz extends zzidd implements zziep {
    private static final zzhsz zze;
    private static volatile zziew zzf;
    private int zza;
    private zzhtb zzb;
    private int zzc;
    private zzibz zzd = zzibz.zza;

    static {
        zzhsz zzhszVar = new zzhsz();
        zze = zzhszVar;
        zzidd.zzbu(zzhsz.class, zzhszVar);
    }

    private zzhsz() {
    }

    public static zzhsz zzd(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhsz) zzidd.zzbT(zze, zzibzVar, zzicnVar);
    }

    public static zzhsy zze() {
        return (zzhsy) zze.zzbn();
    }

    public final zzhtb zza() {
        zzhtb zzhtbVar = this.zzb;
        return zzhtbVar == null ? zzhtb.zze() : zzhtbVar;
    }

    public final int zzb() {
        return this.zzc;
    }

    public final zzibz zzc() {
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
            return zzbv(zze, "\u0000\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001ဉ\u0000\u0002\u000b\u0003\n", new Object[]{"zza", "zzb", "zzc", "zzd"});
        }
        if (iOrdinal == 3) {
            return new zzhsz();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhsy(bArr);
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
        synchronized (zzhsz.class) {
            zzicyVar = zzf;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zze);
                zzf = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzg(zzhtb zzhtbVar) {
        zzhtbVar.getClass();
        this.zzb = zzhtbVar;
        this.zza |= 1;
    }

    final /* synthetic */ void zzh(int i) {
        this.zzc = i;
    }

    final /* synthetic */ void zzi(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zzd = zzibzVar;
    }
}
