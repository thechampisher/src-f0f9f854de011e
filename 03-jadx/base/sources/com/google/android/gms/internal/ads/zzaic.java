package com.google.android.gms.internal.ads;

import androidx.media3.common.MimeTypes;
import java.io.IOException;
import java.util.List;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzaic implements zzaff {
    private zzafi zzb;
    private int zzc;
    private int zzd;
    private int zze;
    private zzaig zzg;
    private zzafg zzh;
    private zzago zzi;
    private zzalm zzj;
    private final zzes zza = new zzes(2);
    private long zzf = -1;

    private final int zzh(zzafg zzafgVar) throws IOException {
        zzes zzesVar = this.zza;
        zzesVar.zza(2);
        ((zzaew) zzafgVar).zzh(zzesVar.zzi(), 0, 2, false);
        return zzesVar.zzt();
    }

    private final int zzi(zzafg zzafgVar) throws IOException {
        zzes zzesVar = this.zza;
        zzesVar.zza(2);
        zzafgVar.zzi(zzesVar.zzi(), 0, 2);
        return zzesVar.zzt() - 2;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final boolean zza(zzafg zzafgVar) throws IOException {
        int iZzi;
        if (zzh(zzafgVar) == 65496) {
            while (true) {
                int iZzh = zzh(zzafgVar);
                this.zzd = iZzh;
                if (iZzh == 65498 || (iZzi = zzi(zzafgVar)) < 0) {
                    break;
                }
                if (this.zzd != 65505) {
                    ((zzaew) zzafgVar).zzj(iZzi, false);
                } else {
                    zzes zzesVar = this.zza;
                    zzesVar.zza(iZzi);
                    ((zzaew) zzafgVar).zzh(zzesVar.zzi(), 0, iZzi, false);
                    if (!Objects.equals(zzesVar.zzM((char) 0), "http://ns.adobe.com/xap/1.0/") ? false : zzaif.zzb(zzesVar.zzM((char) 0))) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzc(zzafi zzafiVar) {
        this.zzb = zzafiVar;
    }

    /* JADX WARN: Code duplicated, block: B:49:0x0117  */
    @Override // com.google.android.gms.internal.ads.zzaff
    public final int zzd(zzafg zzafgVar, zzagg zzaggVar) throws IOException {
        String strZzM;
        zzaie zzaieVarZza;
        zzaig zzaigVar;
        long j;
        int i = this.zzc;
        long j2 = -1;
        if (i == 0) {
            zzes zzesVar = this.zza;
            zzesVar.zza(2);
            zzafgVar.zzc(zzesVar.zzi(), 0, 2);
            int iZzt = zzesVar.zzt();
            this.zzd = iZzt;
            if (iZzt == 65498) {
                if (this.zzf != -1) {
                    this.zzc = 4;
                } else {
                    zzj();
                }
            } else if ((iZzt < 65488 || iZzt > 65497) && iZzt != 65281) {
                this.zzc = 1;
            }
            return 0;
        }
        if (i == 1) {
            this.zze = zzi(zzafgVar);
            zzafgVar.zzf(2);
            this.zzc = 2;
            return 0;
        }
        if (i != 2) {
            if (i != 4) {
                if (i != 5) {
                    if (i == 6) {
                        return -1;
                    }
                    throw new IllegalStateException();
                }
                if (this.zzi == null || zzafgVar != this.zzh) {
                    this.zzh = zzafgVar;
                    this.zzi = new zzago(zzafgVar, this.zzf);
                }
                zzalm zzalmVar = this.zzj;
                zzalmVar.getClass();
                int iZzd = zzalmVar.zzd(this.zzi, zzaggVar);
                if (iZzd == 1) {
                    zzaggVar.zza += this.zzf;
                }
                return iZzd;
            }
            long jZzn = zzafgVar.zzn();
            long j3 = this.zzf;
            if (jZzn != j3) {
                zzaggVar.zza = j3;
                return 1;
            }
            if (zzafgVar.zzh(this.zza.zzi(), 0, 1, true)) {
                zzafgVar.zzl();
                if (this.zzj == null) {
                    this.zzj = new zzalm(zzamt.zza, 8);
                }
                zzago zzagoVar = new zzago(zzafgVar, this.zzf);
                this.zzi = zzagoVar;
                if (this.zzj.zza(zzagoVar)) {
                    zzalm zzalmVar2 = this.zzj;
                    long j4 = this.zzf;
                    zzafi zzafiVar = this.zzb;
                    zzafiVar.getClass();
                    zzalmVar2.zzc(new zzagq(j4, zzafiVar));
                    zzaig zzaigVar2 = this.zzg;
                    zzaigVar2.getClass();
                    zzafi zzafiVar2 = this.zzb;
                    zzafiVar2.getClass();
                    zzags zzagsVarZzu = zzafiVar2.zzu(1024, 4);
                    zzt zztVar = new zzt();
                    zztVar.zzm(MimeTypes.IMAGE_JPEG);
                    zztVar.zzl(new zzap(-9223372036854775807L, zzaigVar2));
                    zzagsVarZzu.zzz(zztVar.zzN());
                    this.zzc = 5;
                } else {
                    zzj();
                }
            } else {
                zzj();
            }
            return 0;
        }
        if (this.zzd == 65505) {
            zzes zzesVar2 = new zzes(this.zze);
            zzafgVar.zzc(zzesVar2.zzi(), 0, this.zze);
            if (this.zzg == null && "http://ns.adobe.com/xap/1.0/".equals(zzesVar2.zzM((char) 0)) && (strZzM = zzesVar2.zzM((char) 0)) != null) {
                long jZzo = zzafgVar.zzo();
                if (jZzo == -1 || (zzaieVarZza = zzaif.zza(strZzM)) == null) {
                    zzaigVar = null;
                } else {
                    List list = zzaieVarZza.zzb;
                    if (list.size() < 2) {
                        zzaigVar = null;
                    } else {
                        int size = list.size() - 1;
                        long j5 = -1;
                        long j6 = -1;
                        long j7 = -1;
                        long j8 = -1;
                        while (size >= 0) {
                            zzaid zzaidVar = (zzaid) list.get(size);
                            String str = zzaidVar.zza;
                            long j9 = j2;
                            boolean z = str.equals("video/mp4") || str.equals(MimeTypes.VIDEO_QUICK_TIME);
                            if (size == 0) {
                                jZzo -= zzaidVar.zzc;
                                j = 0;
                            } else {
                                j = jZzo - zzaidVar.zzb;
                            }
                            long j10 = j;
                            long j11 = jZzo;
                            jZzo = j10;
                            if (z && jZzo != j11) {
                                j8 = j11 - jZzo;
                                j7 = jZzo;
                            }
                            if (size == 0) {
                                j6 = j11;
                            }
                            if (size == 0) {
                                j5 = jZzo;
                            }
                            size--;
                            j2 = j9;
                        }
                        long j12 = j2;
                        if (j7 == j12 || j8 == j12 || j5 == j12 || j6 == j12) {
                            zzaigVar = null;
                        } else {
                            zzaigVar = new zzaig(j5, j6, zzaieVarZza.zza, j7, j8);
                        }
                    }
                }
                this.zzg = zzaigVar;
                if (zzaigVar != null) {
                    this.zzf = zzaigVar.zzd;
                }
            }
        } else {
            zzafgVar.zzf(this.zze);
        }
        this.zzc = 0;
        return 0;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzf() {
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zze(long j, long j2) {
        if (j == 0) {
            this.zzc = 0;
            this.zzj = null;
        } else if (this.zzc == 5) {
            zzalm zzalmVar = this.zzj;
            zzalmVar.getClass();
            zzalmVar.zze(j, j2);
        }
    }

    private final void zzj() {
        zzafi zzafiVar = this.zzb;
        zzafiVar.getClass();
        zzafiVar.zzv();
        this.zzb.zzw(new zzagi(-9223372036854775807L, 0L));
        this.zzc = 6;
    }
}
