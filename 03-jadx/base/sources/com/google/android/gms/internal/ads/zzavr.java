package com.google.android.gms.internal.ads;

import java.util.ArrayDeque;
import java.util.Optional;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzavr {
    public final zzaum zza;
    public final zzavn zzb;
    public final zzavk zzc;
    public final zzavf zzd;

    public zzavr(zzaum zzaumVar, zzavn zzavnVar, zzavf zzavfVar) {
        int[] iArr = {343945053, 300943123, 276960570, 1098387973, 1376531620, 1545514151, 271059426, 857490000, 454333378};
        int i = iArr[0];
        int i2 = iArr[1];
        int i3 = iArr[2];
        int i4 = iArr[3];
        int i5 = iArr[4];
        int i6 = iArr[5];
        int i7 = iArr[6];
        int i8 = iArr[7];
        this.zza = zzaumVar;
        this.zzb = zzavnVar;
        this.zzd = zzavfVar;
        this.zzc = new zzavk((i7 + ((((i2 & (~i)) | i3) + ((i & i4) | i5)) - i6)) ^ (i8 % 454333378));
    }

    public final Optional zza() {
        zzaug zzaugVar;
        try {
            ArrayDeque arrayDeque = this.zzc.zza;
            if (arrayDeque.isEmpty()) {
                throw new zzavj();
            }
            zzavh zzavhVar = (zzavh) arrayDeque.pop();
            long j = zzavhVar.zza;
            long j2 = zzavhVar.zzb;
            long j3 = zzavhVar.zzc;
            zzavn zzavnVar = this.zzb;
            if (zzavnVar.zzb < j2) {
                return Optional.of(zzaug.zzG);
            }
            this.zzd.zza(j);
            if (j3 == 0) {
                while (zzavnVar.zzb > j2) {
                    zzavnVar.zzc();
                }
            }
            return Optional.empty();
        } catch (zzavd e) {
            e = e;
            throw new AssertionError(zzauy.zza("CEiv6BFfPnitUE+D"), e);
        } catch (zzave e2) {
            e = e2;
            throw new AssertionError(zzauy.zza("CEiv6BFfPnitUE+D"), e);
        } catch (zzavj unused) {
            zzaugVar = zzaug.zzw;
            return Optional.of(zzaugVar);
        } catch (zzavl unused2) {
            zzaugVar = zzaug.zzG;
            return Optional.of(zzaugVar);
        }
    }
}
