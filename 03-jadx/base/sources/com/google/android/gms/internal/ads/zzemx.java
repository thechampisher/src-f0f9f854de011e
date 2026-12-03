package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzemx implements zzeld {
    private final Context zza;
    private final zzdml zzb;
    private final VersionInfoParcel zzc;
    private final Executor zzd;

    public zzemx(Context context, VersionInfoParcel versionInfoParcel, zzdml zzdmlVar, Executor executor) {
        this.zza = context;
        this.zzc = versionInfoParcel;
        this.zzb = zzdmlVar;
        this.zzd = executor;
    }

    @Override // com.google.android.gms.internal.ads.zzeld
    public final void zza(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk {
        zzflb zzflbVar = (zzflb) zzelaVar.zzb;
        zzfkd zzfkdVar = zzfjvVar.zza.zza;
        String string = zzfjkVar.zzv.toString();
        String strZzm = com.google.android.gms.ads.internal.util.zzbp.zzm(zzfjkVar.zzs);
        zzflbVar.zzh(this.zza, zzfkdVar.zzd, string, strZzm, (zzbun) zzelaVar.zzc);
    }

    @Override // com.google.android.gms.internal.ads.zzeld
    public final /* bridge */ /* synthetic */ Object zzb(zzfjv zzfjvVar, zzfjk zzfjkVar, zzela zzelaVar) throws zzfkk, zzeom {
        zzdlf zzdlfVarZzd = this.zzb.zzd(new zzcxo(zzfjvVar, zzfjkVar, zzelaVar.zza), new zzdli(new zzemw(this, zzelaVar, zzfjkVar), null));
        zzdlfVarZzd.zza().zzq(new zzcse((zzflb) zzelaVar.zzb), this.zzd);
        ((zzemm) zzelaVar.zzc).zzc(zzdlfVarZzd.zzf());
        return zzdlfVarZzd.zzh();
    }

    final /* synthetic */ VersionInfoParcel zzc() {
        return this.zzc;
    }
}
