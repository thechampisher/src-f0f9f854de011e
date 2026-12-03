package com.google.android.gms.internal.ads;

import android.content.Context;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzenl implements zzeld {
    private final Context zza;
    private final zzdnh zzb;
    private final Executor zzc;

    public zzenl(Context context, zzdnh zzdnhVar, Executor executor) {
        this.zza = context;
        this.zzb = zzdnhVar;
        this.zzc = executor;
    }

    private static final boolean zzc(zzfjv zzfjvVar, int i) {
        return zzfjvVar.zza.zza.zzh.contains(Integer.toString(i));
    }

    @Override // com.google.android.gms.internal.ads.zzeld
    public final void zza(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk {
        zzflb zzflbVar = (zzflb) zzelaVar.zzb;
        zzfkd zzfkdVar = zzfjvVar.zza.zza;
        String string = zzfjkVar.zzv.toString();
        String strZzm = com.google.android.gms.ads.internal.util.zzbp.zzm(zzfjkVar.zzs);
        zzflbVar.zzo(this.zza, zzfkdVar.zzd, string, strZzm, (zzbun) zzelaVar.zzc, zzfkdVar.zzj, zzfkdVar.zzh);
    }

    @Override // com.google.android.gms.internal.ads.zzeld
    public final /* bridge */ /* synthetic */ Object zzb(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk, zzeom {
        zzdoy zzdoyVarZzag;
        zzflb zzflbVar = (zzflb) zzelaVar.zzb;
        zzbus zzbusVarZzD = zzflbVar.zzD();
        zzbut zzbutVarZzE = zzflbVar.zzE();
        zzbuw zzbuwVarZzu = zzflbVar.zzu();
        if (zzbuwVarZzu != null && zzc(zzfjvVar, 6)) {
            zzdoyVarZzag = zzdoy.zzaf(zzbuwVarZzu);
        } else if (zzbusVarZzD != null && zzc(zzfjvVar, 6)) {
            zzdoyVarZzag = zzdoy.zzai(zzbusVarZzD);
        } else if (zzbusVarZzD != null && zzc(zzfjvVar, 2)) {
            zzdoyVarZzag = zzdoy.zzah(zzbusVarZzD);
        } else if (zzbutVarZzE != null && zzc(zzfjvVar, 6)) {
            zzdoyVarZzag = zzdoy.zzaj(zzbutVarZzE);
        } else {
            if (zzbutVarZzE == null || !zzc(zzfjvVar, 1)) {
                throw new zzeom(1, "No native ad mappers");
            }
            zzdoyVarZzag = zzdoy.zzag(zzbutVarZzE);
        }
        if (zzdoyVarZzag != null) {
            zzfkd zzfkdVar = zzfjvVar.zza.zza;
            if (zzfkdVar.zzh.contains(Integer.toString(zzdoyVarZzag.zzx()))) {
                zzdpa zzdpaVarZze = this.zzb.zze(new zzcxo(zzfjvVar, zzfjkVar, zzelaVar.zza), new zzdpj(zzdoyVarZzag), new zzdrc(zzbutVarZzE, zzbusVarZzD, zzbuwVarZzu));
                ((zzemm) zzelaVar.zzc).zzc(zzdpaVarZze.zzf());
                zzdpaVarZze.zza().zzq(new zzcse(zzflbVar), this.zzc);
                return zzdpaVarZze.zzh();
            }
        }
        throw new zzeom(1, "No corresponding native ad listener");
    }
}
