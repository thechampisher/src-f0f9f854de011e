package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Bundle;
import android.os.RemoteException;
import com.google.android.gms.dynamic.ObjectWrapper;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.Callable;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfav implements zzfbp {
    public static final /* synthetic */ int zzb = 0;
    private static final zzfaw zzc = new zzfaw(new JSONArray().toString(), new Bundle(), "");
    final String zza;
    private final zzhbf zzd;
    private final ScheduledExecutorService zze;
    private final zzerb zzf;
    private final Context zzg;
    private final zzfkd zzh;
    private final zzeqw zzi;
    private final zzdwh zzj;
    private final zzebd zzk;

    zzfav(zzhbf zzhbfVar, ScheduledExecutorService scheduledExecutorService, String str, zzerb zzerbVar, Context context, zzfkd zzfkdVar, zzeqw zzeqwVar, zzdwh zzdwhVar, zzebd zzebdVar) {
        this.zzd = zzhbfVar;
        this.zze = scheduledExecutorService;
        this.zza = str;
        this.zzf = zzerbVar;
        this.zzg = context;
        this.zzh = zzfkdVar;
        this.zzi = zzeqwVar;
        this.zzj = zzdwhVar;
        this.zzk = zzebdVar;
    }

    private final void zzf(List list, Map map) {
        Iterator it = map.entrySet().iterator();
        while (it.hasNext()) {
            zzerf zzerfVar = (zzerf) ((Map.Entry) it.next()).getValue();
            String str = zzerfVar.zza;
            list.add(zzh(str, Collections.singletonList(zzerfVar.zze), zzg(str), zzerfVar.zzb, zzerfVar.zzc));
        }
    }

    private final Bundle zzg(String str) {
        Bundle bundle = this.zzh.zzd.zzm;
        if (bundle != null) {
            return bundle.getBundle(str);
        }
        return null;
    }

    private final zzhan zzh(final String str, final List list, final Bundle bundle, final boolean z, final boolean z2) {
        zzhac zzhacVar = new zzhac() { // from class: com.google.android.gms.internal.ads.zzfaq
            @Override // com.google.android.gms.internal.ads.zzhac
            public final /* synthetic */ ListenableFuture zza() {
                return this.zza.zzd(str, list, bundle, z, z2);
            }
        };
        zzhbf zzhbfVar = this.zzd;
        zzhan zzhanVarZzw = zzhan.zzw(zzhav.zzf(zzhacVar, zzhbfVar));
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzck)).booleanValue()) {
            zzhanVarZzw = (zzhan) zzhav.zzi(zzhanVarZzw, ((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcd)).longValue(), TimeUnit.MILLISECONDS, this.zze);
        }
        return (zzhan) zzhav.zzg(zzhanVarZzw, Throwable.class, new zzgsa() { // from class: com.google.android.gms.internal.ads.zzfar
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                Throwable th = (Throwable) obj;
                int i = zzfav.zzb;
                String str2 = str;
                String.valueOf(str2);
                int i2 = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzf("Error calling adapter: ".concat(String.valueOf(str2)));
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzoy)).booleanValue()) {
                    zzcei zzceiVarZzh = com.google.android.gms.ads.internal.zzt.zzh();
                    String.valueOf(str2);
                    zzceiVarZzh.zzh(th, "rtbSignal.fetchRtbJsonInfo-".concat(String.valueOf(str2)));
                    return null;
                }
                zzcei zzceiVarZzh2 = com.google.android.gms.ads.internal.zzt.zzh();
                String.valueOf(str2);
                zzceiVarZzh2.zzg(th, "rtbSignal.fetchRtbJsonInfo-".concat(String.valueOf(str2)));
                return null;
            }
        }, zzhbfVar);
    }

    private final void zzi(zzbwg zzbwgVar, Bundle bundle, List list, zzere zzereVar) throws RemoteException {
        zzbwgVar.zze(ObjectWrapper.wrap(this.zzg), this.zza, bundle, (Bundle) list.get(0), this.zzh.zzf, zzereVar);
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        zzfkd zzfkdVar = this.zzh;
        if (zzfkdVar.zzs) {
            if (!Arrays.asList(((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcq)).split(",")).contains(com.google.android.gms.ads.nonagon.signalgeneration.zzv.zzb(com.google.android.gms.ads.nonagon.signalgeneration.zzv.zzc(zzfkdVar.zzd)))) {
                return zzhav.zza(zzc);
            }
        }
        return zzhav.zzf(new zzhac() { // from class: com.google.android.gms.internal.ads.zzfat
            @Override // com.google.android.gms.internal.ads.zzhac
            public final /* synthetic */ ListenableFuture zza() {
                return this.zza.zzc();
            }
        }, this.zzd);
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 32;
    }

    final /* synthetic */ ListenableFuture zzc() {
        final String str;
        zzfav zzfavVar;
        String lowerCase = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmn)).booleanValue() ? this.zzh.zzg.toLowerCase(Locale.ROOT) : this.zzh.zzg;
        final Bundle bundleZzg = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzco)).booleanValue() ? this.zzk.zzg() : new Bundle();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfd)).booleanValue()) {
            int iZzk = com.google.android.gms.ads.internal.zzt.zzh().zzo().zzi().zzk();
            str = iZzk != 1 ? iZzk != 2 ? "EMPTY" : "INVALID" : "VALID";
        } else {
            str = "";
        }
        final ArrayList arrayList = new ArrayList();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcx)).booleanValue()) {
            zzfavVar = this;
            zzf(arrayList, zzfavVar.zzf.zzd(zzfavVar.zza, lowerCase));
        } else {
            zzerb zzerbVar = this.zzf;
            for (Map.Entry entry : zzerbVar.zzc(this.zza, lowerCase).entrySet()) {
                String str2 = (String) entry.getKey();
                arrayList.add(zzh(str2, (List) entry.getValue(), zzg(str2), true, true));
            }
            zzfavVar = this;
            zzf(arrayList, zzerbVar.zzb());
        }
        return zzhav.zzp(arrayList).zza(new Callable() { // from class: com.google.android.gms.internal.ads.zzfap
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                int i = zzfav.zzb;
                JSONArray jSONArray = new JSONArray();
                for (ListenableFuture listenableFuture : arrayList) {
                    if (((JSONObject) listenableFuture.get()) != null) {
                        jSONArray.put(listenableFuture.get());
                    }
                }
                String str3 = str;
                Bundle bundle = bundleZzg;
                if (jSONArray.length() != 0) {
                    return new zzfaw(jSONArray.toString(), bundle, str3);
                }
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzfd)).booleanValue()) {
                    return new zzfaw(new JSONArray().toString(), bundle, str3);
                }
                return null;
            }
        }, zzfavVar.zzd);
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0025 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    final /* synthetic */ ListenableFuture zzd(String str, final List list, final Bundle bundle, boolean z, boolean z2) throws RemoteException {
        final zzbwg zzbwgVar;
        zzbwg zzbwgVarZzb;
        final zzcfb zzcfbVar = new zzcfb();
        if (z2) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcp)).booleanValue()) {
                try {
                    zzbwgVarZzb = this.zzj.zzb(str);
                } catch (RemoteException e) {
                    com.google.android.gms.ads.internal.util.zze.zzb("Couldn't create RTB adapter : ", e);
                    zzbwgVar = null;
                }
            } else {
                zzeqw zzeqwVar = this.zzi;
                zzeqwVar.zza(str);
                zzbwgVarZzb = zzeqwVar.zzb(str);
            }
            zzbwgVar = zzbwgVarZzb;
        } else {
            zzbwgVarZzb = this.zzj.zzb(str);
            zzbwgVar = zzbwgVarZzb;
        }
        if (zzbwgVar == null) {
            if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcf)).booleanValue()) {
                throw null;
            }
            zzere.zzd(str, zzcfbVar);
            return zzcfbVar;
        }
        final zzere zzereVar = new zzere(str, zzbwgVar, zzcfbVar, com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime());
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzck)).booleanValue()) {
            this.zze.schedule(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfau
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    zzereVar.zzc();
                }
            }, ((Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcd)).longValue(), TimeUnit.MILLISECONDS);
        }
        if (!z) {
            zzereVar.zzb();
            return zzcfbVar;
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcr)).booleanValue()) {
            this.zzd.submit(new Runnable() { // from class: com.google.android.gms.internal.ads.zzfas
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zze(zzbwgVar, bundle, list, zzereVar, zzcfbVar);
                }
            });
            return zzcfbVar;
        }
        zzi(zzbwgVar, bundle, list, zzereVar);
        return zzcfbVar;
    }

    final /* synthetic */ void zze(zzbwg zzbwgVar, Bundle bundle, List list, zzere zzereVar, zzcfb zzcfbVar) {
        try {
            zzi(zzbwgVar, bundle, list, zzereVar);
        } catch (RemoteException e) {
            zzcfbVar.zzd(e);
        }
    }
}
