package com.google.android.gms.internal.ads;

import java.io.EOFException;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.Arrays;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzyf {
    private final zzaaw zza;
    private final zzes zzb = new zzes(32);
    private zzye zzc;
    private zzye zzd;
    private zzye zze;
    private long zzf;

    public zzyf(zzaaw zzaawVar) {
        this.zza = zzaawVar;
        zzye zzyeVar = new zzye(0L, 65536);
        this.zzc = zzyeVar;
        this.zzd = zzyeVar;
        this.zze = zzyeVar;
    }

    private final int zzi(int i) {
        zzye zzyeVar = this.zze;
        if (zzyeVar.zzc == null) {
            zzaau zzaauVarZza = this.zza.zza();
            zzye zzyeVar2 = new zzye(this.zze.zzb, 65536);
            zzyeVar.zzc = zzaauVarZza;
            zzyeVar.zzd = zzyeVar2;
        }
        return Math.min(i, (int) (this.zze.zzb - this.zzf));
    }

    private final void zzj(int i) {
        long j = this.zzf + ((long) i);
        this.zzf = j;
        zzye zzyeVar = this.zze;
        if (j == zzyeVar.zzb) {
            this.zze = zzyeVar.zzd;
        }
    }

    private static zzye zzk(zzye zzyeVar, zzio zzioVar, zzyg zzygVar, zzes zzesVar) {
        zzye zzyeVarZzm;
        if (zzioVar.zzk()) {
            long j = zzygVar.zzb;
            int iZzt = 1;
            zzesVar.zza(1);
            zzye zzyeVarZzm2 = zzm(zzyeVar, j, zzesVar.zzi(), 1);
            long j2 = j + 1;
            byte b = zzesVar.zzi()[0];
            int i = b & 128;
            int i2 = b & 127;
            zzil zzilVar = zzioVar.zzb;
            byte[] bArr = zzilVar.zza;
            if (bArr == null) {
                zzilVar.zza = new byte[16];
            } else {
                Arrays.fill(bArr, (byte) 0);
            }
            boolean z = i != 0;
            zzyeVarZzm = zzm(zzyeVarZzm2, j2, zzilVar.zza, i2);
            long j3 = j2 + ((long) i2);
            if (z) {
                zzesVar.zza(2);
                zzyeVarZzm = zzm(zzyeVarZzm, j3, zzesVar.zzi(), 2);
                j3 += 2;
                iZzt = zzesVar.zzt();
            }
            int i3 = iZzt;
            int[] iArr = zzilVar.zzd;
            if (iArr == null || iArr.length < i3) {
                iArr = new int[i3];
            }
            int[] iArr2 = iArr;
            int[] iArr3 = zzilVar.zze;
            if (iArr3 == null || iArr3.length < i3) {
                iArr3 = new int[i3];
            }
            int[] iArr4 = iArr3;
            if (z) {
                int i4 = i3 * 6;
                zzesVar.zza(i4);
                zzyeVarZzm = zzm(zzyeVarZzm, j3, zzesVar.zzi(), i4);
                j3 += (long) i4;
                zzesVar.zzh(0);
                for (int i5 = 0; i5 < i3; i5++) {
                    iArr2[i5] = zzesVar.zzt();
                    iArr4[i5] = zzesVar.zzH();
                }
            } else {
                iArr2[0] = 0;
                iArr4[0] = zzygVar.zza - ((int) (j3 - zzygVar.zzb));
            }
            zzagr zzagrVar = zzygVar.zzc;
            String str = zzfk.zza;
            zzilVar.zza(i3, iArr2, iArr4, zzagrVar.zzb, zzilVar.zza, zzagrVar.zza, zzagrVar.zzc, zzagrVar.zzd);
            long j4 = zzygVar.zzb;
            int i6 = (int) (j3 - j4);
            zzygVar.zzb = j4 + ((long) i6);
            zzygVar.zza -= i6;
        } else {
            zzyeVarZzm = zzyeVar;
        }
        if (!zzioVar.zze()) {
            zzioVar.zzj(zzygVar.zza);
            return zzl(zzyeVarZzm, zzygVar.zzb, zzioVar.zzc, zzygVar.zza);
        }
        zzesVar.zza(4);
        zzye zzyeVarZzm3 = zzm(zzyeVarZzm, zzygVar.zzb, zzesVar.zzi(), 4);
        int iZzH = zzesVar.zzH();
        zzygVar.zzb += 4;
        zzygVar.zza -= 4;
        zzioVar.zzj(iZzH);
        zzye zzyeVarZzl = zzl(zzyeVarZzm3, zzygVar.zzb, zzioVar.zzc, iZzH);
        zzygVar.zzb += (long) iZzH;
        int i7 = zzygVar.zza - iZzH;
        zzygVar.zza = i7;
        ByteBuffer byteBuffer = zzioVar.zzf;
        if (byteBuffer == null || byteBuffer.capacity() < i7) {
            zzioVar.zzf = ByteBuffer.allocate(i7);
        } else {
            zzioVar.zzf.clear();
        }
        return zzl(zzyeVarZzl, zzygVar.zzb, zzioVar.zzf, zzygVar.zza);
    }

    private static zzye zzl(zzye zzyeVar, long j, ByteBuffer byteBuffer, int i) {
        zzye zzyeVarZzn = zzn(zzyeVar, j);
        while (i > 0) {
            int iMin = Math.min(i, (int) (zzyeVarZzn.zzb - j));
            byteBuffer.put(zzyeVarZzn.zzc.zza, zzyeVarZzn.zzb(j), iMin);
            i -= iMin;
            j += (long) iMin;
            if (j == zzyeVarZzn.zzb) {
                zzyeVarZzn = zzyeVarZzn.zzd;
            }
        }
        return zzyeVarZzn;
    }

    private static zzye zzm(zzye zzyeVar, long j, byte[] bArr, int i) {
        zzye zzyeVarZzn = zzn(zzyeVar, j);
        int i2 = i;
        while (i2 > 0) {
            int iMin = Math.min(i2, (int) (zzyeVarZzn.zzb - j));
            System.arraycopy(zzyeVarZzn.zzc.zza, zzyeVarZzn.zzb(j), bArr, i - i2, iMin);
            i2 -= iMin;
            j += (long) iMin;
            if (j == zzyeVarZzn.zzb) {
                zzyeVarZzn = zzyeVarZzn.zzd;
            }
        }
        return zzyeVarZzn;
    }

    private static zzye zzn(zzye zzyeVar, long j) {
        while (j >= zzyeVar.zzb) {
            zzyeVar = zzyeVar.zzd;
        }
        return zzyeVar;
    }

    public final void zza() {
        zzye zzyeVar = this.zzc;
        if (zzyeVar.zzc != null) {
            this.zza.zzc(zzyeVar);
            zzyeVar.zzc();
        }
        this.zzc.zza(0L, 65536);
        zzye zzyeVar2 = this.zzc;
        this.zzd = zzyeVar2;
        this.zze = zzyeVar2;
        this.zzf = 0L;
        this.zza.zzd();
    }

    public final void zzb() {
        this.zzd = this.zzc;
    }

    public final void zzc(zzio zzioVar, zzyg zzygVar) {
        this.zzd = zzk(this.zzd, zzioVar, zzygVar, this.zzb);
    }

    public final void zzd(zzio zzioVar, zzyg zzygVar) {
        zzk(this.zzd, zzioVar, zzygVar, this.zzb);
    }

    public final void zze(long j) {
        zzye zzyeVar;
        if (j != -1) {
            while (true) {
                zzyeVar = this.zzc;
                if (j < zzyeVar.zzb) {
                    break;
                }
                this.zza.zzb(zzyeVar.zzc);
                this.zzc = this.zzc.zzc();
            }
            if (this.zzd.zza < zzyeVar.zza) {
                this.zzd = zzyeVar;
            }
        }
    }

    public final long zzf() {
        return this.zzf;
    }

    public final int zzg(zzj zzjVar, int i, boolean z) throws IOException {
        int iZzi = zzi(i);
        zzye zzyeVar = this.zze;
        int iZza = zzjVar.zza(zzyeVar.zzc.zza, zzyeVar.zzb(this.zzf), iZzi);
        if (iZza != -1) {
            zzj(iZza);
            return iZza;
        }
        if (z) {
            return -1;
        }
        throw new EOFException();
    }

    public final void zzh(zzes zzesVar, int i) {
        while (i > 0) {
            int iZzi = zzi(i);
            zzye zzyeVar = this.zze;
            zzesVar.zzm(zzyeVar.zzc.zza, zzyeVar.zzb(this.zzf), iZzi);
            i -= iZzi;
            zzj(iZzi);
        }
    }
}
