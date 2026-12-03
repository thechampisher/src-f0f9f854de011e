package com.google.android.gms.internal.ads;

import androidx.collection.SieveCacheKt;
import androidx.media3.extractor.ts.TsExtractor;
import com.google.android.gms.dynamite.descriptors.com.google.android.gms.measurement.dynamite.ModuleDescriptor;
import com.google.firebase.FirebaseError;
import java.io.IOException;
import java.util.ArrayDeque;
import org.mozilla.geckoview.WebRequestError;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzajl {
    private final byte[] zza = new byte[8];
    private final ArrayDeque zzb = new ArrayDeque();
    private final zzaju zzc = new zzaju();
    private zzajm zzd;
    private int zze;
    private int zzf;
    private long zzg;

    private final long zzd(zzafg zzafgVar, int i) throws IOException {
        byte[] bArr = this.zza;
        zzafgVar.zzc(bArr, 0, i);
        long j = 0;
        for (int i2 = 0; i2 < i; i2++) {
            j = (j << 8) | ((long) (bArr[i2] & 255));
        }
        return j;
    }

    public final void zza(zzajm zzajmVar) {
        this.zzd = zzajmVar;
    }

    public final void zzb() {
        this.zze = 0;
        this.zzb.clear();
        this.zzc.zza();
    }

    /* JADX WARN: Code duplicated, block: B:36:0x00a8 A[LOOP:0: B:3:0x0005->B:36:0x00a8, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:46:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:47:0x00ed  */
    /* JADX WARN: Code duplicated, block: B:56:0x012a  */
    /* JADX WARN: Code duplicated, block: B:58:0x012d  */
    /* JADX WARN: Code duplicated, block: B:59:0x0130  */
    /* JADX WARN: Code duplicated, block: B:61:0x0137  */
    /* JADX WARN: Code duplicated, block: B:63:0x013d A[LOOP:2: B:60:0x0135->B:63:0x013d, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:67:0x014a  */
    /* JADX WARN: Code duplicated, block: B:71:0x0171  */
    /* JADX WARN: Code duplicated, block: B:73:0x017c  */
    /* JADX WARN: Code duplicated, block: B:77:0x00b2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:78:0x00f7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:79:0x0100 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:80:0x0120 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:81:0x016a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:90:0x013f A[SYNTHETIC] */
    public final boolean zzc(zzafg zzafgVar) throws IOException {
        int i;
        zzajs zzajsVar;
        long j;
        long j2;
        int i2;
        byte[] bArr;
        String str;
        int i3;
        long j3;
        int i4;
        long jZzd;
        double dLongBitsToDouble;
        int iZzd;
        int iZze;
        this.zzd.getClass();
        while (true) {
            ArrayDeque arrayDeque = this.zzb;
            zzajk zzajkVar = (zzajk) arrayDeque.peek();
            if (zzajkVar != null && zzafgVar.zzn() >= zzajkVar.zzb()) {
                ((zzajn) this.zzd).zza.zzi(((zzajk) arrayDeque.pop()).zza());
                return true;
            }
            int i5 = this.zze;
            if (i5 != 0) {
                if (i5 == 1) {
                }
                zzajm zzajmVar = this.zzd;
                i = this.zzf;
                zzajsVar = ((zzajn) zzajmVar).zza;
                switch (i) {
                    case WebRequestError.ERROR_PORT_BLOCKED /* 131 */:
                    case TsExtractor.TS_STREAM_TYPE_DTS_HD /* 136 */:
                    case ModuleDescriptor.MODULE_VERSION /* 155 */:
                    case 159:
                    case 176:
                    case WebRequestError.ERROR_BAD_HSTS_CERT /* 179 */:
                    case 186:
                    case 215:
                    case 231:
                    case 238:
                    case 240:
                    case 241:
                    case 247:
                    case 251:
                    case 16871:
                    case 16980:
                    case 17029:
                    case 17143:
                    case 18401:
                    case 18408:
                    case 20529:
                    case 20530:
                    case 21420:
                    case 21432:
                    case 21680:
                    case 21682:
                    case 21690:
                    case 21930:
                    case 21938:
                    case 21945:
                    case 21946:
                    case 21947:
                    case 21948:
                    case 21949:
                    case 21998:
                    case 22186:
                    case 22203:
                    case 25188:
                    case 30114:
                    case 30321:
                    case 2352003:
                    case 2807729:
                        j = this.zzg;
                        if (j <= 8) {
                            zzajsVar.zzj(i, zzd(zzafgVar, (int) j));
                            this.zze = 0;
                            return true;
                        }
                        StringBuilder sb = new StringBuilder(String.valueOf(j).length() + 22);
                        sb.append("Invalid integer size: ");
                        sb.append(j);
                        throw zzat.zzb(sb.toString(), null);
                    case 134:
                    case FirebaseError.ERROR_WEAK_PASSWORD /* 17026 */:
                    case 21358:
                    case 2274716:
                        j2 = this.zzg;
                        if (j2 <= SieveCacheKt.NodeLinkMask) {
                            StringBuilder sb2 = new StringBuilder(String.valueOf(j2).length() + 21);
                            sb2.append("String element size: ");
                            sb2.append(j2);
                            throw zzat.zzb(sb2.toString(), null);
                        }
                        i2 = (int) j2;
                        if (i2 == 0) {
                            str = "";
                        } else {
                            bArr = new byte[i2];
                            zzafgVar.zzc(bArr, 0, i2);
                            while (i2 > 0) {
                                i3 = i2 - 1;
                                if (bArr[i3] == 0) {
                                    i2 = i3;
                                } else {
                                    str = new String(bArr, 0, i2);
                                }
                            }
                            str = new String(bArr, 0, i2);
                        }
                        zzajsVar.zzl(i, str);
                        this.zze = 0;
                        return true;
                    case 160:
                    case 166:
                    case 174:
                    case 183:
                    case 187:
                    case 224:
                    case 225:
                    case 16868:
                    case 18407:
                    case 19899:
                    case 20532:
                    case 20533:
                    case 21936:
                    case 21968:
                    case 25152:
                    case 28032:
                    case 30113:
                    case 30320:
                    case 290298740:
                    case 357149030:
                    case 374648427:
                    case 408125543:
                    case 440786851:
                    case 475249515:
                    case 524531317:
                        long jZzn = zzafgVar.zzn();
                        arrayDeque.push(new zzajk(i, this.zzg + jZzn, null));
                        ((zzajn) this.zzd).zza.zzh(this.zzf, jZzn, this.zzg);
                        this.zze = 0;
                        return true;
                    case 161:
                    case WebRequestError.ERROR_HTTPS_ONLY /* 163 */:
                    case 165:
                    case 16877:
                    case 16981:
                    case 18402:
                    case 21419:
                    case 25506:
                    case 30322:
                        zzajsVar.zzm(i, (int) this.zzg, zzafgVar);
                        this.zze = 0;
                        return true;
                    case 181:
                    case 17545:
                    case 21969:
                    case 21970:
                    case 21971:
                    case 21972:
                    case 21973:
                    case 21974:
                    case 21975:
                    case 21976:
                    case 21977:
                    case 21978:
                    case 30323:
                    case 30324:
                    case 30325:
                        j3 = this.zzg;
                        if (j3 == 4 && j3 != 8) {
                            StringBuilder sb3 = new StringBuilder(String.valueOf(j3).length() + 20);
                            sb3.append("Invalid float size: ");
                            sb3.append(j3);
                            throw zzat.zzb(sb3.toString(), null);
                        }
                        i4 = (int) j3;
                        jZzd = zzd(zzafgVar, i4);
                        if (i4 == 4) {
                            dLongBitsToDouble = Float.intBitsToFloat((int) jZzd);
                        } else {
                            dLongBitsToDouble = Double.longBitsToDouble(jZzd);
                        }
                        zzajsVar.zzk(i, dLongBitsToDouble);
                        this.zze = 0;
                        return true;
                    default:
                        zzafgVar.zzf((int) this.zzg);
                        this.zze = 0;
                        break;
                }
            } else {
                long jZzb = this.zzc.zzb(zzafgVar, true, false, 4);
                if (jZzb == -2) {
                    zzafgVar.zzl();
                    while (true) {
                        byte[] bArr2 = this.zza;
                        zzafgVar.zzi(bArr2, 0, 4);
                        iZzd = zzaju.zzd(bArr2[0]);
                        if (iZzd != -1 && iZzd <= 4) {
                            iZze = (int) zzaju.zze(bArr2, iZzd, false);
                            zzajs zzajsVar2 = ((zzajn) this.zzd).zza;
                            if (iZze != 357149030 && iZze != 524531317 && iZze != 475249515) {
                                if (iZze == 374648427) {
                                    iZze = 374648427;
                                }
                            }
                        }
                        zzafgVar.zzf(1);
                    }
                    zzafgVar.zzf(iZzd);
                    jZzb = iZze;
                }
                if (jZzb == -1) {
                    return false;
                }
                this.zzf = (int) jZzb;
                this.zze = 1;
            }
            this.zzg = this.zzc.zzb(zzafgVar, false, true, 8);
            this.zze = 2;
            zzajm zzajmVar2 = this.zzd;
            i = this.zzf;
            zzajsVar = ((zzajn) zzajmVar2).zza;
            switch (i) {
                case WebRequestError.ERROR_PORT_BLOCKED /* 131 */:
                case TsExtractor.TS_STREAM_TYPE_DTS_HD /* 136 */:
                case ModuleDescriptor.MODULE_VERSION /* 155 */:
                case 159:
                case 176:
                case WebRequestError.ERROR_BAD_HSTS_CERT /* 179 */:
                case 186:
                case 215:
                case 231:
                case 238:
                case 240:
                case 241:
                case 247:
                case 251:
                case 16871:
                case 16980:
                case 17029:
                case 17143:
                case 18401:
                case 18408:
                case 20529:
                case 20530:
                case 21420:
                case 21432:
                case 21680:
                case 21682:
                case 21690:
                case 21930:
                case 21938:
                case 21945:
                case 21946:
                case 21947:
                case 21948:
                case 21949:
                case 21998:
                case 22186:
                case 22203:
                case 25188:
                case 30114:
                case 30321:
                case 2352003:
                case 2807729:
                    j = this.zzg;
                    if (j <= 8) {
                        zzajsVar.zzj(i, zzd(zzafgVar, (int) j));
                        this.zze = 0;
                        return true;
                    }
                    StringBuilder sb4 = new StringBuilder(String.valueOf(j).length() + 22);
                    sb4.append("Invalid integer size: ");
                    sb4.append(j);
                    throw zzat.zzb(sb4.toString(), null);
                case 134:
                case FirebaseError.ERROR_WEAK_PASSWORD /* 17026 */:
                case 21358:
                case 2274716:
                    j2 = this.zzg;
                    if (j2 <= SieveCacheKt.NodeLinkMask) {
                        StringBuilder sb5 = new StringBuilder(String.valueOf(j2).length() + 21);
                        sb5.append("String element size: ");
                        sb5.append(j2);
                        throw zzat.zzb(sb5.toString(), null);
                    }
                    i2 = (int) j2;
                    if (i2 == 0) {
                        str = "";
                    } else {
                        bArr = new byte[i2];
                        zzafgVar.zzc(bArr, 0, i2);
                        while (i2 > 0) {
                            i3 = i2 - 1;
                            if (bArr[i3] == 0) {
                                i2 = i3;
                            } else {
                                str = new String(bArr, 0, i2);
                            }
                        }
                        str = new String(bArr, 0, i2);
                    }
                    zzajsVar.zzl(i, str);
                    this.zze = 0;
                    return true;
                case 160:
                case 166:
                case 174:
                case 183:
                case 187:
                case 224:
                case 225:
                case 16868:
                case 18407:
                case 19899:
                case 20532:
                case 20533:
                case 21936:
                case 21968:
                case 25152:
                case 28032:
                case 30113:
                case 30320:
                case 290298740:
                case 357149030:
                case 374648427:
                case 408125543:
                case 440786851:
                case 475249515:
                case 524531317:
                    long jZzn2 = zzafgVar.zzn();
                    arrayDeque.push(new zzajk(i, this.zzg + jZzn2, null));
                    ((zzajn) this.zzd).zza.zzh(this.zzf, jZzn2, this.zzg);
                    this.zze = 0;
                    return true;
                case 161:
                case WebRequestError.ERROR_HTTPS_ONLY /* 163 */:
                case 165:
                case 16877:
                case 16981:
                case 18402:
                case 21419:
                case 25506:
                case 30322:
                    zzajsVar.zzm(i, (int) this.zzg, zzafgVar);
                    this.zze = 0;
                    return true;
                case 181:
                case 17545:
                case 21969:
                case 21970:
                case 21971:
                case 21972:
                case 21973:
                case 21974:
                case 21975:
                case 21976:
                case 21977:
                case 21978:
                case 30323:
                case 30324:
                case 30325:
                    j3 = this.zzg;
                    if (j3 == 4) {
                        break;
                    }
                    i4 = (int) j3;
                    jZzd = zzd(zzafgVar, i4);
                    if (i4 == 4) {
                        dLongBitsToDouble = Float.intBitsToFloat((int) jZzd);
                    } else {
                        dLongBitsToDouble = Double.longBitsToDouble(jZzd);
                    }
                    zzajsVar.zzk(i, dLongBitsToDouble);
                    this.zze = 0;
                    return true;
                default:
                    zzafgVar.zzf((int) this.zzg);
                    this.zze = 0;
                    break;
            }
        }
    }
}
