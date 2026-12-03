package com.google.android.gms.internal.ads;

import android.content.Context;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzell implements zzdmt {
    final /* synthetic */ zzela zza;
    final /* synthetic */ zzfjk zzb;

    zzell(zzelm zzelmVar, zzela zzelaVar, zzfjk zzfjkVar) {
        this.zza = zzelaVar;
        this.zzb = zzfjkVar;
        Objects.requireNonNull(zzelmVar);
    }

    @Override // com.google.android.gms.internal.ads.zzdmt
    public final void zza(boolean z, Context context, zzdcj zzdcjVar) throws zzdms {
        try {
            zzflb zzflbVar = (zzflb) this.zza.zzb;
            zzflbVar.zzs(z);
            zzflbVar.zzz(context);
        } catch (zzfkk e) {
            throw new zzdms(e.getCause());
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdmt
    public final zzfjk zzb() {
        return this.zzb;
    }
}
