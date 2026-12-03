package com.google.android.gms.internal.ads;

import java.lang.reflect.InvocationTargetException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbbt extends zzbcp {
    private final long zzh;

    public zzbbt(zzbbc zzbbcVar, String str, String str2, zzaww zzawwVar, long j, int i, int i2) {
        super(zzbbcVar, "y0L1OSEMWW8/imV1M3pvQITWJfkGk5GAMqJuL5aNLdq8sTbK6BFpI8/D5pLc65zr", "dBSRUGPKY8JzIPoAEV0GB9RkRHGvAJPAM3BhqN1QQjE=", zzawwVar, i, 25);
        this.zzh = j;
    }

    @Override // com.google.android.gms.internal.ads.zzbcp
    protected final void zza() throws IllegalAccessException, InvocationTargetException {
        long jLongValue = ((Long) this.zze.invoke(null, null)).longValue();
        zzaww zzawwVar = this.zzd;
        synchronized (zzawwVar) {
            zzawwVar.zzac(jLongValue);
            long j = this.zzh;
            if (j != 0) {
                zzawwVar.zzk(jLongValue - j);
                zzawwVar.zzn(j);
            }
        }
    }
}
