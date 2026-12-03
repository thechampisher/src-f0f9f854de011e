package com.google.android.gms.internal.ads;

import android.view.View;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbaw implements zzfyb {
    private final zzfwj zza;
    private final zzfwx zzb;
    private final zzbbj zzc;
    private final zzbav zzd;
    private final zzbaf zze;
    private final zzbbl zzf;
    private final zzbbd zzg;
    private final zzbau zzh;

    zzbaw(zzfwj zzfwjVar, zzfwx zzfwxVar, zzbbj zzbbjVar, zzbav zzbavVar, zzbaf zzbafVar, zzbbl zzbblVar, zzbbd zzbbdVar, zzbau zzbauVar) {
        this.zza = zzfwjVar;
        this.zzb = zzfwxVar;
        this.zzc = zzbbjVar;
        this.zzd = zzbavVar;
        this.zze = zzbafVar;
        this.zzf = zzbblVar;
        this.zzg = zzbbdVar;
        this.zzh = zzbauVar;
    }

    private final Map zzf() {
        HashMap map = new HashMap();
        zzfwj zzfwjVar = this.zza;
        zzaxw zzaxwVarZzb = this.zzb.zzb();
        map.put("v", zzfwjVar.zza());
        map.put("gms", Boolean.valueOf(zzfwjVar.zzc()));
        map.put("gv", Long.valueOf(zzaxwVarZzb.zzd()));
        map.put("int", zzaxwVarZzb.zzb());
        map.put("attts", Long.valueOf(zzaxwVarZzb.zzh().zzb()));
        map.put("att", zzaxwVarZzb.zzh().zzd());
        map.put("attkid", zzaxwVarZzb.zzh().zzc());
        map.put("up", Boolean.valueOf(this.zzd.zza()));
        map.put("t", new Throwable());
        zzbbd zzbbdVar = this.zzg;
        map.put("tcq", Long.valueOf(zzbbdVar.zze()));
        map.put("tpq", Long.valueOf(zzbbdVar.zzd()));
        map.put("tcv", Long.valueOf(zzbbdVar.zzf()));
        map.put("tpv", Long.valueOf(zzbbdVar.zzg()));
        map.put("tchv", Long.valueOf(zzbbdVar.zzi()));
        map.put("tphv", Long.valueOf(zzbbdVar.zzh()));
        map.put("tcc", Long.valueOf(zzbbdVar.zzj()));
        map.put("tpc", Long.valueOf(zzbbdVar.zzk()));
        zzbaf zzbafVar = this.zze;
        if (zzbafVar != null) {
            map.put("nt", Long.valueOf(zzbafVar.zzc()));
        }
        zzbbl zzbblVar = this.zzf;
        map.put("vs", Long.valueOf(zzbblVar.zzc()));
        map.put("vf", Long.valueOf(zzbblVar.zzd()));
        return map;
    }

    final void zza(View view) {
        this.zzc.zza(view);
    }

    @Override // com.google.android.gms.internal.ads.zzfyb
    public final Map zzb() {
        return zzf();
    }

    @Override // com.google.android.gms.internal.ads.zzfyb
    public final Map zzc() {
        Map mapZzf = zzf();
        mapZzf.put("vst", this.zzh.zzb());
        return mapZzf;
    }

    @Override // com.google.android.gms.internal.ads.zzfyb
    public final Map zzd() {
        zzbbj zzbbjVar = this.zzc;
        Map mapZzf = zzf();
        mapZzf.put("lts", Long.valueOf(zzbbjVar.zzc()));
        return mapZzf;
    }

    @Override // com.google.android.gms.internal.ads.zzfyb
    public final Map zze() {
        HashMap map = new HashMap();
        map.put("t", new Throwable());
        return map;
    }
}
