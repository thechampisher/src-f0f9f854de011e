package com.google.android.gms.internal.ads;

import android.os.Bundle;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import androidx.webkit.WebViewFeature;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdxx implements zzdfc, zzddk, zzdbz, zzdkp {
    private final zzdyl zza;
    private final zzdyv zzb;

    zzdxx(zzdyl zzdylVar, zzdyv zzdyvVar) {
        this.zza = zzdylVar;
        this.zzb = zzdyvVar;
    }

    private final void zzc(Bundle bundle, zzgvm zzgvmVar) {
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcN)).booleanValue() || bundle == null) {
            return;
        }
        bundle.putLong(zzdxz.PUBLIC_API_CALLBACK.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        zzdyl zzdylVar = this.zza;
        zzdylVar.zzh();
        if (bundle.containsKey("ls")) {
            zzdylVar.zzd("ls", true != bundle.getBoolean("ls") ? SessionDescription.SUPPORTED_SDP_VERSION : "1");
        }
        int size = zzgvmVar.size();
        for (int i = 0; i < size; i++) {
            zzdya zzdyaVar = (zzdya) zzgvmVar.get(i);
            long j = bundle.getLong(zzdyaVar.zzb().zza(), -1L);
            long j2 = bundle.getLong(zzdyaVar.zzc().zza(), -1L);
            if (j > 0 && j2 > 0) {
                zzdylVar.zzd(zzdyaVar.zza(), String.valueOf(j2 - j));
            }
        }
        zzf(bundle.getBundle("client_sig_latency_key"));
        zzf(bundle.getBundle("gms_sig_latency_key"));
    }

    private final void zzf(Bundle bundle) {
        if (bundle == null) {
            return;
        }
        for (String str : bundle.keySet()) {
            long j = bundle.getLong(str);
            if (j >= 0) {
                this.zza.zzd(str, String.valueOf(j));
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdkp
    public final void zzd(com.google.android.gms.ads.nonagon.signalgeneration.zzbc zzbcVar) {
        String str;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhT)).booleanValue()) {
            if (zzbcVar == null) {
                zzdyl zzdylVar = this.zza;
                zzdylVar.zzc().put("action", "sgs");
                zzdylVar.zzc().put("request_id", "-1");
                this.zzb.zzb(zzdylVar.zzc());
                return;
            }
            zzcai zzcaiVar = zzbcVar.zzc;
            if (zzcaiVar != null) {
                zzc(zzcaiVar.zzm, zzdya.zza);
            }
            try {
                JSONObject jSONObject = new JSONObject(zzbcVar.zzb);
                zzdyl zzdylVar2 = this.zza;
                zzdylVar2.zzc().put("action", "sgs");
                Map mapZzc = zzdylVar2.zzc();
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzla)).booleanValue()) {
                    try {
                        str = jSONObject.getJSONObject("extras").getBoolean("accept_3p_cookie") ? "1" : SessionDescription.SUPPORTED_SDP_VERSION;
                    } catch (JSONException e) {
                        int i = com.google.android.gms.ads.internal.util.zze.zza;
                        com.google.android.gms.ads.internal.util.client.zzo.zzg("Error retrieving JSONObject from the requestJson, ", e);
                        str = "na";
                    }
                } else {
                    str = "na";
                }
                mapZzc.put("tpc", str);
                zzcai zzcaiVar2 = zzbcVar.zzc;
                if (zzcaiVar2 != null) {
                    this.zza.zzb(zzcaiVar2.zza);
                }
                zzdyl zzdylVar3 = this.zza;
                zzdylVar3.zzi();
                this.zzb.zzb(zzdylVar3.zzc());
            } catch (JSONException unused) {
                zzdyl zzdylVar4 = this.zza;
                zzdylVar4.zzc().put("action", "sgf");
                zzdylVar4.zzc().put("sgf_reason", "request_invalid");
                this.zzb.zzb(zzdylVar4.zzc());
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdbz
    public final void zzdJ(com.google.android.gms.ads.internal.client.zze zzeVar) {
        zzdyl zzdylVar = this.zza;
        zzdylVar.zzc().put("action", "ftl");
        zzdylVar.zzd("ftl", String.valueOf(zzeVar.zza));
        zzdylVar.zzd("ed", zzeVar.zzc);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzii)).booleanValue()) {
            zzdylVar.zzd("emsg", zzeVar.zzb);
        }
        zzdylVar.zzi();
        this.zzb.zzb(zzdylVar.zzc());
    }

    @Override // com.google.android.gms.internal.ads.zzdfc
    public final void zzdP(zzcai zzcaiVar) {
        this.zza.zzb(zzcaiVar.zza);
    }

    @Override // com.google.android.gms.internal.ads.zzdfc
    public final void zzdQ(zzfjv zzfjvVar) {
        this.zza.zza(zzfjvVar);
    }

    @Override // com.google.android.gms.internal.ads.zzdkp
    public final void zze(String str) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhT)).booleanValue()) {
            zzdyl zzdylVar = this.zza;
            zzdylVar.zzc().put("action", "sgf");
            zzdylVar.zzd("sgf_reason", str);
            zzdylVar.zzi();
            this.zzb.zzb(zzdylVar.zzc());
        }
    }

    @Override // com.google.android.gms.internal.ads.zzddk
    public final void zzg() {
        zzdyl zzdylVar = this.zza;
        zzdylVar.zzc().put("action", "loaded");
        zzc(zzdylVar.zze(), zzdya.zzb);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzob)).booleanValue()) {
            zzdylVar.zzc().put("mafe", true != WebViewFeature.isFeatureSupported("MUTE_AUDIO") ? SessionDescription.SUPPORTED_SDP_VERSION : "1");
        }
        zzdylVar.zzi();
        this.zzb.zzb(zzdylVar.zzc());
    }
}
