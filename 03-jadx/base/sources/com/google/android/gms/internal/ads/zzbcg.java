package com.google.android.gms.internal.ads;

import java.lang.reflect.InvocationTargetException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbcg extends zzbcp {
    private final boolean zzh;

    public zzbcg(zzbbc zzbbcVar, String str, String str2, zzaww zzawwVar, int i, int i2) {
        super(zzbbcVar, "NrTiKoqiGsnW0YmEvrYFxN8MEHR3HtreklnLu5ZS2/gdKln4kN9VtqKQ3DYD1lNw", "GRpsnBes2qRtyDPKutW4bBWph7anTp6FUrz2DgBHtv0=", zzawwVar, i, 61);
        this.zzh = zzbbcVar.zzj();
    }

    @Override // com.google.android.gms.internal.ads.zzbcp
    protected final void zza() throws IllegalAccessException, InvocationTargetException {
        long jLongValue = ((Long) this.zze.invoke(null, this.zza.zzb(), Boolean.valueOf(this.zzh))).longValue();
        zzaww zzawwVar = this.zzd;
        synchronized (zzawwVar) {
            zzawwVar.zzQ(jLongValue);
        }
    }
}
