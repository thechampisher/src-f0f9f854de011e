package com.google.android.gms.internal.ads;

import androidx.collection.SimpleArrayMap;
import java.util.ArrayList;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdpi {
    public static final zzdpi zza = new zzdpi(new zzdph());
    private final zzbmh zzb;
    private final zzbme zzc;
    private final zzbmu zzd;
    private final zzbmr zze;
    private final zzbrp zzf;
    private final SimpleArrayMap zzg;
    private final SimpleArrayMap zzh;

    private zzdpi(zzdph zzdphVar) {
        this.zzb = zzdphVar.zza;
        this.zzc = zzdphVar.zzb;
        this.zzd = zzdphVar.zzc;
        this.zzg = new SimpleArrayMap(zzdphVar.zzf);
        this.zzh = new SimpleArrayMap(zzdphVar.zzg);
        this.zze = zzdphVar.zzd;
        this.zzf = zzdphVar.zze;
    }

    /* synthetic */ zzdpi(zzdph zzdphVar, byte[] bArr) {
        this(zzdphVar);
    }

    public final zzbmh zza() {
        return this.zzb;
    }

    public final zzbme zzb() {
        return this.zzc;
    }

    public final zzbmu zzc() {
        return this.zzd;
    }

    public final zzbmr zzd() {
        return this.zze;
    }

    public final zzbrp zze() {
        return this.zzf;
    }

    public final zzbmn zzf(String str) {
        if (str == null) {
            return null;
        }
        return (zzbmn) this.zzg.get(str);
    }

    public final zzbmk zzg(String str) {
        return (zzbmk) this.zzh.get(str);
    }

    public final ArrayList zzh() {
        ArrayList arrayList = new ArrayList();
        if (this.zzd != null) {
            arrayList.add(Integer.toString(6));
        }
        if (this.zzb != null) {
            arrayList.add(Integer.toString(1));
        }
        if (this.zzc != null) {
            arrayList.add(Integer.toString(2));
        }
        if (!this.zzg.isEmpty()) {
            arrayList.add(Integer.toString(3));
        }
        if (this.zzf != null) {
            arrayList.add(Integer.toString(7));
        }
        return arrayList;
    }

    public final ArrayList zzi() {
        SimpleArrayMap simpleArrayMap = this.zzg;
        ArrayList arrayList = new ArrayList(simpleArrayMap.getSize());
        for (int i = 0; i < simpleArrayMap.getSize(); i++) {
            arrayList.add((String) simpleArrayMap.keyAt(i));
        }
        return arrayList;
    }
}
