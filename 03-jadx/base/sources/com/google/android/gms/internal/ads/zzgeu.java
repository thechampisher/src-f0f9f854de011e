package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgeu extends zzidd implements zziep {
    private static final zzgeu zze;
    private static volatile zziew zzf;
    private int zza;
    private int zzb = 0;
    private Object zzc;
    private int zzd;

    static {
        zzgeu zzgeuVar = new zzgeu();
        zze = zzgeuVar;
        zzidd.zzbu(zzgeu.class, zzgeuVar);
    }

    private zzgeu() {
    }

    public static zzgeu zzd(zzibz zzibzVar) throws zzids {
        return (zzgeu) zzidd.zzbS(zze, zzibzVar);
    }

    public static zzget zze() {
        return (zzget) zze.zzbn();
    }

    public static zzgeu zzg() {
        return zze;
    }

    public final zzbdg zza() {
        return this.zzb == 1 ? (zzbdg) this.zzc : zzbdg.zzj();
    }

    public final zzbde zzb() {
        return this.zzb == 2 ? (zzbde) this.zzc : zzbde.zzd();
    }

    public final zzbcy zzc() {
        zzbcy zzbcyVarZzb = zzbcy.zzb(this.zzd);
        return zzbcyVarZzb == null ? zzbcy.UNSUPPORTED : zzbcyVarZzb;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zze, "\u0004\u0003\u0001\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001<\u0000\u0002<\u0000\u0003᠌\u0000", new Object[]{"zzc", "zzb", "zza", zzbdg.class, zzbde.class, "zzd", zzbcy.zzc()});
        }
        if (iOrdinal == 3) {
            return new zzgeu();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzget(bArr);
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
        synchronized (zzgeu.class) {
            zzicyVar = zzf;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zze);
                zzf = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzh(zzbdg zzbdgVar) {
        zzbdgVar.getClass();
        this.zzc = zzbdgVar;
        this.zzb = 1;
    }

    final /* synthetic */ void zzi(zzbde zzbdeVar) {
        zzbdeVar.getClass();
        this.zzc = zzbdeVar;
        this.zzb = 2;
    }

    final /* synthetic */ void zzj(zzbcy zzbcyVar) {
        this.zzd = zzbcyVar.zza();
        this.zza |= 1;
    }
}
