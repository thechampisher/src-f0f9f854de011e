package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Bundle;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdbf {
    private Context zza;
    private zzfkd zzb;
    private Bundle zzc;
    private zzfjw zzd;
    private zzdaz zze;
    private zzelc zzf;

    public final zzdbf zza(Context context) {
        this.zza = context;
        return this;
    }

    public final zzdbf zzb(zzfkd zzfkdVar) {
        this.zzb = zzfkdVar;
        return this;
    }

    public final zzdbf zzc(Bundle bundle) {
        this.zzc = bundle;
        return this;
    }

    public final zzdbf zzd(zzdaz zzdazVar) {
        this.zze = zzdazVar;
        return this;
    }

    public final zzdbg zze() {
        return new zzdbg(this, null);
    }

    public final zzdbf zzf(zzfjw zzfjwVar) {
        this.zzd = zzfjwVar;
        return this;
    }

    public final zzdbf zzg(zzelc zzelcVar) {
        this.zzf = zzelcVar;
        return this;
    }

    final /* synthetic */ Context zzh() {
        return this.zza;
    }

    final /* synthetic */ zzfkd zzi() {
        return this.zzb;
    }

    final /* synthetic */ Bundle zzj() {
        return this.zzc;
    }

    final /* synthetic */ zzfjw zzk() {
        return this.zzd;
    }

    final /* synthetic */ zzdaz zzl() {
        return this.zze;
    }

    final /* synthetic */ zzelc zzm() {
        return this.zzf;
    }
}
