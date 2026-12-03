package com.google.android.gms.internal.ads;

import android.net.Uri;
import java.io.IOException;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzciv implements zzhi {
    private final zzhi zza;
    private final long zzb;
    private final zzhi zzc;
    private long zzd;
    private Uri zze;

    zzciv(zzhi zzhiVar, int i, zzhi zzhiVar2) {
        this.zza = zzhiVar;
        this.zzb = i;
        this.zzc = zzhiVar2;
    }

    @Override // com.google.android.gms.internal.ads.zzj
    public final int zza(byte[] bArr, int i, int i2) throws IOException {
        int i3;
        long j = this.zzd;
        long j2 = this.zzb;
        if (j < j2) {
            int iZza = this.zza.zza(bArr, i, (int) Math.min(i2, j2 - j));
            long j3 = this.zzd + ((long) iZza);
            this.zzd = j3;
            i3 = iZza;
            j = j3;
        } else {
            i3 = 0;
        }
        if (j < j2) {
            return i3;
        }
        int iZza2 = this.zzc.zza(bArr, i + i3, i2 - i3);
        int i4 = i3 + iZza2;
        this.zzd += (long) iZza2;
        return i4;
    }

    @Override // com.google.android.gms.internal.ads.zzhi
    public final long zzb(zzhm zzhmVar) throws IOException {
        Uri uri;
        zzhm zzhmVar2;
        Uri uri2 = zzhmVar.zza;
        this.zze = uri2;
        long j = zzhmVar.zze;
        long j2 = this.zzb;
        zzhm zzhmVar3 = null;
        if (j >= j2) {
            uri = uri2;
            zzhmVar2 = null;
        } else {
            long j3 = zzhmVar.zzf;
            long jMin = j2 - j;
            if (j3 != -1) {
                jMin = Math.min(j3, jMin);
            }
            uri = uri2;
            zzhmVar2 = new zzhm(uri, j, jMin, null);
        }
        long j4 = zzhmVar.zzf;
        if (j4 == -1 || j + j4 > j2) {
            zzhmVar3 = new zzhm(uri, Math.max(j2, j), j4 != -1 ? Math.min(j4, (j + j4) - j2) : -1L, null);
        }
        long jZzb = zzhmVar2 != null ? this.zza.zzb(zzhmVar2) : 0L;
        long jZzb2 = zzhmVar3 != null ? this.zzc.zzb(zzhmVar3) : 0L;
        this.zzd = j;
        if (jZzb == -1 || jZzb2 == -1) {
            return -1L;
        }
        return jZzb + jZzb2;
    }

    @Override // com.google.android.gms.internal.ads.zzhi
    public final Uri zzc() {
        return this.zze;
    }

    @Override // com.google.android.gms.internal.ads.zzhi
    public final void zzd() throws IOException {
        this.zza.zzd();
        this.zzc.zzd();
    }

    @Override // com.google.android.gms.internal.ads.zzhi
    public final void zze(zzig zzigVar) {
    }

    @Override // com.google.android.gms.internal.ads.zzhi, com.google.android.gms.internal.ads.zzib
    public final Map zzj() {
        return zzgvp.zza();
    }
}
