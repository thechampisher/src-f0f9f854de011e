package com.google.android.gms.internal.ads;

import java.security.GeneralSecurityException;
import java.util.HashMap;
import java.util.Map;
import javax.annotation.Nullable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzhmz {
    private final Map zza;
    private final Map zzb;
    private final Map zzc;
    private final Map zzd;

    /* synthetic */ zzhmz(zzhmw zzhmwVar, byte[] bArr) {
        this.zza = new HashMap(zzhmwVar.zze());
        this.zzb = new HashMap(zzhmwVar.zzf());
        this.zzc = new HashMap(zzhmwVar.zzg());
        this.zzd = new HashMap(zzhmwVar.zzh());
    }

    public final boolean zza(zzhmv zzhmvVar) {
        return this.zzb.containsKey(new zzhmx(zzhmvVar.getClass(), zzhmvVar.zzf(), null));
    }

    public final zzhco zzb(zzhmv zzhmvVar, @Nullable zzhdi zzhdiVar) throws GeneralSecurityException {
        zzhmx zzhmxVar = new zzhmx(zzhmvVar.getClass(), zzhmvVar.zzf(), null);
        Map map = this.zzb;
        if (map.containsKey(zzhmxVar)) {
            return ((zzhku) map.get(zzhmxVar)).zza(zzhmvVar, zzhdiVar);
        }
        String string = zzhmxVar.toString();
        StringBuilder sb = new StringBuilder(string.length() + 47);
        sb.append("No Key Parser for requested key type ");
        sb.append(string);
        sb.append(" available");
        throw new GeneralSecurityException(sb.toString());
    }

    public final zzhmv zzc(zzhco zzhcoVar, Class cls, @Nullable zzhdi zzhdiVar) throws GeneralSecurityException {
        zzhmy zzhmyVar = new zzhmy(zzhcoVar.getClass(), cls, null);
        Map map = this.zza;
        if (map.containsKey(zzhmyVar)) {
            return ((zzhkx) map.get(zzhmyVar)).zza(zzhcoVar, zzhdiVar);
        }
        String string = zzhmyVar.toString();
        StringBuilder sb = new StringBuilder(string.length() + 32);
        sb.append("No Key serializer for ");
        sb.append(string);
        sb.append(" available");
        throw new GeneralSecurityException(sb.toString());
    }

    public final boolean zzd(zzhmv zzhmvVar) {
        return this.zzd.containsKey(new zzhmx(zzhmvVar.getClass(), zzhmvVar.zzf(), null));
    }

    public final zzhde zze(zzhmv zzhmvVar) throws GeneralSecurityException {
        zzhmx zzhmxVar = new zzhmx(zzhmvVar.getClass(), zzhmvVar.zzf(), null);
        Map map = this.zzd;
        if (map.containsKey(zzhmxVar)) {
            return ((zzhlz) map.get(zzhmxVar)).zza(zzhmvVar);
        }
        String string = zzhmxVar.toString();
        StringBuilder sb = new StringBuilder(string.length() + 54);
        sb.append("No Parameters Parser for requested key type ");
        sb.append(string);
        sb.append(" available");
        throw new GeneralSecurityException(sb.toString());
    }

    public final zzhmv zzf(zzhde zzhdeVar, Class cls) throws GeneralSecurityException {
        zzhmy zzhmyVar = new zzhmy(zzhdeVar.getClass(), cls, null);
        Map map = this.zzc;
        if (map.containsKey(zzhmyVar)) {
            return ((zzhmc) map.get(zzhmyVar)).zza(zzhdeVar);
        }
        String string = zzhmyVar.toString();
        StringBuilder sb = new StringBuilder(string.length() + 39);
        sb.append("No Key Format serializer for ");
        sb.append(string);
        sb.append(" available");
        throw new GeneralSecurityException(sb.toString());
    }

    final /* synthetic */ Map zzg() {
        return this.zza;
    }

    final /* synthetic */ Map zzh() {
        return this.zzb;
    }

    final /* synthetic */ Map zzi() {
        return this.zzc;
    }

    final /* synthetic */ Map zzj() {
        return this.zzd;
    }
}
