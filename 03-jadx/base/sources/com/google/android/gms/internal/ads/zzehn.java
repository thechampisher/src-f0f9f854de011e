package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Binder;
import android.os.Bundle;
import android.os.RemoteException;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.common.util.concurrent.ListenableFuture;
import java.io.ByteArrayInputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Objects;
import java.util.concurrent.Callable;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzehn extends zzbzu {
    private final Context zza;
    private final zzhbf zzb;
    private final zzehv zzc;
    private final zzcqv zzd;
    private final ArrayDeque zze;
    private final zzfpm zzf;
    private final zzcaq zzg;

    public zzehn(Context context, zzhbf zzhbfVar, zzcaq zzcaqVar, zzcqv zzcqvVar, zzehv zzehvVar, ArrayDeque arrayDeque, zzehs zzehsVar, zzfpm zzfpmVar) {
        zzbhv.zza(context);
        this.zza = context;
        this.zzb = zzhbfVar;
        this.zzg = zzcaqVar;
        this.zzc = zzehvVar;
        this.zzd = zzcqvVar;
        this.zze = arrayDeque;
        this.zzf = zzfpmVar;
    }

    private static ListenableFuture zzm(final zzcai zzcaiVar, zzfop zzfopVar, final zzfcr zzfcrVar) {
        zzhad zzhadVar = new zzhad() { // from class: com.google.android.gms.internal.ads.zzehb
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return zzfcrVar.zzc().zza(com.google.android.gms.ads.internal.client.zzay.zza().zzo((Bundle) obj), zzcaiVar.zzm);
            }
        };
        return zzfopVar.zza(zzfoj.GMS_SIGNALS, zzhav.zza(zzcaiVar.zza)).zzc(zzhadVar).zzb(zzehc.zza).zzi();
    }

    private static ListenableFuture zzn(ListenableFuture listenableFuture, zzfop zzfopVar, zzbtn zzbtnVar, zzfpj zzfpjVar, zzfoz zzfozVar) {
        zzbtd zzbtdVarZza = zzbtnVar.zza("AFMA_getAdDictionary", zzbtk.zza, zzehh.zza);
        zzfpi.zzb(listenableFuture, zzfozVar);
        zzfnw zzfnwVarZzi = zzfopVar.zza(zzfoj.BUILD_URL, listenableFuture).zzc(zzbtdVarZza).zzi();
        zzfpi.zzf(zzfnwVarZzi, zzfpjVar, zzfozVar);
        return zzfnwVarZzi;
    }

    private final void zzo(ListenableFuture listenableFuture, zzbzz zzbzzVar, zzcai zzcaiVar) {
        zzhav.zzr(zzhav.zzj(listenableFuture, new zzhad(this) { // from class: com.google.android.gms.internal.ads.zzehf
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return zzhav.zza(zzfle.zza((InputStream) obj));
            }
        }, zzcew.zza), new zzegy(this, zzcaiVar, zzbzzVar), zzcew.zzh);
    }

    private final synchronized void zzp() {
        int iIntValue = ((Long) zzbkc.zzb.zze()).intValue();
        while (true) {
            ArrayDeque arrayDeque = this.zze;
            if (arrayDeque.size() >= iIntValue) {
                arrayDeque.removeFirst();
            }
        }
    }

    private final synchronized void zzq(zzehi zzehiVar) {
        zzp();
        this.zze.addLast(zzehiVar);
    }

    private final synchronized zzehi zzr(String str) {
        Iterator it = this.zze.iterator();
        while (it.hasNext()) {
            zzehi zzehiVar = (zzehi) it.next();
            if (zzehiVar.zzc.equals(str)) {
                it.remove();
                return zzehiVar;
            }
        }
        return null;
    }

    public final ListenableFuture zzb(final zzcai zzcaiVar, int i) {
        zzehi zzehiVarZzr;
        zzfnw zzfnwVarZzi;
        zzbte zzbteVarZzr = com.google.android.gms.ads.internal.zzt.zzr();
        Context context = this.zza;
        zzbtn zzbtnVarZza = zzbteVarZzr.zza(context, VersionInfoParcel.forPackage(), this.zzf);
        zzfcr zzfcrVarZzy = this.zzd.zzy(zzcaiVar, i);
        zzbtd zzbtdVarZza = zzbtnVarZza.zza("google.afma.response.normalize", zzehk.zzd, zzbtk.zzb);
        if (((Boolean) zzbkc.zza.zze()).booleanValue()) {
            zzehiVarZzr = zzr(zzcaiVar.zzh);
            if (zzehiVarZzr == null) {
                com.google.android.gms.ads.internal.util.zze.zza("Request contained a PoolKey but no matching parameters were found.");
            }
        } else {
            String str = zzcaiVar.zzj;
            zzehiVarZzr = null;
            if (str != null && !str.isEmpty()) {
                com.google.android.gms.ads.internal.util.zze.zza("Request contained a PoolKey but split request is disabled.");
            }
        }
        zzehi zzehiVar = zzehiVarZzr;
        zzfoz zzfozVarZzn = zzehiVar == null ? zzfoz.zzn(context, 9) : zzehiVar.zzd;
        zzfpj zzfpjVarZzf = zzfcrVarZzy.zzf();
        zzfpjVarZzf.zzb(zzcaiVar.zza.getStringArrayList("ad_types"));
        zzehu zzehuVar = new zzehu(zzcaiVar.zzg, zzfpjVarZzf, zzfozVarZzn);
        zzehr zzehrVar = new zzehr(context, zzcaiVar.zzb.afmaVersion, this.zzg, i, null);
        zzfop zzfopVarZze = zzfcrVarZzy.zze();
        zzfoz zzfozVarZzn2 = zzfoz.zzn(context, 11);
        if (zzehiVar == null) {
            final ListenableFuture listenableFutureZzm = zzm(zzcaiVar, zzfopVarZze, zzfcrVarZzy);
            final ListenableFuture listenableFutureZzn = zzn(listenableFutureZzm, zzfopVarZze, zzbtnVarZza, zzfpjVarZzf, zzfozVarZzn);
            zzfoz zzfozVarZzn3 = zzfoz.zzn(context, 10);
            final zzfnw zzfnwVarZzi2 = zzfopVarZze.zzb(zzfoj.HTTP, listenableFutureZzn, listenableFutureZzm).zza(new Callable() { // from class: com.google.android.gms.internal.ads.zzehg
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.concurrent.Callable
                public final /* synthetic */ Object call() {
                    Bundle bundle;
                    zzcak zzcakVar = (zzcak) listenableFutureZzn.get();
                    if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcN)).booleanValue() && (bundle = zzcaiVar.zzm) != null) {
                        bundle.putLong(zzdxz.GET_AD_DICTIONARY_SDKCORE_START.zza(), zzcakVar.zzj());
                        bundle.putLong(zzdxz.GET_AD_DICTIONARY_SDKCORE_END.zza(), zzcakVar.zzk());
                    }
                    return new zzeht((JSONObject) listenableFutureZzm.get(), zzcakVar);
                }
            }).zzb(zzehuVar).zzb(zzfpi.zzc(zzfozVarZzn3)).zzb(zzehrVar).zzi();
            zzfpi.zzd(zzfnwVarZzi2, zzfpjVarZzf, zzfozVarZzn3);
            zzfpi.zzb(zzfnwVarZzi2, zzfozVarZzn2);
            zzfnwVarZzi = zzfopVarZze.zzb(zzfoj.PRE_PROCESS, listenableFutureZzm, listenableFutureZzn, zzfnwVarZzi2).zza(new Callable() { // from class: com.google.android.gms.internal.ads.zzegz
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.concurrent.Callable
                public final /* synthetic */ Object call() {
                    Bundle bundle;
                    if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcN)).booleanValue() && (bundle = zzcaiVar.zzm) != null) {
                        bundle.putLong(zzdxz.HTTP_RESPONSE_READY.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
                    }
                    return new zzehk((zzehq) zzfnwVarZzi2.get(), (JSONObject) listenableFutureZzm.get(), (zzcak) listenableFutureZzn.get());
                }
            }).zzc(zzbtdVarZza).zzi();
        } else {
            zzeht zzehtVar = new zzeht(zzehiVar.zzb, zzehiVar.zza);
            zzfoz zzfozVarZzn4 = zzfoz.zzn(context, 10);
            final zzfnw zzfnwVarZzi3 = zzfopVarZze.zza(zzfoj.HTTP, zzhav.zza(zzehtVar)).zzb(zzehuVar).zzb(zzfpi.zzc(zzfozVarZzn4)).zzb(zzehrVar).zzi();
            zzfpi.zzd(zzfnwVarZzi3, zzfpjVarZzf, zzfozVarZzn4);
            final ListenableFuture listenableFutureZza = zzhav.zza(zzehiVar);
            zzfpi.zzb(zzfnwVarZzi3, zzfozVarZzn2);
            zzfnwVarZzi = zzfopVarZze.zzb(zzfoj.PRE_PROCESS, zzfnwVarZzi3, listenableFutureZza).zza(new Callable() { // from class: com.google.android.gms.internal.ads.zzeha
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.concurrent.Callable
                public final /* synthetic */ Object call() {
                    zzehq zzehqVar = (zzehq) zzfnwVarZzi3.get();
                    ListenableFuture listenableFuture = listenableFutureZza;
                    return new zzehk(zzehqVar, ((zzehi) listenableFuture.get()).zzb, ((zzehi) listenableFuture.get()).zza);
                }
            }).zzc(zzbtdVarZza).zzi();
        }
        zzfpi.zzd(zzfnwVarZzi, zzfpjVarZzf, zzfozVarZzn2);
        return zzfnwVarZzi;
    }

    public final ListenableFuture zzc(final zzcai zzcaiVar, int i) {
        if (!((Boolean) zzbkc.zza.zze()).booleanValue()) {
            return zzhav.zzc(new Exception("Split request is disabled."));
        }
        zzflz zzflzVar = zzcaiVar.zzi;
        if (zzflzVar == null) {
            return zzhav.zzc(new Exception("Pool configuration missing from request."));
        }
        if (zzflzVar.zzc == 0 || zzflzVar.zzd == 0) {
            return zzhav.zzc(new Exception("Caching is disabled."));
        }
        Context context = this.zza;
        zzbtn zzbtnVarZza = com.google.android.gms.ads.internal.zzt.zzr().zza(context, VersionInfoParcel.forPackage(), this.zzf);
        zzfcr zzfcrVarZzy = this.zzd.zzy(zzcaiVar, i);
        zzfop zzfopVarZze = zzfcrVarZzy.zze();
        final ListenableFuture listenableFutureZzm = zzm(zzcaiVar, zzfopVarZze, zzfcrVarZzy);
        zzfpj zzfpjVarZzf = zzfcrVarZzy.zzf();
        final zzfoz zzfozVarZzn = zzfoz.zzn(context, 9);
        final ListenableFuture listenableFutureZzn = zzn(listenableFutureZzm, zzfopVarZze, zzbtnVarZza, zzfpjVarZzf, zzfozVarZzn);
        return zzfopVarZze.zzb(zzfoj.GET_URL_AND_CACHE_KEY, listenableFutureZzm, listenableFutureZzn).zza(new Callable() { // from class: com.google.android.gms.internal.ads.zzehd
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzl(listenableFutureZzn, listenableFutureZzm, zzcaiVar, zzfozVarZzn);
            }
        }).zzi();
    }

    public final ListenableFuture zzd(String str) {
        if (!((Boolean) zzbkc.zza.zze()).booleanValue()) {
            return zzhav.zzc(new Exception("Split request is disabled."));
        }
        zzegx zzegxVar = new zzegx(this);
        if (zzr(str) != null) {
            return zzhav.zza(zzegxVar);
        }
        String.valueOf(str);
        return zzhav.zzc(new Exception("URL to be removed not found for cache key: ".concat(String.valueOf(str))));
    }

    @Override // com.google.android.gms.internal.ads.zzbzv
    public final void zze(zzcai zzcaiVar, zzbzz zzbzzVar) {
        Bundle bundle;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcN)).booleanValue() && (bundle = zzcaiVar.zzm) != null) {
            bundle.putLong(zzdxz.SERVICE_CONNECTED.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        ListenableFuture listenableFutureZzb = zzb(zzcaiVar, Binder.getCallingUid());
        zzo(listenableFutureZzb, zzbzzVar, zzcaiVar);
        if (((Boolean) zzbjv.zzi.zze()).booleanValue()) {
            final zzehv zzehvVar = this.zzc;
            Objects.requireNonNull(zzehvVar);
            listenableFutureZzb.addListener(new Runnable() { // from class: com.google.android.gms.internal.ads.zzehm
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    zzehvVar.zza();
                }
            }, this.zzb);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbzv
    public final void zzf(zzcai zzcaiVar, zzbzz zzbzzVar) {
        Bundle bundle;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcN)).booleanValue() && (bundle = zzcaiVar.zzm) != null) {
            bundle.putLong(zzdxz.SERVICE_CONNECTED.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        zzo(zzk(zzcaiVar, Binder.getCallingUid()), zzbzzVar, zzcaiVar);
    }

    @Override // com.google.android.gms.internal.ads.zzbzv
    public final void zzg(zzcai zzcaiVar, zzbzz zzbzzVar) {
        zzo(zzc(zzcaiVar, Binder.getCallingUid()), zzbzzVar, zzcaiVar);
    }

    @Override // com.google.android.gms.internal.ads.zzbzv
    public final void zzh(String str, zzbzz zzbzzVar) {
        zzo(zzd(str), zzbzzVar, null);
    }

    @Override // com.google.android.gms.internal.ads.zzbzv
    public final void zzi(String str) throws RemoteException {
        int callingUid = Binder.getCallingUid();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpy)).booleanValue()) {
            String str2 = (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpz);
            if (str2.isEmpty()) {
                return;
            }
            Iterable<String> iterableZzd = zzgsy.zza(zzgrx.zzc(AbstractJsonLexerKt.COMMA)).zzd(str2);
            com.google.android.gms.ads.internal.util.zze.zza("AdRequestServiceImpl: Preconnecting");
            for (String str3 : iterableZzd) {
                Context context = this.zza;
                zzehr zzehrVar = new zzehr(context, str, this.zzg, callingUid, "HEAD");
                HashMap map = new HashMap();
                map.put("User-Agent", com.google.android.gms.ads.internal.zzt.zzc().zze(context, str));
                zzehp zzehpVar = new zzehp(str3, 30000, map, new byte[0], "", false);
                try {
                    zzehq zzehqVarZzb = zzehrVar.zza(zzehpVar);
                    zzehq zzehqVar = zzehqVarZzb;
                    if (zzehqVarZzb.zza != 200) {
                        int i = zzehqVarZzb.zza;
                        StringBuilder sb = new StringBuilder(String.valueOf(i).length() + 32);
                        sb.append("Unexpected preconnect response: ");
                        sb.append(i);
                        throw new RemoteException(sb.toString());
                    }
                } catch (Exception e) {
                    throw new RemoteException(e.getMessage());
                }
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzbzv
    public final void zzj(zzbzr zzbzrVar, zzcaa zzcaaVar) {
        if (((Boolean) zzbkk.zza.zze()).booleanValue()) {
            this.zzd.zzF();
            String str = zzbzrVar.zza;
            zzhav.zzr(zzhav.zza(null), new zzegw(this, zzcaaVar, zzbzrVar), zzcew.zzh);
        } else {
            try {
                zzcaaVar.zze("", zzbzrVar);
            } catch (RemoteException e) {
                com.google.android.gms.ads.internal.util.zze.zzb("Service can't call client", e);
            }
        }
    }

    public final ListenableFuture zzk(final zzcai zzcaiVar, int i) {
        zzbte zzbteVarZzr = com.google.android.gms.ads.internal.zzt.zzr();
        Context context = this.zza;
        zzbtn zzbtnVarZza = zzbteVarZzr.zza(context, VersionInfoParcel.forPackage(), this.zzf);
        if (!((Boolean) zzbki.zza.zze()).booleanValue()) {
            return zzhav.zzc(new Exception("Signal collection disabled."));
        }
        zzfcr zzfcrVarZzy = this.zzd.zzy(zzcaiVar, i);
        final zzfbs zzfbsVarZzd = zzfcrVarZzy.zzd();
        zzbtd zzbtdVarZza = zzbtnVarZza.zza("google.afma.request.getSignals", zzbtk.zza, zzbtk.zzb);
        zzfoz zzfozVarZzn = zzfoz.zzn(context, 22);
        zzfop zzfopVarZze = zzfcrVarZzy.zze();
        zzfoj zzfojVar = zzfoj.GET_SIGNALS;
        Bundle bundle = zzcaiVar.zza;
        zzfnw zzfnwVarZzi = zzfopVarZze.zza(zzfojVar, zzhav.zza(bundle)).zzb(zzfpi.zzc(zzfozVarZzn)).zzc(new zzhad() { // from class: com.google.android.gms.internal.ads.zzehe
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) throws JSONException {
                return zzfbsVarZzd.zza(com.google.android.gms.ads.internal.client.zzay.zza().zzo((Bundle) obj), zzcaiVar.zzm);
            }
        }).zzj(zzfoj.JS_SIGNALS).zzc(zzbtdVarZza).zzi();
        zzfpj zzfpjVarZzf = zzfcrVarZzy.zzf();
        zzfpjVarZzf.zzb(bundle.getStringArrayList("ad_types"));
        zzfpjVarZzf.zzd(bundle.getBundle("extras"));
        zzfpi.zze(zzfnwVarZzi, zzfpjVarZzf, zzfozVarZzn);
        if (((Boolean) zzbjv.zzj.zze()).booleanValue()) {
            final zzehv zzehvVar = this.zzc;
            Objects.requireNonNull(zzehvVar);
            zzfnwVarZzi.addListener(new Runnable() { // from class: com.google.android.gms.internal.ads.zzehl
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    zzehvVar.zza();
                }
            }, this.zzb);
        }
        return zzfnwVarZzi;
    }

    /* JADX WARN: Multi-variable type inference failed */
    final /* synthetic */ InputStream zzl(ListenableFuture listenableFuture, ListenableFuture listenableFuture2, zzcai zzcaiVar, zzfoz zzfozVar) {
        String strZzi = ((zzcak) listenableFuture.get()).zzi();
        zzq(new zzehi((zzcak) listenableFuture.get(), (JSONObject) listenableFuture2.get(), zzcaiVar.zzh, strZzi, zzfozVar));
        return new ByteArrayInputStream(strZzi.getBytes(StandardCharsets.UTF_8));
    }
}
