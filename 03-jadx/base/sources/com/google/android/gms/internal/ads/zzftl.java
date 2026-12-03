package com.google.android.gms.internal.ads;

import android.view.View;
import java.util.UUID;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzftl {
    public static zzftl zze(zzftm zzftmVar, zzftn zzftnVar) {
        zzfvj.zza();
        return new zzftp(zzftmVar, zzftnVar, UUID.randomUUID().toString());
    }

    public abstract void zza();

    public abstract void zzb(View view);

    public abstract void zzc();

    public abstract void zzd(View view, zzfts zzftsVar, String str);
}
