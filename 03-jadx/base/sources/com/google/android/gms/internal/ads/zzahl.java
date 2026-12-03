package com.google.android.gms.internal.ads;

import androidx.media3.common.MimeTypes;
import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzahl implements zzaff {
    private final zzes zza = new zzes(4);
    private final zzagl zzb = new zzagl(-1, -1, MimeTypes.IMAGE_AVIF);

    private final boolean zzh(zzafg zzafgVar, int i) throws IOException {
        zzes zzesVar = this.zza;
        zzesVar.zza(4);
        ((zzaew) zzafgVar).zzh(zzesVar.zzi(), 0, 4, false);
        return zzesVar.zzz() == ((long) i);
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final boolean zza(zzafg zzafgVar) throws IOException {
        ((zzaew) zzafgVar).zzj(4, false);
        return zzh(zzafgVar, 1718909296) && zzh(zzafgVar, 1635150182);
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzc(zzafi zzafiVar) {
        this.zzb.zzc(zzafiVar);
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final int zzd(zzafg zzafgVar, zzagg zzaggVar) throws IOException {
        return this.zzb.zzd(zzafgVar, zzaggVar);
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zze(long j, long j2) {
        this.zzb.zze(j, j2);
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzf() {
    }
}
