package com.google.android.gms.internal.ads;

import android.util.SparseArray;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zznh {
    private final zzs zza;
    private final SparseArray zzb;

    public zznh(zzs zzsVar, SparseArray sparseArray) {
        this.zza = zzsVar;
        SparseArray sparseArray2 = new SparseArray(zzsVar.zzb());
        for (int i = 0; i < zzsVar.zzb(); i++) {
            int iZzc = zzsVar.zzc(i);
            zzng zzngVar = (zzng) sparseArray.get(iZzc);
            zzngVar.getClass();
            sparseArray2.append(iZzc, zzngVar);
        }
        this.zzb = sparseArray2;
    }

    public final zzng zza(int i) {
        zzng zzngVar = (zzng) this.zzb.get(i);
        zzngVar.getClass();
        return zzngVar;
    }

    public final boolean zzb(int i) {
        return this.zza.zza(i);
    }

    public final int zzc() {
        return this.zza.zzb();
    }

    public final int zzd(int i) {
        return this.zza.zzc(i);
    }
}
