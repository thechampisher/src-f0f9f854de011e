package com.google.android.gms.internal.ads;

import java.io.Serializable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzgsh implements Serializable {
    zzgsh() {
    }

    public static zzgsh zzc() {
        return zzgrq.zza;
    }

    public static zzgsh zzd(Object obj) {
        return obj == null ? zzgrq.zza : new zzgso(obj);
    }

    public abstract Object zza(Object obj);

    public abstract zzgsh zzb(zzgsa zzgsaVar);
}
