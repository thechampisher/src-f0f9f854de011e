package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Bundle;
import android.os.RemoteException;
import android.text.TextUtils;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.common.util.concurrent.ListenableFuture;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.concurrent.Callable;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.Executor;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzebb {
    private final Context zzf;
    private final WeakReference zzg;
    private final zzdwh zzh;
    private final Executor zzi;
    private final Executor zzj;
    private final ScheduledExecutorService zzk;
    private final zzdzb zzl;
    private final VersionInfoParcel zzm;
    private final zzdjc zzo;
    private final zzfpm zzp;
    private boolean zza = false;
    private boolean zzb = false;
    private boolean zzc = false;
    private final zzcfb zze = new zzcfb();
    private final Map zzn = new ConcurrentHashMap();
    private boolean zzq = true;
    private final long zzd = com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime();

    public zzebb(Executor executor, Context context, WeakReference weakReference, Executor executor2, zzdwh zzdwhVar, ScheduledExecutorService scheduledExecutorService, zzdzb zzdzbVar, VersionInfoParcel versionInfoParcel, zzdjc zzdjcVar, zzfpm zzfpmVar) {
        this.zzh = zzdwhVar;
        this.zzf = context;
        this.zzg = weakReference;
        this.zzi = executor2;
        this.zzk = scheduledExecutorService;
        this.zzj = executor;
        this.zzl = zzdzbVar;
        this.zzm = versionInfoParcel;
        this.zzo = zzdjcVar;
        this.zzp = zzfpmVar;
        zzm("com.google.android.gms.ads.MobileAds", false, "", 0);
    }

    private final synchronized ListenableFuture zzu() {
        String strZzd = com.google.android.gms.ads.internal.zzt.zzh().zzo().zzi().zzd();
        if (!TextUtils.isEmpty(strZzd)) {
            return zzhav.zza(strZzd);
        }
        final zzcfb zzcfbVar = new zzcfb();
        com.google.android.gms.ads.internal.zzt.zzh().zzo().zzk(new Runnable() { // from class: com.google.android.gms.internal.ads.zzeau
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzg(zzcfbVar);
            }
        });
        return zzcfbVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzv, reason: merged with bridge method [inline-methods] */
    public final void zzm(String str, boolean z, String str2, int i) {
        this.zzn.put(str, new zzbqu(str, z, i, str2));
    }

    public final void zza() {
        this.zzq = false;
    }

    public final void zzb(final zzbrb zzbrbVar) {
        this.zze.addListener(new Runnable() { // from class: com.google.android.gms.internal.ads.zzeba
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                try {
                    zzbrbVar.zzb(this.zza.zzd());
                } catch (RemoteException e) {
                    int i = com.google.android.gms.ads.internal.util.zze.zza;
                    com.google.android.gms.ads.internal.util.client.zzo.zzg("", e);
                }
            }
        }, this.zzj);
    }

    public final void zzc() {
        if (!((Boolean) zzbkb.zza.zze()).booleanValue()) {
            if (this.zzm.clientJarVersion >= ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcy)).intValue() && this.zzq) {
                if (this.zza) {
                    return;
                }
                synchronized (this) {
                    if (this.zza) {
                        return;
                    }
                    this.zzl.zze();
                    this.zzo.zze();
                    zzcfb zzcfbVar = this.zze;
                    Runnable runnable = new Runnable() { // from class: com.google.android.gms.internal.ads.zzeat
                        @Override // java.lang.Runnable
                        public final /* synthetic */ void run() {
                            this.zza.zzf();
                        }
                    };
                    Executor executor = this.zzi;
                    zzcfbVar.addListener(runnable, executor);
                    this.zza = true;
                    ListenableFuture listenableFutureZzu = zzu();
                    this.zzk.schedule(new Runnable() { // from class: com.google.android.gms.internal.ads.zzeav
                        @Override // java.lang.Runnable
                        public final /* synthetic */ void run() {
                            this.zza.zzh();
                        }
                    }, ((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcA)).longValue(), TimeUnit.SECONDS);
                    zzhav.zzr(listenableFutureZzu, new zzear(this), executor);
                    return;
                }
            }
        }
        if (this.zza) {
            return;
        }
        zzm("com.google.android.gms.ads.MobileAds", true, "", 0);
        this.zze.zzc(false);
        this.zza = true;
        this.zzb = true;
    }

    public final List zzd() {
        ArrayList arrayList = new ArrayList();
        Map map = this.zzn;
        for (String str : map.keySet()) {
            zzbqu zzbquVar = (zzbqu) map.get(str);
            arrayList.add(new zzbqu(str, zzbquVar.zzb, zzbquVar.zzc, zzbquVar.zzd));
        }
        return arrayList;
    }

    public final boolean zze() {
        return this.zzb;
    }

    final /* synthetic */ void zzf() {
        this.zzl.zzf();
        this.zzo.zzf();
        this.zzb = true;
    }

    final /* synthetic */ void zzg(final zzcfb zzcfbVar) {
        this.zzi.execute(new Runnable(this) { // from class: com.google.android.gms.internal.ads.zzeaz
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                String strZzd = com.google.android.gms.ads.internal.zzt.zzh().zzo().zzi().zzd();
                boolean zIsEmpty = TextUtils.isEmpty(strZzd);
                zzcfb zzcfbVar2 = zzcfbVar;
                if (zIsEmpty) {
                    zzcfbVar2.zzd(new Exception());
                } else {
                    zzcfbVar2.zzc(strZzd);
                }
            }
        });
    }

    final /* synthetic */ void zzh() {
        synchronized (this) {
            if (this.zzc) {
                return;
            }
            zzm("com.google.android.gms.ads.MobileAds", false, "Timeout.", (int) (com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - this.zzd));
            this.zzl.zzc("com.google.android.gms.ads.MobileAds", "timeout");
            this.zzo.zzc("com.google.android.gms.ads.MobileAds", "timeout");
            this.zze.zzd(new Exception());
        }
    }

    final /* synthetic */ void zzi(Object obj, zzcfb zzcfbVar, String str, long j, zzfoz zzfozVar) {
        synchronized (obj) {
            if (!zzcfbVar.isDone()) {
                zzm(str, false, "Timeout.", (int) (com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - j));
                this.zzl.zzc(str, "timeout");
                this.zzo.zzc(str, "timeout");
                zzfpm zzfpmVar = this.zzp;
                zzfozVar.zzk("Timeout");
                zzfozVar.zzd(false);
                zzfpmVar.zzb(zzfozVar.zzm());
                zzcfbVar.zzc(false);
            }
        }
    }

    final /* synthetic */ Object zzj(zzfoz zzfozVar) {
        this.zze.zzc(true);
        zzfozVar.zzd(true);
        this.zzp.zzb(zzfozVar.zzm());
        return null;
    }

    final /* synthetic */ void zzk(String str, zzbqy zzbqyVar, zzflb zzflbVar, List list) {
        try {
            try {
                if (Objects.equals(str, "com.google.ads.mediation.admob.AdMobAdapter")) {
                    zzbqyVar.zze();
                    return;
                }
                Context context = (Context) this.zzg.get();
                if (context == null) {
                    context = this.zzf;
                }
                zzflbVar.zzA(context, zzbqyVar, list);
            } catch (RemoteException e) {
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzg("", e);
            }
        } catch (RemoteException e2) {
            throw new zzgth(e2);
        } catch (zzfkk unused) {
            StringBuilder sb = new StringBuilder(String.valueOf(str).length() + 74);
            sb.append("Failed to initialize adapter. ");
            sb.append(str);
            sb.append(" does not implement the initialize() method.");
            zzbqyVar.zzf(sb.toString());
        }
    }

    final /* synthetic */ void zzl(String str) {
        final zzebb zzebbVar = this;
        Context context = zzebbVar.zzf;
        int i = 5;
        final zzfoz zzfozVarZzn = zzfoz.zzn(context, 5);
        zzfozVarZzn.zza();
        try {
            ArrayList arrayList = new ArrayList();
            JSONObject jSONObject = new JSONObject(str).getJSONObject("initializer_settings").getJSONObject("config");
            Iterator<String> itKeys = jSONObject.keys();
            while (itKeys.hasNext()) {
                final String next = itKeys.next();
                final zzfoz zzfozVarZzn2 = zzfoz.zzn(context, i);
                zzfozVarZzn2.zza();
                zzfozVarZzn2.zzi(next);
                final Object obj = new Object();
                final zzcfb zzcfbVar = new zzcfb();
                ListenableFuture listenableFutureZzi = zzhav.zzi(zzcfbVar, ((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcz)).longValue(), TimeUnit.SECONDS, zzebbVar.zzk);
                zzebbVar.zzl.zza(next);
                zzebbVar.zzo.zza(next);
                final long jElapsedRealtime = com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime();
                listenableFutureZzi.addListener(new Runnable() { // from class: com.google.android.gms.internal.ads.zzeaw
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        this.zza.zzi(obj, zzcfbVar, next, jElapsedRealtime, zzfozVarZzn2);
                    }
                }, zzebbVar.zzi);
                arrayList.add(listenableFutureZzi);
                try {
                    try {
                        final zzeas zzeasVar = new zzeas(this, obj, next, jElapsedRealtime, zzfozVarZzn2, zzcfbVar);
                        zzebbVar = this;
                        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject(next);
                        final ArrayList arrayList2 = new ArrayList();
                        if (jSONObjectOptJSONObject != null) {
                            try {
                                JSONArray jSONArray = jSONObjectOptJSONObject.getJSONArray("data");
                                int i2 = 0;
                                while (i2 < jSONArray.length()) {
                                    JSONObject jSONObject2 = jSONArray.getJSONObject(i2);
                                    String strOptString = jSONObject2.optString("format", "");
                                    JSONObject jSONObjectOptJSONObject2 = jSONObject2.optJSONObject("data");
                                    Bundle bundle = new Bundle();
                                    if (jSONObjectOptJSONObject2 != null) {
                                        Iterator<String> itKeys2 = jSONObjectOptJSONObject2.keys();
                                        while (itKeys2.hasNext()) {
                                            String next2 = itKeys2.next();
                                            bundle.putString(next2, jSONObjectOptJSONObject2.optString(next2, ""));
                                            jSONArray = jSONArray;
                                        }
                                    }
                                    JSONArray jSONArray2 = jSONArray;
                                    arrayList2.add(new zzbre(strOptString, bundle));
                                    i2++;
                                    jSONArray = jSONArray2;
                                }
                            } catch (JSONException unused) {
                            }
                        }
                        zzebbVar.zzm(next, false, "", 0);
                        try {
                            final zzflb zzflbVarZza = zzebbVar.zzh.zza(next, new JSONObject());
                            zzebbVar.zzj.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzeay
                                @Override // java.lang.Runnable
                                public final /* synthetic */ void run() {
                                    this.zza.zzk(next, zzeasVar, zzflbVarZza, arrayList2);
                                }
                            });
                        } catch (zzfkk e) {
                            try {
                                String string = "Failed to create Adapter.";
                                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzow)).booleanValue()) {
                                    String message = e.getMessage();
                                    StringBuilder sb = new StringBuilder(String.valueOf(message).length() + 26);
                                    sb.append("Failed to create Adapter.");
                                    sb.append(" ");
                                    sb.append(message);
                                    string = sb.toString();
                                }
                                zzeasVar.zzf(string);
                            } catch (RemoteException e2) {
                                int i3 = com.google.android.gms.ads.internal.util.zze.zza;
                                com.google.android.gms.ads.internal.util.client.zzo.zzg("", e2);
                            }
                        }
                        i = 5;
                    } catch (JSONException e3) {
                        e = e3;
                        zzebbVar = this;
                        com.google.android.gms.ads.internal.util.zze.zzb("Malformed CLD response", e);
                        zzebbVar.zzo.zzd("MalformedJson");
                        zzebbVar.zzl.zzd("MalformedJson");
                        zzebbVar.zze.zzd(e);
                        com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "AdapterInitializer.updateAdapterStatus");
                        zzfpm zzfpmVar = zzebbVar.zzp;
                        zzfozVarZzn.zzj(e);
                        zzfozVarZzn.zzd(false);
                        zzfpmVar.zzb(zzfozVarZzn.zzm());
                    }
                } catch (JSONException e4) {
                    e = e4;
                    zzebbVar = this;
                }
            }
            zzhav.zzn(arrayList).zza(new Callable() { // from class: com.google.android.gms.internal.ads.zzeax
                @Override // java.util.concurrent.Callable
                public final /* synthetic */ Object call() {
                    this.zza.zzj(zzfozVarZzn);
                    return null;
                }
            }, zzebbVar.zzi);
        } catch (JSONException e5) {
            e = e5;
            com.google.android.gms.ads.internal.util.zze.zzb("Malformed CLD response", e);
            zzebbVar.zzo.zzd("MalformedJson");
            zzebbVar.zzl.zzd("MalformedJson");
            zzebbVar.zze.zzd(e);
            com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "AdapterInitializer.updateAdapterStatus");
            zzfpm zzfpmVar2 = zzebbVar.zzp;
            zzfozVarZzn.zzj(e);
            zzfozVarZzn.zzd(false);
            zzfpmVar2.zzb(zzfozVarZzn.zzm());
        }
    }

    final /* synthetic */ void zzn(boolean z) {
        this.zzc = true;
    }

    final /* synthetic */ long zzo() {
        return this.zzd;
    }

    final /* synthetic */ zzcfb zzp() {
        return this.zze;
    }

    final /* synthetic */ Executor zzq() {
        return this.zzi;
    }

    final /* synthetic */ zzdzb zzr() {
        return this.zzl;
    }

    final /* synthetic */ zzdjc zzs() {
        return this.zzo;
    }

    final /* synthetic */ zzfpm zzt() {
        return this.zzp;
    }
}
