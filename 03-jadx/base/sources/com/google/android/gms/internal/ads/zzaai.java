package com.google.android.gms.internal.ads;

import androidx.media3.exoplayer.RendererCapabilities;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzaai extends zzaab {
    private final boolean zze;
    private final zzzu zzf;
    private final boolean zzg;
    private final boolean zzh;
    private final boolean zzi;
    private final int zzj;
    private final int zzk;
    private final int zzl;
    private final int zzm;
    private final int zzn;
    private final int zzo;
    private final int zzp;
    private final boolean zzq;
    private final int zzr;
    private final int zzs;
    private final boolean zzt;
    private final boolean zzu;
    private final int zzv;

    /* JADX WARN: Code duplicated, block: B:111:0x0172  */
    /* JADX WARN: Code duplicated, block: B:25:0x0040  */
    /* JADX WARN: Code duplicated, block: B:32:0x004f  */
    /* JADX WARN: Code duplicated, block: B:34:0x0053  */
    /* JADX WARN: Code duplicated, block: B:36:0x0057  */
    /* JADX WARN: Code duplicated, block: B:38:0x005d  */
    /* JADX WARN: Code duplicated, block: B:40:0x0064  */
    /* JADX WARN: Code duplicated, block: B:42:0x0068  */
    /* JADX WARN: Code duplicated, block: B:45:0x006e  */
    public zzaai(int i, zzbg zzbgVar, int i2, zzzu zzzuVar, int i3, String str, int i4, boolean z) {
        boolean z2;
        boolean z3;
        int i5;
        int iZzj;
        int i6;
        boolean z4;
        int i7;
        float f;
        int i8;
        zzv zzvVar;
        int i9;
        int i10;
        int i11;
        super(i, zzbgVar, i2);
        this.zzf = zzzuVar;
        int i12 = 1;
        int i13 = true != zzzuVar.zzM ? 16 : 24;
        boolean z5 = zzzuVar.zzL;
        if (!z || (((i9 = (zzvVar = this.zzd).zzv) != -1 && i9 > zzzuVar.zza) || ((i10 = zzvVar.zzw) != -1 && i10 > zzzuVar.zzb))) {
            z2 = false;
        } else {
            float f2 = zzvVar.zzz;
            if ((f2 == -1.0f || f2 <= zzzuVar.zzc) && ((i11 = zzvVar.zzj) == -1 || i11 <= zzzuVar.zzd)) {
                z2 = true;
            } else {
                z2 = false;
            }
        }
        this.zze = z2;
        if (z) {
            zzv zzvVar2 = this.zzd;
            int i14 = zzvVar2.zzv;
            if (i14 != -1) {
                int i15 = zzzuVar.zze;
                if (i14 >= 0) {
                    i7 = zzvVar2.zzw;
                    if (i7 != -1) {
                        int i16 = zzzuVar.zzf;
                        if (i7 >= 0) {
                            f = zzvVar2.zzz;
                            if (f != -1.0f) {
                                int i17 = zzzuVar.zzg;
                                if (f >= 0.0f) {
                                    i8 = zzvVar2.zzj;
                                    if (i8 != -1) {
                                        int i18 = zzzuVar.zzh;
                                        if (i8 >= 0) {
                                            z3 = false;
                                        }
                                    }
                                    z3 = true;
                                } else {
                                    z3 = false;
                                }
                            } else {
                                i8 = zzvVar2.zzj;
                                if (i8 != -1) {
                                    int i19 = zzzuVar.zzh;
                                    if (i8 >= 0) {
                                        z3 = false;
                                    }
                                }
                                z3 = true;
                            }
                        } else {
                            z3 = false;
                        }
                    } else {
                        f = zzvVar2.zzz;
                        if (f != -1.0f) {
                            int i110 = zzzuVar.zzg;
                            if (f >= 0.0f) {
                                i8 = zzvVar2.zzj;
                                if (i8 != -1) {
                                    int i111 = zzzuVar.zzh;
                                    if (i8 >= 0) {
                                        z3 = false;
                                    }
                                }
                                z3 = true;
                            } else {
                                z3 = false;
                            }
                        } else {
                            i8 = zzvVar2.zzj;
                            if (i8 != -1) {
                                int i112 = zzzuVar.zzh;
                                if (i8 >= 0) {
                                    z3 = false;
                                }
                            }
                            z3 = true;
                        }
                    }
                } else {
                    z3 = false;
                }
            } else {
                i7 = zzvVar2.zzw;
                if (i7 != -1) {
                    int i113 = zzzuVar.zzf;
                    if (i7 >= 0) {
                        f = zzvVar2.zzz;
                        if (f != -1.0f) {
                            int i114 = zzzuVar.zzg;
                            if (f >= 0.0f) {
                                i8 = zzvVar2.zzj;
                                if (i8 != -1) {
                                    int i115 = zzzuVar.zzh;
                                    if (i8 >= 0) {
                                        z3 = false;
                                    }
                                }
                                z3 = true;
                            } else {
                                z3 = false;
                            }
                        } else {
                            i8 = zzvVar2.zzj;
                            if (i8 != -1) {
                                int i116 = zzzuVar.zzh;
                                if (i8 >= 0) {
                                    z3 = false;
                                }
                            }
                            z3 = true;
                        }
                    } else {
                        z3 = false;
                    }
                } else {
                    f = zzvVar2.zzz;
                    if (f != -1.0f) {
                        int i117 = zzzuVar.zzg;
                        if (f >= 0.0f) {
                            i8 = zzvVar2.zzj;
                            if (i8 != -1) {
                                int i118 = zzzuVar.zzh;
                                if (i8 >= 0) {
                                    z3 = false;
                                }
                            }
                            z3 = true;
                        } else {
                            z3 = false;
                        }
                    } else {
                        i8 = zzvVar2.zzj;
                        if (i8 != -1) {
                            int i119 = zzzuVar.zzh;
                            if (i8 >= 0) {
                                z3 = false;
                            }
                        }
                        z3 = true;
                    }
                }
            }
        } else {
            z3 = false;
        }
        this.zzg = z3;
        this.zzh = zzmv.zzac(i3, false);
        zzv zzvVar3 = this.zzd;
        float f3 = zzvVar3.zzz;
        this.zzi = f3 != -1.0f && f3 >= 10.0f;
        this.zzj = zzvVar3.zzj;
        this.zzk = zzvVar3.zzc();
        int i20 = 0;
        while (true) {
            i5 = Integer.MAX_VALUE;
            if (i20 >= zzzuVar.zzo.size()) {
                iZzj = 0;
                i20 = Integer.MAX_VALUE;
                break;
            } else {
                iZzj = zzaaj.zzj(this.zzd, (String) zzzuVar.zzo.get(i20), false);
                if (iZzj > 0) {
                    break;
                } else {
                    i20++;
                }
            }
        }
        this.zzm = i20;
        this.zzn = iZzj;
        int i21 = this.zzd.zzf;
        int i22 = zzzuVar.zzp;
        this.zzo = zzaaj.zzm(i21, 0);
        int i23 = this.zzd.zzf;
        this.zzq = i23 == 0 || (i23 & 1) != 0;
        this.zzr = zzaaj.zzj(this.zzd, str, zzaaj.zzi(str) == null);
        for (int i24 = 0; i24 < zzzuVar.zzm.size(); i24++) {
            String str2 = this.zzd.zzo;
            if (str2 != null && str2.equals(zzzuVar.zzm.get(i24))) {
                i5 = i24;
                break;
            }
        }
        this.zzl = i5;
        this.zzp = zzaaj.zzn(this.zzd, zzzuVar.zzn);
        this.zzt = (i3 & RendererCapabilities.DECODER_SUPPORT_MASK) == 128;
        this.zzu = (i3 & 64) == 64;
        zzv zzvVar4 = this.zzd;
        String str3 = zzvVar4.zzo;
        if (str3 != null) {
            switch (str3) {
                case "video/dolby-vision":
                    i6 = 5;
                    break;
                case "video/av01":
                    i6 = 4;
                    break;
                case "video/hevc":
                    i6 = 3;
                    break;
                case "video/avc":
                    i6 = 1;
                    break;
                case "video/x-vnd.on2.vp9":
                    i6 = 2;
                    break;
                default:
                    i6 = 0;
                    break;
            }
        } else {
            i6 = 0;
        }
        this.zzv = i6;
        if ((zzvVar4.zzf & 16384) != 0) {
            i12 = 0;
        } else {
            zzzu zzzuVar2 = this.zzf;
            if (!zzmv.zzac(i3, zzzuVar2.zzV) || (!(z4 = this.zze) && !zzzuVar2.zzK)) {
                i12 = 0;
            } else if (zzmv.zzac(i3, false) && this.zzg && z4 && zzvVar4.zzj != -1) {
                boolean z6 = zzzuVar2.zzG;
                boolean z7 = zzzuVar2.zzF;
                if ((i13 & i3) != 0) {
                    i12 = 2;
                }
            }
        }
        this.zzs = i12;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int zzi(zzaai zzaaiVar, zzaai zzaaiVar2) {
        zzguz zzguzVarZza = zzguz.zzg().zzd(zzaaiVar.zzh, zzaaiVar2.zzh).zza(Integer.valueOf(zzaaiVar.zzm), Integer.valueOf(zzaaiVar2.zzm), zzgxg.zzb().zza()).zzb(zzaaiVar.zzn, zzaaiVar2.zzn).zzb(zzaaiVar.zzo, zzaaiVar2.zzo).zza(Integer.valueOf(zzaaiVar.zzp), Integer.valueOf(zzaaiVar2.zzp), zzgxg.zzb().zza()).zzd(zzaaiVar.zzq, zzaaiVar2.zzq).zzb(zzaaiVar.zzr, zzaaiVar2.zzr).zzd(zzaaiVar.zzi, zzaaiVar2.zzi).zzd(zzaaiVar.zze, zzaaiVar2.zze).zzd(zzaaiVar.zzg, zzaaiVar2.zzg).zza(Integer.valueOf(zzaaiVar.zzl), Integer.valueOf(zzaaiVar2.zzl), zzgxg.zzb().zza());
        boolean z = zzaaiVar.zzt;
        zzguz zzguzVarZzd = zzguzVarZza.zzd(z, zzaaiVar2.zzt);
        boolean z2 = zzaaiVar.zzu;
        zzguz zzguzVarZzd2 = zzguzVarZzd.zzd(z2, zzaaiVar2.zzu);
        if (z && z2) {
            zzguzVarZzd2 = zzguzVarZzd2.zzb(zzaaiVar.zzv, zzaaiVar2.zzv);
        }
        return zzguzVarZzd2.zze();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int zzj(zzaai zzaaiVar, zzaai zzaaiVar2) {
        zzgxg zzgxgVarZza = (zzaaiVar.zze && zzaaiVar.zzh) ? zzaaj.zzc : zzaaj.zzc.zza();
        zzguz zzguzVarZzg = zzguz.zzg();
        boolean z = zzaaiVar.zzf.zzF;
        return zzguzVarZzg.zza(Integer.valueOf(zzaaiVar.zzk), Integer.valueOf(zzaaiVar2.zzk), zzgxgVarZza).zza(Integer.valueOf(zzaaiVar.zzj), Integer.valueOf(zzaaiVar2.zzj), zzgxgVarZza).zze();
    }

    @Override // com.google.android.gms.internal.ads.zzaab
    public final int zza() {
        return this.zzs;
    }

    @Override // com.google.android.gms.internal.ads.zzaab
    public final /* bridge */ /* synthetic */ boolean zzc(zzaab zzaabVar) {
        zzaai zzaaiVar = (zzaai) zzaabVar;
        if (!Objects.equals(this.zzd.zzo, zzaaiVar.zzd.zzo)) {
            return false;
        }
        boolean z = this.zzf.zzN;
        return this.zzt == zzaaiVar.zzt && this.zzu == zzaaiVar.zzu;
    }
}
