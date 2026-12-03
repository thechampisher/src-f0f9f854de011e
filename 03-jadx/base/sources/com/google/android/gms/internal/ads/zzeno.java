package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.RemoteException;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.android.gms.dynamic.ObjectWrapper;
import java.util.ArrayList;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeno implements zzeld {
    private final Context zza;
    private final zzdnh zzb;
    private zzbuw zzc;
    private final VersionInfoParcel zzd;

    public zzeno(Context context, zzdnh zzdnhVar, VersionInfoParcel versionInfoParcel) {
        this.zza = context;
        this.zzb = zzdnhVar;
        this.zzd = versionInfoParcel;
    }

    @Override // com.google.android.gms.internal.ads.zzeld
    public final void zza(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk {
        try {
            zzbwg zzbwgVar = (zzbwg) zzelaVar.zzb;
            zzbwgVar.zzo(zzfjkVar.zzZ);
            if (this.zzd.clientJarVersion < ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcs)).intValue()) {
                zzbwgVar.zzn(zzfjkVar.zzU, zzfjkVar.zzv.toString(), zzfjvVar.zza.zza.zzd, ObjectWrapper.wrap(this.zza), new zzenn(this, zzelaVar, null), (zzbun) zzelaVar.zzc);
                return;
            }
            String str = zzfjkVar.zzU;
            String string = zzfjkVar.zzv.toString();
            zzfkd zzfkdVar = zzfjvVar.zza.zza;
            zzbwgVar.zzr(str, string, zzfkdVar.zzd, ObjectWrapper.wrap(this.zza), new zzenn(this, zzelaVar, null), (zzbun) zzelaVar.zzc, zzfkdVar.zzj);
        } catch (RemoteException e) {
            throw new zzfkk(e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzeld
    public final /* bridge */ /* synthetic */ Object zzb(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk, zzeom {
        ArrayList arrayList = zzfjvVar.zza.zza.zzh;
        if (!arrayList.contains(Integer.toString(6))) {
            throw new zzeom(2, "Unified must be used for RTB.");
        }
        zzdoy zzdoyVarZzaf = zzdoy.zzaf(this.zzc);
        if (!arrayList.contains(Integer.toString(zzdoyVarZzaf.zzx()))) {
            throw new zzeom(1, "No corresponding native ad listener");
        }
        zzdpa zzdpaVarZze = this.zzb.zze(new zzcxo(zzfjvVar, zzfjkVar, zzelaVar.zza), new zzdpj(zzdoyVarZzaf), new zzdrc(null, null, this.zzc));
        ((zzemm) zzelaVar.zzc).zzc(zzdpaVarZze.zzg());
        return zzdpaVarZze.zzh();
    }

    final /* synthetic */ void zzc(zzbuw zzbuwVar) {
        this.zzc = zzbuwVar;
    }
}
