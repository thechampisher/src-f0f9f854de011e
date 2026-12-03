package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfxd extends zzidd implements zziep {
    private static final zzfxd zzf;
    private static volatile zziew zzg;
    private int zza;
    private int zzb;
    private String zzc = "";
    private String zzd = "";
    private zzfxa zze;

    static {
        zzfxd zzfxdVar = new zzfxd();
        zzf = zzfxdVar;
        zzidd.zzbu(zzfxd.class, zzfxdVar);
    }

    private zzfxd() {
    }

    public static zzfxb zza() {
        return (zzfxb) zzf.zzbn();
    }

    final /* synthetic */ void zzb(String str) {
        str.getClass();
        this.zza |= 2;
        this.zzc = str;
    }

    final /* synthetic */ void zzc(zzfxa zzfxaVar) {
        zzfxaVar.getClass();
        this.zze = zzfxaVar;
        this.zza |= 8;
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzf, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0000\u0000\u0001᠌\u0000\u0002ဈ\u0001\u0003ဈ\u0002\u0004ဉ\u0003", new Object[]{"zza", "zzb", zzfxc.zza, "zzc", "zzd", "zze"});
        }
        if (iOrdinal == 3) {
            return new zzfxd();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzfxb(bArr);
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
        synchronized (zzfxd.class) {
            zzicyVar = zzg;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzf);
                zzg = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zze(int i) {
        this.zzb = 1;
        this.zza = 1 | this.zza;
    }
}
