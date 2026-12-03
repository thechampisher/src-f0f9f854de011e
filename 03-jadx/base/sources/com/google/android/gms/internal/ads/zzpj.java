package com.google.android.gms.internal.ads;

import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import java.util.Objects;
import java.util.SortedSet;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzpj {
    private final zzbd zza;
    private zzgvm zzb = zzgvm.zzi();
    private zzgvp zzc = zzgvp.zza();
    private zzwt zzd;
    private zzwt zze;
    private zzwt zzf;

    public zzpj(zzbd zzbdVar) {
        this.zza = zzbdVar;
    }

    private final void zzj(zzbf zzbfVar) {
        zzgvo zzgvoVar = new zzgvo();
        if (this.zzb.isEmpty()) {
            zzk(zzgvoVar, this.zze, zzbfVar);
            if (!Objects.equals(this.zzf, this.zze)) {
                zzk(zzgvoVar, this.zzf, zzbfVar);
            }
            if (!Objects.equals(this.zzd, this.zze) && !Objects.equals(this.zzd, this.zzf)) {
                zzk(zzgvoVar, this.zzd, zzbfVar);
            }
        } else {
            for (int i = 0; i < this.zzb.size(); i++) {
                zzk(zzgvoVar, (zzwt) this.zzb.get(i), zzbfVar);
            }
            if (!this.zzb.contains(this.zzd)) {
                zzk(zzgvoVar, this.zzd, zzbfVar);
            }
        }
        this.zzc = zzgvoVar.zzc();
    }

    private final void zzk(zzgvo zzgvoVar, zzwt zzwtVar, zzbf zzbfVar) {
        if (zzwtVar == null) {
            return;
        }
        if (zzbfVar.zze(zzwtVar.zza) != -1) {
            zzgvoVar.zza(zzwtVar, zzbfVar);
            return;
        }
        zzbf zzbfVar2 = (zzbf) this.zzc.get(zzwtVar);
        if (zzbfVar2 != null) {
            zzgvoVar.zza(zzwtVar, zzbfVar2);
        }
    }

    private static zzwt zzl(zzbb zzbbVar, zzgvm zzgvmVar, zzwt zzwtVar, zzbd zzbdVar) {
        zzbf zzbfVarZzq = zzbbVar.zzq();
        int iZzr = zzbbVar.zzr();
        Object objZzf = zzbfVarZzq.zzg() ? null : zzbfVarZzq.zzf(iZzr);
        int iZzf = -1;
        if (!zzbbVar.zzx() && !zzbfVarZzq.zzg()) {
            iZzf = zzbfVarZzq.zzd(iZzr, zzbdVar, false).zzf(zzfk.zzq(zzbbVar.zzu()));
        }
        int i = iZzf;
        for (int i2 = 0; i2 < zzgvmVar.size(); i2++) {
            zzwt zzwtVar2 = (zzwt) zzgvmVar.get(i2);
            if (zzm(zzwtVar2, objZzf, zzbbVar.zzx(), zzbbVar.zzy(), zzbbVar.zzz(), i)) {
                return zzwtVar2;
            }
        }
        if (zzgvmVar.isEmpty() && zzwtVar != null && zzm(zzwtVar, objZzf, zzbbVar.zzx(), zzbbVar.zzy(), zzbbVar.zzz(), i)) {
            return zzwtVar;
        }
        return null;
    }

    private static boolean zzm(zzwt zzwtVar, Object obj, boolean z, int i, int i2, int i3) {
        if (!zzwtVar.zza.equals(obj)) {
            return false;
        }
        if (z) {
            return zzwtVar.zzb == i && zzwtVar.zzc == i2;
        }
        return zzwtVar.zzb == -1 && zzwtVar.zze == i3;
    }

    public final zzwt zza() {
        return this.zzd;
    }

    public final zzwt zzb() {
        return this.zze;
    }

    public final zzwt zzc() {
        return this.zzf;
    }

    public final zzwt zzd() {
        Object next;
        Object objLast;
        if (this.zzb.isEmpty()) {
            return null;
        }
        List list = this.zzb;
        if (list instanceof List) {
            List list2 = list;
            if (list2.isEmpty()) {
                throw new NoSuchElementException();
            }
            objLast = list2.get(list2.size() - 1);
        } else if (list instanceof SortedSet) {
            objLast = ((SortedSet) list).last();
        } else {
            Iterator it = list.iterator();
            do {
                next = it.next();
            } while (it.hasNext());
            objLast = next;
        }
        return (zzwt) objLast;
    }

    public final zzbf zze(zzwt zzwtVar) {
        return (zzbf) this.zzc.get(zzwtVar);
    }

    public final void zzf(zzbb zzbbVar) {
        this.zzd = zzl(zzbbVar, this.zzb, this.zze, this.zza);
    }

    public final void zzg(zzbb zzbbVar) {
        this.zzd = zzl(zzbbVar, this.zzb, this.zze, this.zza);
        zzj(zzbbVar.zzq());
    }

    public final void zzh(List list, zzwt zzwtVar, zzbb zzbbVar) {
        this.zzb = zzgvm.zzq(list);
        if (!list.isEmpty()) {
            this.zze = (zzwt) list.get(0);
            zzwtVar.getClass();
            this.zzf = zzwtVar;
        }
        if (this.zzd == null) {
            this.zzd = zzl(zzbbVar, this.zzb, this.zze, this.zza);
        }
        zzj(zzbbVar.zzq());
    }

    final /* synthetic */ zzgvm zzi() {
        return this.zzb;
    }
}
