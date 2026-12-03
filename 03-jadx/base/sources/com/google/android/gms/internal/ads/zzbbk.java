package com.google.android.gms.internal.ads;

import android.app.AppOpsManager$OnOpActiveChangedListener;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbbk implements AppOpsManager$OnOpActiveChangedListener {
    final /* synthetic */ zzbbl zza;

    zzbbk(zzbbl zzbblVar) {
        Objects.requireNonNull(zzbblVar);
        this.zza = zzbblVar;
    }

    public final void onOpActiveChanged(String str, int i, String str2, boolean z) {
        if (z) {
            zzbbl zzbblVar = this.zza;
            zzbblVar.zze(System.currentTimeMillis());
            zzbblVar.zzh(true);
            return;
        }
        zzbbl zzbblVar2 = this.zza;
        long jZzf = zzbblVar2.zzf();
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jZzf > 0 && jCurrentTimeMillis >= zzbblVar2.zzf()) {
            zzbblVar2.zzg(jCurrentTimeMillis - zzbblVar2.zzf());
        }
        zzbblVar2.zzh(false);
    }
}
