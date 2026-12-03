package com.google.android.gms.internal.ads;

import androidx.collection.SimpleArrayMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdph {
    zzbmh zza;
    zzbme zzb;
    zzbmu zzc;
    zzbmr zzd;
    zzbrp zze;
    final SimpleArrayMap zzf = new SimpleArrayMap();
    final SimpleArrayMap zzg = new SimpleArrayMap();

    public final zzdph zza(zzbmh zzbmhVar) {
        this.zza = zzbmhVar;
        return this;
    }

    public final zzdph zzb(zzbme zzbmeVar) {
        this.zzb = zzbmeVar;
        return this;
    }

    public final zzdph zzc(zzbmu zzbmuVar) {
        this.zzc = zzbmuVar;
        return this;
    }

    public final zzdph zzd(zzbmr zzbmrVar) {
        this.zzd = zzbmrVar;
        return this;
    }

    public final zzdph zze(zzbrp zzbrpVar) {
        this.zze = zzbrpVar;
        return this;
    }

    public final zzdph zzf(String str, zzbmn zzbmnVar, zzbmk zzbmkVar) {
        this.zzf.put(str, zzbmnVar);
        if (zzbmkVar != null) {
            this.zzg.put(str, zzbmkVar);
        }
        return this;
    }

    public final zzdpi zzg() {
        return new zzdpi(this, null);
    }
}
