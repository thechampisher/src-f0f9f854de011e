package com.google.android.gms.internal.ads;

import java.util.ArrayList;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzha implements zzhi {
    private final boolean zza;
    private final ArrayList zzb = new ArrayList(1);
    private int zzc;
    private zzhm zzd;

    protected zzha(boolean z) {
        this.zza = z;
    }

    protected final void zzf(zzhm zzhmVar) {
        for (int i = 0; i < this.zzc; i++) {
            ((zzig) this.zzb.get(i)).zza(this, zzhmVar, this.zza);
        }
    }

    protected final void zzg(zzhm zzhmVar) {
        this.zzd = zzhmVar;
        for (int i = 0; i < this.zzc; i++) {
            ((zzig) this.zzb.get(i)).zzb(this, zzhmVar, this.zza);
        }
    }

    protected final void zzh(int i) {
        zzhm zzhmVar = this.zzd;
        String str = zzfk.zza;
        for (int i2 = 0; i2 < this.zzc; i2++) {
            ((zzig) this.zzb.get(i2)).zzc(this, zzhmVar, this.zza, i);
        }
    }

    protected final void zzi() {
        zzhm zzhmVar = this.zzd;
        String str = zzfk.zza;
        for (int i = 0; i < this.zzc; i++) {
            ((zzig) this.zzb.get(i)).zzd(this, zzhmVar, this.zza);
        }
        this.zzd = null;
    }

    @Override // com.google.android.gms.internal.ads.zzhi
    public final void zze(zzig zzigVar) {
        zzigVar.getClass();
        ArrayList arrayList = this.zzb;
        if (arrayList.contains(zzigVar)) {
            return;
        }
        arrayList.add(zzigVar);
        this.zzc++;
    }
}
