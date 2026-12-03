package com.google.android.gms.internal.ads;

import android.content.Context;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeov implements zzeld {
    private final Context zza;
    private final Executor zzb;
    private final zzduw zzc;

    public zzeov(Context context, Executor executor, zzduw zzduwVar) {
        this.zza = context;
        this.zzb = executor;
        this.zzc = zzduwVar;
    }

    @Override // com.google.android.gms.internal.ads.zzeld
    public final void zza(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk {
        try {
            zzfkd zzfkdVar = zzfjvVar.zza.zza;
            if (zzfkdVar.zzp.zza == 3) {
                ((zzflb) zzelaVar.zzb).zzx(this.zza, zzfkdVar.zzd, zzfjkVar.zzv.toString(), (zzbun) zzelaVar.zzc);
            } else {
                ((zzflb) zzelaVar.zzb).zzv(this.zza, zzfkdVar.zzd, zzfjkVar.zzv.toString(), (zzbun) zzelaVar.zzc);
            }
        } catch (Exception e) {
            String str = zzelaVar.zza;
            String.valueOf(str);
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzj("Fail to load ad from adapter ".concat(String.valueOf(str)), e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzeld
    public final /* bridge */ /* synthetic */ Object zzb(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk, zzeom {
        zzdus zzdusVarZzf = this.zzc.zzf(new zzcxo(zzfjvVar, zzfjkVar, zzelaVar.zza), new zzdut(new zzeou(this, zzelaVar, zzfjkVar)));
        zzdusVarZzf.zza().zzq(new zzcse((zzflb) zzelaVar.zzb), this.zzb);
        ((zzemm) zzelaVar.zzc).zzc(zzdusVarZzf.zzm());
        return zzdusVarZzf.zzh();
    }
}
