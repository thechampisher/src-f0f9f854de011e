package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhtf extends zzidd implements zziep {
    private static final zzhtf zzf;
    private static volatile zziew zzg;
    private int zza;
    private int zzb;
    private zzhtb zzc;
    private zzibz zzd;
    private zzibz zze;

    static {
        zzhtf zzhtfVar = new zzhtf();
        zzf = zzhtfVar;
        zzidd.zzbu(zzhtf.class, zzhtfVar);
    }

    private zzhtf() {
        zzibz zzibzVar = zzibz.zza;
        this.zzd = zzibzVar;
        this.zze = zzibzVar;
    }

    public static zzhtf zze(zzibz zzibzVar, zzicn zzicnVar) throws zzids {
        return (zzhtf) zzidd.zzbT(zzf, zzibzVar, zzicnVar);
    }

    public static zzhte zzg() {
        return (zzhte) zzf.zzbn();
    }

    public static zzhtf zzh() {
        return zzf;
    }

    public static zziew zzi() {
        return zzf.zzbd();
    }

    public final int zza() {
        return this.zzb;
    }

    public final zzhtb zzb() {
        zzhtb zzhtbVar = this.zzc;
        return zzhtbVar == null ? zzhtb.zze() : zzhtbVar;
    }

    public final zzibz zzc() {
        return this.zzd;
    }

    public final zzibz zzd() {
        return this.zze;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzf, "\u0000\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0000\u0000\u0001\u000b\u0002ဉ\u0000\u0003\n\u0004\n", new Object[]{"zza", "zzb", "zzc", "zzd", "zze"});
        }
        if (iOrdinal == 3) {
            return new zzhtf();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhte(bArr);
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
        synchronized (zzhtf.class) {
            zzicyVar = zzg;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzf);
                zzg = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzj(int i) {
        this.zzb = 0;
    }

    final /* synthetic */ void zzk(zzhtb zzhtbVar) {
        zzhtbVar.getClass();
        this.zzc = zzhtbVar;
        this.zza |= 1;
    }

    final /* synthetic */ void zzl(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zzd = zzibzVar;
    }

    final /* synthetic */ void zzm(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zze = zzibzVar;
    }
}
