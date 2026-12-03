package com.google.android.gms.internal.ads;

import java.util.Comparator;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgux extends zzguz {
    zzgux() {
        super(null);
    }

    static final zzguz zzf(int i) {
        if (i < 0) {
            return zzguz.zzb;
        }
        return i > 0 ? zzguz.zzc : zzguz.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzguz
    public final zzguz zza(Object obj, Object obj2, Comparator comparator) {
        return zzf(comparator.compare(obj, obj2));
    }

    @Override // com.google.android.gms.internal.ads.zzguz
    public final zzguz zzb(int i, int i2) {
        return zzf(Integer.compare(i, i2));
    }

    @Override // com.google.android.gms.internal.ads.zzguz
    public final zzguz zzc(boolean z, boolean z2) {
        return zzf(Boolean.compare(z2, z));
    }

    @Override // com.google.android.gms.internal.ads.zzguz
    public final zzguz zzd(boolean z, boolean z2) {
        return zzf(Boolean.compare(z, z2));
    }

    @Override // com.google.android.gms.internal.ads.zzguz
    public final int zze() {
        return 0;
    }
}
