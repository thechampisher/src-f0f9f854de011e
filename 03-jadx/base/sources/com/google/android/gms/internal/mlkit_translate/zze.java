package com.google.android.gms.internal.mlkit_translate;

import java.io.Serializable;
import javax.annotation.CheckForNull;

/* JADX INFO: compiled from: com.google.mlkit:translate@@17.0.3 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zze implements Serializable {
    zze() {
    }

    public static zze zzb() {
        return zza.zza;
    }

    public static zze zzc(@CheckForNull Object obj) {
        return new zzg(obj);
    }

    public abstract boolean zza();
}
