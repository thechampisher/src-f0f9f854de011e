package com.google.android.gms.internal.ads;

import android.content.Context;
import android.text.TextUtils;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzefp implements zzdfc {
    private final Context zza;
    private final zzcde zzb;

    zzefp(Context context, zzcde zzcdeVar) {
        this.zza = context;
        this.zzb = zzcdeVar;
    }

    @Override // com.google.android.gms.internal.ads.zzdfc
    public final void zzdP(zzcai zzcaiVar) {
    }

    @Override // com.google.android.gms.internal.ads.zzdfc
    public final void zzdQ(zzfjv zzfjvVar) {
        String str = zzfjvVar.zzb.zzb.zze;
        if (TextUtils.isEmpty(str)) {
            return;
        }
        zzcde zzcdeVar = this.zzb;
        Context context = this.zza;
        zzcdeVar.zzc(context, zzfjvVar.zza.zza.zzd);
        zzcdeVar.zzm(context, str);
    }
}
