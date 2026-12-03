package com.google.android.gms.internal.ads;

import android.content.Context;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzepq implements zzeld {
    private final Context zza;
    private final Executor zzb;
    private final zzduw zzc;

    public zzepq(Context context, Executor executor, zzduw zzduwVar) {
        this.zza = context;
        this.zzb = executor;
        this.zzc = zzduwVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void zze(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) {
        try {
            ((zzflb) zzelaVar.zzb).zzl(zzfjvVar.zza.zza.zzd, zzfjkVar.zzv.toString());
        } catch (Exception e) {
            String str = zzelaVar.zza;
            String.valueOf(str);
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzj("Fail to load ad from adapter ".concat(String.valueOf(str)), e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzeld
    public final void zza(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk {
        zzflb zzflbVar = (zzflb) zzelaVar.zzb;
        if (zzflbVar.zzn()) {
            zze(zzfjvVar, zzfjkVar, zzelaVar);
            return;
        }
        zzepn zzepnVar = new zzepn(this, zzfjvVar, zzfjkVar, zzelaVar);
        zzddg zzddgVar = zzelaVar.zzc;
        ((zzemn) zzddgVar).zzd(zzepnVar);
        Context context = this.zza;
        zzfkd zzfkdVar = zzfjvVar.zza.zza;
        String string = zzfjkVar.zzv.toString();
        zzflbVar.zzk(context, zzfkdVar.zzd, null, (zzcbf) zzddgVar, string);
    }

    @Override // com.google.android.gms.internal.ads.zzeld
    public final /* bridge */ /* synthetic */ Object zzb(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk, zzeom {
        zzdus zzdusVarZzf = this.zzc.zzf(new zzcxo(zzfjvVar, zzfjkVar, zzelaVar.zza), new zzdut(new zzepo(this, zzelaVar, zzfjkVar)));
        zzdusVarZzf.zza().zzq(new zzcse((zzflb) zzelaVar.zzb), this.zzb);
        zzddd zzdddVarZzb = zzdusVarZzf.zzb();
        zzdbu zzdbuVarZzc = zzdusVarZzf.zzc();
        ((zzemn) zzelaVar.zzc).zzc(new zzepp(this, zzdusVarZzf.zzi(), zzdbuVarZzc, zzdddVarZzb, zzdusVarZzf.zzk()));
        return zzdusVarZzf.zzh();
    }

    final /* synthetic */ Executor zzc() {
        return this.zzb;
    }
}
