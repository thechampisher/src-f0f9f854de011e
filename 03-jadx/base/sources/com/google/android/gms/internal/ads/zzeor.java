package com.google.android.gms.internal.ads;

import com.google.android.gms.common.util.Clock;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeor {
    private zzeoi zza;

    zzeor() {
    }

    private zzeor(zzeoi zzeoiVar) {
        this.zza = zzeoiVar;
    }

    public static zzeor zza(zzeoi zzeoiVar) {
        return new zzeor(zzeoiVar);
    }

    public final zzeoi zzb(Clock clock, zzeok zzeokVar, zzelc zzelcVar, zzfrf zzfrfVar) {
        zzeoi zzeoiVar = this.zza;
        return zzeoiVar != null ? zzeoiVar : new zzeoi(clock, zzeokVar, zzelcVar, zzfrfVar);
    }
}
