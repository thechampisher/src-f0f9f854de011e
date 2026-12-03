package com.google.android.gms.internal.ads;

import android.net.Uri;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public interface zzafl {
    static {
        int i = zzafk.zza;
    }

    zzaff[] zza();

    default zzaff[] zzb(Uri uri, Map map) {
        return zza();
    }
}
