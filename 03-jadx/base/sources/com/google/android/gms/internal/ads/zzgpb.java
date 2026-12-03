package com.google.android.gms.internal.ads;

import android.app.AppOpsManager$OnOpActiveChangedListener;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgpb implements AppOpsManager$OnOpActiveChangedListener {
    final /* synthetic */ zzgpd zza;

    zzgpb(zzgpd zzgpdVar) {
        Objects.requireNonNull(zzgpdVar);
        this.zza = zzgpdVar;
    }

    public final void onOpActiveChanged(String str, int i, String str2, boolean z) {
        zzgpd zzgpdVar = this.zza;
        synchronized (zzgpdVar) {
            try {
                if (z) {
                    zzgpdVar.zzg(System.currentTimeMillis());
                    zzgpdVar.zzj(true);
                } else {
                    long jCurrentTimeMillis = System.currentTimeMillis();
                    if (zzgpdVar.zzh() > 0 && jCurrentTimeMillis >= zzgpdVar.zzh()) {
                        zzgpdVar.zzi(jCurrentTimeMillis - zzgpdVar.zzh());
                    }
                    zzgpdVar.zzj(false);
                }
            } catch (Throwable th) {
                throw th;
            }
        }
    }
}
