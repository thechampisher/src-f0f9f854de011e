package com.google.android.gms.internal.ads;

import android.content.Context;
import android.net.ConnectivityManager;
import androidx.exifinterface.media.ExifInterface;
import com.google.android.gms.ads.AdFormat;
import com.google.android.gms.common.util.Clock;
import com.google.android.gms.common.util.PlatformVersion;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfrv {
    private final Map zza;
    private final zzftd zzb;
    private final zzfsg zzc;
    private final Context zzd;
    private volatile ConnectivityManager zze;
    private final AtomicBoolean zzf = new AtomicBoolean(false);
    private final Clock zzg;
    private AtomicInteger zzh;
    private final zzfrq zzi;
    private final com.google.android.gms.ads.internal.util.zzg zzj;

    zzfrv(zzftd zzftdVar, zzfsg zzfsgVar, Context context, Clock clock, zzfrq zzfrqVar, com.google.android.gms.ads.internal.util.zzg zzgVar) {
        HashMap map = new HashMap();
        this.zza = map;
        map.put(AdFormat.APP_OPEN_AD, new HashMap());
        map.put(AdFormat.INTERSTITIAL, new HashMap());
        map.put(AdFormat.REWARDED, new HashMap());
        this.zzb = zzftdVar;
        this.zzc = zzfsgVar;
        this.zzd = context;
        this.zzg = clock;
        this.zzi = zzfrqVar;
        this.zzj = zzgVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzm, reason: merged with bridge method [inline-methods] */
    public final synchronized void zzk(boolean z) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzy)).booleanValue()) {
            zzl(z);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzn, reason: merged with bridge method [inline-methods] */
    public final synchronized void zzl(boolean z) {
        Iterator it = this.zza.values().iterator();
        while (it.hasNext()) {
            for (zzftc zzftcVar : ((Map) it.next()).values()) {
                if (z) {
                    zzftcVar.zzj();
                } else {
                    zzftcVar.zzi();
                }
            }
        }
    }

    private final synchronized Object zzo(Class cls, AdFormat adFormat, String str) {
        zzfsg zzfsgVar = this.zzc;
        Clock clock = this.zzg;
        zzfsgVar.zze(clock.currentTimeMillis(), ExifInterface.GPS_MEASUREMENT_2D);
        Map map = this.zza;
        if (!map.containsKey(adFormat)) {
            return null;
        }
        zzftc zzftcVar = (zzftc) ((Map) map.get(adFormat)).get(str);
        if (zzftcVar != null && adFormat.equals(zzftcVar.zzo())) {
            zzfsm zzfsmVar = new zzfsm(zzftcVar.zze.zza, zzftcVar.zzo());
            zzfsmVar.zza(str);
            zzfsn zzfsnVar = new zzfsn(zzfsmVar, null);
            zzfsgVar.zzf(clock.currentTimeMillis(), zzfsnVar, zzftcVar.zze.zzd, zzftcVar.zzp(), ExifInterface.GPS_MEASUREMENT_2D);
            try {
                String strZzk = zzftcVar.zzk();
                Object objZzg = zzftcVar.zzg();
                Object objCast = objZzg == null ? null : cls.cast(objZzg);
                if (objCast != null) {
                    zzfsgVar.zzh(clock.currentTimeMillis(), zzftcVar.zze.zzd, zzftcVar.zzp(), strZzk, zzfsnVar, ExifInterface.GPS_MEASUREMENT_2D);
                }
                return objCast;
            } catch (ClassCastException e) {
                com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "PreloadAdManager.pollAd");
                String name = cls.getName();
                String.valueOf(name);
                com.google.android.gms.ads.internal.util.zze.zzb("Unable to cast ad to the requested type:".concat(String.valueOf(name)), e);
                return null;
            }
        }
        return null;
    }

    private final synchronized boolean zzp(AdFormat adFormat) {
        int size;
        int iMax;
        Map map = this.zza;
        size = map.containsKey(adFormat) ? ((Map) map.get(adFormat)).size() : 0;
        int iOrdinal = adFormat.ordinal();
        if (iOrdinal == 1) {
            iMax = Math.max(((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzft)).intValue(), 1);
        } else if (iOrdinal == 2) {
            iMax = Math.max(((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfu)).intValue(), 1);
        } else if (iOrdinal != 5) {
            iMax = 0;
        } else {
            iMax = Math.max(((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfv)).intValue(), 1);
        }
        return size < iMax;
    }

    public final synchronized boolean zza(String str, com.google.android.gms.ads.internal.client.zzfp zzfpVar, com.google.android.gms.ads.internal.client.zzce zzceVar) {
        int iZzT;
        if (!this.zzf.getAndSet(true)) {
            if (this.zze == null) {
                synchronized (this) {
                    if (this.zze == null) {
                        try {
                            this.zze = (ConnectivityManager) this.zzd.getSystemService("connectivity");
                        } catch (ClassCastException e) {
                            int i = com.google.android.gms.ads.internal.util.zze.zza;
                            com.google.android.gms.ads.internal.util.client.zzo.zzj("Failed to get connectivity manager", e);
                        }
                    }
                }
            }
            if (!PlatformVersion.isAtLeastO() || this.zze == null) {
                this.zzh = new AtomicInteger(((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzH)).intValue());
            } else {
                try {
                    this.zze.registerDefaultNetworkCallback(new zzfrt(this));
                } catch (RuntimeException e2) {
                    int i2 = com.google.android.gms.ads.internal.util.zze.zza;
                    com.google.android.gms.ads.internal.util.client.zzo.zzj("Failed to register network callback", e2);
                    this.zzh = new AtomicInteger(((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzH)).intValue());
                }
            }
            com.google.android.gms.ads.internal.zzt.zzg().zzb(new zzfru(this));
        }
        AdFormat adFormat = AdFormat.getAdFormat(zzfpVar.zzb);
        if (adFormat != null) {
            Map map = this.zza;
            if (map.containsKey(adFormat) && !((Map) map.get(adFormat)).containsKey(str) && zzp(adFormat)) {
                if (zzfpVar.zze) {
                    if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzP)).booleanValue() && (iZzT = this.zzj.zzT()) > 0) {
                        zzfpVar = zzfpVar.zza(iZzT);
                    }
                }
                zzftc zzftcVarZzb = this.zzb.zzb(str, zzfpVar, zzceVar);
                if (zzftcVarZzb != null) {
                    AtomicInteger atomicInteger = this.zzh;
                    if (atomicInteger != null) {
                        zzftcVarZzb.zzm(atomicInteger.get());
                    }
                    zzfsg zzfsgVar = this.zzc;
                    zzftcVarZzb.zzl(zzfsgVar);
                    zzfrq zzfrqVar = this.zzi;
                    if (zzfrqVar != null) {
                        zzfrqVar.zze(str, adFormat, zzftcVarZzb);
                    } else {
                        zzftcVarZzb.zzd();
                    }
                    ((Map) map.get(adFormat)).put(str, zzftcVarZzb);
                    zzfsm zzfsmVar = new zzfsm(zzfpVar.zza, adFormat);
                    zzfsmVar.zza(str);
                    zzfsgVar.zza(zzfpVar.zzd, this.zzg.currentTimeMillis(), new zzfsn(zzfsmVar, null), ExifInterface.GPS_MEASUREMENT_2D);
                    return true;
                }
            }
        }
        return false;
    }

    public final synchronized boolean zzb(AdFormat adFormat, String str) {
        zzfsn zzfsnVar;
        Clock clock = this.zzg;
        long jCurrentTimeMillis = clock.currentTimeMillis();
        Map map = this.zza;
        int iZzp = 0;
        if (!map.containsKey(adFormat)) {
            return false;
        }
        zzftc zzftcVar = (zzftc) ((Map) map.get(adFormat)).get(str);
        String strZzk = zzftcVar == null ? null : zzftcVar.zzk();
        boolean z = strZzk != null && adFormat.equals(zzftcVar.zzo());
        Long lValueOf = z ? Long.valueOf(clock.currentTimeMillis()) : null;
        if (zzftcVar == null) {
            zzfsnVar = null;
        } else {
            zzfsm zzfsmVar = new zzfsm(zzftcVar.zze.zza, adFormat);
            zzfsmVar.zza(str);
            zzfsnVar = new zzfsn(zzfsmVar, null);
        }
        zzfsg zzfsgVar = this.zzc;
        int i = zzftcVar == null ? 0 : zzftcVar.zze.zzd;
        if (zzftcVar != null) {
            iZzp = zzftcVar.zzp();
        }
        zzfsgVar.zzd(i, iZzp, jCurrentTimeMillis, lValueOf, strZzk, zzfsnVar, ExifInterface.GPS_MEASUREMENT_2D);
        return z;
    }

    public final synchronized zzcbn zzc(String str) {
        return (zzcbn) zzo(zzcbn.class, AdFormat.REWARDED, str);
    }

    public final synchronized zzbfo zzd(String str) {
        return (zzbfo) zzo(zzbfo.class, AdFormat.APP_OPEN_AD, str);
    }

    public final synchronized com.google.android.gms.ads.internal.client.zzbu zze(String str) {
        return (com.google.android.gms.ads.internal.client.zzbu) zzo(com.google.android.gms.ads.internal.client.zzbu.class, AdFormat.INTERSTITIAL, str);
    }

    public final synchronized com.google.android.gms.ads.internal.client.zzfp zzf(AdFormat adFormat, String str) {
        Map map = this.zza;
        if (map.containsKey(adFormat)) {
            zzftc zzftcVar = (zzftc) ((Map) map.get(adFormat)).get(str);
            this.zzc.zzo(this.zzg.currentTimeMillis(), str, zzftcVar == null ? null : zzftcVar.zze.zza, adFormat, zzftcVar == null ? -1 : zzftcVar.zze.zzd, zzftcVar != null ? zzftcVar.zzp() : -1);
            if (zzftcVar != null) {
                return zzftcVar.zze;
            }
        }
        return null;
    }

    public final synchronized int zzg(AdFormat adFormat, String str) {
        Map map = this.zza;
        if (!map.containsKey(adFormat)) {
            return 0;
        }
        zzftc zzftcVar = (zzftc) ((Map) map.get(adFormat)).get(str);
        int iZzp = zzftcVar != null ? zzftcVar.zzp() : 0;
        this.zzc.zzp(iZzp, this.zzg.currentTimeMillis(), str, zzftcVar == null ? null : zzftcVar.zze.zza, adFormat, zzftcVar == null ? -1 : zzftcVar.zze.zzd);
        return iZzp;
    }

    public final synchronized Map zzh(int i) {
        HashMap map = new HashMap();
        AdFormat adFormat = AdFormat.getAdFormat(i);
        if (adFormat != null) {
            Map map2 = this.zza;
            if (map2.containsKey(adFormat)) {
                for (zzftc zzftcVar : ((Map) map2.get(adFormat)).values()) {
                    map.put(zzftcVar.zzn(), zzftcVar.zze);
                }
                this.zzc.zzn(adFormat, this.zzg.currentTimeMillis(), map.size());
                return map;
            }
        }
        return map;
    }

    public final synchronized boolean zzi(AdFormat adFormat, String str) {
        zzftc zzftcVar;
        Map map = this.zza;
        if (map.containsKey(adFormat) && (zzftcVar = (zzftc) ((Map) map.get(adFormat)).get(str)) != null) {
            ((Map) map.get(adFormat)).remove(str);
            zzftcVar.zzh();
            zzfrq zzfrqVar = this.zzi;
            if (zzfrqVar != null) {
                zzfrqVar.zzf(zzftcVar);
            }
            zzftcVar.zzr();
            zzfsg zzfsgVar = this.zzc;
            long jCurrentTimeMillis = this.zzg.currentTimeMillis();
            com.google.android.gms.ads.internal.client.zzfp zzfpVar = zzftcVar.zze;
            zzfsgVar.zzm(jCurrentTimeMillis, str, zzfpVar.zza, adFormat, zzfpVar.zzd, zzftcVar.zzp());
            return true;
        }
        return false;
    }

    public final synchronized void zzj(int i) {
        AdFormat adFormat = AdFormat.getAdFormat(i);
        if (adFormat != null) {
            Map map = this.zza;
            if (map.containsKey(adFormat)) {
                Map map2 = (Map) map.get(adFormat);
                int size = map2.size();
                for (String str : map2.keySet()) {
                    zzftc zzftcVar = (zzftc) map2.get(str);
                    if (zzftcVar != null) {
                        zzftcVar.zzh();
                        zzfrq zzfrqVar = this.zzi;
                        if (zzfrqVar != null) {
                            zzfrqVar.zzf(zzftcVar);
                        }
                        zzftcVar.zzr();
                        String.valueOf(str);
                        String strValueOf = String.valueOf(str);
                        int i2 = com.google.android.gms.ads.internal.util.zze.zza;
                        com.google.android.gms.ads.internal.util.client.zzo.zzh("Destroyed ad preloader for preloadId: ".concat(strValueOf));
                    }
                }
                map2.clear();
                String strConcat = "Destroyed all ad preloaders for ad format: ".concat(adFormat.toString());
                int i3 = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzh(strConcat);
                this.zzc.zzl(this.zzg.currentTimeMillis(), adFormat, size);
            }
        }
    }
}
