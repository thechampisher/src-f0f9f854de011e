package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@Deprecated
public final class zzhsp extends zzidd implements zziep {
    public static final /* synthetic */ int zza = 0;
    private static final zzhsp zzd;
    private static volatile zziew zze;
    private String zzb = "";
    private zzidp zzc = zzbM();

    static {
        zzhsp zzhspVar = new zzhsp();
        zzd = zzhspVar;
        zzidd.zzbu(zzhsp.class, zzhspVar);
    }

    private zzhsp() {
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzd, "\u0000\u0002\u0000\u0000\u0001\u0002\u0002\u0000\u0001\u0000\u0001Ȉ\u0002\u001b", new Object[]{"zzb", "zzc", zzhrw.class});
        }
        if (iOrdinal == 3) {
            return new zzhsp();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhso(bArr);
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
        synchronized (zzhsp.class) {
            zzicyVar = zze;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzd);
                zze = zzicyVar;
            }
        }
        return zzicyVar;
    }
}
