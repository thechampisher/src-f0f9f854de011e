package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhmw {
    private final Map zza;
    private final Map zzb;
    private final Map zzc;
    private final Map zzd;

    public zzhmw() {
        this.zza = new HashMap();
        this.zzb = new HashMap();
        this.zzc = new HashMap();
        this.zzd = new HashMap();
    }

    public final zzhmw zza(zzhkx zzhkxVar) throws GeneralSecurityException {
        zzhmy zzhmyVar = new zzhmy(zzhkxVar.zzb(), zzhkxVar.zzc(), null);
        Map map = this.zza;
        if (!map.containsKey(zzhmyVar)) {
            map.put(zzhmyVar, zzhkxVar);
            return this;
        }
        zzhkx zzhkxVar2 = (zzhkx) map.get(zzhmyVar);
        if (zzhkxVar2.equals(zzhkxVar) && zzhkxVar.equals(zzhkxVar2)) {
            return this;
        }
        throw new GeneralSecurityException("Attempt to register non-equal serializer for already existing object of type: ".concat(zzhmyVar.toString()));
    }

    public final zzhmw zzb(zzhku zzhkuVar) throws GeneralSecurityException {
        zzhmx zzhmxVar = new zzhmx(zzhkuVar.zzc(), zzhkuVar.zzb(), null);
        Map map = this.zzb;
        if (!map.containsKey(zzhmxVar)) {
            map.put(zzhmxVar, zzhkuVar);
            return this;
        }
        zzhku zzhkuVar2 = (zzhku) map.get(zzhmxVar);
        if (zzhkuVar2.equals(zzhkuVar) && zzhkuVar.equals(zzhkuVar2)) {
            return this;
        }
        throw new GeneralSecurityException("Attempt to register non-equal parser for already existing object of type: ".concat(zzhmxVar.toString()));
    }

    public final zzhmw zzc(zzhmc zzhmcVar) throws GeneralSecurityException {
        zzhmy zzhmyVar = new zzhmy(zzhmcVar.zzb(), zzhmcVar.zzc(), null);
        Map map = this.zzc;
        if (!map.containsKey(zzhmyVar)) {
            map.put(zzhmyVar, zzhmcVar);
            return this;
        }
        zzhmc zzhmcVar2 = (zzhmc) map.get(zzhmyVar);
        if (zzhmcVar2.equals(zzhmcVar) && zzhmcVar.equals(zzhmcVar2)) {
            return this;
        }
        throw new GeneralSecurityException("Attempt to register non-equal serializer for already existing object of type: ".concat(zzhmyVar.toString()));
    }

    public final zzhmw zzd(zzhlz zzhlzVar) throws GeneralSecurityException {
        zzhmx zzhmxVar = new zzhmx(zzhlzVar.zzc(), zzhlzVar.zzb(), null);
        Map map = this.zzd;
        if (!map.containsKey(zzhmxVar)) {
            map.put(zzhmxVar, zzhlzVar);
            return this;
        }
        zzhlz zzhlzVar2 = (zzhlz) map.get(zzhmxVar);
        if (zzhlzVar2.equals(zzhlzVar) && zzhlzVar.equals(zzhlzVar2)) {
            return this;
        }
        throw new GeneralSecurityException("Attempt to register non-equal parser for already existing object of type: ".concat(zzhmxVar.toString()));
    }

    final /* synthetic */ Map zze() {
        return this.zza;
    }

    final /* synthetic */ Map zzf() {
        return this.zzb;
    }

    final /* synthetic */ Map zzg() {
        return this.zzc;
    }

    final /* synthetic */ Map zzh() {
        return this.zzd;
    }

    public zzhmw(zzhmz zzhmzVar) {
        this.zza = new HashMap(zzhmzVar.zzg());
        this.zzb = new HashMap(zzhmzVar.zzh());
        this.zzc = new HashMap(zzhmzVar.zzi());
        this.zzd = new HashMap(zzhmzVar.zzj());
    }
}
