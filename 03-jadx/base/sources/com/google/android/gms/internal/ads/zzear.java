package com.google.android.gms.internal.ads;

import java.util.Objects;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzear implements zzhas {
    final /* synthetic */ zzebb zza;

    zzear(zzebb zzebbVar) {
        Objects.requireNonNull(zzebbVar);
        this.zza = zzebbVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        synchronized (this) {
            zzebb zzebbVar = this.zza;
            zzebbVar.zzn(true);
            zzebbVar.zzm("com.google.android.gms.ads.MobileAds", false, "Internal Error.", (int) (com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - zzebbVar.zzo()));
            zzebbVar.zzp().zzd(new Exception());
        }
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(@Nullable Object obj) {
        final String str = (String) obj;
        synchronized (this) {
            zzebb zzebbVar = this.zza;
            zzebbVar.zzn(true);
            zzebbVar.zzm("com.google.android.gms.ads.MobileAds", true, "", (int) (com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - zzebbVar.zzo()));
            zzebbVar.zzq().execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzeaq
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zza.zzl(str);
                }
            });
        }
    }
}
