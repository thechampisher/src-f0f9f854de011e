package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.RemoteException;
import com.google.android.gms.ads.AdFormat;
import com.google.android.gms.dynamic.ObjectWrapper;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzelp implements zzeld {
    private final Context zza;
    private final zzcue zzb;

    zzelp(Context context, zzcue zzcueVar) {
        this.zza = context;
        this.zzb = zzcueVar;
    }

    @Override // com.google.android.gms.internal.ads.zzeld
    public final void zza(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk {
        try {
            zzbwg zzbwgVar = (zzbwg) zzelaVar.zzb;
            zzbwgVar.zzo(zzfjkVar.zzZ);
            zzbwgVar.zzs(zzfjkVar.zzU, zzfjkVar.zzv.toString(), zzfjvVar.zza.zza.zzd, ObjectWrapper.wrap(this.zza), new zzelo(zzelaVar, null), (zzbun) zzelaVar.zzc);
        } catch (RemoteException e) {
            com.google.android.gms.ads.internal.util.zze.zzb("Remote exception loading an app open RTB ad", e);
            throw new zzfkk(e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzeld
    public final /* bridge */ /* synthetic */ Object zzb(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk, zzeom {
        zzemv zzemvVar = new zzemv(zzfjkVar, (zzbwg) zzelaVar.zzb, AdFormat.APP_OPEN_AD);
        zzcub zzcubVarZzf = this.zzb.zzf(new zzcxo(zzfjvVar, zzfjkVar, zzelaVar.zza), new zzdli(zzemvVar, null), new zzcuc(zzfjkVar.zzaa));
        zzemvVar.zzc(zzcubVarZzf.zzd());
        ((zzemm) zzelaVar.zzc).zzc(zzcubVarZzf.zzg());
        return zzcubVarZzf.zzh();
    }
}
