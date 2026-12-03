package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzazs implements Runnable {
    final /* synthetic */ zzazt zza;

    zzazs(zzazt zzaztVar) {
        Objects.requireNonNull(zzaztVar);
        this.zza = zzaztVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        boolean zBooleanValue;
        zzazt zzaztVar = this.zza;
        if (zzaztVar.zzb != null) {
            return;
        }
        synchronized (zzazt.zzd) {
            if (zzaztVar.zzb != null) {
                return;
            }
            boolean z = false;
            try {
                zBooleanValue = ((Boolean) zzbhv.zzdu.zze()).booleanValue();
            } catch (IllegalStateException unused) {
                zBooleanValue = false;
            }
            if (zBooleanValue) {
                try {
                    zzazt.zza = zzfyd.zzb(this.zza.zzb().zza, "ADSHIELD", null);
                } catch (Throwable unused2) {
                }
            }
            z = zBooleanValue;
            this.zza.zzb = Boolean.valueOf(z);
            zzazt.zzd.open();
        }
    }
}
