package com.google.android.gms.internal.ads;

import java.io.EOFException;
import java.io.IOException;
import java.math.RoundingMode;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaka implements zzaff {
    public static final /* synthetic */ int zza = 0;
    private final zzes zzb;
    private final zzagc zzc;
    private final zzafy zzd;
    private final zzaga zze;
    private final zzags zzf;
    private zzafi zzg;
    private zzags zzh;
    private zzags zzi;
    private int zzj;
    private zzap zzk;
    private zzap zzl;
    private long zzm;
    private long zzn;
    private long zzo;
    private long zzp;
    private int zzq;
    private zzake zzr;
    private boolean zzs;

    static {
        int i = zzajy.zza;
    }

    public zzaka() {
        throw null;
    }

    public zzaka(int i) {
        this.zzb = new zzes(10);
        this.zzc = new zzagc();
        this.zzd = new zzafy();
        this.zzm = -9223372036854775807L;
        this.zze = new zzaga();
        zzafc zzafcVar = new zzafc();
        this.zzf = zzafcVar;
        this.zzi = zzafcVar;
        this.zzp = -1L;
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0061  */
    /* JADX WARN: Code duplicated, block: B:26:0x0069  */
    /* JADX WARN: Code duplicated, block: B:28:0x0072  */
    /* JADX WARN: Code duplicated, block: B:29:0x0074  */
    /* JADX WARN: Code duplicated, block: B:34:0x0080 A[PHI: r19
      0x0080: PHI (r19v7 long) = (r5v0 long), (r5v0 long), (r19v9 long) binds: [B:59:0x0138, B:66:0x0151, B:33:0x007b] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:36:0x0099  */
    /* JADX WARN: Code duplicated, block: B:45:0x00b5  */
    /* JADX WARN: Code duplicated, block: B:46:0x00bf  */
    /* JADX WARN: Code duplicated, block: B:49:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:51:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:53:0x00e0  */
    /* JADX WARN: Code duplicated, block: B:54:0x0120  */
    /* JADX WARN: Code duplicated, block: B:57:0x0129  */
    /* JADX WARN: Code duplicated, block: B:58:0x012e  */
    /* JADX WARN: Code duplicated, block: B:61:0x013c  */
    /* JADX WARN: Code duplicated, block: B:63:0x0142  */
    /* JADX WARN: Code duplicated, block: B:65:0x014f  */
    /* JADX WARN: Code duplicated, block: B:67:0x0153  */
    @RequiresNonNull({"extractorOutput", "realTrackOutput"})
    private final int zzi(zzafg zzafgVar) throws Throwable {
        Throwable th;
        int iZzB;
        zzakg zzakgVarZza;
        zzafy zzafyVar;
        zzakc zzakcVar;
        zzap zzapVar;
        long jZzn;
        long jZzo;
        long jZzb;
        long j;
        int i;
        zzake zzajvVar;
        long j2;
        long j3;
        int i2;
        int i3;
        zzajb zzajbVar;
        zzajx zzajxVarZzd;
        if (this.zzj == 0) {
            try {
                zzk(zzafgVar, false);
            } catch (EOFException unused) {
                return -1;
            }
        }
        long j4 = -9223372036854775807L;
        if (this.zzr == null) {
            zzagc zzagcVar = this.zzc;
            zzes zzesVar = new zzes(zzagcVar.zzc);
            zzafgVar.zzi(zzesVar.zzi(), 0, zzagcVar.zzc);
            int i4 = 21;
            if ((zzagcVar.zza & 1) != 0) {
                if (zzagcVar.zze != 1) {
                    i4 = 36;
                }
            } else if (zzagcVar.zze == 1) {
                i4 = 13;
            }
            th = null;
            if (zzesVar.zze() >= i4 + 4) {
                zzesVar.zzh(i4);
                iZzB = zzesVar.zzB();
                if (iZzB != 1483304551) {
                    if (iZzB == 1231971951) {
                        iZzB = 1231971951;
                    } else if (zzesVar.zze() >= 40) {
                        zzesVar.zzh(36);
                        if (zzesVar.zzB() == 1447187017) {
                            iZzB = 1447187017;
                        } else {
                            iZzB = 0;
                        }
                    } else {
                        iZzB = 0;
                    }
                }
            } else if (zzesVar.zze() >= 40) {
                zzesVar.zzh(36);
                if (zzesVar.zzB() == 1447187017) {
                    iZzB = 1447187017;
                } else {
                    iZzB = 0;
                }
            } else {
                iZzB = 0;
            }
            if (iZzB == 1231971951) {
                zzakgVarZza = zzakg.zza(zzagcVar, zzesVar);
                zzafyVar = this.zzd;
                if (!zzafyVar.zzb() && (i2 = zzakgVarZza.zze) != -1 && (i3 = zzakgVarZza.zzf) != -1) {
                    zzafyVar.zza = i2;
                    zzafyVar.zzb = i3;
                }
                zzakcVar = zzakgVarZza.zzd;
                if (zzakcVar != null) {
                    zzapVar = new zzap(-9223372036854775807L, zzakcVar);
                } else {
                    zzapVar = null;
                }
                this.zzl = zzapVar;
                jZzn = zzafgVar.zzn();
                if (zzafgVar.zzo() != -1) {
                    j2 = zzakgVarZza.zzc;
                    if (j2 != -1) {
                        j3 = j2 + jZzn;
                        if (zzafgVar.zzo() != j3) {
                            long jZzo2 = zzafgVar.zzo();
                            StringBuilder sb = new StringBuilder(String.valueOf(jZzo2).length() + 53 + String.valueOf(j3).length() + 20);
                            sb.append("Data size mismatch between stream (");
                            sb.append(jZzo2);
                            sb.append(") and Xing frame (");
                            sb.append(j3);
                            sb.append("), using Xing value.");
                            zzef.zzb("Mp3Extractor", sb.toString());
                        }
                    }
                }
                zzafgVar.zzf(zzagcVar.zzc);
                if (iZzB == 1483304551) {
                    zzajvVar = zzakh.zzd(zzakgVarZza, jZzn);
                } else {
                    jZzo = zzafgVar.zzo();
                    jZzb = zzakgVarZza.zzb();
                    if (jZzb != j4) {
                        zzajvVar = null;
                    } else {
                        j = zzakgVarZza.zzc;
                        if (j != -1) {
                            jZzo = jZzn + j;
                            i = zzakgVarZza.zza.zzc;
                        } else if (jZzo != -1) {
                            j = jZzo - jZzn;
                            i = zzakgVarZza.zza.zzc;
                        } else {
                            zzajvVar = null;
                        }
                        long j5 = j - ((long) i);
                        zzajvVar = new zzajv(jZzo, jZzn + ((long) zzakgVarZza.zza.zzc), zzgzg.zza(zzfk.zzt(j5, 8000000L, jZzb, RoundingMode.HALF_UP)), zzgzg.zza(zzgzb.zza(j5, zzakgVarZza.zzb, RoundingMode.HALF_UP)), false);
                    }
                }
            } else if (iZzB != 1447187017) {
                if (iZzB != 1483304551) {
                    zzafgVar.zzl();
                    j4 = -9223372036854775807L;
                } else {
                    zzakgVarZza = zzakg.zza(zzagcVar, zzesVar);
                    zzafyVar = this.zzd;
                    if (!zzafyVar.zzb()) {
                        zzafyVar.zza = i2;
                        zzafyVar.zzb = i3;
                    }
                    zzakcVar = zzakgVarZza.zzd;
                    if (zzakcVar != null) {
                        zzapVar = new zzap(-9223372036854775807L, zzakcVar);
                    } else {
                        zzapVar = null;
                    }
                    this.zzl = zzapVar;
                    jZzn = zzafgVar.zzn();
                    if (zzafgVar.zzo() != -1) {
                        j2 = zzakgVarZza.zzc;
                        if (j2 != -1) {
                            j3 = j2 + jZzn;
                            if (zzafgVar.zzo() != j3) {
                                long jZzo3 = zzafgVar.zzo();
                                StringBuilder sb2 = new StringBuilder(String.valueOf(jZzo3).length() + 53 + String.valueOf(j3).length() + 20);
                                sb2.append("Data size mismatch between stream (");
                                sb2.append(jZzo3);
                                sb2.append(") and Xing frame (");
                                sb2.append(j3);
                                sb2.append("), using Xing value.");
                                zzef.zzb("Mp3Extractor", sb2.toString());
                            }
                        }
                    }
                    zzafgVar.zzf(zzagcVar.zzc);
                    if (iZzB == 1483304551) {
                        zzajvVar = zzakh.zzd(zzakgVarZza, jZzn);
                    } else {
                        jZzo = zzafgVar.zzo();
                        jZzb = zzakgVarZza.zzb();
                        if (jZzb != j4) {
                            j = zzakgVarZza.zzc;
                            if (j != -1) {
                                jZzo = jZzn + j;
                                i = zzakgVarZza.zza.zzc;
                            } else if (jZzo != -1) {
                                j = jZzo - jZzn;
                                i = zzakgVarZza.zza.zzc;
                            }
                            long j6 = j - ((long) i);
                            zzajvVar = new zzajv(jZzo, jZzn + ((long) zzakgVarZza.zza.zzc), zzgzg.zza(zzfk.zzt(j6, 8000000L, jZzb, RoundingMode.HALF_UP)), zzgzg.zza(zzgzb.zza(j6, zzakgVarZza.zzb, RoundingMode.HALF_UP)), false);
                        }
                    }
                }
                zzajvVar = null;
            } else {
                zzajvVar = zzakf.zzd(zzafgVar.zzo(), zzafgVar.zzn(), zzagcVar, zzesVar);
                zzafgVar.zzf(zzagcVar.zzc);
                j4 = -9223372036854775807L;
            }
            zzap zzapVar2 = this.zzk;
            long jZzn2 = zzafgVar.zzn();
            if (zzapVar2 == null || (zzajbVar = (zzajb) zzapVar2.zzc(zzajb.class, zzgsn.zza())) == null) {
                zzajxVarZzd = null;
            } else {
                zzajd zzajdVar = (zzajd) zzapVar2.zzc(zzajd.class, zzajz.zza);
                zzajxVarZzd = zzajx.zzd(jZzn2, zzajbVar, zzajdVar == null ? j4 : zzfk.zzq(Long.parseLong((String) zzajdVar.zzb.get(0))));
            }
            if (this.zzs) {
                zzajvVar = new zzakd();
            } else {
                if (zzajxVarZzd != null) {
                    zzajvVar = zzajxVarZzd;
                } else if (zzajvVar == null) {
                    zzajvVar = null;
                }
                if (zzajvVar == null) {
                    zzes zzesVar2 = this.zzb;
                    zzafgVar.zzi(zzesVar2.zzi(), 0, 4);
                    zzesVar2.zzh(0);
                    zzagcVar.zza(zzesVar2.zzB());
                    zzajvVar = new zzajv(zzafgVar.zzo(), zzafgVar.zzn(), zzagcVar.zzf, zzagcVar.zzc, false);
                }
                this.zzh.zzN(zzajvVar.zza());
            }
            this.zzr = zzajvVar;
            this.zzg.zzw(zzajvVar);
            zzap zzapVarZzf = this.zzk;
            if (zzapVarZzf != null) {
                zzap zzapVar3 = this.zzl;
                if (zzapVar3 != null) {
                    zzapVarZzf = zzapVarZzf.zzf(zzapVar3);
                }
            } else {
                zzapVarZzf = this.zzl;
            }
            zzt zztVar = new zzt();
            zztVar.zzm("audio/mpeg");
            zztVar.zzn(zzagcVar.zzb);
            zztVar.zzo(4096);
            zztVar.zzF(zzagcVar.zze);
            zztVar.zzG(zzagcVar.zzd);
            zzafy zzafyVar2 = this.zzd;
            zztVar.zzI(zzafyVar2.zza);
            zztVar.zzJ(zzafyVar2.zzb);
            zztVar.zzl(zzapVarZzf);
            if (this.zzr.zzg() != -2147483647) {
                zztVar.zzi(this.zzr.zzg());
            }
            this.zzi.zzz(zztVar.zzN());
            this.zzo = zzafgVar.zzn();
        } else {
            j4 = -9223372036854775807L;
            th = null;
            long j7 = this.zzo;
            if (j7 != 0) {
                long jZzn3 = zzafgVar.zzn();
                if (jZzn3 < j7) {
                    zzafgVar.zzf((int) (j7 - jZzn3));
                }
            }
        }
        int i5 = this.zzq;
        if (i5 == 0) {
            zzafgVar.zzl();
            if (zzl(zzafgVar)) {
                return -1;
            }
            zzes zzesVar3 = this.zzb;
            zzesVar3.zzh(0);
            int iZzB2 = zzesVar3.zzB();
            if (!zzn(iZzB2, this.zzj) || zzagd.zza(iZzB2) == -1) {
                zzafgVar.zzf(1);
                this.zzj = 0;
                return 0;
            }
            zzagc zzagcVar2 = this.zzc;
            zzagcVar2.zza(iZzB2);
            if (this.zzm == j4) {
                this.zzm = this.zzr.zze(zzafgVar.zzn());
            }
            i5 = zzagcVar2.zzc;
            this.zzq = i5;
            this.zzp = zzafgVar.zzn() + ((long) i5);
            zzake zzakeVar = this.zzr;
            if (zzakeVar instanceof zzajw) {
                zzj(this.zzn + ((long) zzagcVar2.zzg));
                throw th;
            }
        }
        int iZza = this.zzi.zza(zzafgVar, i5, true);
        if (iZza == -1) {
            return -1;
        }
        int i6 = this.zzq - iZza;
        this.zzq = i6;
        if (i6 > 0) {
            return 0;
        }
        zzags zzagsVar = this.zzi;
        long jZzj = zzj(this.zzn);
        zzagc zzagcVar3 = this.zzc;
        zzagsVar.zze(jZzj, 1, zzagcVar3.zzc, 0, null);
        this.zzn += (long) zzagcVar3.zzg;
        this.zzq = 0;
        return 0;
    }

    private final long zzj(long j) {
        return this.zzm + ((j * 1000000) / ((long) this.zzc.zzd));
    }

    private final boolean zzk(zzafg zzafgVar, boolean z) throws IOException {
        int iZzm;
        int i;
        int iZza;
        zzafgVar.zzl();
        if (zzafgVar.zzn() == 0) {
            zzap zzapVarZza = this.zze.zza(zzafgVar, null, 131072);
            this.zzk = zzapVarZza;
            if (zzapVarZza != null) {
                this.zzd.zza(zzapVarZza);
            }
            iZzm = (int) zzafgVar.zzm();
            if (!z) {
                zzafgVar.zzf(iZzm);
            }
            i = 0;
        } else {
            iZzm = 0;
            i = 0;
        }
        int i2 = i;
        int i3 = i2;
        while (true) {
            if (zzl(zzafgVar)) {
                if (i2 > 0) {
                    break;
                }
                zzm();
                throw new EOFException();
            }
            zzes zzesVar = this.zzb;
            zzesVar.zzh(0);
            int iZzB = zzesVar.zzB();
            if ((i == 0 || zzn(iZzB, i)) && (iZza = zzagd.zza(iZzB)) != -1) {
                i2++;
                if (i2 != 1) {
                    if (i2 == 4) {
                        break;
                    }
                } else {
                    this.zzc.zza(iZzB);
                    i = iZzB;
                }
                zzafgVar.zzk(iZza - 4);
            } else {
                int i4 = i3 + 1;
                if (i3 == 131072) {
                    if (z) {
                        return false;
                    }
                    zzm();
                    throw new EOFException();
                }
                if (z) {
                    zzafgVar.zzl();
                    zzafgVar.zzk(iZzm + i4);
                } else {
                    zzafgVar.zzf(1);
                }
                i2 = 0;
                i3 = i4;
                i = 0;
            }
        }
        if (z) {
            zzafgVar.zzf(iZzm + i3);
        } else {
            zzafgVar.zzl();
        }
        this.zzj = i;
        return true;
    }

    private final boolean zzl(zzafg zzafgVar) throws IOException {
        zzake zzakeVar = this.zzr;
        if (zzakeVar != null) {
            long jZzf = zzakeVar.zzf();
            if (jZzf != -1 && zzafgVar.zzm() > jZzf - 4) {
                return true;
            }
        }
        try {
            return !zzafgVar.zzh(this.zzb.zzi(), 0, 4, true);
        } catch (EOFException unused) {
            return true;
        }
    }

    private final void zzm() {
        zzake zzakeVar = this.zzr;
        if ((zzakeVar instanceof zzajv) && zzakeVar.zzb()) {
            long j = this.zzp;
            if (j == -1 || j == this.zzr.zzf()) {
                return;
            }
            this.zzr = ((zzajv) this.zzr).zzh(this.zzp);
            zzafi zzafiVar = this.zzg;
            zzafiVar.getClass();
            zzafiVar.zzw(this.zzr);
            this.zzh.getClass();
            this.zzr.zza();
        }
    }

    private static boolean zzn(int i, long j) {
        return ((long) (i & (-128000))) == (j & (-128000));
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final boolean zza(zzafg zzafgVar) throws IOException {
        return zzk(zzafgVar, true);
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzc(zzafi zzafiVar) {
        this.zzg = zzafiVar;
        zzags zzagsVarZzu = zzafiVar.zzu(0, 1);
        this.zzh = zzagsVarZzu;
        this.zzi = zzagsVarZzu;
        this.zzg.zzv();
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final int zzd(zzafg zzafgVar, zzagg zzaggVar) throws Throwable {
        this.zzh.getClass();
        String str = zzfk.zza;
        int iZzi = zzi(zzafgVar);
        if (iZzi == -1 && (this.zzr instanceof zzajw)) {
            if (this.zzr.zza() != zzj(this.zzn)) {
                throw null;
            }
        }
        return iZzi;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zze(long j, long j2) {
        this.zzj = 0;
        this.zzm = -9223372036854775807L;
        this.zzn = 0L;
        this.zzq = 0;
        this.zzp = -1L;
        zzake zzakeVar = this.zzr;
        if (zzakeVar instanceof zzajw) {
            throw null;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzf() {
    }

    public final void zzh() {
        this.zzs = true;
    }
}
