package com.google.android.gms.internal.ads;

import android.os.Bundle;
import android.os.IBinder;
import android.os.RemoteException;
import android.view.View;
import androidx.collection.SimpleArrayMap;
import com.google.android.gms.dynamic.IObjectWrapper;
import com.google.android.gms.dynamic.ObjectWrapper;
import com.google.common.util.concurrent.ListenableFuture;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.Collections;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdoy {
    private int zza;
    private com.google.android.gms.ads.internal.client.zzea zzb;
    private zzblc zzc;
    private View zzd;
    private List zze;
    private com.google.android.gms.ads.internal.client.zzew zzg;
    private Bundle zzh;
    private zzcjz zzi;
    private zzcjz zzj;
    private zzcjz zzk;
    private zzeks zzl;
    private ListenableFuture zzm;
    private zzcfb zzn;
    private View zzo;
    private View zzp;
    private IObjectWrapper zzq;
    private double zzr;
    private zzblj zzs;
    private zzblj zzt;
    private String zzu;
    private float zzx;
    private String zzy;
    private final SimpleArrayMap zzv = new SimpleArrayMap();
    private final SimpleArrayMap zzw = new SimpleArrayMap();
    private List zzf = Collections.EMPTY_LIST;

    public static zzdoy zzaf(zzbuw zzbuwVar) {
        try {
            return zzak(zzam(zzbuwVar.zzn(), zzbuwVar), zzbuwVar.zzo(), (View) zzal(zzbuwVar.zzp()), zzbuwVar.zze(), zzbuwVar.zzf(), zzbuwVar.zzg(), zzbuwVar.zzs(), zzbuwVar.zzi(), (View) zzal(zzbuwVar.zzq()), zzbuwVar.zzr(), zzbuwVar.zzl(), zzbuwVar.zzm(), zzbuwVar.zzk(), zzbuwVar.zzh(), zzbuwVar.zzj(), zzbuwVar.zzz());
        } catch (RemoteException e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzj("Failed to get native ad assets from unified ad mapper", e);
            return null;
        }
    }

    public static zzdoy zzag(zzbut zzbutVar) {
        try {
            zzdox zzdoxVarZzam = zzam(zzbutVar.zzs(), null);
            zzblc zzblcVarZzt = zzbutVar.zzt();
            View view = (View) zzal(zzbutVar.zzr());
            String strZze = zzbutVar.zze();
            List listZzf = zzbutVar.zzf();
            String strZzg = zzbutVar.zzg();
            Bundle bundleZzp = zzbutVar.zzp();
            String strZzi = zzbutVar.zzi();
            View view2 = (View) zzal(zzbutVar.zzu());
            IObjectWrapper iObjectWrapperZzv = zzbutVar.zzv();
            String strZzj = zzbutVar.zzj();
            zzblj zzbljVarZzh = zzbutVar.zzh();
            zzdoy zzdoyVar = new zzdoy();
            zzdoyVar.zza = 1;
            zzdoyVar.zzb = zzdoxVarZzam;
            zzdoyVar.zzc = zzblcVarZzt;
            zzdoyVar.zzd = view;
            zzdoyVar.zzs("headline", strZze);
            zzdoyVar.zze = listZzf;
            zzdoyVar.zzs("body", strZzg);
            zzdoyVar.zzh = bundleZzp;
            zzdoyVar.zzs("call_to_action", strZzi);
            zzdoyVar.zzo = view2;
            zzdoyVar.zzq = iObjectWrapperZzv;
            zzdoyVar.zzs("advertiser", strZzj);
            zzdoyVar.zzt = zzbljVarZzh;
            return zzdoyVar;
        } catch (RemoteException e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzj("Failed to get native ad from content ad mapper", e);
            return null;
        }
    }

    public static zzdoy zzah(zzbus zzbusVar) {
        try {
            zzdox zzdoxVarZzam = zzam(zzbusVar.zzt(), null);
            zzblc zzblcVarZzv = zzbusVar.zzv();
            View view = (View) zzal(zzbusVar.zzu());
            String strZze = zzbusVar.zze();
            List listZzf = zzbusVar.zzf();
            String strZzg = zzbusVar.zzg();
            Bundle bundleZzr = zzbusVar.zzr();
            String strZzi = zzbusVar.zzi();
            View view2 = (View) zzal(zzbusVar.zzw());
            IObjectWrapper iObjectWrapperZzx = zzbusVar.zzx();
            String strZzk = zzbusVar.zzk();
            String strZzl = zzbusVar.zzl();
            double dZzj = zzbusVar.zzj();
            zzblj zzbljVarZzh = zzbusVar.zzh();
            try {
                zzdoy zzdoyVar = new zzdoy();
                zzdoyVar.zza = 2;
                zzdoyVar.zzb = zzdoxVarZzam;
                zzdoyVar.zzc = zzblcVarZzv;
                zzdoyVar.zzd = view;
                zzdoyVar.zzs("headline", strZze);
                zzdoyVar.zze = listZzf;
                zzdoyVar.zzs("body", strZzg);
                zzdoyVar.zzh = bundleZzr;
                zzdoyVar.zzs("call_to_action", strZzi);
                zzdoyVar.zzo = view2;
                zzdoyVar.zzq = iObjectWrapperZzx;
                zzdoyVar.zzs("store", strZzk);
                zzdoyVar.zzs(FirebaseAnalytics.Param.PRICE, strZzl);
                zzdoyVar.zzr = dZzj;
                zzdoyVar.zzs = zzbljVarZzh;
                return zzdoyVar;
            } catch (RemoteException e) {
                e = e;
                int i = com.google.android.gms.ads.internal.util.zze.zza;
                com.google.android.gms.ads.internal.util.client.zzo.zzj("Failed to get native ad from app install ad mapper", e);
                return 0;
            }
        } catch (RemoteException e2) {
            e = e2;
        }
    }

    public static zzdoy zzai(zzbus zzbusVar) {
        try {
            return zzak(zzam(zzbusVar.zzt(), null), zzbusVar.zzv(), (View) zzal(zzbusVar.zzu()), zzbusVar.zze(), zzbusVar.zzf(), zzbusVar.zzg(), zzbusVar.zzr(), zzbusVar.zzi(), (View) zzal(zzbusVar.zzw()), zzbusVar.zzx(), zzbusVar.zzk(), zzbusVar.zzl(), zzbusVar.zzj(), zzbusVar.zzh(), null, 0.0f);
        } catch (RemoteException e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzj("Failed to get native ad assets from app install ad mapper", e);
            return null;
        }
    }

    public static zzdoy zzaj(zzbut zzbutVar) {
        try {
            return zzak(zzam(zzbutVar.zzs(), null), zzbutVar.zzt(), (View) zzal(zzbutVar.zzr()), zzbutVar.zze(), zzbutVar.zzf(), zzbutVar.zzg(), zzbutVar.zzp(), zzbutVar.zzi(), (View) zzal(zzbutVar.zzu()), zzbutVar.zzv(), null, null, -1.0d, zzbutVar.zzh(), zzbutVar.zzj(), 0.0f);
        } catch (RemoteException e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzj("Failed to get native ad assets from content ad mapper", e);
            return null;
        }
    }

    private static zzdoy zzak(com.google.android.gms.ads.internal.client.zzea zzeaVar, zzblc zzblcVar, View view, String str, List list, String str2, Bundle bundle, String str3, View view2, IObjectWrapper iObjectWrapper, String str4, String str5, double d, zzblj zzbljVar, String str6, float f) {
        zzdoy zzdoyVar = new zzdoy();
        zzdoyVar.zza = 6;
        zzdoyVar.zzb = zzeaVar;
        zzdoyVar.zzc = zzblcVar;
        zzdoyVar.zzd = view;
        zzdoyVar.zzs("headline", str);
        zzdoyVar.zze = list;
        zzdoyVar.zzs("body", str2);
        zzdoyVar.zzh = bundle;
        zzdoyVar.zzs("call_to_action", str3);
        zzdoyVar.zzo = view2;
        zzdoyVar.zzq = iObjectWrapper;
        zzdoyVar.zzs("store", str4);
        zzdoyVar.zzs(FirebaseAnalytics.Param.PRICE, str5);
        zzdoyVar.zzr = d;
        zzdoyVar.zzs = zzbljVar;
        zzdoyVar.zzs("advertiser", str6);
        zzdoyVar.zzu(f);
        return zzdoyVar;
    }

    private static Object zzal(IObjectWrapper iObjectWrapper) {
        if (iObjectWrapper == null) {
            return null;
        }
        return ObjectWrapper.unwrap(iObjectWrapper);
    }

    private static zzdox zzam(com.google.android.gms.ads.internal.client.zzea zzeaVar, zzbuw zzbuwVar) {
        if (zzeaVar == null) {
            return null;
        }
        return new zzdox(zzeaVar, zzbuwVar);
    }

    public final synchronized View zzA() {
        return this.zzd;
    }

    public final synchronized String zzB() {
        return zzw("headline");
    }

    public final synchronized List zzC() {
        return this.zze;
    }

    public final zzblj zzD() {
        List list = this.zze;
        if (list == null || list.isEmpty()) {
            return null;
        }
        Object obj = this.zze.get(0);
        if (obj instanceof IBinder) {
            return zzbli.zzh((IBinder) obj);
        }
        return null;
    }

    public final synchronized List zzE() {
        return this.zzf;
    }

    public final synchronized com.google.android.gms.ads.internal.client.zzew zzF() {
        return this.zzg;
    }

    public final synchronized String zzG() {
        return zzw("body");
    }

    public final synchronized Bundle zzH() {
        if (this.zzh == null) {
            this.zzh = new Bundle();
        }
        return this.zzh;
    }

    public final synchronized String zzI() {
        return zzw("call_to_action");
    }

    public final synchronized View zzJ() {
        return this.zzo;
    }

    public final synchronized View zzK() {
        return this.zzp;
    }

    public final synchronized IObjectWrapper zzL() {
        return this.zzq;
    }

    public final synchronized String zzM() {
        return zzw("store");
    }

    public final synchronized String zzN() {
        return zzw(FirebaseAnalytics.Param.PRICE);
    }

    public final synchronized double zzO() {
        return this.zzr;
    }

    public final synchronized zzblj zzP() {
        return this.zzs;
    }

    public final synchronized String zzQ() {
        return zzw("advertiser");
    }

    public final synchronized zzblj zzR() {
        return this.zzt;
    }

    public final synchronized String zzS() {
        return this.zzu;
    }

    public final synchronized zzcjz zzT() {
        return this.zzi;
    }

    public final synchronized zzcjz zzU() {
        return this.zzj;
    }

    public final synchronized boolean zzV() {
        return this.zzj != null;
    }

    public final synchronized zzcjz zzW() {
        return this.zzk;
    }

    public final synchronized ListenableFuture zzX() {
        return this.zzm;
    }

    public final synchronized zzcfb zzY() {
        return this.zzn;
    }

    public final synchronized zzeks zzZ() {
        return this.zzl;
    }

    public final synchronized void zza(int i) {
        this.zza = i;
    }

    public final synchronized SimpleArrayMap zzaa() {
        return this.zzv;
    }

    public final synchronized float zzab() {
        return this.zzx;
    }

    public final synchronized String zzac() {
        return this.zzy;
    }

    public final synchronized SimpleArrayMap zzad() {
        return this.zzw;
    }

    public final synchronized void zzae() {
        zzcjz zzcjzVar = this.zzi;
        if (zzcjzVar != null) {
            zzcjzVar.destroy();
            this.zzi = null;
        }
        zzcjz zzcjzVar2 = this.zzj;
        if (zzcjzVar2 != null) {
            zzcjzVar2.destroy();
            this.zzj = null;
        }
        zzcjz zzcjzVar3 = this.zzk;
        if (zzcjzVar3 != null) {
            zzcjzVar3.destroy();
            this.zzk = null;
        }
        ListenableFuture listenableFuture = this.zzm;
        if (listenableFuture != null) {
            listenableFuture.cancel(false);
            this.zzm = null;
        }
        zzcfb zzcfbVar = this.zzn;
        if (zzcfbVar != null) {
            zzcfbVar.cancel(false);
            this.zzn = null;
        }
        this.zzl = null;
        this.zzv.clear();
        this.zzw.clear();
        this.zzb = null;
        this.zzc = null;
        this.zzd = null;
        this.zze = null;
        this.zzh = null;
        this.zzo = null;
        this.zzp = null;
        this.zzq = null;
        this.zzs = null;
        this.zzt = null;
        this.zzu = null;
    }

    public final synchronized void zzb(com.google.android.gms.ads.internal.client.zzea zzeaVar) {
        this.zzb = zzeaVar;
    }

    public final synchronized void zzc(zzblc zzblcVar) {
        this.zzc = zzblcVar;
    }

    public final synchronized void zzd(List list) {
        this.zze = list;
    }

    public final synchronized void zze(List list) {
        this.zzf = list;
    }

    public final synchronized void zzf(com.google.android.gms.ads.internal.client.zzew zzewVar) {
        this.zzg = zzewVar;
    }

    public final synchronized void zzg(View view) {
        this.zzo = view;
    }

    public final synchronized void zzh(View view) {
        this.zzp = view;
    }

    public final synchronized void zzi(double d) {
        this.zzr = d;
    }

    public final synchronized void zzj(zzblj zzbljVar) {
        this.zzs = zzbljVar;
    }

    public final synchronized void zzk(zzblj zzbljVar) {
        this.zzt = zzbljVar;
    }

    public final synchronized void zzl(String str) {
        this.zzu = str;
    }

    public final synchronized void zzm(zzcjz zzcjzVar) {
        this.zzi = zzcjzVar;
    }

    public final synchronized void zzn(zzcjz zzcjzVar) {
        this.zzj = zzcjzVar;
    }

    public final synchronized void zzo(zzcjz zzcjzVar) {
        this.zzk = zzcjzVar;
    }

    public final synchronized void zzp(ListenableFuture listenableFuture) {
        this.zzm = listenableFuture;
    }

    public final synchronized void zzq(zzeks zzeksVar) {
        this.zzl = zzeksVar;
    }

    public final synchronized void zzr(zzcfb zzcfbVar) {
        this.zzn = zzcfbVar;
    }

    public final synchronized void zzs(String str, String str2) {
        try {
            if (str2 == null) {
                this.zzw.remove(str);
            } else {
                this.zzw.put(str, str2);
            }
        } catch (Throwable th) {
            throw th;
        }
    }

    public final synchronized void zzt(String str, zzbku zzbkuVar) {
        try {
            if (zzbkuVar == null) {
                this.zzv.remove(str);
            } else {
                this.zzv.put(str, zzbkuVar);
            }
        } catch (Throwable th) {
            throw th;
        }
    }

    public final synchronized void zzu(float f) {
        this.zzx = f;
    }

    public final synchronized void zzv(String str) {
        this.zzy = str;
    }

    public final synchronized String zzw(String str) {
        return (String) this.zzw.get(str);
    }

    public final synchronized int zzx() {
        return this.zza;
    }

    public final synchronized com.google.android.gms.ads.internal.client.zzea zzy() {
        return this.zzb;
    }

    public final synchronized zzblc zzz() {
        return this.zzc;
    }
}
