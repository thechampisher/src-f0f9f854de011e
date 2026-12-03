package com.google.android.gms.internal.ads;

import android.content.Context;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzacq {
    private final Context zza;
    private final zzadc zzb;
    private zzbs zzc;
    private boolean zzd;
    private boolean zzf;
    private long zzg = 15000;
    private final zzadd zzh = new zzadd(1.0f);
    private zzdo zze = zzdo.zza;

    public zzacq(Context context, zzadc zzadcVar) {
        this.zza = context.getApplicationContext();
        this.zzb = zzadcVar;
    }

    public final zzacq zza(boolean z) {
        this.zzd = true;
        return this;
    }

    public final zzacq zzb(zzdo zzdoVar) {
        this.zze = zzdoVar;
        return this;
    }

    public final zzacq zzc(long j) {
        this.zzg = j;
        return this;
    }

    public final zzacy zzd() {
        zzgsj.zzi(!this.zzf);
        if (this.zzc == null) {
            this.zzc = new zzacw(false);
        }
        zzacy zzacyVar = new zzacy(this, null);
        this.zzf = true;
        return zzacyVar;
    }

    final /* synthetic */ Context zze() {
        return this.zza;
    }

    final /* synthetic */ zzadc zzf() {
        return this.zzb;
    }

    final /* synthetic */ zzbs zzg() {
        return this.zzc;
    }

    final /* synthetic */ boolean zzh() {
        return this.zzd;
    }

    final /* synthetic */ zzdo zzi() {
        return this.zze;
    }

    final /* synthetic */ long zzj() {
        return this.zzg;
    }

    final /* synthetic */ zzadd zzk() {
        return this.zzh;
    }
}
