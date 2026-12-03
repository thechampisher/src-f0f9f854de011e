package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzxk extends zzwb {
    private static final zzak zza;
    private final zzwv[] zzb;
    private final List zzc;
    private final zzbf[] zzd;
    private final ArrayList zze;
    private int zzf = -1;
    private long[][] zzg;
    private zzxi zzh;
    private final zzwe zzi;

    static {
        zzz zzzVar = new zzz();
        zzzVar.zza("MergingMediaSource");
        zza = zzzVar.zzc();
    }

    public zzxk(boolean z, boolean z2, zzwe zzweVar, zzwv... zzwvVarArr) {
        this.zzb = zzwvVarArr;
        this.zzi = zzweVar;
        this.zze = new ArrayList(Arrays.asList(zzwvVarArr));
        this.zzc = new ArrayList(zzwvVarArr.length);
        int i = 0;
        while (true) {
            int length = zzwvVarArr.length;
            if (i >= length) {
                this.zzd = new zzbf[length];
                this.zzg = new long[0][];
                new HashMap();
                zzgxb.zzb(8).zzb(2).zza();
                return;
            }
            this.zzc.add(new ArrayList());
            i++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzwv
    public final void zzA(zzak zzakVar) {
        this.zzb[0].zzA(zzakVar);
    }

    @Override // com.google.android.gms.internal.ads.zzwv
    public final void zzD(zzwr zzwrVar) {
        zzxh zzxhVar = (zzxh) zzwrVar;
        int i = 0;
        while (true) {
            zzwv[] zzwvVarArr = this.zzb;
            if (i >= zzwvVarArr.length) {
                return;
            }
            List list = (List) this.zzc.get(i);
            zzwr zzwrVarZza = zzxhVar.zza(i);
            for (int i2 = 0; i2 < list.size(); i2++) {
                if (((zzxj) list.get(i2)).zzb().equals(zzwrVarZza)) {
                    list.remove(i2);
                    break;
                }
            }
            zzwvVarArr[i].zzD(zzxhVar.zza(i));
            i++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzwv
    public final zzwr zzG(zzwt zzwtVar, zzaaw zzaawVar, long j) {
        zzbf[] zzbfVarArr = this.zzd;
        zzwv[] zzwvVarArr = this.zzb;
        int length = zzwvVarArr.length;
        zzwr[] zzwrVarArr = new zzwr[length];
        int iZze = zzbfVarArr[0].zze(zzwtVar.zza);
        for (int i = 0; i < length; i++) {
            zzwt zzwtVarZza = zzwtVar.zza(zzbfVarArr[i].zzf(iZze));
            zzwrVarArr[i] = zzwvVarArr[i].zzG(zzwtVarZza, zzaawVar, j - this.zzg[iZze][i]);
            ((List) this.zzc.get(i)).add(new zzxj(zzwtVarZza, zzwrVarArr[i], null));
        }
        return new zzxh(this.zzi, this.zzg[iZze], zzwrVarArr);
    }

    @Override // com.google.android.gms.internal.ads.zzwv
    public final zzak zzJ() {
        zzwv[] zzwvVarArr = this.zzb;
        return zzwvVarArr.length > 0 ? zzwvVarArr[0].zzJ() : zza;
    }

    @Override // com.google.android.gms.internal.ads.zzwb, com.google.android.gms.internal.ads.zzvs
    protected final void zza(zzig zzigVar) {
        super.zza(zzigVar);
        int i = 0;
        while (true) {
            zzwv[] zzwvVarArr = this.zzb;
            if (i >= zzwvVarArr.length) {
                return;
            }
            zzv(Integer.valueOf(i), zzwvVarArr[i]);
            i++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzwb, com.google.android.gms.internal.ads.zzvs
    protected final void zzd() {
        super.zzd();
        Arrays.fill(this.zzd, (Object) null);
        this.zzf = -1;
        this.zzh = null;
        ArrayList arrayList = this.zze;
        arrayList.clear();
        Collections.addAll(arrayList, this.zzb);
    }

    @Override // com.google.android.gms.internal.ads.zzwb, com.google.android.gms.internal.ads.zzwv
    public final void zzt() throws IOException {
        zzxi zzxiVar = this.zzh;
        if (zzxiVar != null) {
            throw zzxiVar;
        }
        super.zzt();
    }

    @Override // com.google.android.gms.internal.ads.zzwb
    protected final /* bridge */ /* synthetic */ void zzu(Object obj, zzwv zzwvVar, zzbf zzbfVar) {
        int iZzc;
        Integer num = (Integer) obj;
        if (this.zzh != null) {
            return;
        }
        if (this.zzf == -1) {
            iZzc = zzbfVar.zzc();
            this.zzf = iZzc;
        } else {
            int iZzc2 = zzbfVar.zzc();
            int i = this.zzf;
            if (iZzc2 != i) {
                this.zzh = new zzxi(0);
                return;
            }
            iZzc = i;
        }
        if (this.zzg.length == 0) {
            this.zzg = (long[][]) Array.newInstance((Class<?>) Long.TYPE, iZzc, this.zzd.length);
        }
        ArrayList arrayList = this.zze;
        arrayList.remove(zzwvVar);
        zzbf[] zzbfVarArr = this.zzd;
        zzbfVarArr[num.intValue()] = zzbfVar;
        if (arrayList.isEmpty()) {
            zze(zzbfVarArr[0]);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzwb
    protected final /* bridge */ /* synthetic */ zzwt zzx(Object obj, zzwt zzwtVar) {
        int iIntValue = ((Integer) obj).intValue();
        List list = this.zzc;
        List list2 = (List) list.get(iIntValue);
        for (int i = 0; i < list2.size(); i++) {
            if (((zzxj) list2.get(i)).zza().equals(zzwtVar)) {
                return ((zzxj) ((List) list.get(0)).get(i)).zza();
            }
        }
        return null;
    }
}
