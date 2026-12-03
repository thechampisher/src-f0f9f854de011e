package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.util.Arrays;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzafp {
    public static boolean zzb(zzafg zzafgVar, zzafo zzafoVar) throws IOException {
        zzafgVar.zzl();
        zzer zzerVar = new zzer(new byte[4], 4);
        zzafgVar.zzi(zzerVar.zza, 0, 4);
        boolean zZzi = zzerVar.zzi();
        int iZzj = zzerVar.zzj(7);
        int iZzj2 = zzerVar.zzj(24) + 4;
        if (iZzj == 0) {
            byte[] bArr = new byte[38];
            zzafgVar.zzc(bArr, 0, 38);
            zzafoVar.zza = new zzafs(bArr, 4);
            return zZzi;
        }
        zzafs zzafsVar = zzafoVar.zza;
        if (zzafsVar == null) {
            throw new IllegalArgumentException();
        }
        if (iZzj == 3) {
            zzes zzesVar = new zzes(iZzj2);
            zzafgVar.zzc(zzesVar.zzi(), 0, iZzj2);
            zzafoVar.zza = zzafsVar.zze(zzc(zzesVar));
            return zZzi;
        }
        if (iZzj == 4) {
            zzes zzesVar2 = new zzes(iZzj2);
            zzafgVar.zzc(zzesVar2.zzi(), 0, iZzj2);
            zzesVar2.zzk(4);
            zzafoVar.zza = new zzafs(zzafsVar.zza, zzafsVar.zzb, zzafsVar.zzc, zzafsVar.zzd, zzafsVar.zze, zzafsVar.zzg, zzafsVar.zzh, zzafsVar.zzj, zzafsVar.zzk, zzafsVar.zzd(zzagy.zzc(Arrays.asList(zzagy.zzb(zzesVar2, false, false).zza))));
            return zZzi;
        }
        if (iZzj != 6) {
            zzafgVar.zzf(iZzj2);
            return zZzi;
        }
        zzes zzesVar3 = new zzes(iZzj2);
        zzafgVar.zzc(zzesVar3.zzi(), 0, iZzj2);
        zzesVar3.zzk(4);
        zzafoVar.zza = new zzafs(zzafsVar.zza, zzafsVar.zzb, zzafsVar.zzc, zzafsVar.zzd, zzafsVar.zze, zzafsVar.zzg, zzafsVar.zzh, zzafsVar.zzj, zzafsVar.zzk, zzafsVar.zzd(new zzap(zzgvm.zzj(zzail.zzb(zzesVar3)))));
        return zZzi;
    }

    public static zzafr zzc(zzes zzesVar) {
        zzesVar.zzk(1);
        int iZzx = zzesVar.zzx();
        long jZzg = zzesVar.zzg();
        long j = iZzx;
        int i = iZzx / 18;
        long[] jArrCopyOf = new long[i];
        long[] jArrCopyOf2 = new long[i];
        for (int i2 = 0; i2 < i; i2++) {
            long jZzD = zzesVar.zzD();
            if (jZzD == -1) {
                jArrCopyOf = Arrays.copyOf(jArrCopyOf, i2);
                jArrCopyOf2 = Arrays.copyOf(jArrCopyOf2, i2);
                break;
            }
            jArrCopyOf[i2] = jZzD;
            jArrCopyOf2[i2] = zzesVar.zzD();
            zzesVar.zzk(2);
        }
        zzesVar.zzk((int) ((jZzg + j) - ((long) zzesVar.zzg())));
        return new zzafr(jArrCopyOf, jArrCopyOf2);
    }

    public static zzap zza(zzafg zzafgVar, boolean z) throws IOException {
        zzap zzapVarZza = new zzaga().zza(zzafgVar, z ? null : zzaix.zza, 0);
        if (zzapVarZza == null || zzapVarZza.zza() == 0) {
            return null;
        }
        return zzapVarZza;
    }
}
