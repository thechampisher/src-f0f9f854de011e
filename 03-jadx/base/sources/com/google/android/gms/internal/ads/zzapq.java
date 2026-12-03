package com.google.android.gms.internal.ads;

import androidx.core.view.ViewCompat;
import androidx.media3.common.C;
import androidx.media3.common.MimeTypes;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzapq implements zzapd {
    private String zzf;
    private zzags zzg;
    private boolean zzj;
    private int zzl;
    private int zzm;
    private int zzo;
    private int zzp;
    private int zzt;
    private boolean zzv;
    private final String zza = MimeTypes.VIDEO_MP2T;
    private int zze = 0;
    private final zzes zzb = new zzes(new byte[15], 2);
    private final zzer zzc = new zzer();
    private final zzes zzd = new zzes();
    private final zzapr zzq = new zzapr();
    private int zzr = C.RATE_UNSET_INT;
    private int zzs = -1;
    private long zzu = -1;
    private boolean zzk = true;
    private boolean zzn = true;
    private double zzh = -9.223372036854776E18d;
    private double zzi = -9.223372036854776E18d;

    public zzapq(String str) {
    }

    private static final void zzf(zzes zzesVar, zzes zzesVar2, boolean z) {
        int iZzg = zzesVar.zzg();
        int iMin = Math.min(zzesVar.zzd(), zzesVar2.zzd());
        zzesVar.zzm(zzesVar2.zzi(), zzesVar2.zzg(), iMin);
        zzesVar2.zzk(iMin);
        if (z) {
            zzesVar.zzh(iZzg);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zza() {
        this.zze = 0;
        this.zzm = 0;
        this.zzb.zza(2);
        this.zzo = 0;
        this.zzp = 0;
        this.zzr = C.RATE_UNSET_INT;
        this.zzs = -1;
        this.zzt = 0;
        this.zzu = -1L;
        this.zzv = false;
        this.zzj = false;
        this.zzn = true;
        this.zzk = true;
        this.zzh = -9.223372036854776E18d;
        this.zzi = -9.223372036854776E18d;
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zzb(zzafi zzafiVar, zzaqr zzaqrVar) {
        zzaqrVar.zza();
        this.zzf = zzaqrVar.zzc();
        this.zzg = zzafiVar.zzu(zzaqrVar.zzb(), 1);
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zzc(long j, int i) {
        this.zzl = i;
        if (!this.zzk && (this.zzp != 0 || !this.zzn)) {
            this.zzj = true;
        }
        if (j != -9223372036854775807L) {
            double d = j;
            if (this.zzj) {
                this.zzi = d;
            } else {
                this.zzh = d;
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zzd(zzes zzesVar) throws zzat {
        int i;
        this.zzg.getClass();
        while (zzesVar.zzd() > 0) {
            int i2 = this.zze;
            int iZzj = 0;
            if (i2 == 0) {
                int i3 = this.zzl;
                if ((i3 & 2) != 0) {
                    if ((i3 & 4) == 0) {
                        while (zzesVar.zzd() > 0) {
                            int i4 = this.zzm << 8;
                            this.zzm = i4;
                            int iZzs = i4 | zzesVar.zzs();
                            this.zzm = iZzs;
                            if ((iZzs & ViewCompat.MEASURED_SIZE_MASK) == 12583333) {
                                zzesVar.zzh(zzesVar.zzg() - 3);
                                this.zzm = 0;
                            }
                        }
                    }
                    this.zze = 1;
                    break;
                }
                zzesVar.zzh(zzesVar.zze());
            } else if (i2 != 1) {
                zzapr zzaprVar = this.zzq;
                int i5 = zzaprVar.zza;
                if (i5 == 1 || i5 == 17) {
                    zzf(zzesVar, this.zzd, true);
                }
                int iMin = Math.min(zzesVar.zzd(), zzaprVar.zzc - this.zzo);
                this.zzg.zzc(zzesVar, iMin);
                int i6 = this.zzo + iMin;
                this.zzo = i6;
                if (i6 == zzaprVar.zzc) {
                    int i7 = zzaprVar.zza;
                    if (i7 == 1) {
                        byte[] bArrZzi = this.zzd.zzi();
                        zzaps zzapsVarZzb = zzapt.zzb(new zzer(bArrZzi, bArrZzi.length));
                        this.zzr = zzapsVarZzb.zzb;
                        this.zzs = zzapsVarZzb.zzc;
                        long j = this.zzu;
                        long j2 = zzaprVar.zzb;
                        if (j != j2) {
                            this.zzu = j2;
                            int i8 = zzapsVarZzb.zza;
                            String strConcat = "mhm1";
                            if (i8 != -1) {
                                String str = String.format(".%02X", Integer.valueOf(i8));
                                String.valueOf(str);
                                strConcat = "mhm1".concat(String.valueOf(str));
                            }
                            byte[] bArr = zzapsVarZzb.zzd;
                            zzgvm zzgvmVarZzk = null;
                            if (bArr != null && bArr.length > 0) {
                                zzgvmVarZzk = zzgvm.zzk(zzfk.zzb, bArr);
                            }
                            zzt zztVar = new zzt();
                            zztVar.zza(this.zzf);
                            zztVar.zzm(this.zza);
                            zztVar.zzn(MimeTypes.AUDIO_MPEGH_MHM1);
                            zztVar.zzG(this.zzr);
                            zztVar.zzk(strConcat);
                            zztVar.zzq(zzgvmVarZzk);
                            this.zzg.zzz(zztVar.zzN());
                        }
                        this.zzv = true;
                    } else if (i7 == 17) {
                        byte[] bArrZzi2 = this.zzd.zzi();
                        zzer zzerVar = new zzer(bArrZzi2, bArrZzi2.length);
                        if (zzerVar.zzi()) {
                            zzerVar.zzh(2);
                            iZzj = zzerVar.zzj(13);
                        }
                        this.zzt = iZzj;
                    } else if (i7 == 2) {
                        if (this.zzv) {
                            this.zzk = false;
                            i = 1;
                        } else {
                            i = 0;
                        }
                        int i9 = this.zzs - this.zzt;
                        double d = this.zzr;
                        long jRound = Math.round(this.zzh);
                        if (this.zzj) {
                            this.zzj = false;
                            this.zzh = this.zzi;
                        } else {
                            this.zzh += (((double) i9) * 1000000.0d) / d;
                        }
                        this.zzg.zze(jRound, i, this.zzp, 0, null);
                        this.zzv = false;
                        this.zzt = 0;
                        this.zzp = 0;
                    }
                    this.zze = 1;
                }
            } else {
                zzes zzesVar2 = this.zzb;
                zzf(zzesVar, zzesVar2, false);
                if (zzesVar2.zzd() == 0) {
                    zzer zzerVar2 = this.zzc;
                    int iZze = zzesVar2.zze();
                    zzerVar2.zzb(zzesVar2.zzi(), iZze);
                    zzapr zzaprVar2 = this.zzq;
                    if (zzapt.zza(zzerVar2, zzaprVar2)) {
                        this.zzo = 0;
                        this.zzp += zzaprVar2.zzc + iZze;
                        zzesVar2.zzh(0);
                        this.zzg.zzc(zzesVar2, zzesVar2.zze());
                        zzesVar2.zza(2);
                        this.zzd.zza(zzaprVar2.zzc);
                        this.zzn = true;
                        this.zze = 2;
                    } else if (zzesVar2.zze() < 15) {
                        zzesVar2.zzf(zzesVar2.zze() + 1);
                    }
                }
                this.zzn = false;
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzapd
    public final void zze(boolean z) {
    }
}
