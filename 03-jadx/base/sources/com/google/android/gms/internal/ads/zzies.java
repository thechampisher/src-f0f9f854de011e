package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzies implements zzifg {
    private final zzieo zza;
    private final zzift zzb;
    private final boolean zzc;
    private final zzico zzd;

    private zzies(zzift zziftVar, zzico zzicoVar, zzieo zzieoVar) {
        this.zzb = zziftVar;
        this.zzc = zzieoVar instanceof zzicz;
        this.zzd = zzicoVar;
        this.zza = zzieoVar;
    }

    static zzies zzh(zzift zziftVar, zzico zzicoVar, zzieo zzieoVar) {
        return new zzies(zziftVar, zzicoVar, zzieoVar);
    }

    @Override // com.google.android.gms.internal.ads.zzifg
    public final Object zza() {
        zzieo zzieoVar = this.zza;
        return zzieoVar instanceof zzidd ? ((zzidd) zzieoVar).zzbg() : zzieoVar.zzcY().zzbt();
    }

    @Override // com.google.android.gms.internal.ads.zzifg
    public final boolean zzb(Object obj, Object obj2) {
        if (!((zzidd) obj).zzt.equals(((zzidd) obj2).zzt)) {
            return false;
        }
        if (this.zzc) {
            return ((zzicz) obj).zza.equals(((zzicz) obj2).zza);
        }
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzifg
    public final int zzc(Object obj) {
        int iHashCode = ((zzidd) obj).zzt.hashCode();
        return this.zzc ? (iHashCode * 53) + ((zzicz) obj).zza.zza.hashCode() : iHashCode;
    }

    @Override // com.google.android.gms.internal.ads.zzifg
    public final void zzd(Object obj, Object obj2) {
        zzifi.zzI(this.zzb, obj, obj2);
        if (this.zzc) {
            zzifi.zzH(this.zzd, obj, obj2);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzifg
    public final int zze(Object obj) {
        int iZzh = ((zzidd) obj).zzt.zzh();
        return this.zzc ? iZzh + ((zzicz) obj).zza.zzg() : iZzh;
    }

    @Override // com.google.android.gms.internal.ads.zzifg
    public final void zzf(Object obj, zzigi zzigiVar) throws IOException {
        Iterator itZzc = ((zzicz) obj).zza.zzc();
        while (itZzc.hasNext()) {
            Map.Entry entry = (Map.Entry) itZzc.next();
            zzicr zzicrVar = (zzicr) entry.getKey();
            if (zzicrVar.zzc() != zzigh.MESSAGE || zzicrVar.zzd() || zzicrVar.zze()) {
                throw new IllegalStateException("Found invalid MessageSet item.");
            }
            if (entry instanceof zzidv) {
                zzigiVar.zzv(zzicrVar.zza(), ((zzidv) entry).zza().zzc());
            } else {
                zzigiVar.zzv(zzicrVar.zza(), entry.getValue());
            }
        }
        ((zzidd) obj).zzt.zzf(zzigiVar);
    }

    @Override // com.google.android.gms.internal.ads.zzifg
    public final void zzg(Object obj, zzifb zzifbVar, zzicn zzicnVar) throws IOException {
        this.zzb.zzh(obj);
        throw null;
    }

    @Override // com.google.android.gms.internal.ads.zzifg
    public final void zzj(Object obj, byte[] bArr, int i, int i2, zzibn zzibnVar) throws IOException {
        zzidd zziddVar = (zzidd) obj;
        if (zziddVar.zzt == zzifu.zza()) {
            zziddVar.zzt = zzifu.zzb();
        }
        throw null;
    }

    @Override // com.google.android.gms.internal.ads.zzifg
    public final void zzk(Object obj) {
        this.zzb.zzj(obj);
        this.zzd.zza(obj);
    }

    @Override // com.google.android.gms.internal.ads.zzifg
    public final boolean zzl(Object obj) {
        return ((zzicz) obj).zza.zze();
    }
}
