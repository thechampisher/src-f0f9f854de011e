package com.google.android.gms.internal.ads;

import androidx.media3.common.MimeTypes;
import androidx.media3.extractor.avi.AviExtractor;
import java.nio.ByteOrder;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzahi implements zzahb {
    public final zzgvm zza;
    private final int zzb;

    private zzahi(int i, zzgvm zzgvmVar) {
        this.zzb = i;
        this.zza = zzgvmVar;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public static zzahi zzb(int i, zzes zzesVar) {
        String str;
        zzahb zzahjVar;
        String str2;
        zzgvj zzgvjVar = new zzgvj();
        int iZze = zzesVar.zze();
        int iZzc = -2;
        while (zzesVar.zzd() > 8) {
            int iZzC = zzesVar.zzC();
            int iZzg = zzesVar.zzg() + zzesVar.zzC();
            zzesVar.zzf(iZzg);
            if (iZzC != 1414744396) {
                zzahj zzahjVar2 = null;
                switch (iZzC) {
                    case AviExtractor.FOURCC_strf /* 1718776947 */:
                        if (iZzc != 2) {
                            if (iZzc == 1) {
                                int iZzu = zzesVar.zzu();
                                if (iZzu == 1) {
                                    str = "audio/raw";
                                } else if (iZzu == 85) {
                                    str = "audio/mpeg";
                                } else if (iZzu == 255) {
                                    str = "audio/mp4a-latm";
                                } else if (iZzu != 8192) {
                                    str = iZzu != 8193 ? null : "audio/vnd.dts";
                                } else {
                                    str = "audio/ac3";
                                }
                                if (str != null) {
                                    int iZzu2 = zzesVar.zzu();
                                    int iZzC2 = zzesVar.zzC();
                                    zzesVar.zzk(6);
                                    int iZzz = zzfk.zzz(zzesVar.zzu(), ByteOrder.LITTLE_ENDIAN);
                                    int iZzu3 = zzesVar.zzd() > 0 ? zzesVar.zzu() : 0;
                                    zzt zztVar = new zzt();
                                    zztVar.zzn(str);
                                    zztVar.zzF(iZzu2);
                                    zztVar.zzG(iZzC2);
                                    if (str.equals("audio/raw") && iZzz != 0) {
                                        zztVar.zzH(iZzz);
                                    }
                                    if (str.equals("audio/mp4a-latm") && iZzu3 > 0) {
                                        byte[] bArr = new byte[iZzu3];
                                        zzesVar.zzm(bArr, 0, iZzu3);
                                        zztVar.zzq(zzgvm.zzj(bArr));
                                    }
                                    zzahjVar = new zzahj(zztVar.zzN());
                                } else {
                                    StringBuilder sb = new StringBuilder(String.valueOf(iZzu).length() + 43);
                                    sb.append("Ignoring track with unsupported format tag ");
                                    sb.append(iZzu);
                                    zzef.zzc("StreamFormatChunk", sb.toString());
                                }
                            } else {
                                zzef.zzc("StreamFormatChunk", "Ignoring strf box for unsupported track type: ".concat(zzfk.zzP(iZzc)));
                            }
                            break;
                        } else {
                            zzesVar.zzk(4);
                            int iZzC3 = zzesVar.zzC();
                            int iZzC4 = zzesVar.zzC();
                            zzesVar.zzk(4);
                            int iZzC5 = zzesVar.zzC();
                            switch (iZzC5) {
                                case 808802372:
                                case 877677894:
                                case 1145656883:
                                case 1145656920:
                                case 1482049860:
                                case 1684633208:
                                case 2021026148:
                                    str2 = "video/mp4v-es";
                                    break;
                                case 826496577:
                                case 828601953:
                                case 875967048:
                                    str2 = "video/avc";
                                    break;
                                case 842289229:
                                    str2 = MimeTypes.VIDEO_MP42;
                                    break;
                                case 859066445:
                                    str2 = MimeTypes.VIDEO_MP43;
                                    break;
                                case 1196444237:
                                case 1735420525:
                                    str2 = MimeTypes.VIDEO_MJPEG;
                                    break;
                                default:
                                    str2 = null;
                                    break;
                            }
                            if (str2 == null) {
                                StringBuilder sb2 = new StringBuilder(String.valueOf(iZzC5).length() + 44);
                                sb2.append("Ignoring track with unsupported compression ");
                                sb2.append(iZzC5);
                                zzef.zzc("StreamFormatChunk", sb2.toString());
                            } else {
                                zzt zztVar2 = new zzt();
                                zztVar2.zzu(iZzC3);
                                zztVar2.zzv(iZzC4);
                                zztVar2.zzn(str2);
                                zzahjVar2 = new zzahj(zztVar2.zzN());
                            }
                        }
                        zzahjVar = zzahjVar2;
                        break;
                    case AviExtractor.FOURCC_avih /* 1751742049 */:
                        zzahjVar = zzahf.zzb(zzesVar);
                        break;
                    case AviExtractor.FOURCC_strh /* 1752331379 */:
                        zzahjVar = zzahg.zzb(zzesVar);
                        break;
                    case AviExtractor.FOURCC_strn /* 1852994675 */:
                        zzahjVar = zzahk.zzb(zzesVar);
                        break;
                    default:
                        zzahjVar = zzahjVar2;
                        break;
                }
            } else {
                zzahjVar = zzb(zzesVar.zzC(), zzesVar);
            }
            if (zzahjVar != null) {
                if (zzahjVar.zza() == 1752331379) {
                    iZzc = ((zzahg) zzahjVar).zzc();
                }
                zzgvjVar.zzf(zzahjVar);
            }
            zzesVar.zzh(iZzg);
            zzesVar.zzf(iZze);
        }
        return new zzahi(i, zzgvjVar.zzi());
    }

    @Override // com.google.android.gms.internal.ads.zzahb
    public final int zza() {
        return this.zzb;
    }

    public final zzahb zzc(Class cls) {
        zzgvm zzgvmVar = this.zza;
        int size = zzgvmVar.size();
        int i = 0;
        while (i < size) {
            zzahb zzahbVar = (zzahb) zzgvmVar.get(i);
            i++;
            if (zzahbVar.getClass() == cls) {
                return zzahbVar;
            }
        }
        return null;
    }
}
