package com.google.android.gms.internal.ads;

import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzeas extends zzbqx {
    final /* synthetic */ Object zza;
    final /* synthetic */ String zzb;
    final /* synthetic */ long zzc;
    final /* synthetic */ zzfoz zzd;
    final /* synthetic */ zzcfb zze;
    final /* synthetic */ zzebb zzf;

    zzeas(zzebb zzebbVar, Object obj, String str, long j, zzfoz zzfozVar, zzcfb zzcfbVar) {
        this.zza = obj;
        this.zzb = str;
        this.zzc = j;
        this.zzd = zzfozVar;
        this.zze = zzcfbVar;
        Objects.requireNonNull(zzebbVar);
        this.zzf = zzebbVar;
    }

    @Override // com.google.android.gms.internal.ads.zzbqy
    public final void zze() {
        synchronized (this.zza) {
            zzebb zzebbVar = this.zzf;
            String str = this.zzb;
            zzebbVar.zzm(str, true, "", (int) (com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - this.zzc));
            zzebbVar.zzr().zzb(str);
            zzebbVar.zzs().zzb(str);
            zzfpm zzfpmVarZzt = zzebbVar.zzt();
            zzfoz zzfozVar = this.zzd;
            zzfozVar.zzd(true);
            zzfpmVarZzt.zzb(zzfozVar.zzm());
            this.zze.zzc(true);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbqy
    public final void zzf(String str) {
        synchronized (this.zza) {
            zzebb zzebbVar = this.zzf;
            String str2 = this.zzb;
            zzebbVar.zzm(str2, false, str, (int) (com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - this.zzc));
            zzebbVar.zzr().zzc(str2, "error");
            zzebbVar.zzs().zzc(str2, "error");
            zzfpm zzfpmVarZzt = zzebbVar.zzt();
            zzfoz zzfozVar = this.zzd;
            zzfozVar.zzk(str);
            zzfozVar.zzd(false);
            zzfpmVarZzt.zzb(zzfozVar.zzm());
            this.zze.zzc(false);
        }
    }
}
