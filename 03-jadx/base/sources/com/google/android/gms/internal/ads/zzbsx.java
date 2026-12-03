package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbsx implements zzcff {
    final /* synthetic */ zzbsy zza;

    zzbsx(zzbsy zzbsyVar) {
        Objects.requireNonNull(zzbsyVar);
        this.zza = zzbsyVar;
    }

    @Override // com.google.android.gms.internal.ads.zzcff
    public final /* bridge */ /* synthetic */ void zza(Object obj) {
        final zzbru zzbruVar = (zzbru) obj;
        zzcew.zzf.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzbsw
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                com.google.android.gms.ads.internal.util.zze.zza("maybeDestroy > Destroying engine.");
                zzbru zzbruVar2 = zzbruVar;
                zzbruVar2.zzn("/result", zzbou.zzo);
                zzbruVar2.zzj();
            }
        });
    }
}
