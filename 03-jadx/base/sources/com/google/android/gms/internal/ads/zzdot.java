package com.google.android.gms.internal.ads;

import android.content.Context;
import android.graphics.Point;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.RemoteException;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.View;
import android.widget.ImageView;
import androidx.collection.ArrayMap;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.android.gms.dynamic.IObjectWrapper;
import com.google.android.gms.dynamic.ObjectWrapper;
import com.google.common.util.concurrent.ListenableFuture;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.concurrent.Executor;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdot extends zzcwy {
    public static final zzgvm zzc = zzgvm.zzn("3010", "3008", "1005", "1009", "2011", "2007");
    private final List zzA;
    private final Executor zzd;
    private final zzdoy zze;
    private final zzdpg zzf;
    private final zzdpx zzg;
    private final zzdpd zzh;
    private final zzdpi zzi;
    private final zzilo zzj;
    private final zzilo zzk;
    private final zzilo zzl;
    private final zzilo zzm;
    private final zzilo zzn;
    private zzdqv zzo;
    private boolean zzp;
    private boolean zzq;
    private boolean zzr;
    private boolean zzs;
    private final zzcdb zzt;
    private final zzazz zzu;
    private final VersionInfoParcel zzv;
    private final Context zzw;
    private final zzdov zzx;
    private final zzesk zzy;
    private final Map zzz;

    public zzdot(zzcwx zzcwxVar, Executor executor, zzdoy zzdoyVar, zzdpg zzdpgVar, zzdpx zzdpxVar, zzdpd zzdpdVar, zzdpi zzdpiVar, zzilo zziloVar, zzilo zziloVar2, zzilo zziloVar3, zzilo zziloVar4, zzilo zziloVar5, zzcdb zzcdbVar, zzazz zzazzVar, VersionInfoParcel versionInfoParcel, Context context, zzdov zzdovVar, zzesk zzeskVar, zzbdy zzbdyVar) {
        super(zzcwxVar);
        this.zzd = executor;
        this.zze = zzdoyVar;
        this.zzf = zzdpgVar;
        this.zzg = zzdpxVar;
        this.zzh = zzdpdVar;
        this.zzi = zzdpiVar;
        this.zzj = zziloVar;
        this.zzk = zziloVar2;
        this.zzl = zziloVar3;
        this.zzm = zziloVar4;
        this.zzn = zziloVar5;
        this.zzt = zzcdbVar;
        this.zzu = zzazzVar;
        this.zzv = versionInfoParcel;
        this.zzw = context;
        this.zzx = zzdovVar;
        this.zzy = zzeskVar;
        this.zzz = new HashMap();
        this.zzA = new ArrayList();
    }

    public static boolean zzI(View view) {
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzlX)).booleanValue()) {
            return view.isShown() && view.getGlobalVisibleRect(new Rect(), new Point());
        }
        com.google.android.gms.ads.internal.zzt.zzc();
        long jZzy = com.google.android.gms.ads.internal.util.zzs.zzy(view);
        if (view.isShown() && view.getGlobalVisibleRect(new Rect(), new Point())) {
            if (jZzy >= ((Integer) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzlY)).intValue()) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzac, reason: merged with bridge method [inline-methods] */
    public final synchronized void zzU(zzdqv zzdqvVar) {
        Iterator<String> itKeys;
        View view;
        zzazu zzazuVarZzb;
        if (!this.zzp) {
            this.zzo = zzdqvVar;
            this.zzg.zza(zzdqvVar);
            this.zzf.zza(zzdqvVar.zzdF(), zzdqvVar.zzj(), zzdqvVar.zzk(), zzdqvVar, zzdqvVar);
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdz)).booleanValue() && (zzazuVarZzb = this.zzu.zzb()) != null) {
                zzazuVarZzb.zzh(zzdqvVar.zzdF());
            }
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcv)).booleanValue()) {
                zzfjk zzfjkVar = this.zzb;
                if (zzfjkVar.zzak && (itKeys = zzfjkVar.zzaj.keys()) != null) {
                    while (itKeys.hasNext()) {
                        String next = itKeys.next();
                        zzdqv zzdqvVar2 = this.zzo;
                        WeakReference weakReference = zzdqvVar2 == null ? null : (WeakReference) zzdqvVar2.zzi().get(next);
                        this.zzz.put(next, false);
                        if (weakReference != null && (view = (View) weakReference.get()) != null) {
                            zzbdx zzbdxVar = new zzbdx(this.zzw, view);
                            this.zzA.add(zzbdxVar);
                            zzbdxVar.zza(new zzdoi(this, next));
                        }
                    }
                }
            }
            if (zzdqvVar.zzg() != null) {
                zzdqvVar.zzg().zza(this.zzt);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzad, reason: merged with bridge method [inline-methods] */
    public final void zzV(zzdqv zzdqvVar) {
        this.zzf.zzb(zzdqvVar.zzdF(), zzdqvVar.zzi());
        if (zzdqvVar.zzdA() != null) {
            zzdqvVar.zzdA().setClickable(false);
            zzdqvVar.zzdA().removeAllViews();
        }
        if (zzdqvVar.zzg() != null) {
            zzdqvVar.zzg().zzb(this.zzt);
        }
        this.zzo = null;
    }

    private final synchronized void zzae(View view, Map map, Map map2) {
        this.zzg.zzc(this.zzo);
        this.zzf.zzw(view, map, map2, zzah());
        this.zzq = true;
    }

    private final synchronized void zzaf(View view, Map map, Map map2) {
        View viewZzag;
        if (!this.zzr && (viewZzag = zzag(map)) != null) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpb)).booleanValue()) {
                Rect rect = new Rect();
                if (viewZzag.getGlobalVisibleRect(rect, new Point()) && viewZzag.getHeight() == rect.height() && viewZzag.getWidth() == rect.width()) {
                    this.zzf.zzx(view, map, map2, zzah());
                    this.zzr = true;
                }
            } else if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzpc)).booleanValue()) {
                zzbhm zzbhmVar = zzbhv.zzpd;
                if (((Float) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).floatValue() > FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE) {
                    double dFloatValue = ((Float) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).floatValue();
                    Rect rect2 = new Rect();
                    if (viewZzag.getGlobalVisibleRect(rect2, new Point())) {
                        if (rect2.height() * rect2.width() >= ((double) (viewZzag.getHeight() * viewZzag.getWidth())) * (dFloatValue / 100.0d)) {
                            this.zzf.zzx(view, map, map2, zzah());
                            this.zzr = true;
                        }
                    }
                }
            } else if (zzI(viewZzag)) {
                this.zzf.zzx(view, map, map2, zzah());
                this.zzr = true;
            }
        }
    }

    private final synchronized View zzag(Map map) {
        if (map != null) {
            zzgvm zzgvmVar = zzc;
            int size = zzgvmVar.size();
            int i = 0;
            while (i < size) {
                WeakReference weakReference = (WeakReference) map.get((String) zzgvmVar.get(i));
                i++;
                if (weakReference != null) {
                    return (View) weakReference.get();
                }
            }
        }
        return null;
    }

    private final synchronized ImageView.ScaleType zzah() {
        zzdqv zzdqvVar = this.zzo;
        if (zzdqvVar == null) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzd("Ad should be associated with an ad view before calling getMediaviewScaleType()");
            return null;
        }
        IObjectWrapper iObjectWrapperZzn = zzdqvVar.zzn();
        if (iObjectWrapperZzn != null) {
            return (ImageView.ScaleType) ObjectWrapper.unwrap(iObjectWrapperZzn);
        }
        return zzdpx.zza;
    }

    private final void zzai(String str, boolean z) {
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgr)).booleanValue()) {
            zzL("Google", true);
            return;
        }
        ListenableFuture listenableFutureZzX = this.zze.zzX();
        if (listenableFutureZzX == null) {
            return;
        }
        zzhav.zzr(listenableFutureZzX, new zzdoj(this, "Google", true), this.zzd);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzaj, reason: merged with bridge method [inline-methods] */
    public final void zzY(View view, zzeks zzeksVar) {
        zzcjz zzcjzVarZzW = this.zze.zzW();
        if (!this.zzh.zzd() || zzeksVar == null || zzcjzVarZzW == null || view == null) {
            return;
        }
        com.google.android.gms.ads.internal.zzt.zzu().zzh(zzeksVar.zza(), view);
    }

    public final synchronized void zzA(com.google.android.gms.ads.internal.client.zzdg zzdgVar) {
        this.zzf.zzr(zzdgVar);
    }

    public final synchronized void zzB(com.google.android.gms.ads.internal.client.zzdc zzdcVar) {
        this.zzf.zzs(zzdcVar);
    }

    public final synchronized void zzC() {
        this.zzf.zzg();
    }

    public final synchronized void zzD() {
        zzdqv zzdqvVar = this.zzo;
        if (zzdqvVar == null) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzd("Ad should be associated with an ad view before calling recordCustomClickGesture()");
        } else {
            final boolean z = zzdqvVar instanceof zzdpr;
            this.zzd.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzdoo
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzW(z);
                }
            });
        }
    }

    public final synchronized void zzE(final View view, final int i) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmW)).booleanValue()) {
            zzdqv zzdqvVar = this.zzo;
            if (zzdqvVar == null) {
                int i2 = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzd("Ad should be associated with an ad view before calling performClickForCustomGesture()");
            } else {
                final boolean z = zzdqvVar instanceof zzdpr;
                this.zzd.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzdop
                    @Override // java.lang.Runnable
                    public final /* synthetic */ void run() {
                        this.zza.zzX(view, z, i);
                    }
                });
            }
        }
    }

    public final synchronized boolean zzF() {
        return this.zzf.zzh();
    }

    public final synchronized int zzG() {
        return this.zzf.zzu();
    }

    public final synchronized boolean zzH() {
        return this.zzf.zzv();
    }

    public final boolean zzJ() {
        return this.zzh.zzc();
    }

    public final String zzK() {
        return this.zzh.zzf();
    }

    public final zzeks zzL(String str, boolean z) {
        boolean z2;
        String str2;
        zzeko zzekoVar;
        zzekp zzekpVar;
        String str3;
        zzdpd zzdpdVar = this.zzh;
        if (zzdpdVar.zzd() && !TextUtils.isEmpty(str)) {
            zzdoy zzdoyVar = this.zze;
            zzcjz zzcjzVarZzW = zzdoyVar.zzW();
            zzcjz zzcjzVarZzT = zzdoyVar.zzT();
            if (zzcjzVarZzW == null && zzcjzVarZzT == null) {
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzi("Omid display and video webview are null. Skipping initialization.");
                return null;
            }
            zzdpdVar.zzg();
            int iZzc = zzdpdVar.zzg().zzc();
            int i2 = iZzc - 1;
            boolean z3 = false;
            if (i2 != 0) {
                if (i2 != 1) {
                    if (iZzc != 1) {
                        str3 = iZzc != 2 ? "UNKNOWN" : "DISPLAY";
                    } else {
                        str3 = "VIDEO";
                    }
                    StringBuilder sb = new StringBuilder(str3.length() + 49);
                    sb.append("Unknown omid media type: ");
                    sb.append(str3);
                    sb.append(". Not initializing Omid.");
                    String string = sb.toString();
                    int i3 = com.google.android.gms.ads.internal.util.zze.zza;
                    com.google.android.gms.ads.internal.util.client.zzo.zzi(string);
                    return null;
                }
                if (zzcjzVarZzW == null) {
                    int i4 = com.google.android.gms.ads.internal.util.zze.zza;
                    com.google.android.gms.ads.internal.util.client.zzo.zzi("Omid media type was display but there was no display webview.");
                    return null;
                }
                z2 = false;
                z3 = true;
            } else if (zzcjzVarZzT != null) {
                z2 = true;
            } else {
                int i5 = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzi("Omid media type was video but there was no video webview.");
            }
            if (z3) {
                str2 = null;
            } else if (z2) {
                str2 = "javascript";
                zzcjzVarZzW = zzcjzVarZzT;
            } else {
                zzcjzVarZzW = null;
                str2 = null;
            }
            if (zzcjzVarZzW == null) {
                int i6 = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzi("Webview is null in InternalNativeAd");
                return null;
            }
            if (!com.google.android.gms.ads.internal.zzt.zzu().zza(this.zzw)) {
                int i7 = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzi("Failed to initialize omid in InternalNativeAd");
                return null;
            }
            VersionInfoParcel versionInfoParcel = this.zzv;
            int i8 = versionInfoParcel.buddyApkVersion;
            int i9 = versionInfoParcel.clientJarVersion;
            StringBuilder sb2 = new StringBuilder(String.valueOf(i8).length() + 1 + String.valueOf(i9).length());
            sb2.append(i8);
            sb2.append(".");
            sb2.append(i9);
            String string2 = sb2.toString();
            if (z2) {
                zzekoVar = zzeko.VIDEO;
                zzekpVar = zzekp.DEFINED_BY_JAVASCRIPT;
            } else {
                zzekoVar = zzeko.NATIVE_DISPLAY;
                zzekpVar = zzdoyVar.zzx() == 3 ? zzekp.UNSPECIFIED : zzekp.ONE_PIXEL;
            }
            zzeks zzeksVarZzd = com.google.android.gms.ads.internal.zzt.zzu().zzd(string2, zzcjzVarZzW.zzD(), "", "javascript", str2, str, zzekpVar, zzekoVar, this.zzb.zzal);
            if (zzeksVarZzd == null) {
                int i10 = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzi("Failed to create omid session in InternalNativeAd");
                return null;
            }
            zzdoyVar.zzq(zzeksVarZzd);
            zzcjzVarZzW.zzak(zzeksVarZzd);
            if (z2) {
                zzftl zzftlVarZza = zzeksVarZzd.zza();
                if (zzcjzVarZzT != null) {
                    com.google.android.gms.ads.internal.zzt.zzu().zzh(zzftlVarZza, zzcjzVarZzT.zzE());
                }
                this.zzs = true;
            }
            if (z) {
                com.google.android.gms.ads.internal.zzt.zzu().zze(zzeksVarZzd.zza());
                zzcjzVarZzW.zze("onSdkLoaded", new ArrayMap());
            }
            return zzeksVarZzd;
        }
        return null;
    }

    public final boolean zzM() {
        return this.zzh.zzd();
    }

    public final void zzN(View view) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgr)).booleanValue()) {
            zzdoy zzdoyVar = this.zze;
            if (zzdoyVar.zzx() != 3) {
                zzcfb zzcfbVarZzY = zzdoyVar.zzY();
                if (zzcfbVarZzY == null) {
                    return;
                }
                zzhav.zzr(zzcfbVarZzY, new zzdok(this, view), this.zzd);
                return;
            }
        }
        zzY(view, this.zze.zzZ());
    }

    public final void zzO(View view) {
        zzeks zzeksVarZzZ = this.zze.zzZ();
        if (!this.zzh.zzd() || zzeksVarZzZ == null || view == null) {
            return;
        }
        com.google.android.gms.ads.internal.zzt.zzu().zzg(zzeksVarZzZ.zza(), view);
    }

    public final zzdov zzP() {
        return this.zzx;
    }

    public final synchronized void zzQ(com.google.android.gms.ads.internal.client.zzdq zzdqVar) {
        this.zzy.zza(zzdqVar);
    }

    public final void zzR(Bundle bundle) {
        final zzcjz zzcjzVarZzT = this.zze.zzT();
        if (zzcjzVarZzT == null) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzf("Video webview is null");
            return;
        }
        try {
            final JSONObject jSONObject = new JSONObject();
            for (String str : bundle.keySet()) {
                jSONObject.put(str, bundle.get(str));
            }
            this.zzd.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzdoq
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    zzgvm zzgvmVar = zzdot.zzc;
                    zzcjzVarZzT.zzd("onVideoEvent", jSONObject);
                }
            });
        } catch (JSONException e) {
            int i2 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzg("Error reading event signals", e);
        }
    }

    final /* synthetic */ void zzT() {
        this.zzf.zzA();
        this.zze.zzae();
    }

    final /* synthetic */ void zzW(boolean z) {
        zzdqv zzdqvVar = this.zzo;
        if (zzdqvVar != null) {
            this.zzf.zzf(null, zzdqvVar.zzdF(), this.zzo.zzi(), this.zzo.zzj(), z, zzah(), 0);
        } else {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzd("Ad should be associated with an ad view before calling recordCustomClickGesture()");
        }
    }

    final /* synthetic */ void zzX(View view, boolean z, int i) {
        zzdqv zzdqvVar = this.zzo;
        if (zzdqvVar != null) {
            this.zzf.zzf(view, zzdqvVar.zzdF(), this.zzo.zzi(), this.zzo.zzj(), z, zzah(), i);
        } else {
            int i2 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzd("Ad should be associated with an ad view before calling performClickForCustomGesture()");
        }
    }

    final /* synthetic */ zzdoy zzZ() {
        return this.zze;
    }

    public final synchronized void zza(String str) {
        this.zzf.zzd(str);
    }

    final /* synthetic */ zzdqv zzaa() {
        return this.zzo;
    }

    final /* synthetic */ Map zzab() {
        return this.zzz;
    }

    public final synchronized void zzb() {
        if (this.zzq) {
            return;
        }
        this.zzf.zzn();
    }

    public final synchronized void zzc(Bundle bundle) {
        this.zzf.zze(bundle);
    }

    @Override // com.google.android.gms.internal.ads.zzcwy
    public final synchronized void zzd() {
        this.zzp = true;
        this.zzd.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzdol
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzT();
            }
        });
        super.zzd();
    }

    public final synchronized boolean zze(Bundle bundle) {
        if (this.zzq) {
            return true;
        }
        boolean zZzz = this.zzf.zzz(bundle);
        this.zzq = zZzz;
        return zZzz;
    }

    public final synchronized void zzf(Bundle bundle) {
        this.zzf.zzk(bundle);
    }

    public final synchronized void zzg(final zzdqv zzdqvVar) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzct)).booleanValue()) {
            com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzdom
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzU(zzdqvVar);
                }
            });
        } else {
            zzU(zzdqvVar);
        }
    }

    public final synchronized void zzh(final zzdqv zzdqvVar) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzct)).booleanValue()) {
            com.google.android.gms.ads.internal.util.zzs.zza.post(new Runnable() { // from class: com.google.android.gms.internal.ads.zzdon
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    this.zza.zzV(zzdqvVar);
                }
            });
        } else {
            zzV(zzdqvVar);
        }
    }

    public final synchronized void zzi(View view, View view2, Map map, Map map2, boolean z) {
        zzcjz zzcjzVarZzT;
        this.zzg.zzb(this.zzo);
        this.zzf.zzc(view, view2, map, map2, z, zzah());
        if (this.zzs) {
            zzdoy zzdoyVar = this.zze;
            if (zzdoyVar.zzT() != null && (zzcjzVarZzT = zzdoyVar.zzT()) != null) {
                zzcjzVarZzT.zze("onSdkAdUserInteractionClick", new ArrayMap());
            }
        }
    }

    @Override // com.google.android.gms.internal.ads.zzcwy
    public final void zzj() {
        Runnable runnable = new Runnable() { // from class: com.google.android.gms.internal.ads.zzdor
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                this.zza.zzS();
            }
        };
        Executor executor = this.zzd;
        executor.execute(runnable);
        if (this.zze.zzx() != 7) {
            final zzdpg zzdpgVar = this.zzf;
            Objects.requireNonNull(zzdpgVar);
            executor.execute(new Runnable() { // from class: com.google.android.gms.internal.ads.zzdos
                @Override // java.lang.Runnable
                public final /* synthetic */ void run() {
                    zzdpgVar.zzy();
                }
            });
        }
        super.zzj();
    }

    public final synchronized void zzk(View view, MotionEvent motionEvent, View view2) {
        this.zzf.zzj(view, motionEvent, view2);
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0047 A[Catch: all -> 0x0092, TryCatch #0 {, blocks: (B:3:0x0001, B:5:0x0005, B:8:0x000a, B:10:0x001c, B:12:0x0022, B:13:0x002c, B:15:0x0032, B:19:0x0047, B:22:0x005b, B:23:0x0063, B:25:0x0069, B:27:0x007d, B:29:0x0083, B:34:0x008a), top: B:40:0x0001 }] */
    /* JADX WARN: Code duplicated, block: B:25:0x0069 A[Catch: all -> 0x0092, TryCatch #0 {, blocks: (B:3:0x0001, B:5:0x0005, B:8:0x000a, B:10:0x001c, B:12:0x0022, B:13:0x002c, B:15:0x0032, B:19:0x0047, B:22:0x005b, B:23:0x0063, B:25:0x0069, B:27:0x007d, B:29:0x0083, B:34:0x008a), top: B:40:0x0001 }] */
    /* JADX WARN: Code duplicated, block: B:34:0x008a A[Catch: all -> 0x0092, TRY_ENTER, TRY_LEAVE, TryCatch #0 {, blocks: (B:3:0x0001, B:5:0x0005, B:8:0x000a, B:10:0x001c, B:12:0x0022, B:13:0x002c, B:15:0x0032, B:19:0x0047, B:22:0x005b, B:23:0x0063, B:25:0x0069, B:27:0x007d, B:29:0x0083, B:34:0x008a), top: B:40:0x0001 }] */
    public final synchronized void zzu(View view, Map map, Map map2, boolean z) {
        Iterator it;
        View view2;
        if (this.zzq) {
            zzaf(view, map, map2);
            return;
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcv)).booleanValue() && this.zzb.zzak) {
            Map map3 = this.zzz;
            Iterator it2 = map3.keySet().iterator();
            while (it2.hasNext()) {
                if (!((Boolean) map3.get((String) it2.next())).booleanValue()) {
                }
            }
            if (!z) {
                zzae(view, map, map2);
                zzaf(view, map, map2);
                return;
            }
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeM)).booleanValue()) {
                it = map.entrySet().iterator();
                while (it.hasNext()) {
                    view2 = (View) ((WeakReference) ((Map.Entry) it.next()).getValue()).get();
                    if (view2 == null) {
                    }
                }
            }
        } else {
            if (!z) {
                zzae(view, map, map2);
                zzaf(view, map, map2);
                return;
            }
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzeM)).booleanValue() && map != null) {
                it = map.entrySet().iterator();
                while (it.hasNext()) {
                    view2 = (View) ((WeakReference) ((Map.Entry) it.next()).getValue()).get();
                    if (view2 == null && zzI(view2)) {
                        zzae(view, map, map2);
                        return;
                    }
                }
            }
        }
    }

    public final synchronized JSONObject zzv(View view, Map map, Map map2) {
        return this.zzf.zzl(view, map, map2, zzah());
    }

    public final synchronized JSONObject zzw(View view, Map map, Map map2) {
        return this.zzf.zzm(view, map, map2, zzah());
    }

    public final synchronized void zzx(View view) {
        this.zzf.zzo(view);
    }

    public final synchronized void zzy(zzbmx zzbmxVar) {
        this.zzf.zzp(zzbmxVar);
    }

    public final synchronized void zzz() {
        this.zzf.zzq();
    }

    final /* synthetic */ void zzS() {
        try {
            zzdoy zzdoyVar = this.zze;
            int iZzx = zzdoyVar.zzx();
            if (iZzx == 1) {
                zzbmh zzbmhVarZza = this.zzi.zza();
                if (zzbmhVarZza != null) {
                    zzai("Google", true);
                    zzbmhVarZza.zze((zzblx) this.zzj.zzb());
                    return;
                }
                return;
            }
            if (iZzx == 2) {
                zzbme zzbmeVarZzb = this.zzi.zzb();
                if (zzbmeVarZzb != null) {
                    zzai("Google", true);
                    zzbmeVarZzb.zze((zzblv) this.zzk.zzb());
                    return;
                }
                return;
            }
            if (iZzx == 3) {
                zzbmn zzbmnVarZzf = this.zzi.zzf(zzdoyVar.zzS());
                if (zzbmnVarZzf != null) {
                    if (zzdoyVar.zzT() != null) {
                        zzL("Google", true);
                    }
                    zzbmnVarZzf.zze((zzbma) this.zzn.zzb());
                    return;
                }
                return;
            }
            if (iZzx == 6) {
                zzbmu zzbmuVarZzc = this.zzi.zzc();
                if (zzbmuVarZzc != null) {
                    zzai("Google", true);
                    zzbmuVarZzc.zze((zzbna) this.zzl.zzb());
                    return;
                }
                return;
            }
            if (iZzx != 7) {
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzf("Wrong native template id!");
            } else {
                zzbrp zzbrpVarZze = this.zzi.zze();
                if (zzbrpVarZze != null) {
                    zzbrpVarZze.zze((zzbrj) this.zzm.zzb());
                }
            }
        } catch (RemoteException e) {
            int i2 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzg("RemoteException when notifyAdLoad is called", e);
        }
    }
}
