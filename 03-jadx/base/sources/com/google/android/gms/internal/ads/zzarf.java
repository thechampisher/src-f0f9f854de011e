package com.google.android.gms.internal.ads;

import androidx.media3.common.MimeTypes;
import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzarf implements zzaff {
    private final zzes zza = new zzes(4);
    private final zzagl zzb = new zzagl(-1, -1, MimeTypes.IMAGE_WEBP);

    @Override // com.google.android.gms.internal.ads.zzaff
    public final boolean zza(zzafg zzafgVar) throws IOException {
        zzes zzesVar = this.zza;
        zzesVar.zza(4);
        zzaew zzaewVar = (zzaew) zzafgVar;
        zzaewVar.zzh(zzesVar.zzi(), 0, 4, false);
        if (zzesVar.zzz() == 1380533830) {
            zzaewVar.zzj(4, false);
            zzesVar.zza(4);
            zzaewVar.zzh(zzesVar.zzi(), 0, 4, false);
            if (zzesVar.zzz() == 1464156752) {
                return true;
            }
        }
        return false;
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
