package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.RemoteException;
import com.google.android.gms.ads.AdFormat;
import com.google.android.gms.dynamic.ObjectWrapper;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeoy implements zzeld {
    private final Context zza;
    private final zzduw zzb;

    public zzeoy(Context context, zzduw zzduwVar) {
        this.zza = context;
        this.zzb = zzduwVar;
    }

    @Override // com.google.android.gms.internal.ads.zzeld
    public final void zza(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk {
        try {
            zzbwg zzbwgVar = (zzbwg) zzelaVar.zzb;
            zzbwgVar.zzo(zzfjkVar.zzZ);
            zzfkd zzfkdVar = zzfjvVar.zza.zza;
            if (zzfkdVar.zzp.zza == 3) {
                zzbwgVar.zzp(zzfjkVar.zzU, zzfjkVar.zzv.toString(), zzfkdVar.zzd, ObjectWrapper.wrap(this.zza), new zzeox(this, zzelaVar, null), (zzbun) zzelaVar.zzc);
            } else {
                zzbwgVar.zzl(zzfjkVar.zzU, zzfjkVar.zzv.toString(), zzfkdVar.zzd, ObjectWrapper.wrap(this.zza), new zzeox(this, zzelaVar, null), (zzbun) zzelaVar.zzc);
            }
        } catch (RemoteException e) {
            com.google.android.gms.ads.internal.util.zze.zzb("Remote exception loading a rewarded RTB ad", e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzeld
    public final /* bridge */ /* synthetic */ Object zzb(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk, zzeom {
        zzemv zzemvVar = new zzemv(zzfjkVar, (zzbwg) zzelaVar.zzb, AdFormat.REWARDED);
        zzdus zzdusVarZzf = this.zzb.zzf(new zzcxo(zzfjvVar, zzfjkVar, zzelaVar.zza), new zzdut(zzemvVar));
        zzemvVar.zzc(zzdusVarZzf.zzd());
        ((zzemm) zzelaVar.zzc).zzc(zzdusVarZzf.zzn());
        return zzdusVarZzf.zzh();
    }
}
