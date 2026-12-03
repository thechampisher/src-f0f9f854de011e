package com.google.android.gms.internal.ads;

import android.content.Context;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzelm implements zzeld {
    private final Context zza;
    private final zzcue zzb;
    private final Executor zzc;

    zzelm(Context context, zzcue zzcueVar, Executor executor) {
        this.zza = context;
        this.zzb = zzcueVar;
        this.zzc = executor;
    }

    @Override // com.google.android.gms.internal.ads.zzeld
    public final void zza(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk {
        zzflb zzflbVar = (zzflb) zzelaVar.zzb;
        zzfkd zzfkdVar = zzfjvVar.zza.zza;
        String string = zzfjkVar.zzv.toString();
        zzflbVar.zzy(this.zza, zzfkdVar.zzd, string, (zzbun) zzelaVar.zzc);
    }

    @Override // com.google.android.gms.internal.ads.zzeld
    public final /* bridge */ /* synthetic */ Object zzb(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk, zzeom {
        zzcub zzcubVarZzf = this.zzb.zzf(new zzcxo(zzfjvVar, zzfjkVar, zzelaVar.zza), new zzdli(new zzell(this, zzelaVar, zzfjkVar), null), new zzcuc(zzfjkVar.zzaa));
        zzcubVarZzf.zza().zzq(new zzcse((zzflb) zzelaVar.zzb), this.zzc);
        ((zzemm) zzelaVar.zzc).zzc(zzcubVarZzf.zzf());
        return zzcubVarZzf.zzh();
    }
}
