package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zziiy extends zzidd implements zziep {
    private static final zziiy zzl;
    private static volatile zziew zzm;
    private int zza;
    private int zzb;
    private zzihz zzd;
    private zziid zze;
    private int zzf;
    private int zzi;
    private byte zzk = 2;
    private String zzc = "";
    private zzidl zzg = zzbC();
    private String zzh = "";
    private zzidp zzj = zzidd.zzbM();

    static {
        zziiy zziiyVar = new zziiy();
        zzl = zziiyVar;
        zzidd.zzbu(zziiy.class, zziiyVar);
    }

    private zziiy() {
    }

    public static zziix zze() {
        return (zziix) zzl.zzbn();
    }

    public final String zzc() {
        return this.zzc;
    }

    public final int zzd() {
        return this.zzj.size();
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        byte[] bArr = null;
        switch (zzidcVar) {
            case GET_MEMOIZED_IS_INITIALIZED:
                return Byte.valueOf(this.zzk);
            case SET_MEMOIZED_IS_INITIALIZED:
                this.zzk = obj == null ? (byte) 0 : (byte) 1;
                return null;
            case BUILD_MESSAGE_INFO:
                return zzbv(zzl, "\u0001\t\u0000\u0001\u0001\t\t\u0000\u0002\u0003\u0001ᔄ\u0000\u0002ဈ\u0001\u0003ᐉ\u0002\u0004ᐉ\u0003\u0005င\u0004\u0006\u0016\u0007ဈ\u0005\b᠌\u0006\t\u001a", new Object[]{"zza", "zzb", "zzc", "zzd", "zze", "zzf", "zzg", "zzh", "zzi", zziiv.zza, "zzj"});
            case NEW_MUTABLE_INSTANCE:
                return new zziiy();
            case NEW_BUILDER:
                return new zziix(bArr);
            case GET_DEFAULT_INSTANCE:
                return zzl;
            case GET_PARSER:
                zziew zziewVar = zzm;
                if (zziewVar != null) {
                    return zziewVar;
                }
                synchronized (zziiy.class) {
                    zzicyVar = zzm;
                    if (zzicyVar == null) {
                        zzicyVar = new zzicy(zzl);
                        zzm = zzicyVar;
                    }
                    break;
                }
                return zzicyVar;
            default:
                throw null;
        }
    }

    final /* synthetic */ void zzg(int i) {
        this.zza |= 1;
        this.zzb = i;
    }

    final /* synthetic */ void zzh(String str) {
        str.getClass();
        this.zza |= 2;
        this.zzc = str;
    }

    final /* synthetic */ void zzi(zzihz zzihzVar) {
        zzihzVar.getClass();
        this.zzd = zzihzVar;
        this.zza |= 4;
    }

    final /* synthetic */ void zzj(String str) {
        str.getClass();
        zzidp zzidpVar = this.zzj;
        if (!zzidpVar.zza()) {
            this.zzj = zzidd.zzbN(zzidpVar);
        }
        this.zzj.add(str);
    }

    final /* synthetic */ void zzl(int i) {
        this.zzi = i - 1;
        this.zza |= 64;
    }
}
