package com.google.android.gms.internal.mlkit_translate;

/* JADX INFO: compiled from: com.google.mlkit:translate@@17.0.3 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzvl {
    private static zzvk zza;

    public static synchronized zzuy zza(zzus zzusVar) {
        if (zza == null) {
            zza = new zzvk(null);
        }
        return (zzuy) zza.get(zzusVar);
    }

    public static synchronized zzuy zzb(String str) {
        return zza(zzus.zzd("translate").zzd());
    }
}
