package com.google.android.gms.internal.ads;

import java.io.EOFException;
import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzafc implements zzags {
    private final byte[] zza = new byte[4096];

    @Override // com.google.android.gms.internal.ads.zzags
    public final int zzb(zzj zzjVar, int i, boolean z, int i2) throws IOException {
        int iZza = zzjVar.zza(this.zza, 0, Math.min(4096, i));
        if (iZza != -1) {
            return iZza;
        }
        if (z) {
            return -1;
        }
        throw new EOFException();
    }

    @Override // com.google.android.gms.internal.ads.zzags
    public final void zzd(zzes zzesVar, int i, int i2) {
        zzesVar.zzk(i);
    }

    @Override // com.google.android.gms.internal.ads.zzags
    public final void zze(long j, int i, int i2, int i3, zzagr zzagrVar) {
    }

    @Override // com.google.android.gms.internal.ads.zzags
    public final void zzz(zzv zzvVar) {
    }
}
