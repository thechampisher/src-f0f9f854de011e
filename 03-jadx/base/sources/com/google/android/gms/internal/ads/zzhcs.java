package com.google.android.gms.internal.ads;

import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhcs {
    private boolean zza;

    @Nullable
    private final zzhde zzc;
    private final zzhcq zzb = zzhcq.zza;
    private zzhct zzd = null;

    @Nullable
    private zzhcu zze = null;

    /* synthetic */ zzhcs(zzhde zzhdeVar, byte[] bArr) {
        this.zzc = zzhdeVar;
    }

    public final zzhcs zza() {
        zzhcu zzhcuVar = this.zze;
        if (zzhcuVar != null) {
            zzhcuVar.zzc();
        }
        this.zza = true;
        return this;
    }

    public final zzhcs zzb() {
        this.zzd = zzhct.zza;
        return this;
    }

    final /* synthetic */ boolean zzc() {
        return this.zza;
    }

    final /* synthetic */ void zzd(boolean z) {
        this.zza = false;
    }

    final /* synthetic */ zzhcq zze() {
        return this.zzb;
    }

    final /* synthetic */ zzhde zzf() {
        return this.zzc;
    }

    final /* synthetic */ zzhct zzg() {
        return this.zzd;
    }

    final /* synthetic */ zzhcu zzh() {
        return this.zze;
    }

    final /* synthetic */ void zzi(zzhcu zzhcuVar) {
        this.zze = zzhcuVar;
    }
}
