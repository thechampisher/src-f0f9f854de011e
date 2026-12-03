package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.io.InputStream;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhsa extends zzidd implements zziep {
    private static final zzhsa zzc;
    private static volatile zziew zzd;
    private int zza;
    private zzidp zzb = zzbM();

    static {
        zzhsa zzhsaVar = new zzhsa();
        zzc = zzhsaVar;
        zzidd.zzbu(zzhsa.class, zzhsaVar);
    }

    private zzhsa() {
    }

    public static zzhsa zze(byte[] bArr, zzicn zzicnVar) throws zzids {
        return (zzhsa) zzidd.zzbV(zzc, bArr, zzicnVar);
    }

    public static zzhsa zzg(InputStream inputStream, zzicn zzicnVar) throws IOException {
        return (zzhsa) zzidd.zzbX(zzc, inputStream, zzicnVar);
    }

    public static zzhrx zzh() {
        return (zzhrx) zzc.zzbn();
    }

    public final int zza() {
        return this.zza;
    }

    public final List zzb() {
        return this.zzb;
    }

    public final int zzc() {
        return this.zzb.size();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final zzhrz zzd(int i) {
        return (zzhrz) this.zzb.get(i);
    }

    @Override // com.google.android.gms.internal.ads.zzidd
    protected final Object zzdc(zzidc zzidcVar, Object obj, Object obj2) {
        zziew zzicyVar;
        int iOrdinal = zzidcVar.ordinal();
        if (iOrdinal == 0) {
            return (byte) 1;
        }
        if (iOrdinal == 2) {
            return zzbv(zzc, "\u0000\u0002\u0000\u0000\u0001\u0002\u0002\u0000\u0001\u0000\u0001\u000b\u0002\u001b", new Object[]{"zza", "zzb", zzhrz.class});
        }
        if (iOrdinal == 3) {
            return new zzhsa();
        }
        byte[] bArr = null;
        if (iOrdinal == 4) {
            return new zzhrx(bArr);
        }
        if (iOrdinal == 5) {
            return zzc;
        }
        if (iOrdinal != 6) {
            throw null;
        }
        zziew zziewVar = zzd;
        if (zziewVar != null) {
            return zziewVar;
        }
        synchronized (zzhsa.class) {
            zzicyVar = zzd;
            if (zzicyVar == null) {
                zzicyVar = new zzicy(zzc);
                zzd = zzicyVar;
            }
        }
        return zzicyVar;
    }

    final /* synthetic */ void zzi(int i) {
        this.zza = i;
    }

    final /* synthetic */ void zzj(zzhrz zzhrzVar) {
        zzhrzVar.getClass();
        zzidp zzidpVar = this.zzb;
        if (!zzidpVar.zza()) {
            this.zzb = zzidd.zzbN(zzidpVar);
        }
        this.zzb.add(zzhrzVar);
    }
}
