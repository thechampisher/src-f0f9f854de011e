package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzilm {
    public static zzilm zzb(Class cls) {
        return System.getProperty("java.vm.name").equalsIgnoreCase("Dalvik") ? new zzilh(cls.getSimpleName()) : new zzilj(cls.getSimpleName());
    }

    public abstract void zza(String str);
}
