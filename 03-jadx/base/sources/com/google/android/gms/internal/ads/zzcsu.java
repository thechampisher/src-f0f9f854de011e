package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzcsu implements zzhas {
    final /* synthetic */ String zza;
    final /* synthetic */ zzcta zzb;

    zzcsu(zzcta zzctaVar, String str) {
        this.zza = str;
        Objects.requireNonNull(zzctaVar);
        this.zzb = zzctaVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        zzcta zzctaVar = this.zzb;
        zzctaVar.zzu().zza(zzctaVar.zzt().zzb(zzctaVar.zzr(), zzctaVar.zzs(), false, this.zza, null, zzctaVar.zzp(), zzctaVar.zzw(), zzctaVar.zzx()), null);
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        String str = this.zza;
        String str2 = (String) obj;
        zzcta zzctaVar = this.zzb;
        zzctaVar.zzu().zza(zzctaVar.zzt().zzb(zzctaVar.zzr(), zzctaVar.zzs(), false, str, str2, zzctaVar.zzp(), zzctaVar.zzw(), zzctaVar.zzx()), zzctaVar.zzv());
    }
}
