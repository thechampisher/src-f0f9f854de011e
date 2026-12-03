package com.google.android.gms.internal.ads;

import android.view.View;
import java.lang.reflect.InvocationTargetException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbcm extends zzbcp {
    private final View zzh;

    public zzbcm(zzbbc zzbbcVar, String str, String str2, zzaww zzawwVar, int i, int i2, View view) {
        super(zzbbcVar, "K/Oo81d3D7QQWAvkxOkmH49qSlOsGQFHscMya6S21HBqr+GdnpBDhLtEJWB1CCZB", "Ge8je/arysmNa4UdtKuRe+4JSpIyhDOrTZ5OtsYb5ag=", zzawwVar, i, 57);
        this.zzh = view;
    }

    @Override // com.google.android.gms.internal.ads.zzbcp
    protected final void zza() throws IllegalAccessException, InvocationTargetException {
        View view = this.zzh;
        if (view != null) {
            Boolean bool = (Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzen);
            Boolean bool2 = (Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmq);
            zzbbg zzbbgVar = new zzbbg((String) this.zze.invoke(null, view, this.zza.zzb().getResources().getDisplayMetrics(), bool, bool2));
            zzaxu zzaxuVarZza = zzaxv.zza();
            zzaxuVarZza.zzb(zzbbgVar.zza.longValue());
            zzaxuVarZza.zzc(zzbbgVar.zzb.longValue());
            zzaxuVarZza.zzd(zzbbgVar.zzc.longValue());
            if (bool2.booleanValue()) {
                zzaxuVarZza.zza(zzbbgVar.zze.longValue());
            }
            if (bool.booleanValue()) {
                zzaxuVarZza.zze(zzbbgVar.zzd.longValue());
            }
            this.zzd.zzM((zzaxv) zzaxuVarZza.zzbu());
        }
    }
}
