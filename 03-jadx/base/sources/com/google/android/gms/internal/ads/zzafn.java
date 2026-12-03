package com.google.android.gms.internal.ads;

import java.io.IOException;
import okhttp3.internal.ws.WebSocketProtocol;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzafn {
    public static boolean zza(zzes zzesVar, zzafs zzafsVar, int i, zzafm zzafmVar) {
        int iZzg = zzesVar.zzg();
        long jZzz = zzesVar.zzz();
        long j = jZzz >>> 16;
        if (j != i) {
            return false;
        }
        boolean z = (j & 1) == 1;
        long j2 = jZzz >> 12;
        long j3 = jZzz >> 8;
        long j4 = jZzz >> 4;
        long j5 = jZzz >> 1;
        long j6 = jZzz & 1;
        int i2 = (int) (j4 & 15);
        if (i2 <= 7) {
            if (i2 != zzafsVar.zzg - 1) {
                return false;
            }
        } else if (i2 > 10 || zzafsVar.zzg != 2) {
            return false;
        }
        int i3 = (int) (j5 & 7);
        if ((i3 != 0 && i3 != zzafsVar.zzi) || j6 == 1 || !zzd(zzesVar, zzafsVar, z, zzafmVar)) {
            return false;
        }
        long j7 = zzafmVar.zza;
        int iZzc = zzc(zzesVar, (int) (j2 & 15));
        long j8 = zzafsVar.zzj;
        boolean z2 = j8 == 0 || j7 + ((long) iZzc) >= j8;
        if (iZzc == -1) {
            return false;
        }
        if ((!z2 && iZzc < zzafsVar.zza) || iZzc > zzafsVar.zzb) {
            return false;
        }
        int i4 = zzafsVar.zze;
        int i5 = (int) (j3 & 15);
        if (i5 != 0) {
            if (i5 <= 11) {
                if (i5 != zzafsVar.zzf) {
                    return false;
                }
            } else if (i5 == 12) {
                if (zzesVar.zzs() * 1000 != i4) {
                    return false;
                }
            } else {
                if (i5 > 14) {
                    return false;
                }
                int iZzt = zzesVar.zzt();
                if (i5 == 14) {
                    iZzt *= 10;
                }
                if (iZzt != i4) {
                    return false;
                }
            }
        }
        if (zzesVar.zzs() != zzfk.zzI(zzesVar.zzi(), iZzg, zzesVar.zzg() - 1, 0)) {
            return false;
        }
        if (zzesVar.zzd() != 0) {
            int iZzn = zzesVar.zzn();
            if ((iZzn & 128) != 0) {
                return false;
            }
            int i6 = (iZzn & WebSocketProtocol.PAYLOAD_SHORT) >> 1;
            if ((i6 >= 2 && i6 <= 7) || (i6 >= 13 && i6 <= 31)) {
                StringBuilder sb = new StringBuilder(String.valueOf(i6).length() + 57);
                sb.append("Ignoring frame where first subframe has a reserved type: ");
                sb.append(i6);
                zzef.zzb("FlacFrameReader", sb.toString());
                return false;
            }
        }
        return true;
    }

    public static long zzb(zzafg zzafgVar, zzafs zzafsVar) throws IOException {
        zzafgVar.zzl();
        zzafgVar.zzk(1);
        byte[] bArr = new byte[1];
        zzafgVar.zzi(bArr, 0, 1);
        int i = bArr[0] & 1;
        boolean z = 1 == i;
        zzafgVar.zzk(2);
        int i2 = 1 != i ? 6 : 7;
        zzes zzesVar = new zzes(i2);
        zzesVar.zzf(zzafj.zzb(zzafgVar, zzesVar.zzi(), 0, i2));
        zzafgVar.zzl();
        zzafm zzafmVar = new zzafm();
        if (zzd(zzesVar, zzafsVar, z, zzafmVar)) {
            return zzafmVar.zza;
        }
        throw zzat.zzb(null, null);
    }

    public static int zzc(zzes zzesVar, int i) {
        switch (i) {
            case 1:
                return 192;
            case 2:
            case 3:
            case 4:
            case 5:
                return 576 << (i - 2);
            case 6:
                return zzesVar.zzs() + 1;
            case 7:
                return zzesVar.zzt() + 1;
            case 8:
            case 9:
            case 10:
            case 11:
            case 12:
            case 13:
            case 14:
            case 15:
                return 256 << (i - 8);
            default:
                return -1;
        }
    }

    private static boolean zzd(zzes zzesVar, zzafs zzafsVar, boolean z, zzafm zzafmVar) {
        try {
            long jZzO = zzesVar.zzO();
            if (!z) {
                jZzO *= (long) zzafsVar.zzb;
            }
            long j = zzafsVar.zzj;
            if (j != 0 && jZzO > j) {
                return false;
            }
            zzafmVar.zza = jZzO;
            return true;
        } catch (NumberFormatException unused) {
            return false;
        }
    }
}
