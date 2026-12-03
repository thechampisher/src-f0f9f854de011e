package com.google.android.gms.internal.ads;

import android.os.Parcelable;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzflt implements zzfls {
    private final ConcurrentHashMap zza;
    private final zzflz zzb;
    private final zzflv zzc = new zzflv();

    public zzflt(zzflz zzflzVar) {
        this.zza = new ConcurrentHashMap(zzflzVar.zzd);
        this.zzb = zzflzVar;
    }

    private final void zzf() {
        Parcelable.Creator<zzflz> creator = zzflz.CREATOR;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhn)).booleanValue()) {
            StringBuilder sb = new StringBuilder();
            zzflz zzflzVar = this.zzb;
            sb.append(zzflzVar.zzb);
            sb.append(" PoolCollection");
            sb.append(this.zzc.zzg());
            int i = 0;
            for (Map.Entry entry : this.zza.entrySet()) {
                i++;
                sb.append(i);
                sb.append(". ");
                sb.append(entry.getValue());
                sb.append("#");
                sb.append(((zzfmc) entry.getKey()).hashCode());
                sb.append("    ");
                for (int i2 = 0; i2 < ((zzflr) entry.getValue()).zzc(); i2++) {
                    sb.append("[O]");
                }
                for (int iZzc = ((zzflr) entry.getValue()).zzc(); iZzc < zzflzVar.zzd; iZzc++) {
                    sb.append("[ ]");
                }
                sb.append("\n");
                sb.append(((zzflr) entry.getValue()).zzg());
                sb.append("\n");
            }
            while (i < zzflzVar.zzc) {
                i++;
                sb.append(i);
                sb.append(".\n");
            }
            String string = sb.toString();
            int i3 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzd(string);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzfls
    public final synchronized zzfmb zza(zzfmc zzfmcVar) {
        zzfmb zzfmbVarZzb;
        zzflr zzflrVar = (zzflr) this.zza.get(zzfmcVar);
        if (zzflrVar != null) {
            zzfmbVarZzb = zzflrVar.zzb();
            if (zzfmbVarZzb == null) {
                this.zzc.zzb();
            }
            zzfmp zzfmpVarZzh = zzflrVar.zzh();
            if (zzfmbVarZzb != null) {
                zzbha.zzb.zzc zzcVarZzs = zzbha.zzb.zzs();
                zzbha.zzb.zza.C0108zza c0108zzaZzs = zzbha.zzb.zza.zzs();
                c0108zzaZzs.zzc(zzbha.zzb.zzd.IN_MEMORY);
                zzbha.zzb.zze.zza zzaVarZzq = zzbha.zzb.zze.zzq();
                zzaVarZzq.zzc(zzfmpVarZzh.zza);
                zzaVarZzq.zzg(zzfmpVarZzh.zzb);
                c0108zzaZzs.zzh(zzaVarZzq);
                zzcVarZzs.zzh(c0108zzaZzs);
                zzfmbVarZzb.zza.zza().zzd().zzj(zzcVarZzs.zzbu());
            }
            zzf();
        } else {
            this.zzc.zza();
            zzf();
            zzfmbVarZzb = null;
        }
        return zzfmbVarZzb;
    }

    @Override // com.google.android.gms.internal.ads.zzfls
    public final synchronized boolean zzb(zzfmc zzfmcVar, zzfmb zzfmbVar) {
        boolean zZza;
        ConcurrentHashMap concurrentHashMap = this.zza;
        zzflr zzflrVar = (zzflr) concurrentHashMap.get(zzfmcVar);
        zzfmbVar.zzd = com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis();
        if (zzflrVar == null) {
            zzflz zzflzVar = this.zzb;
            zzflr zzflrVar2 = new zzflr(zzflzVar.zzd, zzflzVar.zze * 1000);
            if (concurrentHashMap.size() == zzflzVar.zzc) {
                int i = zzflzVar.zzg;
                int i2 = i - 1;
                zzfmc zzfmcVar2 = null;
                if (i == 0) {
                    throw null;
                }
                long jZzd = Long.MAX_VALUE;
                if (i2 == 0) {
                    for (Map.Entry entry : concurrentHashMap.entrySet()) {
                        if (((zzflr) entry.getValue()).zzd() < jZzd) {
                            jZzd = ((zzflr) entry.getValue()).zzd();
                            zzfmcVar2 = (zzfmc) entry.getKey();
                        }
                    }
                    if (zzfmcVar2 != null) {
                        concurrentHashMap.remove(zzfmcVar2);
                    }
                } else if (i2 == 1) {
                    for (Map.Entry entry2 : concurrentHashMap.entrySet()) {
                        if (((zzflr) entry2.getValue()).zze() < jZzd) {
                            jZzd = ((zzflr) entry2.getValue()).zze();
                            zzfmcVar2 = (zzfmc) entry2.getKey();
                        }
                    }
                    if (zzfmcVar2 != null) {
                        concurrentHashMap.remove(zzfmcVar2);
                    }
                } else if (i2 == 2) {
                    int iZzf = Integer.MAX_VALUE;
                    for (Map.Entry entry3 : concurrentHashMap.entrySet()) {
                        if (((zzflr) entry3.getValue()).zzf() < iZzf) {
                            iZzf = ((zzflr) entry3.getValue()).zzf();
                            zzfmcVar2 = (zzfmc) entry3.getKey();
                        }
                    }
                    if (zzfmcVar2 != null) {
                        concurrentHashMap.remove(zzfmcVar2);
                    }
                }
                this.zzc.zzd();
            }
            concurrentHashMap.put(zzfmcVar, zzflrVar2);
            this.zzc.zzc();
            zzflrVar = zzflrVar2;
        }
        zZza = zzflrVar.zza(zzfmbVar);
        zzflv zzflvVar = this.zzc;
        zzflvVar.zze();
        zzflu zzfluVarZzf = zzflvVar.zzf();
        zzfmp zzfmpVarZzh = zzflrVar.zzh();
        if (zzfmbVar != null) {
            zzbha.zzb.zzc zzcVarZzs = zzbha.zzb.zzs();
            zzbha.zzb.zza.C0108zza c0108zzaZzs = zzbha.zzb.zza.zzs();
            c0108zzaZzs.zzc(zzbha.zzb.zzd.IN_MEMORY);
            zzbha.zzb.zzg.zza zzaVarZzs = zzbha.zzb.zzg.zzs();
            zzaVarZzs.zzc(zzfluVarZzf.zza);
            zzaVarZzs.zzg(zzfluVarZzf.zzb);
            zzaVarZzs.zzk(zzfmpVarZzh.zzb);
            c0108zzaZzs.zzn(zzaVarZzs);
            zzcVarZzs.zzh(c0108zzaZzs);
            zzfmbVar.zza.zza().zzd().zzk(zzcVarZzs.zzbu());
        }
        zzf();
        return zZza;
    }

    @Override // com.google.android.gms.internal.ads.zzfls
    public final synchronized boolean zzc(zzfmc zzfmcVar) {
        zzflr zzflrVar = (zzflr) this.zza.get(zzfmcVar);
        if (zzflrVar == null) {
            return true;
        }
        return zzflrVar.zzc() < this.zzb.zzd;
    }

    @Override // com.google.android.gms.internal.ads.zzfls
    @Deprecated
    public final zzfmc zzd(com.google.android.gms.ads.internal.client.zzm zzmVar, String str, com.google.android.gms.ads.internal.client.zzx zzxVar) {
        zzflz zzflzVar = this.zzb;
        return new zzfmd(zzmVar, str, new zzcal(zzflzVar.zza).zza().zzj, zzflzVar.zzf, zzxVar);
    }

    @Override // com.google.android.gms.internal.ads.zzfls
    public final zzflz zze() {
        return this.zzb;
    }
}
