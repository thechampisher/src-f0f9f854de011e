package com.google.android.gms.internal.mlkit_translate;

/* JADX INFO: compiled from: com.google.mlkit:translate@@17.0.3 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzwj {
    private static zzwj zza;

    private zzwj() {
    }

    public static synchronized zzwj zza() {
        if (zza == null) {
            zza = new zzwj();
        }
        return zza;
    }

    public static final boolean zzb() {
        zza();
        return Boolean.parseBoolean("");
    }
}
