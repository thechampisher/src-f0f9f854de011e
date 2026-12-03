package com.google.android.gms.internal.ads;

import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzwf {
    private final Map zza = new HashMap();
    private final Map zzb = new HashMap();
    private zzhh zzc;

    public zzwf(zzafl zzaflVar, zzamt zzamtVar) {
    }

    public final void zza(zzhh zzhhVar) {
        if (zzhhVar != this.zzc) {
            this.zzc = zzhhVar;
            this.zza.clear();
            this.zzb.clear();
        }
    }
}
