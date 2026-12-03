package com.google.android.gms.internal.ads;

import android.graphics.Rect;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdss {
    private final Executor zza;
    private final zzctv zzb;
    private final zzdjx zzc;
    private final zzcso zzd;
    private final zzdas zze;

    zzdss(Executor executor, zzctv zzctvVar, zzdjx zzdjxVar, zzcso zzcsoVar, zzdas zzdasVar) {
        this.zza = executor;
        this.zzc = zzdjxVar;
        this.zzb = zzctvVar;
        this.zzd = zzcsoVar;
        this.zze = zzdasVar;
    }

    public final void zza(final zzcjz zzcjzVar) {
        if (zzcjzVar == null) {
            return;
        }
        zzdjx zzdjxVar = this.zzc;
        zzdjxVar.zza(zzcjzVar.zzE());
        zzbdv zzbdvVar = new zzbdv() { // from class: com.google.android.gms.internal.ads.zzdsr
            @Override // com.google.android.gms.internal.ads.zzbdv
            public final /* synthetic */ void zzdj(zzbdu zzbduVar) {
                Rect rect = zzbduVar.zzd;
                zzcjzVar.zzP().zza(rect.left, rect.top, false);
            }
        };
        Executor executor = this.zza;
        zzdjxVar.zzq(zzbdvVar, executor);
        zzdjxVar.zzq(new zzbdv() { // from class: com.google.android.gms.internal.ads.zzdso
            @Override // com.google.android.gms.internal.ads.zzbdv
            public final /* synthetic */ void zzdj(zzbdu zzbduVar) {
                HashMap map = new HashMap();
                map.put("isVisible", true != zzbduVar.zzj ? SessionDescription.SUPPORTED_SDP_VERSION : "1");
                zzcjzVar.zze("onAdVisibilityChanged", map);
            }
        }, executor);
        zzctv zzctvVar = this.zzb;
        zzdjxVar.zzq(zzctvVar, executor);
        zzctvVar.zza(zzcjzVar);
        zzclx zzclxVarZzP = zzcjzVar.zzP();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzlz)).booleanValue() && zzclxVarZzP != null) {
            zzcso zzcsoVar = this.zzd;
            zzclxVarZzP.zzc(zzcsoVar);
            zzclxVarZzP.zze(zzcsoVar, null, null);
        }
        zzcjzVar.zzab("/trackActiveViewUnit", new zzbov() { // from class: com.google.android.gms.internal.ads.zzdsp
            @Override // com.google.android.gms.internal.ads.zzbov
            public final /* synthetic */ void zza(Object obj, Map map) {
                this.zza.zzb((zzcjz) obj, map);
            }
        });
        zzcjzVar.zzab("/untrackActiveViewUnit", new zzbov() { // from class: com.google.android.gms.internal.ads.zzdsq
            @Override // com.google.android.gms.internal.ads.zzbov
            public final /* synthetic */ void zza(Object obj, Map map) {
                this.zza.zzc((zzcjz) obj, map);
            }
        });
        zzcjzVar.zzP().zzJ(this.zze);
    }

    final /* synthetic */ void zzb(zzcjz zzcjzVar, Map map) {
        this.zzb.zzd();
    }

    final /* synthetic */ void zzc(zzcjz zzcjzVar, Map map) {
        this.zzb.zzb();
    }
}
