package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.RemoteException;
import com.google.android.gms.ads.AdFormat;
import com.google.android.gms.dynamic.ObjectWrapper;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzena implements zzeld {
    private final Context zza;
    private final zzdml zzb;

    public zzena(Context context, zzdml zzdmlVar) {
        this.zza = context;
        this.zzb = zzdmlVar;
    }

    @Override // com.google.android.gms.internal.ads.zzeld
    public final void zza(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk {
        try {
            zzbwg zzbwgVar = (zzbwg) zzelaVar.zzb;
            zzbwgVar.zzo(zzfjkVar.zzZ);
            zzbwgVar.zzj(zzfjkVar.zzU, zzfjkVar.zzv.toString(), zzfjvVar.zza.zza.zzd, ObjectWrapper.wrap(this.zza), new zzemz(this, zzelaVar, null), (zzbun) zzelaVar.zzc);
        } catch (RemoteException e) {
            com.google.android.gms.ads.internal.util.zze.zzb("Remote exception loading a interstitial RTB ad", e);
            throw new zzfkk(e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzeld
    public final /* bridge */ /* synthetic */ Object zzb(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk, zzeom {
        zzemv zzemvVar = new zzemv(zzfjkVar, (zzbwg) zzelaVar.zzb, AdFormat.INTERSTITIAL);
        zzdlf zzdlfVarZzd = this.zzb.zzd(new zzcxo(zzfjvVar, zzfjkVar, zzelaVar.zza), new zzdli(zzemvVar, null));
        zzemvVar.zzc(zzdlfVarZzd.zzd());
        ((zzemm) zzelaVar.zzc).zzc(zzdlfVarZzd.zzg());
        return zzdlfVarZzd.zzh();
    }
}
