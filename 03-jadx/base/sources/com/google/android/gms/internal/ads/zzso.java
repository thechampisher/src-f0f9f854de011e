package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzso {
    private final Context zza;
    private zzsw zzb;
    private zzqa zzc;
    private zzsu zzd;

    public zzso(Context context) {
        this.zza = context != null ? context.getApplicationContext() : null;
        this.zzb = zzsw.zza;
        if (context == null) {
            this.zzc = zzqa.zza;
        }
    }

    public final zzso zza(zzsw zzswVar) {
        this.zzb = zzswVar;
        return this;
    }

    final zzso zzb(zzqa zzqaVar) {
        if (this.zza == null) {
            this.zzc = zzqaVar;
        }
        return this;
    }

    public final zzsq zzc() {
        if (this.zzd == null) {
            this.zzd = new zzsu(this.zza);
        }
        return new zzsq(this, null);
    }

    final /* synthetic */ Context zzd() {
        return this.zza;
    }

    final /* synthetic */ zzqa zze() {
        return this.zzc;
    }

    public final zzso zzf(zzsu zzsuVar) {
        this.zzd = zzsuVar;
        return this;
    }

    final /* synthetic */ zzsu zzg() {
        return this.zzd;
    }
}
