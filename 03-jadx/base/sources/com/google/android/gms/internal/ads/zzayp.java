package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzayp extends zzidd implements zziep {
    private static final zzayp zzf;
    private static volatile zziew zzg;
    private int zza;
    private zzidp zzb = zzbM();
    private zzibz zzc = zzibz.zza;
    private int zzd = 1;
    private int zze = 1;

    static {
        zzayp zzaypVar = new zzayp();
        zzf = zzaypVar;
        zzidd.zzbu(zzayp.class, zzaypVar);
    }

    private zzayp() {
    }

    public static zzayo zza() {
        return (zzayo) zzf.zzbn();
    }

    final /* synthetic */ void zzb(zzibz zzibzVar) {
        zzibzVar.getClass();
        zzidp zzidpVar = this.zzb;
        if (!zzidpVar.zza()) {
            this.zzb = zzidd.zzbN(zzidpVar);
        }
        this.zzb.add(zzibzVar);
    }

    final /* synthetic */ void zzc(zzibz zzibzVar) {
        zzibzVar.getClass();
        this.zza |= 1;
        this.zzc = zzibzVar;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzf, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0001\u0000\u0001\u001c\u0002ည\u0000\u0003᠌\u0001\u0004᠌\u0002", new Object[]{"zza", "zzb", "zzc", "zzd", zzayj.zza, "zze", zzayf.zza});
        }
        if (iOrdinal == 3) {
            return new zzayp();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzayo(bArr);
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
        synchronized (zzayp.class) {
            zzicyVar = zzg;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzf);
                zzg = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zze(int i) {
        this.zzd = 4;
        this.zza |= 2;
    }

    final /* synthetic */ void zzg(int i) {
        this.zze = i - 1;
        this.zza |= 4;
    }
}
