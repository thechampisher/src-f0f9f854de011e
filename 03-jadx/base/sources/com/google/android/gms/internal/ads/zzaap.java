package com.google.android.gms.internal.ads;

import android.util.Pair;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzaap extends zzaas {
    protected abstract Pair zzh(zzaao zzaaoVar, int[][][] iArr, int[] iArr2, zzwt zzwtVar, zzbf zzbfVar) throws zzjd;

    @Override // com.google.android.gms.internal.ads.zzaas
    public final void zzp(Object obj) {
    }

    @Override // com.google.android.gms.internal.ads.zzaas
    public final zzaat zzq(zzmv[] zzmvVarArr, zzyw zzywVar, zzwt zzwtVar, zzbf zzbfVar) throws zzjd {
        List[] listArr;
        boolean z;
        int[] iArr;
        int[] iArr2 = new int[3];
        zzbg[][] zzbgVarArr = new zzbg[3][];
        int[][][] iArr3 = new int[3][][];
        for (int i = 0; i < 3; i++) {
            int i2 = zzywVar.zzb;
            zzbgVarArr[i] = new zzbg[i2];
            iArr3[i] = new int[i2][];
        }
        int i3 = 2;
        int[] iArr4 = new int[2];
        for (int i4 = 0; i4 < 2; i4++) {
            iArr4[i4] = zzmvVarArr[i4].zzu();
        }
        int i5 = 0;
        while (i5 < zzywVar.zzb) {
            zzbg zzbgVarZza = zzywVar.zza(i5);
            int i6 = zzbgVarZza.zzc;
            int i7 = i3;
            int i8 = 0;
            int i9 = 0;
            boolean z2 = true;
            while (i8 < i3) {
                zzmv zzmvVar = zzmvVarArr[i8];
                int iMax = 0;
                for (int i10 = 0; i10 < zzbgVarZza.zza; i10++) {
                    iMax = Math.max(iMax, zzmvVar.zzad(zzbgVarZza.zza(i10)) & 7);
                }
                boolean z3 = iArr2[i8] == 0;
                if (iMax > i9) {
                    z2 = z3;
                    i7 = i8;
                    i9 = iMax;
                } else if (iMax == i9 && i6 == 5 && !z2 && z3) {
                    i7 = i8;
                    i9 = iMax;
                    z2 = true;
                }
                i8++;
                i3 = 2;
            }
            if (i7 == i3) {
                iArr = new int[zzbgVarZza.zza];
            } else {
                zzmv zzmvVar2 = zzmvVarArr[i7];
                int i11 = zzbgVarZza.zza;
                int[] iArr5 = new int[i11];
                for (int i12 = 0; i12 < i11; i12++) {
                    iArr5[i12] = zzmvVar2.zzad(zzbgVarZza.zza(i12));
                }
                iArr = iArr5;
            }
            int i13 = iArr2[i7];
            zzbgVarArr[i7][i13] = zzbgVarZza;
            iArr3[i7][i13] = iArr;
            iArr2[i7] = i13 + 1;
            i5++;
            i3 = 2;
        }
        zzyw[] zzywVarArr = new zzyw[i3];
        String[] strArr = new String[i3];
        int[] iArr6 = new int[i3];
        int i14 = 0;
        while (i14 < i3) {
            int i15 = iArr2[i14];
            zzywVarArr[i14] = new zzyw((zzbg[]) zzfk.zzb(zzbgVarArr[i14], i15));
            iArr3[i14] = (int[][]) zzfk.zzb(iArr3[i14], i15);
            strArr[i14] = zzmvVarArr[i14].zzU();
            iArr6[i14] = zzmvVarArr[i14].zza();
            i14++;
            i3 = 2;
        }
        int i16 = i3;
        zzaao zzaaoVar = new zzaao(strArr, iArr6, zzywVarArr, iArr4, iArr3, new zzyw((zzbg[]) zzfk.zzb(zzbgVarArr[i16], iArr2[i16])));
        Pair pairZzh = zzh(zzaaoVar, iArr3, iArr4, zzwtVar, zzbfVar);
        zzaaq[] zzaaqVarArr = (zzaaq[]) pairZzh.second;
        List[] listArr2 = new List[zzaaqVarArr.length];
        for (int i17 = 0; i17 < zzaaqVarArr.length; i17++) {
            zzaaq zzaaqVar = zzaaqVarArr[i17];
            listArr2[i17] = zzaaqVar != null ? zzgvm.zzj(zzaaqVar) : zzgvm.zzi();
        }
        zzgvj zzgvjVar = new zzgvj();
        for (int i18 = 0; i18 < 2; i18++) {
            zzyw zzywVarZzb = zzaaoVar.zzb(i18);
            List list = listArr2[i18];
            int i19 = 0;
            while (i19 < zzywVarZzb.zzb) {
                zzbg zzbgVarZza2 = zzywVarZzb.zza(i19);
                boolean z4 = zzaaoVar.zzd(i18, i19, false) != 0;
                int i20 = zzbgVarZza2.zza;
                int[] iArr7 = new int[i20];
                boolean[] zArr = new boolean[i20];
                int i21 = 0;
                while (i21 < i20) {
                    iArr7[i21] = zzaaoVar.zzc(i18, i19, i21) & 7;
                    int i22 = 0;
                    while (true) {
                        if (i22 >= list.size()) {
                            listArr = listArr2;
                            z = false;
                            break;
                        }
                        zzaaq zzaaqVar2 = (zzaaq) list.get(i22);
                        listArr = listArr2;
                        if (zzaaqVar2.zza().equals(zzbgVarZza2) && zzaaqVar2.zzg(i21) != -1) {
                            z = true;
                            break;
                        }
                        i22++;
                        listArr2 = listArr;
                    }
                    zArr[i21] = z;
                    i21++;
                    listArr2 = listArr;
                }
                zzgvjVar.zzf(new zzbm(zzbgVarZza2, z4, iArr7, zArr));
                i19++;
                listArr2 = listArr2;
            }
        }
        zzyw zzywVarZze = zzaaoVar.zze();
        for (int i23 = 0; i23 < zzywVarZze.zzb; i23++) {
            zzbg zzbgVarZza3 = zzywVarZze.zza(i23);
            int i24 = zzbgVarZza3.zza;
            int[] iArr8 = new int[i24];
            Arrays.fill(iArr8, 0);
            zzgvjVar.zzf(new zzbm(zzbgVarZza3, false, iArr8, new boolean[i24]));
        }
        return new zzaat((zzmw[]) pairZzh.first, (zzaal[]) pairZzh.second, new zzbn(zzgvjVar.zzi()), zzaaoVar);
    }
}
