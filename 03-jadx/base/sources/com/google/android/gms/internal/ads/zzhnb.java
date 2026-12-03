package com.google.android.gms.internal.ads;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhnb extends RuntimeException {
    public zzhnb(String str) {
        super(str);
    }

    public static Object zza(zzhna zzhnaVar) {
        try {
            return zzhnaVar.zza();
        } catch (Exception e) {
            throw new zzhnb(e);
        }
    }

    public zzhnb(String str, Throwable th) {
        super(str, th);
    }

    public zzhnb(Throwable th) {
        super(th);
    }
}
