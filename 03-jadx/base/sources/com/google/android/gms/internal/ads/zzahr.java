package com.google.android.gms.internal.ads;

import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzahr implements zzaff {
    private final byte[] zza;
    private final zzes zzb;
    private final zzafm zzc;
    private zzafi zzd;
    private zzags zze;
    private int zzf;
    private zzap zzg;
    private zzafs zzh;
    private int zzi;
    private int zzj;
    private zzahp zzk;
    private int zzl;
    private long zzm;

    static {
        int i = zzahq.zza;
    }

    public zzahr() {
        throw null;
    }

    public zzahr(int i) {
        this.zza = new byte[42];
        this.zzb = new zzes(new byte[32768], 0);
        this.zzc = new zzafm();
        this.zzf = 0;
    }

    private final long zzh(zzes zzesVar, boolean z) {
        boolean zZza;
        this.zzh.getClass();
        int iZzg = zzesVar.zzg();
        while (iZzg <= zzesVar.zze() - 16) {
            zzesVar.zzh(iZzg);
            zzafs zzafsVar = this.zzh;
            int i = this.zzj;
            zzafm zzafmVar = this.zzc;
            if (zzafn.zza(zzesVar, zzafsVar, i, zzafmVar)) {
                zzesVar.zzh(iZzg);
                return zzafmVar.zza;
            }
            iZzg++;
        }
        if (!z) {
            zzesVar.zzh(iZzg);
            return -1L;
        }
        while (iZzg <= zzesVar.zze() - this.zzi) {
            zzesVar.zzh(iZzg);
            try {
                zZza = zzafn.zza(zzesVar, this.zzh, this.zzj, this.zzc);
            } catch (IndexOutOfBoundsException unused) {
                zZza = false;
            }
            if (zzesVar.zzg() <= zzesVar.zze() && zZza) {
                zzesVar.zzh(iZzg);
                return this.zzc.zza;
            }
            iZzg++;
        }
        zzesVar.zzh(zzesVar.zze());
        return -1L;
    }

    private final void zzi() {
        long j = this.zzm * 1000000;
        zzafs zzafsVar = this.zzh;
        String str = zzfk.zza;
        this.zze.zze(j / ((long) zzafsVar.zze), 1, this.zzl, 0, null);
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final boolean zza(zzafg zzafgVar) throws IOException {
        zzafp.zza(zzafgVar, false);
        zzes zzesVar = new zzes(4);
        ((zzaew) zzafgVar).zzh(zzesVar.zzi(), 0, 4, false);
        return zzesVar.zzz() == 1716281667;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzc(zzafi zzafiVar) {
        this.zzd = zzafiVar;
        this.zze = zzafiVar.zzu(0, 1);
        zzafiVar.zzv();
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzf() {
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zze(long j, long j2) {
        if (j == 0) {
            this.zzf = 0;
        } else {
            zzahp zzahpVar = this.zzk;
            if (zzahpVar != null) {
                zzahpVar.zzb(j2);
            }
        }
        this.zzm = j2 != 0 ? -1L : 0L;
        this.zzl = 0;
        this.zzb.zza(0);
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final int zzd(zzafg zzafgVar, zzagg zzaggVar) throws IOException {
        boolean zZzb;
        zzafs zzafsVar;
        zzagj zzagiVar;
        boolean z;
        int i = this.zzf;
        if (i == 0) {
            zzafgVar.zzl();
            long jZzm = zzafgVar.zzm();
            zzap zzapVarZza = zzafp.zza(zzafgVar, true);
            zzafgVar.zzf((int) (zzafgVar.zzm() - jZzm));
            this.zzg = zzapVarZza;
            this.zzf = 1;
            return 0;
        }
        if (i == 1) {
            zzafgVar.zzi(this.zza, 0, 42);
            zzafgVar.zzl();
            this.zzf = 2;
            return 0;
        }
        if (i == 2) {
            zzes zzesVar = new zzes(4);
            zzafgVar.zzc(zzesVar.zzi(), 0, 4);
            if (zzesVar.zzz() != 1716281667) {
                throw zzat.zzb("Failed to read FLAC stream marker.", null);
            }
            this.zzf = 3;
            return 0;
        }
        if (i == 3) {
            zzafo zzafoVar = new zzafo(this.zzh);
            do {
                zZzb = zzafp.zzb(zzafgVar, zzafoVar);
                zzafsVar = zzafoVar.zza;
                String str = zzfk.zza;
                this.zzh = zzafsVar;
            } while (!zZzb);
            zzafsVar.getClass();
            this.zzi = Math.max(zzafsVar.zzc, 6);
            zzv zzvVarZzc = this.zzh.zzc(this.zza, this.zzg);
            zzags zzagsVar = this.zze;
            zzt zztVarZza = zzvVarZzc.zza();
            zztVarZza.zzm("audio/flac");
            zzagsVar.zzz(zztVarZza.zzN());
            this.zze.zzN(this.zzh.zza());
            this.zzf = 4;
            return 0;
        }
        if (i == 4) {
            zzafgVar.zzl();
            zzes zzesVar2 = new zzes(2);
            zzafgVar.zzi(zzesVar2.zzi(), 0, 2);
            int iZzt = zzesVar2.zzt();
            if ((iZzt >> 2) != 16382) {
                zzafgVar.zzl();
                throw zzat.zzb("First frame does not start with sync code.", null);
            }
            zzafgVar.zzl();
            this.zzj = iZzt;
            zzafi zzafiVar = this.zzd;
            String str2 = zzfk.zza;
            long jZzn = zzafgVar.zzn();
            long jZzo = zzafgVar.zzo();
            zzafs zzafsVar2 = this.zzh;
            zzafsVar2.getClass();
            zzafr zzafrVar = zzafsVar2.zzk;
            if (zzafrVar != null && zzafrVar.zza.length > 0) {
                zzagiVar = new zzafq(zzafsVar2, jZzn);
            } else if (jZzo == -1 || zzafsVar2.zzj <= 0) {
                zzagiVar = new zzagi(zzafsVar2.zza(), 0L);
            } else {
                zzahp zzahpVar = new zzahp(zzafsVar2, this.zzj, jZzn, jZzo);
                this.zzk = zzahpVar;
                zzagiVar = zzahpVar.zza();
            }
            zzafiVar.zzw(zzagiVar);
            this.zzf = 5;
            return 0;
        }
        this.zze.getClass();
        zzafs zzafsVar3 = this.zzh;
        zzafsVar3.getClass();
        zzahp zzahpVar2 = this.zzk;
        if (zzahpVar2 != null && zzahpVar2.zzc()) {
            return zzahpVar2.zzd(zzafgVar, zzaggVar);
        }
        if (this.zzm == -1) {
            this.zzm = zzafn.zzb(zzafgVar, zzafsVar3);
            return 0;
        }
        zzes zzesVar3 = this.zzb;
        int iZze = zzesVar3.zze();
        if (iZze < 32768) {
            int iZza = zzafgVar.zza(zzesVar3.zzi(), iZze, 32768 - iZze);
            z = iZza == -1;
            if (!z) {
                zzesVar3.zzf(iZze + iZza);
            } else if (zzesVar3.zzd() == 0) {
                zzi();
                return -1;
            }
        } else {
            z = false;
        }
        int iZzg = zzesVar3.zzg();
        int i2 = this.zzl;
        int i3 = this.zzi;
        if (i2 < i3) {
            zzesVar3.zzk(Math.min(i3 - i2, zzesVar3.zzd()));
        }
        long jZzh = zzh(zzesVar3, z);
        int iZzg2 = zzesVar3.zzg() - iZzg;
        zzesVar3.zzh(iZzg);
        this.zze.zzc(zzesVar3, iZzg2);
        this.zzl += iZzg2;
        if (jZzh != -1) {
            zzi();
            this.zzl = 0;
            this.zzm = jZzh;
        }
        int length = zzesVar3.zzi().length - zzesVar3.zze();
        if (zzesVar3.zzd() >= 16 || length >= 16) {
            return 0;
        }
        int iZzd = zzesVar3.zzd();
        System.arraycopy(zzesVar3.zzi(), zzesVar3.zzg(), zzesVar3.zzi(), 0, iZzd);
        zzesVar3.zzh(0);
        zzesVar3.zzf(iZzd);
        return 0;
    }
}
