package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzges extends zzidd implements zziep {
    private static final zzges zzf;
    private static volatile zziew zzg;
    private int zza;
    private zzgeu zzb;
    private zzibz zzc;
    private zzibz zzd;
    private int zze;

    static {
        zzges zzgesVar = new zzges();
        zzf = zzgesVar;
        zzidd.zzbu(zzges.class, zzgesVar);
    }

    private zzges() {
        zzibz zzibzVar = zzibz.zza;
        this.zzc = zzibzVar;
        this.zzd = zzibzVar;
    }

    public static zzger zzd() {
        return (zzger) zzf.zzbn();
    }

    public final zzgeu zza() {
        zzgeu zzgeuVar = this.zzb;
        return zzgeuVar == null ? zzgeu.zzg() : zzgeuVar;
    }

    public final zzibz zzb() {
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
            return zzbv(zzf, "\u0004\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0000\u0000\u0001ဉ\u0000\u0002ည\u0001\u0003ည\u0002\u0004᠌\u0003", new Object[]{"zza", "zzb", "zzc", "zzd", "zze", zzgfi.zza});
        }
        if (iOrdinal == 3) {
            return new zzges();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzger(bArr);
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
        synchronized (zzges.class) {
            zzicyVar = zzg;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzf);
                zzg = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zze(zzgeu zzgeuVar) {
        zzgeuVar.getClass();
        this.zzb = zzgeuVar;
        this.zza |= 1;
    }

    final /* synthetic */ void zzg(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zza |= 2;
        this.zzc = zzibzVar;
    }

    final /* synthetic */ void zzh(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zza |= 4;
        this.zzd = zzibzVar;
    }

    public final int zzj() {
        int iZza = zzgfj.zza(this.zze);
        if (iZza == 0) {
            return 1;
        }
        return iZza;
    }

    final /* synthetic */ void zzk(int i) {
        this.zze = i - 1;
        this.zza |= 8;
    }
}
