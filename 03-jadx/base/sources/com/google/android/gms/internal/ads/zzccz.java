package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.common.util.Clock;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzccz {
    private Context zza;
    private Clock zzb;
    private com.google.android.gms.ads.internal.util.zzg zzc;
    private zzcde zzd;

    private zzccz() {
        throw null;
    }

    /* synthetic */ zzccz(byte[] bArr) {
    }

    public final zzccz zzc(com.google.android.gms.ads.internal.util.zzg zzgVar) {
        this.zzc = zzgVar;
        return this;
    }

    public final zzccz zzd(zzcde zzcdeVar) {
        this.zzd = zzcdeVar;
        return this;
    }

    public final zzcdf zze() {
        zzimc.zzc(this.zza, Context.class);
        zzimc.zzc(this.zzb, Clock.class);
        zzimc.zzc(this.zzc, com.google.android.gms.ads.internal.util.zzg.class);
        zzimc.zzc(this.zzd, zzcde.class);
        return new zzcda(this.zza, this.zzb, this.zzc, this.zzd);
    }

    public final zzccz zza(Context context) {
        context.getClass();
        this.zza = context;
        return this;
    }

    public final zzccz zzb(Clock clock) {
        clock.getClass();
        this.zzb = clock;
        return this;
    }
}
