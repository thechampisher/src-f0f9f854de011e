package com.google.android.gms.internal.ads;

import java.io.IOException;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzicj implements zzigi {
    private final zzici zza;

    private zzicj(zzici zziciVar) {
        zzidq.zza(zziciVar, "output");
        this.zza = zziciVar;
        zziciVar.zza = this;
    }

    public static zzicj zza(zzici zziciVar) {
        Object obj = zziciVar.zza;
        return obj != null ? (zzicj) obj : new zzicj(zziciVar);
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzG(int i, List list) throws IOException {
        for (int i2 = 0; i2 < list.size(); i2++) {
            this.zza.zzj(i, (zzibz) list.get(i2));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzM(int i, zzieg zziegVar, Map map) throws IOException {
        for (Map.Entry entry : map.entrySet()) {
            zzici zziciVar = this.zza;
            zziciVar.zzb(i, 2);
            zziciVar.zzr(zzieh.zzc(zziegVar, entry.getKey(), entry.getValue()));
            zzieh.zzb(zziciVar, zziegVar, entry.getKey(), entry.getValue());
        }
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzb(int i, int i2) throws IOException {
        this.zza.zze(i, i2);
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzc(int i, long j) throws IOException {
        this.zza.zzf(i, j);
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzd(int i, long j) throws IOException {
        this.zza.zzg(i, j);
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zze(int i, float f) throws IOException {
        this.zza.zze(i, Float.floatToRawIntBits(f));
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzf(int i, double d) throws IOException {
        this.zza.zzg(i, Double.doubleToRawLongBits(d));
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzg(int i, int i2) throws IOException {
        this.zza.zzc(i, i2);
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzh(int i, long j) throws IOException {
        this.zza.zzf(i, j);
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzi(int i, int i2) throws IOException {
        this.zza.zzc(i, i2);
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzj(int i, long j) throws IOException {
        this.zza.zzg(i, j);
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzk(int i, int i2) throws IOException {
        this.zza.zze(i, i2);
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzl(int i, boolean z) throws IOException {
        this.zza.zzh(i, z);
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzm(int i, String str) throws IOException {
        this.zza.zzi(i, str);
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzn(int i, zzibz zzibzVar) throws IOException {
        this.zza.zzj(i, zzibzVar);
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzo(int i, int i2) throws IOException {
        this.zza.zzd(i, i2);
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzp(int i, int i2) throws IOException {
        this.zza.zzd(i, (i2 >> 31) ^ (i2 + i2));
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzq(int i, long j) throws IOException {
        this.zza.zzf(i, (j >> 63) ^ (j + j));
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzr(int i, Object obj, zzifg zzifgVar) throws IOException {
        zzici zziciVar = this.zza;
        zzibi zzibiVar = (zzibi) obj;
        zziciVar.zzb(i, 2);
        zziciVar.zzr(zzibiVar.zzaT(zzifgVar));
        zzifgVar.zzf(zzibiVar, this);
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzs(int i, Object obj, zzifg zzifgVar) throws IOException {
        zzici zziciVar = this.zza;
        zziciVar.zzb(i, 3);
        zzifgVar.zzf((zzibi) obj, this);
        zziciVar.zzb(i, 4);
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    @Deprecated
    public final void zzt(int i) throws IOException {
        this.zza.zzb(i, 3);
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    @Deprecated
    public final void zzu(int i) throws IOException {
        this.zza.zzb(i, 4);
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzv(int i, Object obj) throws IOException {
        if (obj instanceof zzibz) {
            this.zza.zzn(i, (zzibz) obj);
        } else {
            this.zza.zzm(i, (zzieo) obj);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzF(int i, List list) throws IOException {
        int i2 = 0;
        if (!(list instanceof zzidz)) {
            while (i2 < list.size()) {
                this.zza.zzi(i, (String) list.get(i2));
                i2++;
            }
            return;
        }
        zzidz zzidzVar = (zzidz) list;
        while (i2 < list.size()) {
            Object objZzc = zzidzVar.zzc();
            if (objZzc instanceof String) {
                this.zza.zzi(i, (String) objZzc);
            } else {
                this.zza.zzj(i, (zzibz) objZzc);
            }
            i2++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzA(int i, List list, boolean z) throws IOException {
        int i2 = 0;
        if (!(list instanceof zziec)) {
            if (!z) {
                while (i2 < list.size()) {
                    this.zza.zzg(i, ((Long) list.get(i2)).longValue());
                    i2++;
                }
                return;
            }
            zzici zziciVar = this.zza;
            zziciVar.zzb(i, 2);
            int i3 = 0;
            for (int i4 = 0; i4 < list.size(); i4++) {
                ((Long) list.get(i4)).longValue();
                i3 += 8;
            }
            zziciVar.zzr(i3);
            while (i2 < list.size()) {
                zziciVar.zzu(((Long) list.get(i2)).longValue());
                i2++;
            }
            return;
        }
        zziec zziecVar = (zziec) list;
        if (!z) {
            while (i2 < zziecVar.size()) {
                this.zza.zzg(i, zziecVar.zzc(i2));
                i2++;
            }
            return;
        }
        zzici zziciVar2 = this.zza;
        zziciVar2.zzb(i, 2);
        int i5 = 0;
        for (int i6 = 0; i6 < zziecVar.size(); i6++) {
            zziecVar.zzc(i6);
            i5 += 8;
        }
        zziciVar2.zzr(i5);
        while (i2 < zziecVar.size()) {
            zziciVar2.zzu(zziecVar.zzc(i2));
            i2++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzH(int i, List list, boolean z) throws IOException {
        int i2 = 0;
        if (!(list instanceof zzide)) {
            if (!z) {
                while (i2 < list.size()) {
                    this.zza.zzd(i, ((Integer) list.get(i2)).intValue());
                    i2++;
                }
                return;
            }
            zzici zziciVar = this.zza;
            zziciVar.zzb(i, 2);
            int iZzF = 0;
            for (int i3 = 0; i3 < list.size(); i3++) {
                iZzF += zzici.zzF(((Integer) list.get(i3)).intValue());
            }
            zziciVar.zzr(iZzF);
            while (i2 < list.size()) {
                zziciVar.zzr(((Integer) list.get(i2)).intValue());
                i2++;
            }
            return;
        }
        zzide zzideVar = (zzide) list;
        if (!z) {
            while (i2 < zzideVar.size()) {
                this.zza.zzd(i, zzideVar.zzf(i2));
                i2++;
            }
            return;
        }
        zzici zziciVar2 = this.zza;
        zziciVar2.zzb(i, 2);
        int iZzF2 = 0;
        for (int i4 = 0; i4 < zzideVar.size(); i4++) {
            iZzF2 += zzici.zzF(zzideVar.zzf(i4));
        }
        zziciVar2.zzr(iZzF2);
        while (i2 < zzideVar.size()) {
            zziciVar2.zzr(zzideVar.zzf(i2));
            i2++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzx(int i, List list, boolean z) throws IOException {
        int i2 = 0;
        if (!(list instanceof zzide)) {
            if (!z) {
                while (i2 < list.size()) {
                    this.zza.zze(i, ((Integer) list.get(i2)).intValue());
                    i2++;
                }
                return;
            }
            zzici zziciVar = this.zza;
            zziciVar.zzb(i, 2);
            int i3 = 0;
            for (int i4 = 0; i4 < list.size(); i4++) {
                ((Integer) list.get(i4)).intValue();
                i3 += 4;
            }
            zziciVar.zzr(i3);
            while (i2 < list.size()) {
                zziciVar.zzs(((Integer) list.get(i2)).intValue());
                i2++;
            }
            return;
        }
        zzide zzideVar = (zzide) list;
        if (!z) {
            while (i2 < zzideVar.size()) {
                this.zza.zze(i, zzideVar.zzf(i2));
                i2++;
            }
            return;
        }
        zzici zziciVar2 = this.zza;
        zziciVar2.zzb(i, 2);
        int i5 = 0;
        for (int i6 = 0; i6 < zzideVar.size(); i6++) {
            zzideVar.zzf(i6);
            i5 += 4;
        }
        zziciVar2.zzr(i5);
        while (i2 < zzideVar.size()) {
            zziciVar2.zzs(zzideVar.zzf(i2));
            i2++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzz(int i, List list, boolean z) throws IOException {
        int i2 = 0;
        if (!(list instanceof zziec)) {
            if (!z) {
                while (i2 < list.size()) {
                    this.zza.zzf(i, ((Long) list.get(i2)).longValue());
                    i2++;
                }
                return;
            }
            zzici zziciVar = this.zza;
            zziciVar.zzb(i, 2);
            int iZzG = 0;
            for (int i3 = 0; i3 < list.size(); i3++) {
                iZzG += zzici.zzG(((Long) list.get(i3)).longValue());
            }
            zziciVar.zzr(iZzG);
            while (i2 < list.size()) {
                zziciVar.zzt(((Long) list.get(i2)).longValue());
                i2++;
            }
            return;
        }
        zziec zziecVar = (zziec) list;
        if (!z) {
            while (i2 < zziecVar.size()) {
                this.zza.zzf(i, zziecVar.zzc(i2));
                i2++;
            }
            return;
        }
        zzici zziciVar2 = this.zza;
        zziciVar2.zzb(i, 2);
        int iZzG2 = 0;
        for (int i4 = 0; i4 < zziecVar.size(); i4++) {
            iZzG2 += zzici.zzG(zziecVar.zzc(i4));
        }
        zziciVar2.zzr(iZzG2);
        while (i2 < zziecVar.size()) {
            zziciVar2.zzt(zziecVar.zzc(i2));
            i2++;
        }
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzE(int i, List list, boolean z) throws IOException {
        int i2 = 0;
        if (!(list instanceof zzibp)) {
            if (!z) {
                while (i2 < list.size()) {
                    this.zza.zzh(i, ((Boolean) list.get(i2)).booleanValue());
                    i2++;
                }
                return;
            }
            zzici zziciVar = this.zza;
            zziciVar.zzb(i, 2);
            int i3 = 0;
            for (int i4 = 0; i4 < list.size(); i4++) {
                ((Boolean) list.get(i4)).booleanValue();
                i3++;
            }
            zziciVar.zzr(i3);
            while (i2 < list.size()) {
                zziciVar.zzp(((Boolean) list.get(i2)).booleanValue() ? (byte) 1 : (byte) 0);
                i2++;
            }
            return;
        }
        zzibp zzibpVar = (zzibp) list;
        if (!z) {
            while (i2 < zzibpVar.size()) {
                this.zza.zzh(i, zzibpVar.zzf(i2));
                i2++;
            }
            return;
        }
        zzici zziciVar2 = this.zza;
        zziciVar2.zzb(i, 2);
        int i5 = 0;
        for (int i6 = 0; i6 < zzibpVar.size(); i6++) {
            zzibpVar.zzf(i6);
            i5++;
        }
        zziciVar2.zzr(i5);
        while (i2 < zzibpVar.size()) {
            zziciVar2.zzp(zzibpVar.zzf(i2) ? (byte) 1 : (byte) 0);
            i2++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzw(int i, List list, boolean z) throws IOException {
        int i2 = 0;
        if (!(list instanceof zzide)) {
            if (!z) {
                while (i2 < list.size()) {
                    this.zza.zzc(i, ((Integer) list.get(i2)).intValue());
                    i2++;
                }
                return;
            }
            zzici zziciVar = this.zza;
            zziciVar.zzb(i, 2);
            int iZzG = 0;
            for (int i3 = 0; i3 < list.size(); i3++) {
                iZzG += zzici.zzG(((Integer) list.get(i3)).intValue());
            }
            zziciVar.zzr(iZzG);
            while (i2 < list.size()) {
                zziciVar.zzq(((Integer) list.get(i2)).intValue());
                i2++;
            }
            return;
        }
        zzide zzideVar = (zzide) list;
        if (!z) {
            while (i2 < zzideVar.size()) {
                this.zza.zzc(i, zzideVar.zzf(i2));
                i2++;
            }
            return;
        }
        zzici zziciVar2 = this.zza;
        zziciVar2.zzb(i, 2);
        int iZzG2 = 0;
        for (int i4 = 0; i4 < zzideVar.size(); i4++) {
            iZzG2 += zzici.zzG(zzideVar.zzf(i4));
        }
        zziciVar2.zzr(iZzG2);
        while (i2 < zzideVar.size()) {
            zziciVar2.zzq(zzideVar.zzf(i2));
            i2++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzB(int i, List list, boolean z) throws IOException {
        int i2 = 0;
        if (!(list instanceof zzicu)) {
            if (!z) {
                while (i2 < list.size()) {
                    this.zza.zze(i, Float.floatToRawIntBits(((Float) list.get(i2)).floatValue()));
                    i2++;
                }
                return;
            }
            zzici zziciVar = this.zza;
            zziciVar.zzb(i, 2);
            int i3 = 0;
            for (int i4 = 0; i4 < list.size(); i4++) {
                ((Float) list.get(i4)).floatValue();
                i3 += 4;
            }
            zziciVar.zzr(i3);
            while (i2 < list.size()) {
                zziciVar.zzs(Float.floatToRawIntBits(((Float) list.get(i2)).floatValue()));
                i2++;
            }
            return;
        }
        zzicu zzicuVar = (zzicu) list;
        if (!z) {
            while (i2 < zzicuVar.size()) {
                this.zza.zze(i, Float.floatToRawIntBits(zzicuVar.zzf(i2)));
                i2++;
            }
            return;
        }
        zzici zziciVar2 = this.zza;
        zziciVar2.zzb(i, 2);
        int i5 = 0;
        for (int i6 = 0; i6 < zzicuVar.size(); i6++) {
            zzicuVar.zzf(i6);
            i5 += 4;
        }
        zziciVar2.zzr(i5);
        while (i2 < zzicuVar.size()) {
            zziciVar2.zzs(Float.floatToRawIntBits(zzicuVar.zzf(i2)));
            i2++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzC(int i, List list, boolean z) throws IOException {
        int i2 = 0;
        if (!(list instanceof zzick)) {
            if (!z) {
                while (i2 < list.size()) {
                    this.zza.zzg(i, Double.doubleToRawLongBits(((Double) list.get(i2)).doubleValue()));
                    i2++;
                }
                return;
            }
            zzici zziciVar = this.zza;
            zziciVar.zzb(i, 2);
            int i3 = 0;
            for (int i4 = 0; i4 < list.size(); i4++) {
                ((Double) list.get(i4)).doubleValue();
                i3 += 8;
            }
            zziciVar.zzr(i3);
            while (i2 < list.size()) {
                zziciVar.zzu(Double.doubleToRawLongBits(((Double) list.get(i2)).doubleValue()));
                i2++;
            }
            return;
        }
        zzick zzickVar = (zzick) list;
        if (!z) {
            while (i2 < zzickVar.size()) {
                this.zza.zzg(i, Double.doubleToRawLongBits(zzickVar.zzf(i2)));
                i2++;
            }
            return;
        }
        zzici zziciVar2 = this.zza;
        zziciVar2.zzb(i, 2);
        int i5 = 0;
        for (int i6 = 0; i6 < zzickVar.size(); i6++) {
            zzickVar.zzf(i6);
            i5 += 8;
        }
        zziciVar2.zzr(i5);
        while (i2 < zzickVar.size()) {
            zziciVar2.zzu(Double.doubleToRawLongBits(zzickVar.zzf(i2)));
            i2++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzI(int i, List list, boolean z) throws IOException {
        int i2 = 0;
        if (!(list instanceof zzide)) {
            if (!z) {
                while (i2 < list.size()) {
                    this.zza.zze(i, ((Integer) list.get(i2)).intValue());
                    i2++;
                }
                return;
            }
            zzici zziciVar = this.zza;
            zziciVar.zzb(i, 2);
            int i3 = 0;
            for (int i4 = 0; i4 < list.size(); i4++) {
                ((Integer) list.get(i4)).intValue();
                i3 += 4;
            }
            zziciVar.zzr(i3);
            while (i2 < list.size()) {
                zziciVar.zzs(((Integer) list.get(i2)).intValue());
                i2++;
            }
            return;
        }
        zzide zzideVar = (zzide) list;
        if (!z) {
            while (i2 < zzideVar.size()) {
                this.zza.zze(i, zzideVar.zzf(i2));
                i2++;
            }
            return;
        }
        zzici zziciVar2 = this.zza;
        zziciVar2.zzb(i, 2);
        int i5 = 0;
        for (int i6 = 0; i6 < zzideVar.size(); i6++) {
            zzideVar.zzf(i6);
            i5 += 4;
        }
        zziciVar2.zzr(i5);
        while (i2 < zzideVar.size()) {
            zziciVar2.zzs(zzideVar.zzf(i2));
            i2++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzJ(int i, List list, boolean z) throws IOException {
        int i2 = 0;
        if (!(list instanceof zziec)) {
            if (!z) {
                while (i2 < list.size()) {
                    this.zza.zzg(i, ((Long) list.get(i2)).longValue());
                    i2++;
                }
                return;
            }
            zzici zziciVar = this.zza;
            zziciVar.zzb(i, 2);
            int i3 = 0;
            for (int i4 = 0; i4 < list.size(); i4++) {
                ((Long) list.get(i4)).longValue();
                i3 += 8;
            }
            zziciVar.zzr(i3);
            while (i2 < list.size()) {
                zziciVar.zzu(((Long) list.get(i2)).longValue());
                i2++;
            }
            return;
        }
        zziec zziecVar = (zziec) list;
        if (!z) {
            while (i2 < zziecVar.size()) {
                this.zza.zzg(i, zziecVar.zzc(i2));
                i2++;
            }
            return;
        }
        zzici zziciVar2 = this.zza;
        zziciVar2.zzb(i, 2);
        int i5 = 0;
        for (int i6 = 0; i6 < zziecVar.size(); i6++) {
            zziecVar.zzc(i6);
            i5 += 8;
        }
        zziciVar2.zzr(i5);
        while (i2 < zziecVar.size()) {
            zziciVar2.zzu(zziecVar.zzc(i2));
            i2++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzD(int i, List list, boolean z) throws IOException {
        int i2 = 0;
        if (!(list instanceof zzide)) {
            if (!z) {
                while (i2 < list.size()) {
                    this.zza.zzc(i, ((Integer) list.get(i2)).intValue());
                    i2++;
                }
                return;
            }
            zzici zziciVar = this.zza;
            zziciVar.zzb(i, 2);
            int iZzG = 0;
            for (int i3 = 0; i3 < list.size(); i3++) {
                iZzG += zzici.zzG(((Integer) list.get(i3)).intValue());
            }
            zziciVar.zzr(iZzG);
            while (i2 < list.size()) {
                zziciVar.zzq(((Integer) list.get(i2)).intValue());
                i2++;
            }
            return;
        }
        zzide zzideVar = (zzide) list;
        if (!z) {
            while (i2 < zzideVar.size()) {
                this.zza.zzc(i, zzideVar.zzf(i2));
                i2++;
            }
            return;
        }
        zzici zziciVar2 = this.zza;
        zziciVar2.zzb(i, 2);
        int iZzG2 = 0;
        for (int i4 = 0; i4 < zzideVar.size(); i4++) {
            iZzG2 += zzici.zzG(zzideVar.zzf(i4));
        }
        zziciVar2.zzr(iZzG2);
        while (i2 < zzideVar.size()) {
            zziciVar2.zzq(zzideVar.zzf(i2));
            i2++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzK(int i, List list, boolean z) throws IOException {
        int i2 = 0;
        if (!(list instanceof zzide)) {
            if (!z) {
                while (i2 < list.size()) {
                    zzici zziciVar = this.zza;
                    int iIntValue = ((Integer) list.get(i2)).intValue();
                    zziciVar.zzd(i, (iIntValue >> 31) ^ (iIntValue + iIntValue));
                    i2++;
                }
                return;
            }
            zzici zziciVar2 = this.zza;
            zziciVar2.zzb(i, 2);
            int iZzF = 0;
            for (int i3 = 0; i3 < list.size(); i3++) {
                int iIntValue2 = ((Integer) list.get(i3)).intValue();
                iZzF += zzici.zzF((iIntValue2 >> 31) ^ (iIntValue2 + iIntValue2));
            }
            zziciVar2.zzr(iZzF);
            while (i2 < list.size()) {
                int iIntValue3 = ((Integer) list.get(i2)).intValue();
                zziciVar2.zzr((iIntValue3 >> 31) ^ (iIntValue3 + iIntValue3));
                i2++;
            }
            return;
        }
        zzide zzideVar = (zzide) list;
        if (!z) {
            while (i2 < zzideVar.size()) {
                zzici zziciVar3 = this.zza;
                int iZzf = zzideVar.zzf(i2);
                zziciVar3.zzd(i, (iZzf >> 31) ^ (iZzf + iZzf));
                i2++;
            }
            return;
        }
        zzici zziciVar4 = this.zza;
        zziciVar4.zzb(i, 2);
        int iZzF2 = 0;
        for (int i4 = 0; i4 < zzideVar.size(); i4++) {
            int iZzf2 = zzideVar.zzf(i4);
            iZzF2 += zzici.zzF((iZzf2 >> 31) ^ (iZzf2 + iZzf2));
        }
        zziciVar4.zzr(iZzF2);
        while (i2 < zzideVar.size()) {
            int iZzf3 = zzideVar.zzf(i2);
            zziciVar4.zzr((iZzf3 >> 31) ^ (iZzf3 + iZzf3));
            i2++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzL(int i, List list, boolean z) throws IOException {
        int i2 = 0;
        if (!(list instanceof zziec)) {
            if (!z) {
                while (i2 < list.size()) {
                    zzici zziciVar = this.zza;
                    long jLongValue = ((Long) list.get(i2)).longValue();
                    zziciVar.zzf(i, (jLongValue >> 63) ^ (jLongValue + jLongValue));
                    i2++;
                }
                return;
            }
            zzici zziciVar2 = this.zza;
            zziciVar2.zzb(i, 2);
            int iZzG = 0;
            for (int i3 = 0; i3 < list.size(); i3++) {
                long jLongValue2 = ((Long) list.get(i3)).longValue();
                iZzG += zzici.zzG((jLongValue2 >> 63) ^ (jLongValue2 + jLongValue2));
            }
            zziciVar2.zzr(iZzG);
            while (i2 < list.size()) {
                long jLongValue3 = ((Long) list.get(i2)).longValue();
                zziciVar2.zzt((jLongValue3 >> 63) ^ (jLongValue3 + jLongValue3));
                i2++;
            }
            return;
        }
        zziec zziecVar = (zziec) list;
        if (!z) {
            while (i2 < zziecVar.size()) {
                zzici zziciVar3 = this.zza;
                long jZzc = zziecVar.zzc(i2);
                zziciVar3.zzf(i, (jZzc >> 63) ^ (jZzc + jZzc));
                i2++;
            }
            return;
        }
        zzici zziciVar4 = this.zza;
        zziciVar4.zzb(i, 2);
        int iZzG2 = 0;
        for (int i4 = 0; i4 < zziecVar.size(); i4++) {
            long jZzc2 = zziecVar.zzc(i4);
            iZzG2 += zzici.zzG((jZzc2 >> 63) ^ (jZzc2 + jZzc2));
        }
        zziciVar4.zzr(iZzG2);
        while (i2 < zziecVar.size()) {
            long jZzc3 = zziecVar.zzc(i2);
            zziciVar4.zzt((jZzc3 >> 63) ^ (jZzc3 + jZzc3));
            i2++;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzigi
    public final void zzy(int i, List list, boolean z) throws IOException {
        int i2 = 0;
        if (!(list instanceof zziec)) {
            if (!z) {
                while (i2 < list.size()) {
                    this.zza.zzf(i, ((Long) list.get(i2)).longValue());
                    i2++;
                }
                return;
            }
            zzici zziciVar = this.zza;
            zziciVar.zzb(i, 2);
            int iZzG = 0;
            for (int i3 = 0; i3 < list.size(); i3++) {
                iZzG += zzici.zzG(((Long) list.get(i3)).longValue());
            }
            zziciVar.zzr(iZzG);
            while (i2 < list.size()) {
                zziciVar.zzt(((Long) list.get(i2)).longValue());
                i2++;
            }
            return;
        }
        zziec zziecVar = (zziec) list;
        if (!z) {
            while (i2 < zziecVar.size()) {
                this.zza.zzf(i, zziecVar.zzc(i2));
                i2++;
            }
            return;
        }
        zzici zziciVar2 = this.zza;
        zziciVar2.zzb(i, 2);
        int iZzG2 = 0;
        for (int i4 = 0; i4 < zziecVar.size(); i4++) {
            iZzG2 += zzici.zzG(zziecVar.zzc(i4));
        }
        zziciVar2.zzr(iZzG2);
        while (i2 < zziecVar.size()) {
            zziciVar2.zzt(zziecVar.zzc(i2));
            i2++;
        }
    }
}
