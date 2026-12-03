package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.IdentityHashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzxh implements zzwr, zzwq {
    private final zzwr[] zza;
    private final boolean[] zzb;
    private zzwq zzf;
    private zzyw zzg;
    private final ArrayList zzd = new ArrayList();
    private final HashMap zze = new HashMap();
    private zzyn zzi = new zzwd(zzgvm.zzi(), zzgvm.zzi());
    private final IdentityHashMap zzc = new IdentityHashMap();
    private zzwr[] zzh = new zzwr[0];

    public zzxh(zzwe zzweVar, long[] jArr, zzwr... zzwrVarArr) {
        this.zza = zzwrVarArr;
        this.zzb = new boolean[zzwrVarArr.length];
        for (int i = 0; i < zzwrVarArr.length; i++) {
            long j = jArr[i];
            if (j != 0) {
                this.zzb[i] = true;
                this.zza[i] = new zzyt(zzwrVarArr[i], j);
            }
        }
    }

    public final zzwr zza(int i) {
        return this.zzb[i] ? ((zzyt) this.zza[i]).zza() : this.zza[i];
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final void zzb(zzwq zzwqVar, long j) {
        this.zzf = zzwqVar;
        ArrayList arrayList = this.zzd;
        zzwr[] zzwrVarArr = this.zza;
        Collections.addAll(arrayList, zzwrVarArr);
        for (zzwr zzwrVar : zzwrVarArr) {
            zzwrVar.zzb(this, j);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final void zzc() throws IOException {
        int i = 0;
        while (true) {
            zzwr[] zzwrVarArr = this.zza;
            if (i >= zzwrVarArr.length) {
                return;
            }
            zzwrVarArr[i].zzc();
            i++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final long zze(zzaal[] zzaalVarArr, boolean[] zArr, zzyl[] zzylVarArr, boolean[] zArr2, long j) {
        int length;
        int length2 = zzaalVarArr.length;
        int[] iArr = new int[length2];
        int[] iArr2 = new int[length2];
        int i = 0;
        int i2 = 0;
        while (true) {
            length = zzaalVarArr.length;
            if (i2 >= length) {
                break;
            }
            zzyl zzylVar = zzylVarArr[i2];
            Integer num = zzylVar == null ? null : (Integer) this.zzc.get(zzylVar);
            iArr[i2] = num == null ? -1 : num.intValue();
            zzaal zzaalVar = zzaalVarArr[i2];
            if (zzaalVar != null) {
                String str = zzaalVar.zza().zzb;
                iArr2[i2] = Integer.parseInt(str.substring(0, str.indexOf(":")));
            } else {
                iArr2[i2] = -1;
            }
            i2++;
        }
        IdentityHashMap identityHashMap = this.zzc;
        identityHashMap.clear();
        zzwr[] zzwrVarArr = this.zza;
        zzyl[] zzylVarArr2 = new zzyl[length];
        zzyl[] zzylVarArr3 = new zzyl[length];
        zzaal[] zzaalVarArr2 = new zzaal[length];
        ArrayList arrayList = new ArrayList(zzwrVarArr.length);
        long j2 = j;
        int i3 = 0;
        while (i3 < zzwrVarArr.length) {
            int i4 = i;
            while (i4 < zzaalVarArr.length) {
                zzylVarArr3[i4] = iArr[i4] == i3 ? zzylVarArr[i4] : null;
                if (iArr2[i4] == i3) {
                    zzaal zzaalVar2 = zzaalVarArr[i4];
                    zzaalVar2.getClass();
                    zzbg zzbgVar = (zzbg) this.zze.get(zzaalVar2.zza());
                    zzbgVar.getClass();
                    zzaalVarArr2[i4] = new zzxg(zzaalVar2, zzbgVar);
                } else {
                    zzaalVarArr2[i4] = null;
                }
                i4++;
                iArr2 = iArr2;
            }
            int[] iArr3 = iArr2;
            ArrayList arrayList2 = arrayList;
            int i5 = i3;
            long jZze = zzwrVarArr[i3].zze(zzaalVarArr2, zArr, zzylVarArr3, zArr2, j2);
            if (i5 == 0) {
                j2 = jZze;
            } else if (jZze != j2) {
                throw new IllegalStateException("Children enabled at different positions.");
            }
            boolean z = false;
            for (int i6 = 0; i6 < zzaalVarArr.length; i6++) {
                if (iArr3[i6] == i5) {
                    zzyl zzylVar2 = zzylVarArr3[i6];
                    zzylVar2.getClass();
                    zzylVarArr2[i6] = zzylVar2;
                    identityHashMap.put(zzylVar2, Integer.valueOf(i5));
                    z = true;
                } else if (iArr[i6] == i5) {
                    zzgsj.zzi(zzylVarArr3[i6] == null);
                }
            }
            if (z) {
                arrayList2.add(zzwrVarArr[i5]);
            }
            i3 = i5 + 1;
            arrayList = arrayList2;
            iArr2 = iArr3;
            i = 0;
        }
        int i7 = i;
        ArrayList arrayList3 = arrayList;
        System.arraycopy(zzylVarArr2, i7, zzylVarArr, i7, length);
        this.zzh = (zzwr[]) arrayList3.toArray(new zzwr[i7]);
        this.zzi = new zzwd(arrayList3, zzgwm.zzc(arrayList3, zzxf.zza));
        return j2;
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final void zzf(long j, boolean z) {
        for (zzwr zzwrVar : this.zzh) {
            zzwrVar.zzf(j, false);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final void zzg(long j) {
        this.zzi.zzg(j);
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final long zzh() {
        long j = -9223372036854775807L;
        for (zzwr zzwrVar : this.zzh) {
            long jZzh = zzwrVar.zzh();
            if (jZzh == -9223372036854775807L) {
                if (j != -9223372036854775807L && zzwrVar.zzj(j) != j) {
                    throw new IllegalStateException("Unexpected child seekToUs result.");
                }
            } else if (j == -9223372036854775807L) {
                for (zzwr zzwrVar2 : this.zzh) {
                    if (zzwrVar2 == zzwrVar) {
                        break;
                    }
                    if (zzwrVar2.zzj(jZzh) != jZzh) {
                        throw new IllegalStateException("Unexpected child seekToUs result.");
                    }
                }
                j = jZzh;
            } else if (jZzh != j) {
                throw new IllegalStateException("Conflicting discontinuities.");
            }
        }
        return j;
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final long zzi() {
        return this.zzi.zzi();
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final long zzj(long j) {
        long jZzj = this.zzh[0].zzj(j);
        int i = 1;
        while (true) {
            zzwr[] zzwrVarArr = this.zzh;
            if (i >= zzwrVarArr.length) {
                return jZzj;
            }
            if (zzwrVarArr[i].zzj(jZzj) != jZzj) {
                throw new IllegalStateException("Unexpected child seekToUs result.");
            }
            i++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final long zzk(long j, zznb zznbVar) {
        zzwr[] zzwrVarArr = this.zzh;
        return (zzwrVarArr.length > 0 ? zzwrVarArr[0] : this.zza[0]).zzk(j, zznbVar);
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final long zzl() {
        return this.zzi.zzl();
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final boolean zzm(zzlt zzltVar) {
        ArrayList arrayList = this.zzd;
        if (arrayList.isEmpty()) {
            return this.zzi.zzm(zzltVar);
        }
        int size = arrayList.size();
        for (int i = 0; i < size; i++) {
            ((zzwr) arrayList.get(i)).zzm(zzltVar);
        }
        return false;
    }

    @Override // com.google.android.gms.internal.ads.zzwr, com.google.android.gms.internal.ads.zzyn
    public final boolean zzn() {
        return this.zzi.zzn();
    }

    @Override // com.google.android.gms.internal.ads.zzwq
    public final void zzp(zzwr zzwrVar) {
        ArrayList arrayList = this.zzd;
        arrayList.remove(zzwrVar);
        if (arrayList.isEmpty()) {
            zzwr[] zzwrVarArr = this.zza;
            int i = 0;
            for (zzwr zzwrVar2 : zzwrVarArr) {
                i += zzwrVar2.zzd().zzb;
            }
            zzbg[] zzbgVarArr = new zzbg[i];
            int i2 = 0;
            for (int i3 = 0; i3 < zzwrVarArr.length; i3++) {
                zzyw zzywVarZzd = zzwrVarArr[i3].zzd();
                int i4 = zzywVarZzd.zzb;
                int i5 = 0;
                while (i5 < i4) {
                    zzbg zzbgVarZza = zzywVarZzd.zza(i5);
                    int i6 = zzbgVarZza.zza;
                    zzv[] zzvVarArr = new zzv[i6];
                    int i7 = 0;
                    while (i7 < i6) {
                        zzv zzvVarZza = zzbgVarZza.zza(i7);
                        zzt zztVarZza = zzvVarZza.zza();
                        String str = zzvVarZza.zza;
                        if (str == null) {
                            str = "";
                        }
                        StringBuilder sb = new StringBuilder(String.valueOf(i3).length() + 1 + str.length());
                        sb.append(i3);
                        sb.append(":");
                        sb.append(str);
                        zztVarZza.zza(sb.toString());
                        zzvVarArr[i7] = zztVarZza.zzN();
                        i7++;
                        zzwrVarArr = zzwrVarArr;
                    }
                    zzwr[] zzwrVarArr2 = zzwrVarArr;
                    String str2 = zzbgVarZza.zzb;
                    StringBuilder sb2 = new StringBuilder(String.valueOf(i3).length() + 1 + String.valueOf(str2).length());
                    sb2.append(i3);
                    sb2.append(":");
                    sb2.append(str2);
                    zzbg zzbgVar = new zzbg(sb2.toString(), zzvVarArr);
                    this.zze.put(zzbgVar, zzbgVarZza);
                    zzbgVarArr[i2] = zzbgVar;
                    i5++;
                    i2++;
                    zzwrVarArr = zzwrVarArr2;
                }
            }
            this.zzg = new zzyw(zzbgVarArr);
            zzwq zzwqVar = this.zzf;
            zzwqVar.getClass();
            zzwqVar.zzp(this);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzym
    public final /* bridge */ /* synthetic */ void zzs(zzyn zzynVar) {
        zzwq zzwqVar = this.zzf;
        zzwqVar.getClass();
        zzwqVar.zzs(this);
    }

    @Override // com.google.android.gms.internal.ads.zzwr
    public final zzyw zzd() {
        zzyw zzywVar = this.zzg;
        zzywVar.getClass();
        return zzywVar;
    }
}
