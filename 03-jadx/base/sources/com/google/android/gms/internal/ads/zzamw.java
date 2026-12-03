package com.google.android.gms.internal.ads;

import android.util.SparseArray;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzamw implements zzafi {
    private final zzafi zzb;
    private final zzamt zzc;
    private final SparseArray zzd = new SparseArray();
    private boolean zze;

    public zzamw(zzafi zzafiVar, zzamt zzamtVar) {
        this.zzb = zzafiVar;
        this.zzc = zzamtVar;
    }

    @Override // com.google.android.gms.internal.ads.zzafi
    public final zzags zzu(int i, int i2) {
        if (i2 != 3) {
            this.zze = true;
            return this.zzb.zzu(i, i2);
        }
        SparseArray sparseArray = this.zzd;
        zzamy zzamyVar = (zzamy) sparseArray.get(i);
        if (zzamyVar != null) {
            return zzamyVar;
        }
        zzamy zzamyVar2 = new zzamy(this.zzb.zzu(i, 3), this.zzc);
        sparseArray.put(i, zzamyVar2);
        return zzamyVar2;
    }

    @Override // com.google.android.gms.internal.ads.zzafi
    public final void zzv() {
        this.zzb.zzv();
        if (!this.zze) {
            return;
        }
        int i = 0;
        while (true) {
            SparseArray sparseArray = this.zzd;
            if (i >= sparseArray.size()) {
                return;
            }
            ((zzamy) sparseArray.valueAt(i)).zzf(true);
            i++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzafi
    public final void zzw(zzagj zzagjVar) {
        this.zzb.zzw(zzagjVar);
    }
}
