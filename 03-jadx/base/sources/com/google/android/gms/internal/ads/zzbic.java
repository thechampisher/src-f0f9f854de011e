package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@Deprecated
public final class zzbic {
    public static boolean zza(zzbik zzbikVar, zzbih zzbihVar, String... strArr) {
        if (zzbihVar == null) {
            return false;
        }
        zzbikVar.zzb(zzbihVar, com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime(), strArr);
        return true;
    }
}
