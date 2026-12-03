package com.google.android.gms.internal.ads;

import com.google.android.gms.common.util.Clock;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdyt implements zzfoq {
    private final zzdyl zzb;
    private final Clock zzc;
    private final Map zza = new HashMap();
    private final Map zzd = new HashMap();

    public zzdyt(zzdyl zzdylVar, Set set, Clock clock) {
        this.zzb = zzdylVar;
        Iterator it = set.iterator();
        while (it.hasNext()) {
            zzdys zzdysVar = (zzdys) it.next();
            this.zzd.put(zzdysVar.zzc(), zzdysVar);
        }
        this.zzc = clock;
    }

    private final void zze(zzfoj zzfojVar, boolean z) {
        zzdys zzdysVar = (zzdys) this.zzd.get(zzfojVar);
        if (zzdysVar == null) {
            return;
        }
        String str = true != z ? "f." : "s.";
        Map map = this.zza;
        zzfoj zzfojVarZzb = zzdysVar.zzb();
        if (map.containsKey(zzfojVarZzb)) {
            long jElapsedRealtime = this.zzc.elapsedRealtime() - ((Long) map.get(zzfojVarZzb)).longValue();
            zzdyl zzdylVar = this.zzb;
            String strZza = zzdysVar.zza();
            Map mapZzc = zzdylVar.zzc();
            StringBuilder sb = new StringBuilder(String.valueOf(jElapsedRealtime).length() + 2);
            sb.append(str);
            sb.append(jElapsedRealtime);
            mapZzc.put("label.".concat(strZza), sb.toString());
        }
    }

    @Override // com.google.android.gms.internal.ads.zzfoq
    public final void zzdL(zzfoj zzfojVar, String str) {
    }

    @Override // com.google.android.gms.internal.ads.zzfoq
    public final void zzdM(zzfoj zzfojVar, String str) {
        this.zza.put(zzfojVar, Long.valueOf(this.zzc.elapsedRealtime()));
    }

    @Override // com.google.android.gms.internal.ads.zzfoq
    public final void zzdN(zzfoj zzfojVar, String str, Throwable th) {
        Map map = this.zza;
        if (map.containsKey(zzfojVar)) {
            long jElapsedRealtime = this.zzc.elapsedRealtime() - ((Long) map.get(zzfojVar)).longValue();
            Map mapZzc = this.zzb.zzc();
            String.valueOf(str);
            String strValueOf = String.valueOf(str);
            String string = Long.toString(jElapsedRealtime);
            String.valueOf(string);
            mapZzc.put("task.".concat(strValueOf), "f.".concat(String.valueOf(string)));
        }
        if (this.zzd.containsKey(zzfojVar)) {
            zze(zzfojVar, false);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzfoq
    public final void zzdO(zzfoj zzfojVar, String str) {
        Map map = this.zza;
        if (map.containsKey(zzfojVar)) {
            long jElapsedRealtime = this.zzc.elapsedRealtime() - ((Long) map.get(zzfojVar)).longValue();
            Map mapZzc = this.zzb.zzc();
            String.valueOf(str);
            String strValueOf = String.valueOf(str);
            String string = Long.toString(jElapsedRealtime);
            String.valueOf(string);
            mapZzc.put("task.".concat(strValueOf), "s.".concat(String.valueOf(string)));
        }
        if (this.zzd.containsKey(zzfojVar)) {
            zze(zzfojVar, true);
        }
    }
}
