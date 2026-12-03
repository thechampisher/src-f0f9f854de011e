package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzxp extends zzafv {
    private final zzyk zza;
    private final zzafc zzb;
    private final AtomicReference zzc;

    zzxp(zzyk zzykVar) {
        super(zzykVar);
        this.zza = zzykVar;
        this.zzb = new zzafc();
        this.zzc = new AtomicReference(zzxo.PASS_THROUGH);
    }

    private final zzags zzh() {
        return this.zzc.get() == zzxo.DISCARDING ? this.zzb : this.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzafv, com.google.android.gms.internal.ads.zzags
    public final int zza(zzj zzjVar, int i, boolean z) throws IOException {
        return zzh().zza(zzjVar, i, z);
    }

    @Override // com.google.android.gms.internal.ads.zzafv, com.google.android.gms.internal.ads.zzags
    public final int zzb(zzj zzjVar, int i, boolean z, int i2) throws IOException {
        return zzh().zzb(zzjVar, i, z, 0);
    }

    @Override // com.google.android.gms.internal.ads.zzafv, com.google.android.gms.internal.ads.zzags
    public final void zzc(zzes zzesVar, int i) {
        zzh().zzc(zzesVar, i);
    }

    @Override // com.google.android.gms.internal.ads.zzafv, com.google.android.gms.internal.ads.zzags
    public final void zzd(zzes zzesVar, int i, int i2) {
        zzh().zzd(zzesVar, i, i2);
    }

    @Override // com.google.android.gms.internal.ads.zzafv, com.google.android.gms.internal.ads.zzags
    public final void zze(long j, int i, int i2, int i3, zzagr zzagrVar) {
        zzh().zze(j, i, i2, i3, zzagrVar);
        AtomicReference atomicReference = this.zzc;
        if (atomicReference.get() == zzxo.DISCARD_AFTER_NEXT_SAMPLE_METADATA) {
            this.zza.zzg(false);
            atomicReference.set(zzxo.DISCARDING);
        }
    }

    final boolean zzf() {
        return this.zzc.get() == zzxo.PASS_THROUGH;
    }
}
