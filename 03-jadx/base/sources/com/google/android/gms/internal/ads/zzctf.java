package com.google.android.gms.internal.ads;

import java.util.Map;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzctf implements zzbov {
    final /* synthetic */ zzctg zza;

    zzctf(zzctg zzctgVar) {
        Objects.requireNonNull(zzctgVar);
        this.zza = zzctgVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbov
    public final void zza(Object obj, Map map) {
        zzctg zzctgVar = this.zza;
        if (zzctgVar.zze(map)) {
            zzctgVar.zzf().execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzcte
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zza.zzg().zzm();
                }
            });
        }
    }
}
