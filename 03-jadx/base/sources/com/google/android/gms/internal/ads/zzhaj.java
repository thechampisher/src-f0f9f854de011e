package com.google.android.gms.internal.ads;

import java.util.concurrent.Callable;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzhaj extends zzgzx {
    private zzhai zza;

    zzhaj(zzgvi zzgviVar, boolean z, Executor executor, Callable callable) {
        super(zzgviVar, z, false);
        this.zza = new zzhah(this, callable, executor);
        zze();
    }

    @Override // com.google.android.gms.internal.ads.zzgzx
    final void zzA(int i) {
        super.zzA(i);
        if (i == 1) {
            this.zza = null;
        }
    }

    final /* synthetic */ void zzD(zzhai zzhaiVar) {
        this.zza = null;
    }

    @Override // com.google.android.gms.internal.ads.zzgzo
    protected final void zzi() {
        zzhai zzhaiVar = this.zza;
        if (zzhaiVar != null) {
            zzhaiVar.zzh();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzgzx
    final void zzw(int i, Object obj) {
    }

    @Override // com.google.android.gms.internal.ads.zzgzx
    final void zzx() {
        zzhai zzhaiVar = this.zza;
        if (zzhaiVar != null) {
            zzhaiVar.zze();
        }
    }
}
