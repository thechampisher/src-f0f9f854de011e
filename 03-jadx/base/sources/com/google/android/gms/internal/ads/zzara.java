package com.google.android.gms.internal.ads;

import android.util.Pair;
import java.io.IOException;
import java.nio.ByteOrder;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzara implements zzaff {
    private zzafi zza;
    private zzags zzb;
    private zzaqx zze;
    private int zzc = 0;
    private long zzd = -1;
    private int zzf = -1;
    private long zzg = -1;

    static {
        int i = zzaqz.zza;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final boolean zza(zzafg zzafgVar) throws IOException {
        return zzard.zza(zzafgVar);
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzc(zzafi zzafiVar) {
        this.zza = zzafiVar;
        this.zzb = zzafiVar.zzu(0, 1);
        zzafiVar.zzv();
    }

    /* JADX WARN: Code duplicated, block: B:47:0x010a  */
    @Override // com.google.android.gms.internal.ads.zzaff
    public final int zzd(zzafg zzafgVar, zzagg zzaggVar) throws IOException {
        int i;
        this.zzb.getClass();
        String str = zzfk.zza;
        int i2 = this.zzc;
        int iZzz = 4;
        if (i2 == 0) {
            zzgsj.zzi(zzafgVar.zzn() == 0);
            int i3 = this.zzf;
            if (i3 != -1) {
                zzafgVar.zzf(i3);
                this.zzc = 4;
            } else {
                if (!zzard.zza(zzafgVar)) {
                    throw zzat.zzb("Unsupported or unrecognized wav file type.", null);
                }
                zzafgVar.zzf((int) (zzafgVar.zzm() - zzafgVar.zzn()));
                this.zzc = 1;
            }
            return 0;
        }
        long jZzE = -1;
        if (i2 == 1) {
            int i4 = zzard.zza;
            zzes zzesVar = new zzes(8);
            zzarc zzarcVarZza = zzarc.zza(zzafgVar, zzesVar);
            if (zzarcVarZza.zza != 1685272116) {
                zzafgVar.zzl();
            } else {
                zzafgVar.zzk(8);
                zzesVar.zzh(0);
                zzafgVar.zzi(zzesVar.zzi(), 0, 8);
                jZzE = zzesVar.zzE();
                zzafgVar.zzf(((int) zzarcVarZza.zzb) + 8);
            }
            this.zzd = jZzE;
            this.zzc = 2;
            return 0;
        }
        if (i2 == 2) {
            zzarb zzarbVarZzb = zzard.zzb(zzafgVar);
            int i5 = zzarbVarZzb.zza;
            if (i5 == 17) {
                this.zze = new zzaqw(this.zza, this.zzb, zzarbVarZzb);
            } else if (i5 == 6) {
                this.zze = new zzaqy(this.zza, this.zzb, zzarbVarZzb, "audio/g711-alaw", -1);
            } else if (i5 == 7) {
                this.zze = new zzaqy(this.zza, this.zzb, zzarbVarZzb, "audio/g711-mlaw", -1);
            } else {
                int i6 = zzarbVarZzb.zze;
                if (i5 == 1) {
                    iZzz = zzfk.zzz(i6, ByteOrder.LITTLE_ENDIAN);
                    i = iZzz;
                } else {
                    if (i5 != 3) {
                        if (i5 == 65534) {
                            iZzz = zzfk.zzz(i6, ByteOrder.LITTLE_ENDIAN);
                            i = iZzz;
                        }
                    } else if (i6 == 32) {
                        i = iZzz;
                    }
                    i = 0;
                }
                if (i == 0) {
                    StringBuilder sb = new StringBuilder(String.valueOf(i5).length() + 29);
                    sb.append("Unsupported WAV format type: ");
                    sb.append(i5);
                    throw zzat.zzc(sb.toString());
                }
                this.zze = new zzaqy(this.zza, this.zzb, zzarbVarZzb, "audio/raw", i);
            }
            this.zzc = 3;
            return 0;
        }
        if (i2 != 3) {
            zzgsj.zzi(this.zzg != -1);
            long jZzn = this.zzg - zzafgVar.zzn();
            zzaqx zzaqxVar = this.zze;
            zzaqxVar.getClass();
            return zzaqxVar.zzc(zzafgVar, jZzn) ? -1 : 0;
        }
        Pair pairZzc = zzard.zzc(zzafgVar);
        this.zzf = ((Long) pairZzc.first).intValue();
        long jLongValue = ((Long) pairZzc.second).longValue();
        long j = this.zzd;
        if (j != -1 && jLongValue == 4294967295L) {
            jLongValue = j;
        }
        long j2 = ((long) this.zzf) + jLongValue;
        this.zzg = j2;
        long jZzo = zzafgVar.zzo();
        if (jZzo != -1 && j2 > jZzo) {
            StringBuilder sb2 = new StringBuilder(String.valueOf(j2).length() + 29 + String.valueOf(jZzo).length());
            sb2.append("Data exceeds input length: ");
            sb2.append(j2);
            sb2.append(", ");
            sb2.append(jZzo);
            zzef.zzc("WavExtractor", sb2.toString());
            this.zzg = jZzo;
            j2 = jZzo;
        }
        zzaqx zzaqxVar2 = this.zze;
        zzaqxVar2.getClass();
        zzaqxVar2.zzb(this.zzf, j2);
        this.zzc = 4;
        return 0;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zze(long j, long j2) {
        this.zzc = j == 0 ? 0 : 4;
        zzaqx zzaqxVar = this.zze;
        if (zzaqxVar != null) {
            zzaqxVar.zza(j2);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzf() {
    }
}
