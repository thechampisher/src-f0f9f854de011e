package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.RemoteException;
import android.text.TextUtils;
import androidx.browser.customtabs.CustomTabsCallback;
import androidx.core.app.NotificationCompat;
import androidx.media3.exoplayer.rtsp.SessionDescription;
import com.google.android.gms.ads.MobileAds;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.regex.Pattern;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdxv implements zzdgy, com.google.android.gms.ads.internal.client.zza, zzdcq, zzdca, zzder {
    private final Context zzc;
    private final zzfkw zzd;
    private final zzdyq zze;
    private final zzfjv zzf;
    private final zzfjk zzg;
    private final zzejl zzh;
    private final String zzi;
    private Boolean zzk;
    private long zzj = -1;
    final AtomicBoolean zza = new AtomicBoolean(false);
    final AtomicBoolean zzb = new AtomicBoolean(false);
    private final boolean zzl = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhM)).booleanValue();

    public zzdxv(Context context, zzfkw zzfkwVar, zzdyq zzdyqVar, zzfjv zzfjvVar, zzfjk zzfjkVar, zzejl zzejlVar, String str) {
        this.zzc = context;
        this.zzd = zzfkwVar;
        this.zze = zzdyqVar;
        this.zzf = zzfjvVar;
        this.zzg = zzfjkVar;
        this.zzh = zzejlVar;
        this.zzi = str;
    }

    private final boolean zzf() {
        String strZzr;
        if (this.zzk == null) {
            synchronized (this) {
                if (this.zzk == null) {
                    String str = (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzce);
                    com.google.android.gms.ads.internal.zzt.zzc();
                    try {
                        strZzr = com.google.android.gms.ads.internal.util.zzs.zzr(this.zzc);
                    } catch (RemoteException unused) {
                        strZzr = null;
                    }
                    boolean zMatches = false;
                    if (str != null && strZzr != null) {
                        try {
                            zMatches = Pattern.matches(str, strZzr);
                        } catch (RuntimeException e) {
                            com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "CsiActionsListener.isPatternMatched");
                        }
                    }
                    this.zzk = Boolean.valueOf(zMatches);
                }
            }
        }
        return this.zzk.booleanValue();
    }

    private final zzdyp zzg(String str) {
        zzfjv zzfjvVar = this.zzf;
        zzfju zzfjuVar = zzfjvVar.zzb;
        zzdyp zzdypVarZza = this.zze.zza();
        zzdypVarZza.zza(zzfjuVar.zzb);
        zzfjk zzfjkVar = this.zzg;
        zzdypVarZza.zzb(zzfjkVar);
        zzdypVarZza.zzc("action", str);
        zzdypVarZza.zzc(FirebaseAnalytics.Param.AD_FORMAT, this.zzi.toUpperCase(Locale.ROOT));
        List list = zzfjkVar.zzt;
        if (!list.isEmpty()) {
            zzdypVarZza.zzc("ancn", (String) list.get(0));
        }
        if (zzfjkVar.zzb()) {
            zzdypVarZza.zzc("device_connectivity", true != com.google.android.gms.ads.internal.zzt.zzh().zzs(this.zzc) ? "offline" : CustomTabsCallback.ONLINE_EXTRAS_KEY);
            zzdypVarZza.zzc("event_timestamp", String.valueOf(com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis()));
            zzdypVarZza.zzc("offline_ad", "1");
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzhT)).booleanValue()) {
            boolean zZza = com.google.android.gms.ads.nonagon.signalgeneration.zzv.zza(zzfjvVar);
            zzdypVarZza.zzc("scar", String.valueOf(zZza));
            if (zZza) {
                com.google.android.gms.ads.internal.client.zzm zzmVar = zzfjvVar.zza.zza.zzd;
                zzdypVarZza.zzc("ragent", zzmVar.zzp);
                zzdypVarZza.zzc("rtype", com.google.android.gms.ads.nonagon.signalgeneration.zzv.zzb(com.google.android.gms.ads.nonagon.signalgeneration.zzv.zzc(zzmVar)));
            }
        }
        return zzdypVarZza;
    }

    private final void zzi(zzdyp zzdypVar) {
        if (!this.zzg.zzb()) {
            zzdypVar.zzd();
            return;
        }
        this.zzh.zze(new zzejn(com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis(), this.zzf.zzb.zzb.zzb, zzdypVar.zzg(), 2));
    }

    private final boolean zzj() {
        int i = this.zzg.zzb;
        return i == 2 || i == 5 || i == 6 || i == 7;
    }

    @Override // com.google.android.gms.ads.internal.client.zza
    public final void onAdClicked() {
        if (this.zzg.zzb()) {
            zzi(zzg("click"));
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdca
    public final void zzc(com.google.android.gms.ads.internal.client.zze zzeVar) {
        com.google.android.gms.ads.internal.client.zze zzeVar2;
        if (this.zzl) {
            zzdyp zzdypVarZzg = zzg("ifts");
            zzdypVarZzg.zzc("reason", "adapter");
            int i = zzeVar.zza;
            String str = zzeVar.zzb;
            if (zzeVar.zzc.equals(MobileAds.ERROR_DOMAIN) && (zzeVar2 = zzeVar.zzd) != null && !zzeVar2.zzc.equals(MobileAds.ERROR_DOMAIN)) {
                com.google.android.gms.ads.internal.client.zze zzeVar3 = zzeVar.zzd;
                i = zzeVar3.zza;
                str = zzeVar3.zzb;
            }
            if (i >= 0) {
                zzdypVarZzg.zzc("arec", String.valueOf(i));
            }
            String strZza = this.zzd.zza(str);
            if (strZza != null) {
                zzdypVarZzg.zzc("areec", strZza);
            }
            zzdypVarZzg.zzd();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdca
    public final void zzd(zzdms zzdmsVar) {
        if (this.zzl) {
            zzdyp zzdypVarZzg = zzg("ifts");
            zzdypVarZzg.zzc("reason", "exception");
            if (!TextUtils.isEmpty(zzdmsVar.getMessage())) {
                zzdypVarZzg.zzc(NotificationCompat.CATEGORY_MESSAGE, zzdmsVar.getMessage());
            }
            zzdypVarZzg.zzd();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdgy
    public final void zzdH() {
        if (zzf()) {
            zzdyp zzdypVarZzg = zzg("adapter_impression");
            zzdypVarZzg.zzc("imp_type", String.valueOf(this.zzg.zze));
            if (this.zzb.get()) {
                zzdypVarZzg.zzc("po", "1");
                zzdypVarZzg.zzc("pil", String.valueOf(com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis() - this.zzj));
            } else {
                zzdypVarZzg.zzc("po", SessionDescription.SUPPORTED_SDP_VERSION);
            }
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzoY)).booleanValue() && zzj()) {
                com.google.android.gms.ads.internal.zzt.zzc();
                zzdypVarZzg.zzc("foreground", true != com.google.android.gms.ads.internal.util.zzs.zzJ(this.zzc) ? "1" : SessionDescription.SUPPORTED_SDP_VERSION);
                zzdypVarZzg.zzc("fg_show", true != this.zza.get() ? SessionDescription.SUPPORTED_SDP_VERSION : "1");
            }
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzoZ)).booleanValue() && zzj()) {
                zzdypVarZzg.zzc("fg_al", true != com.google.android.gms.ads.internal.zzt.zzg().zzf() ? SessionDescription.SUPPORTED_SDP_VERSION : "1");
            }
            zzdypVarZzg.zzd();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdgy
    public final void zzdI() {
        if (zzf()) {
            zzg("adapter_shown").zzd();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdcq
    public final void zzdr() {
        if (zzf() || this.zzg.zzb()) {
            zzdyp zzdypVarZzg = zzg("impression");
            zzdypVarZzg.zzc("imp_type", String.valueOf(this.zzg.zze));
            if (this.zzj > 0) {
                zzdypVarZzg.zzc("p_imp_l", String.valueOf(com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis() - this.zzj));
            }
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzoY)).booleanValue() && zzj()) {
                com.google.android.gms.ads.internal.zzt.zzc();
                zzdypVarZzg.zzc("foreground", true != com.google.android.gms.ads.internal.util.zzs.zzJ(this.zzc) ? "1" : SessionDescription.SUPPORTED_SDP_VERSION);
                zzdypVarZzg.zzc("fg_show", true != this.zza.get() ? SessionDescription.SUPPORTED_SDP_VERSION : "1");
            }
            zzi(zzdypVarZzg);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdca
    public final void zze() {
        if (this.zzl) {
            zzdyp zzdypVarZzg = zzg("ifts");
            zzdypVarZzg.zzc("reason", "blocked");
            zzdypVarZzg.zzd();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzder
    public final void zzk() {
        if (zzf()) {
            this.zzb.set(true);
            this.zzj = com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis();
            zzdyp zzdypVarZzg = zzg("presentation");
            boolean zBooleanValue = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzoY)).booleanValue();
            String str = SessionDescription.SUPPORTED_SDP_VERSION;
            if (zBooleanValue && zzj()) {
                AtomicBoolean atomicBoolean = this.zza;
                com.google.android.gms.ads.internal.zzt.zzc();
                atomicBoolean.set(!com.google.android.gms.ads.internal.util.zzs.zzJ(this.zzc));
                zzdypVarZzg.zzc("foreground", true != atomicBoolean.get() ? SessionDescription.SUPPORTED_SDP_VERSION : "1");
            }
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzoZ)).booleanValue() && zzj()) {
                if (true == com.google.android.gms.ads.internal.zzt.zzg().zzf()) {
                    str = "1";
                }
                zzdypVarZzg.zzc("fg_al", str);
            }
            zzdypVarZzg.zzd();
        }
    }
}
