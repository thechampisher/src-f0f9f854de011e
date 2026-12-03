package com.google.android.gms.internal.ads;

import java.util.Comparator;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzguz {
    private static final zzguz zza = new zzgux();
    private static final zzguz zzb = new zzguy(-1);
    private static final zzguz zzc = new zzguy(1);

    /* synthetic */ zzguz(byte[] bArr) {
    }

    public static zzguz zzg() {
        return zza;
    }

    public abstract zzguz zza(Object obj, Object obj2, Comparator comparator);

    public abstract zzguz zzb(int i, int i2);

    public abstract zzguz zzc(boolean z, boolean z2);

    public abstract zzguz zzd(boolean z, boolean z2);

    public abstract int zze();
}
