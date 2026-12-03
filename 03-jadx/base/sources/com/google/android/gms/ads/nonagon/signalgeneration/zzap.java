package com.google.android.gms.ads.nonagon.signalgeneration;

import android.content.Context;
import android.graphics.Point;
import android.net.Uri;
import android.os.Bundle;
import android.os.RemoteException;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.View;
import android.webkit.WebView;
import androidx.browser.customtabs.CustomTabsCallback;
import androidx.browser.customtabs.CustomTabsClient;
import com.google.android.gms.ads.AdFormat;
import com.google.android.gms.ads.AdSize;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.android.gms.ads.internal.util.zzbs;
import com.google.android.gms.dynamic.IObjectWrapper;
import com.google.android.gms.dynamic.ObjectWrapper;
import com.google.android.gms.internal.ads.zzazz;
import com.google.android.gms.internal.ads.zzbaa;
import com.google.android.gms.internal.ads.zzbhm;
import com.google.android.gms.internal.ads.zzbhv;
import com.google.android.gms.internal.ads.zzbja;
import com.google.android.gms.internal.ads.zzbjo;
import com.google.android.gms.internal.ads.zzbka;
import com.google.android.gms.internal.ads.zzbyv;
import com.google.android.gms.internal.ads.zzbyy;
import com.google.android.gms.internal.ads.zzcdo;
import com.google.android.gms.internal.ads.zzcdq;
import com.google.android.gms.internal.ads.zzcdv;
import com.google.android.gms.internal.ads.zzcew;
import com.google.android.gms.internal.ads.zzcmo;
import com.google.android.gms.internal.ads.zzdbf;
import com.google.android.gms.internal.ads.zzdhv;
import com.google.android.gms.internal.ads.zzduc;
import com.google.android.gms.internal.ads.zzdxz;
import com.google.android.gms.internal.ads.zzdyv;
import com.google.android.gms.internal.ads.zzfkc;
import com.google.android.gms.internal.ads.zzfkh;
import com.google.android.gms.internal.ads.zzflc;
import com.google.android.gms.internal.ads.zzfoz;
import com.google.android.gms.internal.ads.zzfpj;
import com.google.android.gms.internal.ads.zzfpm;
import com.google.android.gms.internal.ads.zzfrf;
import com.google.android.gms.internal.ads.zzgsa;
import com.google.android.gms.internal.ads.zzgta;
import com.google.android.gms.internal.ads.zzhac;
import com.google.android.gms.internal.ads.zzhad;
import com.google.android.gms.internal.ads.zzhan;
import com.google.android.gms.internal.ads.zzhav;
import com.google.android.gms.internal.ads.zzhbf;
import com.google.common.util.concurrent.ListenableFuture;
import com.google.mlkit.nl.translate.TranslateLanguage;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzap extends zzcdq {
    protected static final List zza = new ArrayList(Arrays.asList("/aclk", "/pcs/click", "/dbm/clk"));
    protected static final List zzb = new ArrayList(Arrays.asList(".doubleclick.net", ".googleadservices.com"));
    protected static final List zzc = new ArrayList(Arrays.asList("/pagead/adview", "/pcs/view", "/pagead/conversion", "/dbm/ad"));
    protected static final List zzd = new ArrayList(Arrays.asList(".doubleclick.net", ".googleadservices.com", ".googlesyndication.com"));
    public static final /* synthetic */ int zze = 0;
    private final List zzB;
    private final List zzC;
    private final List zzD;
    private final List zzE;
    private final zzbja zzI;
    private final zzj zzJ;
    private final zza zzK;
    private final zzcmo zzf;
    private Context zzg;
    private final zzazz zzh;
    private final zzfkh zzi;
    private final zzflc zzj;
    private final zzhbf zzk;
    private final ScheduledExecutorService zzl;
    private zzbyy zzm;
    private final zzdyv zzp;
    private final zzfrf zzq;
    private final VersionInfoParcel zzy;
    private String zzz;
    private Point zzn = new Point();
    private Point zzo = new Point();
    private final AtomicInteger zzx = new AtomicInteger(0);
    private final AtomicBoolean zzF = new AtomicBoolean(false);
    private final AtomicBoolean zzG = new AtomicBoolean(false);
    private final AtomicInteger zzH = new AtomicInteger(0);
    private final boolean zzr = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzik)).booleanValue();
    private final boolean zzs = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzij)).booleanValue();
    private final boolean zzt = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzim)).booleanValue();
    private final boolean zzu = ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzio)).booleanValue();
    private final String zzv = (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzin);
    private final String zzw = (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzip);
    private final String zzA = (String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziq);

    zzap(zzcmo zzcmoVar, Context context, zzazz zzazzVar, zzflc zzflcVar, zzhbf zzhbfVar, ScheduledExecutorService scheduledExecutorService, zzdyv zzdyvVar, zzfrf zzfrfVar, VersionInfoParcel versionInfoParcel, zzbja zzbjaVar, zzfkh zzfkhVar, zzj zzjVar, zza zzaVar) {
        List listZzaa;
        this.zzf = zzcmoVar;
        this.zzg = context;
        this.zzh = zzazzVar;
        this.zzi = zzfkhVar;
        this.zzj = zzflcVar;
        this.zzk = zzhbfVar;
        this.zzl = scheduledExecutorService;
        this.zzp = zzdyvVar;
        this.zzq = zzfrfVar;
        this.zzy = versionInfoParcel;
        this.zzI = zzbjaVar;
        this.zzJ = zzjVar;
        this.zzK = zzaVar;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzir)).booleanValue()) {
            this.zzB = zzaa((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzis));
            this.zzC = zzaa((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzit));
            this.zzD = zzaa((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziu));
            listZzaa = zzaa((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziv));
        } else {
            this.zzB = zza;
            this.zzC = zzb;
            this.zzD = zzc;
            listZzaa = zzd;
        }
        this.zzE = listZzaa;
    }

    static final /* synthetic */ Uri zzQ(Uri uri, String str) {
        return !TextUtils.isEmpty(str) ? zzZ(uri, "nas", str) : uri;
    }

    private final void zzR(final List list, final IObjectWrapper iObjectWrapper, zzbyv zzbyvVar, boolean z) {
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziA)).booleanValue()) {
            try {
                zzbyvVar.zzf("The updating URL feature is not enabled.");
                return;
            } catch (RemoteException e) {
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzg("", e);
                return;
            }
        }
        zzhbf zzhbfVar = this.zzk;
        ListenableFuture listenableFutureSubmit = zzhbfVar.submit(new Callable() { // from class: com.google.android.gms.ads.nonagon.signalgeneration.zzad
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzo(list, iObjectWrapper);
            }
        });
        if (zzY()) {
            listenableFutureSubmit = zzhav.zzj(listenableFutureSubmit, new zzhad() { // from class: com.google.android.gms.ads.nonagon.signalgeneration.zzaf
                @Override // com.google.android.gms.internal.ads.zzhad
                public final /* synthetic */ ListenableFuture zza(Object obj) {
                    return this.zza.zzp((ArrayList) obj);
                }
            }, zzhbfVar);
        } else {
            int i2 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzh("Asset view map is empty.");
        }
        zzhav.zzr(listenableFutureSubmit, new zzz(this, zzbyvVar, z), this.zzf.zzb());
    }

    private final void zzS(List list, final IObjectWrapper iObjectWrapper, zzbyv zzbyvVar, boolean z) {
        ListenableFuture listenableFutureSubmit;
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziA)).booleanValue()) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("The updating URL feature is not enabled.");
            try {
                zzbyvVar.zzf("The updating URL feature is not enabled.");
                return;
            } catch (RemoteException e) {
                com.google.android.gms.ads.internal.util.client.zzo.zzg("", e);
                return;
            }
        }
        Iterator it = list.iterator();
        int i2 = 0;
        while (it.hasNext()) {
            if (zzd((Uri) it.next())) {
                i2++;
            }
        }
        if (i2 > 1) {
            String strValueOf = String.valueOf(list);
            String.valueOf(strValueOf);
            String strValueOf2 = String.valueOf(strValueOf);
            int i3 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Multiple google urls found: ".concat(strValueOf2));
        }
        ArrayList arrayList = new ArrayList();
        Iterator it2 = list.iterator();
        while (it2.hasNext()) {
            final Uri uri = (Uri) it2.next();
            if (zzd(uri)) {
                zzhbf zzhbfVar = this.zzk;
                listenableFutureSubmit = zzhbfVar.submit(new Callable() { // from class: com.google.android.gms.ads.nonagon.signalgeneration.zzag
                    @Override // java.util.concurrent.Callable
                    public final /* synthetic */ Object call() {
                        return this.zza.zzq(uri, iObjectWrapper);
                    }
                });
                if (zzY()) {
                    listenableFutureSubmit = zzhav.zzj(listenableFutureSubmit, new zzhad() { // from class: com.google.android.gms.ads.nonagon.signalgeneration.zzah
                        @Override // com.google.android.gms.internal.ads.zzhad
                        public final /* synthetic */ ListenableFuture zza(Object obj) {
                            return this.zza.zzr((Uri) obj);
                        }
                    }, zzhbfVar);
                } else {
                    int i4 = com.google.android.gms.ads.internal.util.zze.zza;
                    com.google.android.gms.ads.internal.util.client.zzo.zzh("Asset view map is empty.");
                }
            } else {
                String strValueOf3 = String.valueOf(uri);
                String.valueOf(strValueOf3);
                String strValueOf4 = String.valueOf(strValueOf3);
                int i5 = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzi("Not a Google URL: ".concat(strValueOf4));
                listenableFutureSubmit = zzhav.zza(uri);
            }
            arrayList.add(listenableFutureSubmit);
        }
        zzhav.zzr(zzhav.zzm(arrayList), new zzaa(this, zzbyvVar, z), this.zzf.zzb());
    }

    private final void zzT() {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkV)).booleanValue()) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkY)).booleanValue()) {
                return;
            }
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzlc)).booleanValue() && this.zzF.getAndSet(true)) {
                return;
            }
            zzx();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzU, reason: merged with bridge method [inline-methods] */
    public final void zzx() {
        zzap zzapVar;
        ListenableFuture listenableFutureZzc;
        if (((Boolean) zzbka.zze.zze()).booleanValue()) {
            this.zzJ.zza();
            return;
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmw)).booleanValue()) {
            listenableFutureZzc = zzhav.zzf(new zzhac() { // from class: com.google.android.gms.ads.nonagon.signalgeneration.zzai
                @Override // com.google.android.gms.internal.ads.zzhac
                public final /* synthetic */ ListenableFuture zza() {
                    return this.zza.zzs();
                }
            }, zzcew.zza);
            zzapVar = this;
        } else {
            try {
                zzapVar = this;
                try {
                    listenableFutureZzc = zzapVar.zzW(this.zzg, null, AdFormat.BANNER.name(), null, null, new Bundle()).zza();
                } catch (NullPointerException e) {
                    e = e;
                    listenableFutureZzc = zzhav.zzc(e);
                }
            } catch (NullPointerException e2) {
                e = e2;
                zzapVar = this;
            }
        }
        zzhav.zzr(listenableFutureZzc, new zzab(this), zzapVar.zzf.zzb());
    }

    private static boolean zzV(Uri uri, List list, List list2) {
        String host = uri.getHost();
        String path = uri.getPath();
        if (host != null && path != null) {
            Iterator it = list.iterator();
            while (it.hasNext()) {
                if (path.contains((String) it.next())) {
                    Iterator it2 = list2.iterator();
                    while (it2.hasNext()) {
                        if (host.endsWith((String) it2.next())) {
                            return true;
                        }
                    }
                }
            }
        }
        return false;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:27:0x0070  */
    /* JADX WARN: Code duplicated, block: B:34:0x008f  */
    private final zzx zzW(Context context, String str, String str2, com.google.android.gms.ads.internal.client.zzr zzrVar, com.google.android.gms.ads.internal.client.zzm zzmVar, Bundle bundle) {
        zzfkc zzfkcVar = new zzfkc();
        if ("REWARDED".equals(str2)) {
            zzfkcVar.zzj().zza(2);
        } else if ("REWARDED_INTERSTITIAL".equals(str2)) {
            zzfkcVar.zzj().zza(3);
        }
        zzw zzwVarZzr = this.zzf.zzr();
        zzdbf zzdbfVar = new zzdbf();
        zzdbfVar.zza(context);
        if (str == null) {
            str = "adUnitId";
        }
        zzfkcVar.zzg(str);
        if (zzmVar == null) {
            zzmVar = new com.google.android.gms.ads.internal.client.zzn().zza();
        }
        zzfkcVar.zza(zzmVar);
        if (zzrVar == null) {
            switch (str2) {
                case "NATIVE":
                    zzrVar = com.google.android.gms.ads.internal.client.zzr.zzb();
                    break;
                case "APP_OPEN_AD":
                    zzrVar = com.google.android.gms.ads.internal.client.zzr.zzd();
                    break;
                case "REWARDED":
                case "REWARDED_INTERSTITIAL":
                    zzrVar = com.google.android.gms.ads.internal.client.zzr.zzc();
                    break;
                case "BANNER":
                    zzrVar = new com.google.android.gms.ads.internal.client.zzr(context, AdSize.BANNER);
                    break;
                default:
                    zzrVar = new com.google.android.gms.ads.internal.client.zzr();
                    break;
            }
        }
        zzfkcVar.zzc(zzrVar);
        zzfkcVar.zzu(true);
        zzfkcVar.zzv(bundle);
        zzdbfVar.zzb(zzfkcVar.zzA());
        zzwVarZzr.zzc(zzdbfVar.zze());
        zzas zzasVar = new zzas();
        zzasVar.zza(str2);
        zzwVarZzr.zzb(new zzat(zzasVar, null));
        new zzdhv();
        return zzwVarZzr.zza();
    }

    private final ListenableFuture zzX(final String str) {
        final zzduc[] zzducVarArr = new zzduc[1];
        ListenableFuture listenableFutureZzb = this.zzj.zzb();
        zzhad zzhadVar = new zzhad() { // from class: com.google.android.gms.ads.nonagon.signalgeneration.zzan
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzu(zzducVarArr, str, (zzduc) obj);
            }
        };
        zzhbf zzhbfVar = this.zzk;
        ListenableFuture listenableFutureZzj = zzhav.zzj(listenableFutureZzb, zzhadVar, zzhbfVar);
        listenableFutureZzj.addListener(new Runnable() { // from class: com.google.android.gms.ads.nonagon.signalgeneration.zzae
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzv(zzducVarArr);
            }
        }, zzhbfVar);
        return (zzhan) zzhav.zzg((zzhan) zzhav.zzk((zzhan) zzhav.zzi(zzhan.zzw(listenableFutureZzj), ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziB)).intValue(), TimeUnit.MILLISECONDS, this.zzl), zzal.zza, zzhbfVar), Exception.class, zzam.zza, zzhbfVar);
    }

    private final boolean zzY() {
        Map map;
        zzbyy zzbyyVar = this.zzm;
        return (zzbyyVar == null || (map = zzbyyVar.zzb) == null || map.isEmpty()) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Uri zzZ(Uri uri, String str, String str2) {
        String string = uri.toString();
        int iIndexOf = string.indexOf("&adurl=");
        if (iIndexOf == -1) {
            iIndexOf = string.indexOf("?adurl=");
        }
        if (iIndexOf == -1) {
            return uri.buildUpon().appendQueryParameter(str, str2).build();
        }
        int i = iIndexOf + 1;
        return Uri.parse(string.substring(0, i) + str + "=" + str2 + "&" + string.substring(i));
    }

    private static final List zzaa(String str) {
        String[] strArrSplit = TextUtils.split(str, ",");
        ArrayList arrayList = new ArrayList();
        for (String str2 : strArrSplit) {
            if (!zzgta.zzc(str2)) {
                arrayList.add(str2);
            }
        }
        return arrayList;
    }

    static /* synthetic */ zzfpj zzy(ListenableFuture listenableFuture, zzcdv zzcdvVar) {
        if (!zzfpm.zza() || !((Boolean) zzbjo.zze.zze()).booleanValue()) {
            return null;
        }
        try {
            zzfpj zzfpjVarZzb = ((zzx) zzhav.zzs(listenableFuture)).zzb();
            zzfpjVarZzb.zzb(new ArrayList(Collections.singletonList(zzcdvVar.zzb)));
            com.google.android.gms.ads.internal.client.zzm zzmVar = zzcdvVar.zzd;
            zzfpjVarZzb.zzc(zzmVar == null ? "" : zzmVar.zzp);
            zzfpjVarZzb.zzd(zzmVar.zzm);
            return zzfpjVarZzb;
        } catch (ExecutionException e) {
            com.google.android.gms.ads.internal.zzt.zzh().zzg(e, "SignalGeneratorImpl.getConfiguredCriticalUserJourney");
            return null;
        }
    }

    final /* synthetic */ zzdyv zzA() {
        return this.zzp;
    }

    final /* synthetic */ zzfrf zzB() {
        return this.zzq;
    }

    final /* synthetic */ boolean zzC() {
        return this.zzr;
    }

    final /* synthetic */ boolean zzD() {
        return this.zzs;
    }

    final /* synthetic */ boolean zzE() {
        return this.zzt;
    }

    final /* synthetic */ boolean zzF() {
        return this.zzu;
    }

    final /* synthetic */ String zzG() {
        return this.zzv;
    }

    final /* synthetic */ String zzH() {
        return this.zzw;
    }

    final /* synthetic */ AtomicInteger zzI() {
        return this.zzx;
    }

    final /* synthetic */ VersionInfoParcel zzJ() {
        return this.zzy;
    }

    final /* synthetic */ String zzK() {
        return this.zzz;
    }

    final /* synthetic */ void zzL(String str) {
        this.zzz = str;
    }

    final /* synthetic */ String zzM() {
        return this.zzA;
    }

    final /* synthetic */ AtomicBoolean zzN() {
        return this.zzG;
    }

    final /* synthetic */ AtomicInteger zzO() {
        return this.zzH;
    }

    final boolean zzc(Uri uri) {
        return zzV(uri, this.zzD, this.zzE);
    }

    final boolean zzd(Uri uri) {
        return zzV(uri, this.zzB, this.zzC);
    }

    /* JADX WARN: Code duplicated, block: B:16:0x00b5  */
    /* JADX WARN: Code duplicated, block: B:18:0x00c7  */
    /* JADX WARN: Code duplicated, block: B:23:0x00df  */
    @Override // com.google.android.gms.internal.ads.zzcdr
    public final void zze(IObjectWrapper iObjectWrapper, final zzcdv zzcdvVar, zzcdo zzcdoVar) {
        ListenableFuture listenableFutureZza;
        ListenableFuture listenableFutureZzc;
        ListenableFuture listenableFutureZzc2;
        final Bundle bundle = new Bundle();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcN)).booleanValue()) {
            bundle.putLong(zzdxz.PUBLIC_API_CALL.zza(), zzcdvVar.zzd.zzz);
            bundle.putLong(zzdxz.DYNAMITE_ENTER.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        this.zzg = (Context) ObjectWrapper.unwrap(iObjectWrapper);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdi)).booleanValue()) {
            com.google.android.gms.ads.internal.client.zzay.zzc();
        }
        zzfoz zzfozVarZzn = zzfoz.zzn(this.zzg, 22);
        zzfozVarZzn.zza();
        if ("UNKNOWN".equals(zzcdvVar.zzb)) {
            List arrayList = new ArrayList();
            zzbhm zzbhmVar = zzbhv.zziz;
            if (!((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).isEmpty()) {
                arrayList = Arrays.asList(((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).split(","));
            }
            if (arrayList.contains(zzv.zzc(zzcdvVar.zzd))) {
                listenableFutureZzc2 = zzhav.zzc(new IllegalArgumentException("Unknown format is no longer supported."));
                listenableFutureZzc = zzhav.zzc(new IllegalArgumentException("Unknown format is no longer supported."));
            } else {
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmw)).booleanValue()) {
                    zzhbf zzhbfVar = zzcew.zza;
                    listenableFutureZza = zzhbfVar.submit(new Callable() { // from class: com.google.android.gms.ads.nonagon.signalgeneration.zzao
                        @Override // java.util.concurrent.Callable
                        public final /* synthetic */ Object call() {
                            return this.zza.zzn(zzcdvVar, bundle);
                        }
                    });
                    try {
                        listenableFutureZzc = zzhav.zzj(listenableFutureZza, zzac.zza, zzhbfVar);
                    } catch (NullPointerException e) {
                        listenableFutureZzc = zzhav.zzc(e);
                    }
                } else {
                    zzx zzxVarZzW = zzW(this.zzg, zzcdvVar.zza, zzcdvVar.zzb, zzcdvVar.zzc, zzcdvVar.zzd, bundle);
                    listenableFutureZza = zzhav.zza(zzxVarZzW);
                    try {
                        listenableFutureZzc = zzxVarZzW.zza();
                    } catch (NullPointerException e2) {
                        listenableFutureZzc = zzhav.zzc(e2);
                    }
                }
                listenableFutureZzc2 = listenableFutureZza;
            }
        } else {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmw)).booleanValue()) {
                zzhbf zzhbfVar2 = zzcew.zza;
                listenableFutureZza = zzhbfVar2.submit(new Callable() { // from class: com.google.android.gms.ads.nonagon.signalgeneration.zzao
                    @Override // java.util.concurrent.Callable
                    public final /* synthetic */ Object call() {
                        return this.zza.zzn(zzcdvVar, bundle);
                    }
                });
                listenableFutureZzc = zzhav.zzj(listenableFutureZza, zzac.zza, zzhbfVar2);
            } else {
                zzx zzxVarZzW2 = zzW(this.zzg, zzcdvVar.zza, zzcdvVar.zzb, zzcdvVar.zzc, zzcdvVar.zzd, bundle);
                listenableFutureZza = zzhav.zza(zzxVarZzW2);
                listenableFutureZzc = zzxVarZzW2.zza();
            }
            listenableFutureZzc2 = listenableFutureZza;
        }
        zzhav.zzr(listenableFutureZzc, new zzy(this, listenableFutureZzc2, zzcdvVar, zzcdoVar, zzfozVarZzn), this.zzf.zzb());
    }

    @Override // com.google.android.gms.internal.ads.zzcdr
    public final void zzf(IObjectWrapper iObjectWrapper) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zziA)).booleanValue()) {
            MotionEvent motionEvent = (MotionEvent) ObjectWrapper.unwrap(iObjectWrapper);
            zzbyy zzbyyVar = this.zzm;
            this.zzn = zzbs.zzh(motionEvent, zzbyyVar == null ? null : zzbyyVar.zza);
            if (motionEvent.getAction() == 0) {
                this.zzo = this.zzn;
            }
            MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
            motionEventObtain.setLocation(this.zzn.x, this.zzn.y);
            this.zzh.zzc(motionEventObtain);
            motionEventObtain.recycle();
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcdr
    public final void zzg(List list, IObjectWrapper iObjectWrapper, zzbyv zzbyvVar) {
        zzR(list, iObjectWrapper, zzbyvVar, false);
    }

    @Override // com.google.android.gms.internal.ads.zzcdr
    public final void zzh(List list, IObjectWrapper iObjectWrapper, zzbyv zzbyvVar) {
        zzS(list, iObjectWrapper, zzbyvVar, false);
    }

    @Override // com.google.android.gms.internal.ads.zzcdr
    public final void zzi(zzbyy zzbyyVar) {
        this.zzm = zzbyyVar;
        this.zzj.zza(1);
    }

    @Override // com.google.android.gms.internal.ads.zzcdr
    public final void zzj(IObjectWrapper iObjectWrapper) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzkU)).booleanValue()) {
            zzbhm zzbhmVar = zzbhv.zziy;
            if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
                zzT();
            }
            WebView webView = (WebView) ObjectWrapper.unwrap(iObjectWrapper);
            if (webView == null) {
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzf("The webView cannot be null.");
                return;
            }
            zza zzaVar = this.zzK;
            final zze zzeVar = new zze(webView, zzaVar, zzcew.zzf);
            webView.addJavascriptInterface(new TaggingLibraryJsInterface(webView, this.zzh, this.zzp, this.zzq, this.zzi, this.zzJ, zzaVar, zzeVar), "gmaSdk");
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzle)).booleanValue()) {
                com.google.android.gms.ads.internal.zzt.zzh().zzm();
            }
            if (((Boolean) zzbka.zzc.zze()).booleanValue()) {
                zzaVar.zza(webView);
                if (((Boolean) zzbka.zzd.zze()).booleanValue()) {
                    zzcew.zzd.scheduleWithFixedDelay(new Runnable() { // from class: com.google.android.gms.ads.nonagon.signalgeneration.zzd
                        @Override // java.lang.Runnable
                        public final /* synthetic */ void run() {
                            zzeVar.zza();
                        }
                    }, 0L, ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzlf)).intValue(), TimeUnit.MILLISECONDS);
                }
            }
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
                zzT();
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcdr
    public final void zzk(List list, IObjectWrapper iObjectWrapper, zzbyv zzbyvVar) {
        zzR(list, iObjectWrapper, zzbyvVar, true);
    }

    @Override // com.google.android.gms.internal.ads.zzcdr
    public final void zzl(List list, IObjectWrapper iObjectWrapper, zzbyv zzbyvVar) {
        zzS(list, iObjectWrapper, zzbyvVar, true);
    }

    @Override // com.google.android.gms.internal.ads.zzcdr
    public final IObjectWrapper zzm(IObjectWrapper iObjectWrapper, IObjectWrapper iObjectWrapper2, String str, IObjectWrapper iObjectWrapper3) {
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzli)).booleanValue()) {
            return ObjectWrapper.wrap(null);
        }
        Context context = (Context) ObjectWrapper.unwrap(iObjectWrapper);
        CustomTabsClient customTabsClient = (CustomTabsClient) ObjectWrapper.unwrap(iObjectWrapper2);
        CustomTabsCallback customTabsCallback = (CustomTabsCallback) ObjectWrapper.unwrap(iObjectWrapper3);
        zzbja zzbjaVar = this.zzI;
        zzbjaVar.zza(context, customTabsClient, str, customTabsCallback);
        if (((Boolean) zzbka.zze.zze()).booleanValue()) {
            this.zzJ.zza();
        }
        if (((Boolean) zzbka.zzc.zze()).booleanValue()) {
            this.zzK.zza(null);
        }
        return ObjectWrapper.wrap(zzbjaVar.zzb());
    }

    final /* synthetic */ zzx zzn(zzcdv zzcdvVar, Bundle bundle) {
        return zzW(this.zzg, zzcdvVar.zza, zzcdvVar.zzb, zzcdvVar.zzc, zzcdvVar.zzd, bundle);
    }

    final /* synthetic */ ArrayList zzo(List list, IObjectWrapper iObjectWrapper) throws Exception {
        zzazz zzazzVar = this.zzh;
        String strZzj = zzazzVar.zzb() != null ? zzazzVar.zzb().zzj(this.zzg, (View) ObjectWrapper.unwrap(iObjectWrapper), null) : "";
        if (TextUtils.isEmpty(strZzj)) {
            throw new Exception("Failed to get view signals.");
        }
        ArrayList arrayList = new ArrayList();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            Uri uri = (Uri) it.next();
            if (zzc(uri)) {
                arrayList.add(zzZ(uri, TranslateLanguage.MALAY, strZzj));
            } else {
                String strValueOf = String.valueOf(uri);
                String.valueOf(strValueOf);
                String strValueOf2 = String.valueOf(strValueOf);
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzi("Not a Google URL: ".concat(strValueOf2));
                arrayList.add(uri);
            }
        }
        if (arrayList.isEmpty()) {
            throw new Exception("Empty impression URLs result.");
        }
        return arrayList;
    }

    final /* synthetic */ ListenableFuture zzp(final ArrayList arrayList) {
        return zzhav.zzk(zzX("google.afma.nativeAds.getPublisherCustomRenderedImpressionSignals"), new zzgsa() { // from class: com.google.android.gms.ads.nonagon.signalgeneration.zzaj
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                return this.zza.zzt(arrayList, (String) obj);
            }
        }, this.zzk);
    }

    final /* synthetic */ Uri zzq(Uri uri, IObjectWrapper iObjectWrapper) throws Exception {
        zzfkh zzfkhVar;
        try {
            uri = (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zznu)).booleanValue() || (zzfkhVar = this.zzi) == null) ? this.zzh.zzd(uri, this.zzg, (View) ObjectWrapper.unwrap(iObjectWrapper), null) : zzfkhVar.zza(uri, this.zzg, (View) ObjectWrapper.unwrap(iObjectWrapper), null);
        } catch (zzbaa e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzj("", e);
        }
        if (uri.getQueryParameter(TranslateLanguage.MALAY) != null) {
            return uri;
        }
        throw new Exception("Failed to append spam signals to click url.");
    }

    final /* synthetic */ ListenableFuture zzr(final Uri uri) {
        return zzhav.zzk(zzX("google.afma.nativeAds.getPublisherCustomRenderedClickSignals"), new zzgsa(this) { // from class: com.google.android.gms.ads.nonagon.signalgeneration.zzak
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj) {
                return zzap.zzQ(uri, (String) obj);
            }
        }, this.zzk);
    }

    final /* synthetic */ ListenableFuture zzs() {
        try {
            return zzW(this.zzg, null, AdFormat.BANNER.name(), null, null, new Bundle()).zza();
        } catch (NullPointerException e) {
            return zzhav.zzc(e);
        }
    }

    final /* synthetic */ ArrayList zzt(List list, String str) {
        ArrayList arrayList = new ArrayList();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            Uri uri = (Uri) it.next();
            if (!zzc(uri) || TextUtils.isEmpty(str)) {
                arrayList.add(uri);
            } else {
                arrayList.add(zzZ(uri, "nas", str));
            }
        }
        return arrayList;
    }

    final /* synthetic */ ListenableFuture zzu(zzduc[] zzducVarArr, String str, zzduc zzducVar) throws JSONException {
        zzducVarArr[0] = zzducVar;
        Context context = this.zzg;
        zzbyy zzbyyVar = this.zzm;
        Map map = zzbyyVar.zzb;
        JSONObject jSONObjectZze = zzbs.zze(context, map, map, zzbyyVar.zza, null);
        JSONObject jSONObjectZzb = zzbs.zzb(this.zzg, this.zzm.zza);
        JSONObject jSONObjectZzc = zzbs.zzc(this.zzm.zza);
        JSONObject jSONObjectZzd = zzbs.zzd(this.zzg, this.zzm.zza);
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("asset_view_signal", jSONObjectZze);
        jSONObject.put("ad_view_signal", jSONObjectZzb);
        jSONObject.put("scroll_view_signal", jSONObjectZzc);
        jSONObject.put("lock_screen_signal", jSONObjectZzd);
        if ("google.afma.nativeAds.getPublisherCustomRenderedClickSignals".equals(str)) {
            jSONObject.put("click_signal", zzbs.zzf(null, this.zzg, this.zzo, this.zzn));
        }
        return zzducVar.zzc(str, jSONObject);
    }

    final /* synthetic */ void zzv(zzduc[] zzducVarArr) {
        zzduc zzducVar = zzducVarArr[0];
        if (zzducVar != null) {
            this.zzj.zzc(zzhav.zza(zzducVar));
        }
    }

    final /* synthetic */ void zzw(List list) {
        Iterator it = list.iterator();
        while (it.hasNext()) {
            if (zzd((Uri) it.next())) {
                this.zzx.getAndIncrement();
                return;
            }
        }
    }

    final /* synthetic */ Context zzz() {
        return this.zzg;
    }
}
