package com.google.android.gms.internal.ads;

import android.os.Bundle;
import android.text.TextUtils;
import com.google.android.gms.ads.AdFormat;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfpj implements Runnable {
    private final zzfpm zzb;
    private String zzc;
    private String zze;
    private zzfju zzf;
    private com.google.android.gms.ads.internal.client.zze zzg;
    private Future zzh;
    private final List zza = new ArrayList();
    private int zzi = 2;
    private zzfpo zzd = zzfpo.SCAR_REQUEST_TYPE_UNSPECIFIED;

    zzfpj(zzfpm zzfpmVar) {
        this.zzb = zzfpmVar;
    }

    @Override // java.lang.Runnable
    public final synchronized void run() {
        zzh();
    }

    public final synchronized zzfpj zza(zzfoz zzfozVar) {
        if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
            List list = this.zza;
            zzfozVar.zzc();
            list.add(zzfozVar);
            Future future = this.zzh;
            if (future != null) {
                future.cancel(false);
            }
            this.zzh = zzcew.zzd.schedule(this, ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzjZ)).intValue(), TimeUnit.MILLISECONDS);
        }
        return this;
    }

    public final synchronized zzfpj zzb(ArrayList arrayList) {
        if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
            if (arrayList.contains("banner") || arrayList.contains(AdFormat.BANNER.name())) {
                this.zzi = 3;
            } else if (arrayList.contains("interstitial") || arrayList.contains(AdFormat.INTERSTITIAL.name())) {
                this.zzi = 4;
            } else if (arrayList.contains("native") || arrayList.contains(AdFormat.NATIVE.name())) {
                this.zzi = 8;
            } else if (arrayList.contains("rewarded") || arrayList.contains(AdFormat.REWARDED.name())) {
                this.zzi = 5;
            } else if (arrayList.contains("app_open_ad")) {
                this.zzi = 7;
            } else if (arrayList.contains("rewarded_interstitial") || arrayList.contains(AdFormat.REWARDED_INTERSTITIAL.name())) {
                this.zzi = 6;
            }
        }
        return this;
    }

    public final synchronized zzfpj zzc(String str) {
        if (((Boolean) zzbjo.zzc.zze()).booleanValue() && zzfpi.zza(str)) {
            this.zzc = str;
        }
        return this;
    }

    public final synchronized zzfpj zzd(Bundle bundle) {
        if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
            this.zzd = com.google.android.gms.ads.nonagon.signalgeneration.zzv.zzd(bundle);
        }
        return this;
    }

    public final synchronized zzfpj zze(zzfju zzfjuVar) {
        if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
            this.zzf = zzfjuVar;
        }
        return this;
    }

    public final synchronized zzfpj zzf(com.google.android.gms.ads.internal.client.zze zzeVar) {
        if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
            this.zzg = zzeVar;
        }
        return this;
    }

    public final synchronized zzfpj zzg(String str) {
        if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
            this.zze = str;
        }
        return this;
    }

    public final synchronized void zzh() {
        if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
            Future future = this.zzh;
            if (future != null) {
                future.cancel(false);
            }
            List<zzfoz> list = this.zza;
            for (zzfoz zzfozVar : list) {
                int i = this.zzi;
                if (i != 2) {
                    zzfozVar.zzp(i);
                }
                if (!TextUtils.isEmpty(this.zzc)) {
                    zzfozVar.zze(this.zzc);
                }
                if (!TextUtils.isEmpty(this.zze) && !zzfozVar.zzl()) {
                    zzfozVar.zzi(this.zze);
                }
                zzfju zzfjuVar = this.zzf;
                if (zzfjuVar != null) {
                    zzfozVar.zzg(zzfjuVar);
                } else {
                    com.google.android.gms.ads.internal.client.zze zzeVar = this.zzg;
                    if (zzeVar != null) {
                        zzfozVar.zzh(zzeVar);
                    }
                }
                zzfozVar.zzf(this.zzd);
                this.zzb.zzb(zzfozVar.zzm());
            }
            list.clear();
        }
    }

    public final synchronized zzfpj zzi(int i) {
        if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
            this.zzi = i;
        }
        return this;
    }
}
