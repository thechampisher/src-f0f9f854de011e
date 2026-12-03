package com.google.mlkit.nl.translate.internal;

/* JADX INFO: compiled from: com.google.mlkit:translate@@17.0.3 */
/* JADX INFO: loaded from: classes8.dex */
public final class zzy {
    private double zza;

    static /* bridge */ /* synthetic */ void zzb(zzy zzyVar) {
        double dMax = Math.max(zzyVar.zza, 0.5d);
        double d = dMax + dMax;
        zzyVar.zza = d;
        if (d > 60.0d) {
            zzyVar.zza = 60.0d;
            d = 60.0d;
        }
        zzyVar.zza = d + (Math.random() * zzyVar.zza);
    }
}
