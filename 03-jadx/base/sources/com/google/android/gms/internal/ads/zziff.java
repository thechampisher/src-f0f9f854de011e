package com.google.android.gms.internal.ads;

import androidx.constraintlayout.core.motion.utils.TypedValues;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.charset.Charset;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zziff extends zzibz {
    static final int[] zzb = {1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89, 144, 233, 377, TypedValues.MotionType.TYPE_QUANTIZE_MOTIONSTEPS, 987, 1597, 2584, 4181, 6765, 10946, 17711, 28657, 46368, 75025, 121393, 196418, 317811, 514229, 832040, 1346269, 2178309, 3524578, 5702887, 9227465, 14930352, 24157817, 39088169, 63245986, 102334155, 165580141, 267914296, 433494437, 701408733, 1134903170, 1836311903, Integer.MAX_VALUE};
    private final int zzc;
    private final zzibz zzd;
    private final zzibz zze;
    private final int zzf;
    private final int zzg;

    private zziff(zzibz zzibzVar, zzibz zzibzVar2) {
        this.zzd = zzibzVar;
        this.zze = zzibzVar2;
        int iZzb = zzibzVar.zzb();
        this.zzf = iZzb;
        this.zzc = iZzb + zzibzVar2.zzb();
        this.zzg = Math.max(zzibzVar.zzo(), zzibzVar2.zzo()) + 1;
    }

    /* synthetic */ zziff(zzibz zzibzVar, zzibz zzibzVar2, byte[] bArr) {
        this(zzibzVar, zzibzVar2);
    }

    private static zzibz zzF(zzibz zzibzVar, zzibz zzibzVar2) {
        int iZzb = zzibzVar.zzb();
        int iZzb2 = zzibzVar2.zzb();
        byte[] bArr = new byte[iZzb + iZzb2];
        zzibzVar.zzy(bArr, 0, 0, iZzb);
        zzibzVar2.zzy(bArr, 0, iZzb, iZzb2);
        return zzibz.zzu(bArr);
    }

    static zzibz zzj(zzibz zzibzVar, zzibz zzibzVar2) {
        if (zzibzVar2.zzb() == 0) {
            return zzibzVar;
        }
        if (zzibzVar.zzb() == 0) {
            return zzibzVar2;
        }
        int iZzb = zzibzVar.zzb() + zzibzVar2.zzb();
        if (iZzb < 128) {
            return zzF(zzibzVar, zzibzVar2);
        }
        if (zzibzVar instanceof zziff) {
            zziff zziffVar = (zziff) zzibzVar;
            zzibz zzibzVar3 = zziffVar.zze;
            if (zzibzVar3.zzb() + zzibzVar2.zzb() < 128) {
                return new zziff(zziffVar.zzd, zzF(zzibzVar3, zzibzVar2));
            }
            zzibz zzibzVar4 = zziffVar.zzd;
            if (zzibzVar4.zzo() > zzibzVar3.zzo() && zziffVar.zzg > zzibzVar2.zzo()) {
                return new zziff(zzibzVar4, new zziff(zzibzVar3, zzibzVar2));
            }
        }
        return iZzb >= zzm(Math.max(zzibzVar.zzo(), zzibzVar2.zzo()) + 1) ? new zziff(zzibzVar, zzibzVar2) : zzifd.zza(zzibzVar, zzibzVar2, new ArrayDeque());
    }

    static int zzm(int i) {
        int[] iArr = zzb;
        int length = iArr.length;
        if (i >= 47) {
            return Integer.MAX_VALUE;
        }
        return iArr[i];
    }

    @Override // com.google.android.gms.internal.ads.zzibz, java.lang.Iterable
    public final /* synthetic */ Iterator<Byte> iterator() {
        return new zzifc(this);
    }

    final /* synthetic */ zzibz zzE() {
        return this.zze;
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    final byte zza(int i) {
        int i2 = this.zzf;
        return i < i2 ? this.zzd.zza(i) : this.zze.zza(i - i2);
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    public final int zzb() {
        return this.zzc;
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    public final zzibz zzc(int i, int i2) {
        int i3 = this.zzc;
        int iZzC = zzC(i, i2, i3);
        if (iZzC == 0) {
            return zzibz.zza;
        }
        if (iZzC == i3) {
            return this;
        }
        int i4 = this.zzf;
        if (i2 <= i4) {
            return this.zzd.zzc(i, i2);
        }
        int i5 = i2 - i4;
        if (i >= i4) {
            return this.zze.zzc(i - i4, i5);
        }
        zzibz zzibzVar = this.zzd;
        return new zziff(zzibzVar.zzc(i, zzibzVar.zzb()), this.zze.zzc(0, i5));
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    protected final void zzd(byte[] bArr, int i, int i2, int i3) {
        int i4 = i + i3;
        int i5 = this.zzf;
        if (i4 <= i5) {
            this.zzd.zzd(bArr, i, i2, i3);
        } else {
            if (i >= i5) {
                this.zze.zzd(bArr, i - i5, i2, i3);
                return;
            }
            int i6 = i5 - i;
            this.zzd.zzd(bArr, i, i2, i6);
            this.zze.zzd(bArr, 0, i2 + i6, i3 - i6);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    public final ByteBuffer zze() {
        throw null;
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    final void zzf(zzibq zzibqVar) throws IOException {
        this.zzd.zzf(zzibqVar);
        this.zze.zzf(zzibqVar);
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    protected final String zzg(Charset charset) {
        return new String(zzz(), charset);
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    public final boolean zzh() {
        zzife zzifeVar = new zzife(this, null);
        while (zzifeVar.hasNext()) {
            if (!zzifeVar.next().zzh()) {
                return zzigf.zza(zzz());
            }
        }
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    public final boolean zzi(zzibz zzibzVar) {
        byte[] bArr = null;
        zzife zzifeVar = new zzife(this, bArr);
        zzibw zzibwVarZza = zzifeVar.next();
        zzife zzifeVar2 = new zzife(zzibzVar, bArr);
        zzibw zzibwVarZza2 = zzifeVar2.next();
        int i = 0;
        int i2 = 0;
        int i3 = 0;
        while (true) {
            int iZzb = zzibwVarZza.zzb() - i;
            int iZzb2 = zzibwVarZza2.zzb() - i2;
            int iMin = Math.min(iZzb, iZzb2);
            if (!(i == 0 ? zzibwVarZza.zzj(zzibwVarZza2, i2, iMin) : zzibwVarZza2.zzj(zzibwVarZza, i, iMin))) {
                return false;
            }
            i3 += iMin;
            int i4 = this.zzc;
            if (i3 >= i4) {
                if (i3 == i4) {
                    return true;
                }
                throw new IllegalStateException();
            }
            if (iMin == iZzb) {
                i = 0;
                zzibwVarZza = zzifeVar.next();
            } else {
                i += iMin;
                zzibwVarZza = zzibwVarZza;
            }
            if (iMin == iZzb2) {
                zzibwVarZza2 = zzifeVar2.next();
                i2 = 0;
            } else {
                i2 += iMin;
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    protected final int zzk(int i, int i2, int i3) {
        int i4 = i2 + i3;
        int i5 = this.zzf;
        if (i4 <= i5) {
            return this.zzd.zzk(i, i2, i3);
        }
        if (i2 >= i5) {
            return this.zze.zzk(i, i2 - i5, i3);
        }
        int i6 = i5 - i2;
        return this.zze.zzk(this.zzd.zzk(i, i2, i6), 0, i3 - i6);
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    public final zzicd zzl() {
        ArrayList arrayList = new ArrayList();
        zzife zzifeVar = new zzife(this, null);
        while (zzifeVar.hasNext()) {
            arrayList.add(zzifeVar.next().zze());
        }
        int i = zzicd.zze;
        return zzicd.zzH(new zzidt(arrayList), 4096);
    }

    final /* synthetic */ zzibz zzn() {
        return this.zzd;
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    protected final int zzo() {
        return this.zzg;
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    protected final boolean zzp() {
        return this.zzc >= zzm(this.zzg);
    }

    @Override // com.google.android.gms.internal.ads.zzibz
    /* JADX INFO: renamed from: zzq */
    public final zzibu iterator() {
        return new zzifc(this);
    }
}
