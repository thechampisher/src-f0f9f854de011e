package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhcg extends zzidd implements zziep {
    private static final zzhcg zzb;
    private static volatile zziew zzc;
    private zzidp zza = zzbM();

    static {
        zzhcg zzhcgVar = new zzhcg();
        zzb = zzhcgVar;
        zzidd.zzbu(zzhcg.class, zzhcgVar);
    }

    private zzhcg() {
    }

    public static zzhcd zzb() {
        return (zzhcd) zzb.zzbn();
    }

    public final int zza() {
        return this.zza.size();
    }

    final /* synthetic */ void zzc(zzhcf zzhcfVar) {
        zzhcfVar.getClass();
        zzidp zzidpVar = this.zza;
        if (!zzidpVar.zza()) {
            this.zza = zzidd.zzbN(zzidpVar);
        }
        this.zza.add(zzhcfVar);
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzb, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0000\u0001\u001b", new Object[]{"zza", zzhcf.class});
        }
        if (iOrdinal == 3) {
            return new zzhcg();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhcd(bArr);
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
        synchronized (zzhcg.class) {
            zzicyVar = zzc;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzb);
                zzc = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
