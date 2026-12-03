package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzigz extends zzidd implements zziep {
    private static final zzigz zzb;
    private static volatile zziew zzc;
    private zzidp zza = zzbM();

    static {
        zzigz zzigzVar = new zzigz();
        zzb = zzigzVar;
        zzidd.zzbu(zzigz.class, zzigzVar);
    }

    private zzigz() {
    }

    public static zzigy zzc() {
        return (zzigy) zzb.zzbn();
    }

    final /* synthetic */ void zzd(zzigx zzigxVar) {
        zzigxVar.getClass();
        zzidp zzidpVar = this.zza;
        if (!zzidpVar.zza()) {
            this.zza = zzidd.zzbN(zzidpVar);
        }
        this.zza.add(zzigxVar);
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzb, "\u0000\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0000\u0001\u001b", new Object[]{"zza", zzigx.class});
        }
        if (iOrdinal == 3) {
            return new zzigz();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzigy(bArr);
        }
        if (iOrdinal == 5) {
            return zzb;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzc;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzigz.class) {
            zzicyVar = zzc;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzb);
                zzc = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
