package com.google.android.gms.internal.ads;

import android.util.SparseArray;
import android.util.SparseBooleanArray;
import android.util.SparseIntArray;
import androidx.media3.extractor.ts.TsExtractor;
import java.io.IOException;
import java.util.Collections;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaqn implements zzaff {
    private final int zza;
    private final List zzb;
    private final zzes zzc;
    private final SparseIntArray zzd;
    private final zzaqq zze;
    private final zzamt zzf;
    private final SparseArray zzg;
    private final SparseBooleanArray zzh;
    private final SparseBooleanArray zzi;
    private final zzaqj zzj;
    private zzaqi zzk;
    private zzafi zzl;
    private int zzm;
    private boolean zzn;
    private boolean zzo;
    private boolean zzp;
    private int zzq;
    private int zzr;

    static {
        int i = zzaqm.zza;
    }

    @Deprecated
    public zzaqn() {
        this(1, 1, zzamt.zza, new zzfh(0L), new zzapa(0), TsExtractor.DEFAULT_TIMESTAMP_SEARCH_BYTES);
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final boolean zza(zzafg zzafgVar) throws IOException {
        byte[] bArrZzi = this.zzc.zzi();
        zzaew zzaewVar = (zzaew) zzafgVar;
        zzaewVar.zzh(bArrZzi, 0, 940, false);
        for (int i = 0; i < 188; i++) {
            int i2 = 0;
            while (true) {
                if (i2 >= 5) {
                    zzaewVar.zze(i, false);
                    return true;
                }
                if (bArrZzi[(i2 * 188) + i] != 71) {
                    break;
                }
                i2++;
            }
        }
        return false;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzc(zzafi zzafiVar) {
        if (this.zza == 0) {
            zzafiVar = new zzamw(zzafiVar, this.zzf);
        }
        this.zzl = zzafiVar;
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final int zzd(zzafg zzafgVar, zzagg zzaggVar) throws IOException {
        long j;
        long jZzo = zzafgVar.zzo();
        long j2 = -1;
        if (this.zzn) {
            if (jZzo != -1) {
                zzaqj zzaqjVar = this.zzj;
                if (!zzaqjVar.zza()) {
                    return zzaqjVar.zzb(zzafgVar, zzaggVar, this.zzr);
                }
            }
            if (this.zzo) {
                j = 0;
            } else {
                this.zzo = true;
                zzaqj zzaqjVar2 = this.zzj;
                if (zzaqjVar2.zzc() != -9223372036854775807L) {
                    j = 0;
                    zzaqi zzaqiVar = new zzaqi(zzaqjVar2.zzd(), zzaqjVar2.zzc(), jZzo, this.zzr, TsExtractor.DEFAULT_TIMESTAMP_SEARCH_BYTES);
                    this.zzk = zzaqiVar;
                    this.zzl.zzw(zzaqiVar.zza());
                } else {
                    j = 0;
                    this.zzl.zzw(new zzagi(zzaqjVar2.zzc(), 0L));
                }
            }
            if (this.zzp) {
                this.zzp = false;
                zze(j, j);
                if (zzafgVar.zzn() != j) {
                    zzaggVar.zza = j;
                    return 1;
                }
            }
            zzaqi zzaqiVar2 = this.zzk;
            if (zzaqiVar2 != null && zzaqiVar2.zzc()) {
                return zzaqiVar2.zzd(zzafgVar, zzaggVar);
            }
        } else {
            j2 = -1;
        }
        zzes zzesVar = this.zzc;
        byte[] bArrZzi = zzesVar.zzi();
        if (9400 - zzesVar.zzg() < 188) {
            int iZzd = zzesVar.zzd();
            if (iZzd > 0) {
                System.arraycopy(bArrZzi, zzesVar.zzg(), bArrZzi, 0, iZzd);
            }
            zzesVar.zzb(bArrZzi, iZzd);
        }
        while (zzesVar.zzd() < 188) {
            int iZze = zzesVar.zze();
            int iZza = zzafgVar.zza(bArrZzi, iZze, 9400 - iZze);
            if (iZza == -1) {
                int i = 0;
                while (true) {
                    SparseArray sparseArray = this.zzg;
                    if (i >= sparseArray.size()) {
                        return -1;
                    }
                    zzaqs zzaqsVar = (zzaqs) sparseArray.valueAt(i);
                    if (zzaqsVar instanceof zzapw) {
                        zzapw zzapwVar = (zzapw) zzaqsVar;
                        if (zzapwVar.zzd(false)) {
                            zzapwVar.zzc(new zzes(), 1);
                        }
                    }
                    i++;
                }
            } else {
                zzesVar.zzf(iZze + iZza);
            }
        }
        int iZzg = zzesVar.zzg();
        int iZze2 = zzesVar.zze();
        int iZza2 = zzaqt.zza(zzesVar.zzi(), iZzg, iZze2);
        zzesVar.zzh(iZza2);
        int i2 = iZza2 + 188;
        if (i2 > iZze2) {
            this.zzq += iZza2 - iZzg;
        } else {
            this.zzq = 0;
        }
        int iZze3 = zzesVar.zze();
        if (i2 > iZze3) {
            return 0;
        }
        int iZzB = zzesVar.zzB();
        if ((8388608 & iZzB) != 0) {
            zzesVar.zzh(i2);
            return 0;
        }
        int i3 = (4194304 & iZzB) != 0 ? 1 : 0;
        int i4 = iZzB & 32;
        int i5 = (iZzB >> 8) & 8191;
        zzaqs zzaqsVar2 = (iZzB & 16) != 0 ? (zzaqs) this.zzg.get(i5) : null;
        if (zzaqsVar2 == null) {
            zzesVar.zzh(i2);
            return 0;
        }
        int i6 = iZzB & 15;
        SparseIntArray sparseIntArray = this.zzd;
        int i7 = sparseIntArray.get(i5, i6 - 1);
        sparseIntArray.put(i5, i6);
        if (i7 == i6) {
            zzesVar.zzh(i2);
            return 0;
        }
        if (i6 != ((i7 + 1) & 15)) {
            zzaqsVar2.zzb();
        }
        if (i4 != 0) {
            int iZzs = zzesVar.zzs();
            i3 |= (zzesVar.zzs() & 64) != 0 ? 2 : 0;
            zzesVar.zzk(iZzs - 1);
        }
        boolean z = this.zzn;
        if (z || !this.zzi.get(i5, false)) {
            zzesVar.zzf(i2);
            zzaqsVar2.zzc(zzesVar, i3);
            zzesVar.zzf(iZze3);
        }
        if (!z && this.zzn && jZzo != j2) {
            this.zzp = true;
        }
        zzesVar.zzh(i2);
        return 0;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x002f  */
    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zze(long j, long j2) {
        zzaqi zzaqiVar;
        List list = this.zzb;
        int size = list.size();
        for (int i = 0; i < size; i++) {
            zzfh zzfhVar = (zzfh) list.get(i);
            if (zzfhVar.zzc() != -9223372036854775807L) {
                long jZza = zzfhVar.zza();
                if (jZza != -9223372036854775807L && jZza != 0 && jZza != j2) {
                    zzfhVar.zzd(j2);
                }
            } else {
                zzfhVar.zzd(j2);
            }
        }
        if (j2 != 0 && (zzaqiVar = this.zzk) != null) {
            zzaqiVar.zzb(j2);
        }
        this.zzc.zza(0);
        this.zzd.clear();
        int i2 = 0;
        while (true) {
            SparseArray sparseArray = this.zzg;
            if (i2 >= sparseArray.size()) {
                this.zzq = 0;
                return;
            } else {
                ((zzaqs) sparseArray.valueAt(i2)).zzb();
                i2++;
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzaff
    public final void zzf() {
    }

    final /* synthetic */ List zzh() {
        return this.zzb;
    }

    final /* synthetic */ zzaqq zzi() {
        return this.zze;
    }

    final /* synthetic */ SparseArray zzj() {
        return this.zzg;
    }

    final /* synthetic */ SparseBooleanArray zzk() {
        return this.zzh;
    }

    final /* synthetic */ SparseBooleanArray zzl() {
        return this.zzi;
    }

    final /* synthetic */ zzafi zzm() {
        return this.zzl;
    }

    final /* synthetic */ int zzn() {
        return this.zzm;
    }

    final /* synthetic */ void zzo(int i) {
        this.zzm = i;
    }

    final /* synthetic */ void zzp(boolean z) {
        this.zzn = true;
    }

    final /* synthetic */ void zzq(int i) {
        this.zzr = i;
    }

    public zzaqn(int i, int i2, zzamt zzamtVar, zzfh zzfhVar, zzaqq zzaqqVar, int i3) {
        this.zze = zzaqqVar;
        this.zza = i2;
        this.zzf = zzamtVar;
        this.zzb = Collections.singletonList(zzfhVar);
        this.zzc = new zzes(new byte[9400], 0);
        SparseBooleanArray sparseBooleanArray = new SparseBooleanArray();
        this.zzh = sparseBooleanArray;
        this.zzi = new SparseBooleanArray();
        SparseArray sparseArray = new SparseArray();
        this.zzg = sparseArray;
        this.zzd = new SparseIntArray();
        this.zzj = new zzaqj(TsExtractor.DEFAULT_TIMESTAMP_SEARCH_BYTES);
        this.zzl = zzafi.zza;
        this.zzr = -1;
        sparseBooleanArray.clear();
        sparseArray.clear();
        SparseArray sparseArrayZza = zzaqqVar.zza();
        int size = sparseArrayZza.size();
        for (int i4 = 0; i4 < size; i4++) {
            this.zzg.put(sparseArrayZza.keyAt(i4), (zzaqs) sparseArrayZza.valueAt(i4));
        }
        this.zzg.put(0, new zzaqe(new zzaqk(this)));
    }
}
