package com.google.android.gms.internal.ads;

import android.os.Handler;
import android.util.Pair;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzmk {
    private final zzpy zza;
    private final zzmj zze;
    private final zznf zzh;
    private final zzdy zzi;
    private boolean zzj;
    private zzig zzk;
    private zzyo zzl = new zzyo(0);
    private final IdentityHashMap zzc = new IdentityHashMap();
    private final Map zzd = new HashMap();
    private final List zzb = new ArrayList();
    private final HashMap zzf = new HashMap();
    private final Set zzg = new HashSet();

    public zzmk(zzmj zzmjVar, zznf zznfVar, zzdy zzdyVar, zzpy zzpyVar) {
        this.zza = zzpyVar;
        this.zze = zzmjVar;
        this.zzh = zznfVar;
        this.zzi = zzdyVar;
    }

    private final void zzr() {
        Iterator it = this.zzg.iterator();
        while (it.hasNext()) {
            zzmh zzmhVar = (zzmh) it.next();
            if (zzmhVar.zzc.isEmpty()) {
                zzs(zzmhVar);
                it.remove();
            }
        }
    }

    private final void zzs(zzmh zzmhVar) {
        zzmg zzmgVar = (zzmg) this.zzf.get(zzmhVar);
        if (zzmgVar != null) {
            zzmgVar.zza.zzr(zzmgVar.zzb);
        }
    }

    private final void zzt(int i, int i2) {
        while (true) {
            i2--;
            if (i2 < i) {
                return;
            }
            zzmh zzmhVar = (zzmh) this.zzb.remove(i2);
            this.zzd.remove(zzmhVar.zzb);
            zzu(i2, -zzmhVar.zza.zzz().zza());
            zzmhVar.zze = true;
            if (this.zzj) {
                zzw(zzmhVar);
            }
        }
    }

    private final void zzu(int i, int i2) {
        while (true) {
            List list = this.zzb;
            if (i >= list.size()) {
                return;
            }
            ((zzmh) list.get(i)).zzd += i2;
            i++;
        }
    }

    private final void zzv(zzmh zzmhVar) {
        zzwo zzwoVar = zzmhVar.zza;
        zzwu zzwuVar = new zzwu() { // from class: com.google.android.gms.internal.ads.zzmi
            @Override // com.google.android.gms.internal.ads.zzwu
            public final /* synthetic */ void zza(zzwv zzwvVar, zzbf zzbfVar) {
                this.zza.zzi(zzwvVar, zzbfVar);
            }
        };
        zzmf zzmfVar = new zzmf(this, zzmhVar);
        this.zzf.put(zzmhVar, new zzmg(zzwoVar, zzwuVar, zzmfVar));
        zzwoVar.zzl(new Handler(zzfk.zze(), null), zzmfVar);
        zzwoVar.zzn(new Handler(zzfk.zze(), null), zzmfVar);
        zzwoVar.zzp(zzwuVar, this.zzk, this.zza);
    }

    private final void zzw(zzmh zzmhVar) {
        if (zzmhVar.zze && zzmhVar.zzc.isEmpty()) {
            zzmg zzmgVar = (zzmg) this.zzf.remove(zzmhVar);
            zzmgVar.getClass();
            zzwv zzwvVar = zzmgVar.zza;
            zzwvVar.zzs(zzmgVar.zzb);
            zzmf zzmfVar = zzmgVar.zzc;
            zzwvVar.zzm(zzmfVar);
            zzwvVar.zzo(zzmfVar);
            this.zzg.remove(zzmhVar);
        }
    }

    public final zzbf zza(int i, int i2, List list) {
        zzgsj.zza(i >= 0 && i <= i2 && i2 <= zzc());
        zzgsj.zza(list.size() == i2 - i);
        for (int i3 = i; i3 < i2; i3++) {
            ((zzmh) this.zzb.get(i3)).zza.zzA((zzak) list.get(i3 - i));
        }
        return zzh();
    }

    public final boolean zzb() {
        return this.zzj;
    }

    public final int zzc() {
        return this.zzb.size();
    }

    public final void zzd(zzig zzigVar) {
        zzgsj.zzi(!this.zzj);
        this.zzk = zzigVar;
        int i = 0;
        while (true) {
            List list = this.zzb;
            if (i >= list.size()) {
                this.zzj = true;
                return;
            }
            zzmh zzmhVar = (zzmh) list.get(i);
            zzv(zzmhVar);
            this.zzg.add(zzmhVar);
            i++;
        }
    }

    public final zzwr zze(zzwt zzwtVar, zzaaw zzaawVar, long j) {
        int i = zzmr.zzb;
        Pair pair = (Pair) zzwtVar.zza;
        Object obj = pair.first;
        zzwt zzwtVarZza = zzwtVar.zza(pair.second);
        zzmh zzmhVar = (zzmh) this.zzd.get(obj);
        zzmhVar.getClass();
        this.zzg.add(zzmhVar);
        zzmg zzmgVar = (zzmg) this.zzf.get(zzmhVar);
        if (zzmgVar != null) {
            zzmgVar.zza.zzq(zzmgVar.zzb);
        }
        zzmhVar.zzc.add(zzwtVarZza);
        zzwl zzwlVarZzC = zzmhVar.zza.zzG(zzwtVarZza, zzaawVar, j);
        this.zzc.put(zzwlVarZzC, zzmhVar);
        zzr();
        return zzwlVarZzC;
    }

    public final void zzf(zzwr zzwrVar) {
        IdentityHashMap identityHashMap = this.zzc;
        zzmh zzmhVar = (zzmh) identityHashMap.remove(zzwrVar);
        zzmhVar.getClass();
        zzmhVar.zza.zzD(zzwrVar);
        zzmhVar.zzc.remove(((zzwl) zzwrVar).zza);
        if (!identityHashMap.isEmpty()) {
            zzr();
        }
        zzw(zzmhVar);
    }

    public final void zzg() {
        for (zzmg zzmgVar : this.zzf.values()) {
            try {
                zzmgVar.zza.zzs(zzmgVar.zzb);
            } catch (RuntimeException e) {
                zzef.zzf("MediaSourceList", "Failed to release child source.", e);
            }
            zzwv zzwvVar = zzmgVar.zza;
            zzmf zzmfVar = zzmgVar.zzc;
            zzwvVar.zzm(zzmfVar);
            zzwvVar.zzo(zzmfVar);
        }
        this.zzf.clear();
        this.zzg.clear();
        this.zzj = false;
    }

    public final zzbf zzh() {
        List list = this.zzb;
        if (list.isEmpty()) {
            return zzbf.zza;
        }
        int iZza = 0;
        for (int i = 0; i < list.size(); i++) {
            zzmh zzmhVar = (zzmh) list.get(i);
            zzmhVar.zzd = iZza;
            iZza += zzmhVar.zza.zzz().zza();
        }
        return new zzmr(list, this.zzl);
    }

    final /* synthetic */ void zzi(zzwv zzwvVar, zzbf zzbfVar) {
        this.zze.zzo();
    }

    final /* synthetic */ zznf zzj() {
        return this.zzh;
    }

    final /* synthetic */ zzdy zzk() {
        return this.zzi;
    }

    public final zzbf zzl(List list, zzyo zzyoVar) {
        List list2 = this.zzb;
        zzt(0, list2.size());
        return zzm(list2.size(), list, zzyoVar);
    }

    public final zzbf zzm(int i, List list, zzyo zzyoVar) {
        if (!list.isEmpty()) {
            this.zzl = zzyoVar;
            for (int i2 = i; i2 < list.size() + i; i2++) {
                zzmh zzmhVar = (zzmh) list.get(i2 - i);
                if (i2 > 0) {
                    zzmh zzmhVar2 = (zzmh) this.zzb.get(i2 - 1);
                    zzmhVar.zzc(zzmhVar2.zzd + zzmhVar2.zza.zzz().zza());
                } else {
                    zzmhVar.zzc(0);
                }
                zzu(i2, zzmhVar.zza.zzz().zza());
                this.zzb.add(i2, zzmhVar);
                this.zzd.put(zzmhVar.zzb, zzmhVar);
                if (this.zzj) {
                    zzv(zzmhVar);
                    if (this.zzc.isEmpty()) {
                        this.zzg.add(zzmhVar);
                    } else {
                        zzs(zzmhVar);
                    }
                }
            }
        }
        return zzh();
    }

    public final zzbf zzn(int i, int i2, zzyo zzyoVar) {
        boolean z = false;
        if (i >= 0 && i <= i2 && i2 <= zzc()) {
            z = true;
        }
        zzgsj.zza(z);
        this.zzl = zzyoVar;
        zzt(i, i2);
        return zzh();
    }

    public final zzbf zzo(int i, int i2, int i3, zzyo zzyoVar) {
        zzgsj.zza(zzc() >= 0);
        this.zzl = null;
        return zzh();
    }

    public final zzbf zzp(zzyo zzyoVar) {
        int iZzc = zzc();
        if (zzyoVar.zza() != iZzc) {
            zzyoVar = zzyoVar.zzg().zzf(0, iZzc);
        }
        this.zzl = zzyoVar;
        return zzh();
    }

    public final zzyo zzq() {
        return this.zzl;
    }
}
