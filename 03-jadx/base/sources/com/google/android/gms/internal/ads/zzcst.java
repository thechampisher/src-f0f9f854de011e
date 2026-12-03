package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcst implements zzhas {
    final /* synthetic */ zzcta zza;

    zzcst(zzcta zzctaVar) {
        Objects.requireNonNull(zzctaVar);
        this.zza = zzctaVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        zzcta zzctaVar = this.zza;
        zzctaVar.zzu().zzb(zzctaVar.zzt().zzb(zzctaVar.zzr(), zzctaVar.zzs(), false, "", (String) obj, zzctaVar.zzs().zzc, null, null), true == com.google.android.gms.ads.internal.zzt.zzh().zzs(zzctaVar.zzq()) ? 2 : 1);
    }
}
