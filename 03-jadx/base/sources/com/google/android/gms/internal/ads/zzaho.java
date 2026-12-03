package com.google.android.gms.internal.ads;

import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzaho implements zzaeq {
    private final zzafs zza;
    private final int zzb;
    private final zzafm zzc = new zzafm();

    /* synthetic */ zzaho(zzafs zzafsVar, int i, byte[] bArr) {
        this.zza = zzafsVar;
        this.zzb = i;
    }

    private final long zzc(zzafg zzafgVar) throws IOException {
        while (zzafgVar.zzm() < zzafgVar.zzo() - 6) {
            zzafs zzafsVar = this.zza;
            int i = this.zzb;
            zzafm zzafmVar = this.zzc;
            long jZzm = zzafgVar.zzm();
            zzes zzesVar = new zzes(17);
            zzafgVar.zzi(zzesVar.zzi(), 0, 2);
            if (zzesVar.zzo() != i) {
                zzafgVar.zzl();
                zzafgVar.zzk((int) (jZzm - zzafgVar.zzn()));
            } else {
                zzesVar.zzf(zzafj.zzb(zzafgVar, zzesVar.zzi(), 2, 15) + 2);
                zzafgVar.zzl();
                zzafgVar.zzk((int) (jZzm - zzafgVar.zzn()));
                if (zzafn.zza(zzesVar, zzafsVar, i, zzafmVar)) {
                    break;
                }
            }
            zzafgVar.zzk(1);
        }
        if (zzafgVar.zzm() < zzafgVar.zzo() - 6) {
            return this.zzc.zza;
        }
        zzafgVar.zzk((int) (zzafgVar.zzo() - zzafgVar.zzm()));
        return this.zza.zzj;
    }

    @Override // com.google.android.gms.internal.ads.zzaeq
    public final zzaep zza(zzafg zzafgVar, long j) throws IOException {
        long jZzn = zzafgVar.zzn();
        long jZzc = zzc(zzafgVar);
        long jZzm = zzafgVar.zzm();
        zzafgVar.zzk(Math.max(6, this.zza.zzc));
        long jZzc2 = zzc(zzafgVar);
        long jZzm2 = zzafgVar.zzm();
        if (jZzc > j || jZzc2 <= j) {
            return jZzc2 <= j ? zzaep.zzb(jZzc2, jZzm2) : zzaep.zza(jZzc, jZzn);
        }
        return zzaep.zzc(jZzm);
    }
}
