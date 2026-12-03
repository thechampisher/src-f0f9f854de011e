package com.google.android.gms.internal.ads;

import android.text.TextUtils;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzent {
    private final zzhbo zzc;
    private zzeoj zzf;
    private final String zzh;
    private final int zzi;
    private final zzeoi zzj;
    private zzfjk zzk;
    private final Map zza = new HashMap();
    private final List zzb = new ArrayList();
    private final List zzd = new ArrayList();
    private final Set zze = new HashSet();
    private int zzg = Integer.MAX_VALUE;
    private boolean zzl = false;

    zzent(zzfjv zzfjvVar, zzeoi zzeoiVar, zzhbo zzhboVar) {
        this.zzi = zzfjvVar.zzb.zzb.zzr;
        this.zzj = zzeoiVar;
        this.zzc = zzhboVar;
        this.zzh = zzeop.zzb(zzfjvVar);
        List list = zzfjvVar.zzb.zza;
        for (int i = 0; i < list.size(); i++) {
            this.zza.put((zzfjk) list.get(i), Integer.valueOf(i));
        }
        this.zzb.addAll(list);
    }

    private final synchronized boolean zze() {
        if (this.zzl) {
            return false;
        }
        List list = this.zzb;
        if (!list.isEmpty() && ((zzfjk) list.get(0)).zzav && !this.zzd.isEmpty()) {
            return false;
        }
        if (!zzd()) {
            List list2 = this.zzd;
            if (list2.size() < this.zzi && zzf(false)) {
                return true;
            }
        }
        return false;
    }

    private final synchronized boolean zzf(boolean z) {
        for (zzfjk zzfjkVar : this.zzb) {
            Integer num = (Integer) this.zza.get(zzfjkVar);
            int iIntValue = num != null ? num.intValue() : Integer.MAX_VALUE;
            Integer numValueOf = Integer.valueOf(iIntValue);
            if (z || !this.zze.contains(zzfjkVar.zzat)) {
                numValueOf.getClass();
                if (iIntValue < this.zzg) {
                    return true;
                }
                numValueOf.getClass();
                if (iIntValue > this.zzg) {
                    break;
                }
            }
        }
        return false;
    }

    private final synchronized boolean zzg() {
        Iterator it = this.zzd.iterator();
        while (it.hasNext()) {
            Integer num = (Integer) this.zza.get((zzfjk) it.next());
            int iIntValue = num != null ? num.intValue() : Integer.MAX_VALUE;
            Integer.valueOf(iIntValue).getClass();
            if (iIntValue < this.zzg) {
                return true;
            }
        }
        return false;
    }

    private final synchronized boolean zzh() {
        return zzf(true) || zzg();
    }

    private final synchronized void zzi() {
        this.zzj.zzd(this.zzk);
        zzeoj zzeojVar = this.zzf;
        if (zzeojVar != null) {
            this.zzc.zza(zzeojVar);
        } else {
            this.zzc.zzb(new zzeom(3, this.zzh));
        }
    }

    @Nullable
    final synchronized zzfjk zza() {
        if (zze()) {
            int i = 0;
            while (true) {
                List list = this.zzb;
                if (i >= list.size()) {
                    break;
                }
                zzfjk zzfjkVar = (zzfjk) list.get(i);
                String str = zzfjkVar.zzat;
                Set set = this.zze;
                if (!set.contains(str)) {
                    if (zzfjkVar.zzav) {
                        this.zzl = true;
                    }
                    if (!TextUtils.isEmpty(str)) {
                        set.add(str);
                    }
                    this.zzd.add(zzfjkVar);
                    return (zzfjk) list.remove(i);
                }
                i++;
            }
        }
        return null;
    }

    final synchronized void zzb(zzeoj zzeojVar, zzfjk zzfjkVar) {
        this.zzl = false;
        this.zzd.remove(zzfjkVar);
        if (zzd()) {
            zzeojVar.zzm();
            return;
        }
        Integer num = (Integer) this.zza.get(zzfjkVar);
        int iIntValue = num != null ? num.intValue() : Integer.MAX_VALUE;
        Integer numValueOf = Integer.valueOf(iIntValue);
        numValueOf.getClass();
        if (iIntValue > this.zzg) {
            this.zzj.zzf(zzfjkVar);
            return;
        }
        if (this.zzf != null) {
            this.zzj.zzf(this.zzk);
        }
        numValueOf.getClass();
        this.zzg = iIntValue;
        this.zzf = zzeojVar;
        this.zzk = zzfjkVar;
        if (zzh()) {
            return;
        }
        zzi();
    }

    final synchronized void zzc(Throwable th, zzfjk zzfjkVar) {
        this.zzl = false;
        this.zzd.remove(zzfjkVar);
        this.zze.remove(zzfjkVar.zzat);
        if (zzd() || zzh()) {
            return;
        }
        zzi();
    }

    final synchronized boolean zzd() {
        return this.zzc.isDone();
    }
}
