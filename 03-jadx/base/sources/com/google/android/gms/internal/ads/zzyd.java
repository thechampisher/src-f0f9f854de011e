package com.google.android.gms.internal.ads;

import android.os.Looper;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzyd extends zzvs implements zzxr {
    private final zzhh zza;
    private final zzxl zzb;
    private final zztw zzc;
    private final int zzd;
    private boolean zze = true;
    private long zzf = -9223372036854775807L;
    private boolean zzg;
    private boolean zzh;
    private zzig zzi;
    private zzak zzj;
    private final zzabf zzk;

    /* synthetic */ zzyd(zzak zzakVar, zzhh zzhhVar, zzxl zzxlVar, zztw zztwVar, zzabf zzabfVar, int i, boolean z, int i2, zzv zzvVar, zzgtb zzgtbVar, byte[] bArr) {
        this.zzj = zzakVar;
        this.zza = zzhhVar;
        this.zzb = zzxlVar;
        this.zzc = zztwVar;
        this.zzk = zzabfVar;
        this.zzd = i;
    }

    private final void zzu() {
        long j = this.zzf;
        boolean z = this.zzg;
        boolean z2 = this.zzh;
        zzak zzakVarZzJ = zzJ();
        zzbf zzypVar = new zzyp(-9223372036854775807L, -9223372036854775807L, -9223372036854775807L, j, j, 0L, 0L, z, false, false, null, zzakVarZzJ, z2 ? zzakVarZzJ.zzc : null);
        if (this.zze) {
            zzypVar = new zzya(this, zzypVar);
        }
        zze(zzypVar);
    }

    @Override // com.google.android.gms.internal.ads.zzwv
    public final synchronized void zzA(zzak zzakVar) {
        this.zzj = zzakVar;
    }

    @Override // com.google.android.gms.internal.ads.zzwv
    public final void zzD(zzwr zzwrVar) {
        ((zzxz) zzwrVar).zza();
    }

    @Override // com.google.android.gms.internal.ads.zzwv
    public final zzwr zzG(zzwt zzwtVar, zzaaw zzaawVar, long j) {
        zzhi zzhiVarZza = this.zza.zza();
        zzig zzigVar = this.zzi;
        if (zzigVar != null) {
            zzhiVarZza.zze(zzigVar);
        }
        zzag zzagVar = zzJ().zzb;
        zzagVar.getClass();
        return new zzxz(zzagVar.zza, zzhiVarZza, this.zzb.zza(zzk()), this.zzc, zzh(zzwtVar), this.zzk, zzf(zzwtVar), this, zzaawVar, null, this.zzd, false, 0, null, zzfk.zzq(-9223372036854775807L), null);
    }

    @Override // com.google.android.gms.internal.ads.zzwv
    public final synchronized zzak zzJ() {
        return this.zzj;
    }

    @Override // com.google.android.gms.internal.ads.zzvs
    protected final void zza(zzig zzigVar) {
        this.zzi = zzigVar;
        Looper.myLooper().getClass();
        zzk();
        zzu();
    }

    @Override // com.google.android.gms.internal.ads.zzxr
    public final void zzb(long j, zzagj zzagjVar, boolean z) {
        if (j == -9223372036854775807L) {
            j = this.zzf;
        }
        boolean zZzb = zzagjVar.zzb();
        if (!this.zze && this.zzf == j && this.zzg == zZzb && this.zzh == z) {
            return;
        }
        this.zzf = j;
        this.zzg = zZzb;
        this.zzh = z;
        this.zze = false;
        zzu();
    }

    @Override // com.google.android.gms.internal.ads.zzvs
    protected final void zzd() {
    }

    @Override // com.google.android.gms.internal.ads.zzwv
    public final void zzt() {
    }
}
