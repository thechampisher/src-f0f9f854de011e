package com.google.android.gms.internal.ads;

import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzagl implements zzaff {
    private final int zza;
    private final int zzb;
    private final String zzc;
    private int zzd;
    private int zze;
    private zzafi zzf;
    private zzags zzg;

    public zzagl(int i, int i2, String str) {
        this.zza = i;
        this.zzb = i2;
        this.zzc = str;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final boolean zza(zzafg zzafgVar) throws IOException {
        int i = this.zza;
        zzgsj.zzi((i == -1 || this.zzb == -1) ? false : true);
        int i2 = this.zzb;
        zzes zzesVar = new zzes(i2);
        ((zzaew) zzafgVar).zzh(zzesVar.zzi(), 0, i2, false);
        return zzesVar.zzt() == i;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzc(zzafi zzafiVar) {
        this.zzf = zzafiVar;
        zzags zzagsVarZzu = zzafiVar.zzu(1024, 4);
        this.zzg = zzagsVarZzu;
        zzt zztVar = new zzt();
        String str = this.zzc;
        zztVar.zzm(str);
        zztVar.zzn(str);
        zzagsVarZzu.zzz(zztVar.zzN());
        this.zzf.zzv();
        this.zzf.zzw(new zzagm(-9223372036854775807L));
        this.zze = 1;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final int zzd(zzafg zzafgVar, zzagg zzaggVar) throws IOException {
        int i = this.zze;
        if (i != 1) {
            if (i == 2) {
                return -1;
            }
            throw new IllegalStateException();
        }
        zzags zzagsVar = this.zzg;
        zzagsVar.getClass();
        int iZza = zzagsVar.zza(zzafgVar, 1024, true);
        if (iZza == -1) {
            this.zze = 2;
            this.zzg.zze(0L, 1, this.zzd, 0, null);
            this.zzd = 0;
        } else {
            this.zzd += iZza;
        }
        return 0;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zze(long j, long j2) {
        if (j == 0 || this.zze == 1) {
            this.zze = 1;
            this.zzd = 0;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzf() {
    }
}
