package com.google.android.gms.internal.ads;

import java.util.Objects;
import java.util.regex.Matcher;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzeem implements zzhas {
    final /* synthetic */ zzeep zza;

    zzeem(zzeep zzeepVar) {
        Objects.requireNonNull(zzeepVar);
        this.zza = zzeepVar;
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final void zza(Throwable th) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhh)).booleanValue()) {
            Matcher matcher = zzeep.zzh.matcher(th.getMessage());
            if (matcher.matches()) {
                String strGroup = matcher.group(1);
                zzeep zzeepVar = this.zza;
                zzeepVar.zzc().zzc(Integer.parseInt(strGroup));
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzhas
    public final /* bridge */ /* synthetic */ void zzb(Object obj) {
        zzfjv zzfjvVar = (zzfjv) obj;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhh)).booleanValue()) {
            zzeep zzeepVar = this.zza;
            zzfjn zzfjnVar = zzfjvVar.zzb.zzb;
            zzeepVar.zzc().zzc(zzfjnVar.zzf);
            zzeepVar.zzc().zze(zzfjnVar.zzg);
        }
    }
}
