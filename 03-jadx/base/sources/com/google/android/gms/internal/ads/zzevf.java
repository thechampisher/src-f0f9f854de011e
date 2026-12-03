package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Bundle;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.Map;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzevf implements zzfbp {
    final Context zza;
    private final String zzb;
    private final String zzc;
    private final long zzd;
    private final zzcyo zze;
    private final zzfll zzf;
    private final zzfkd zzg;
    private final com.google.android.gms.ads.internal.util.zzg zzh = com.google.android.gms.ads.internal.zzt.zzh().zzo();
    private final zzdyl zzi;
    private final zzczc zzj;

    public zzevf(Context context, String str, String str2, zzcyo zzcyoVar, zzfll zzfllVar, zzfkd zzfkdVar, zzdyl zzdylVar, zzczc zzczcVar, long j) {
        this.zza = context;
        this.zzb = str;
        this.zzc = str2;
        this.zze = zzcyoVar;
        this.zzf = zzfllVar;
        this.zzg = zzfkdVar;
        this.zzi = zzdylVar;
        this.zzj = zzczcVar;
        this.zzd = j;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        Bundle bundle = new Bundle();
        zzdyl zzdylVar = this.zzi;
        Map mapZzc = zzdylVar.zzc();
        String str = this.zzb;
        mapZzc.put("seq_num", str);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcN)).booleanValue()) {
            zzdylVar.zzd("tsacc", String.valueOf(com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis() - this.zzd));
            com.google.android.gms.ads.internal.zzt.zzc();
            zzdylVar.zzd("foreground", true != com.google.android.gms.ads.internal.util.zzs.zzJ(this.zza) ? "1" : SessionDescription.SUPPORTED_SDP_VERSION);
        }
        zzcyo zzcyoVar = this.zze;
        zzfkd zzfkdVar = this.zzg;
        zzcyoVar.zzi(zzfkdVar.zzd);
        bundle.putAll(this.zzf.zzc());
        return zzhav.zza(new zzevg(this.zza, bundle, str, this.zzc, this.zzh, zzfkdVar.zzg, this.zzj));
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 12;
    }
}
