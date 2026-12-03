package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzahp extends zzaer {
    public zzahp(final zzafs zzafsVar, int i, long j, long j2) {
        long j3;
        Objects.requireNonNull(zzafsVar);
        zzaeo zzaeoVar = new zzaeo() { // from class: com.google.android.gms.internal.ads.zzahn
            @Override // com.google.android.gms.internal.ads.zzaeo
            public final /* synthetic */ long zza(long j4) {
                return zzafsVar.zzb(j4);
            }
        };
        zzaho zzahoVar = new zzaho(zzafsVar, i, null);
        long jZza = zzafsVar.zza();
        long j4 = zzafsVar.zzj;
        int i2 = zzafsVar.zzd;
        if (i2 > 0) {
            j3 = ((((long) i2) + ((long) zzafsVar.zzc)) / 2) + 1;
        } else {
            int i3 = zzafsVar.zza;
            long j5 = 4096;
            if (i3 == zzafsVar.zzb && i3 > 0) {
                j5 = i3;
            }
            j3 = 64 + (((j5 * ((long) zzafsVar.zzg)) * ((long) zzafsVar.zzh)) / 8);
        }
        super(zzaeoVar, zzahoVar, jZza, 0L, j4, j, j2, j3, Math.max(6, zzafsVar.zzc));
    }
}
