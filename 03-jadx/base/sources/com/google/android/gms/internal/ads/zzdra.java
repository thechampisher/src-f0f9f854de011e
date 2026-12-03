package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Bundle;
import android.os.RemoteException;
import android.view.MotionEvent;
import android.view.View;
import android.widget.ImageView;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.android.gms.dynamic.IObjectWrapper;
import com.google.android.gms.dynamic.ObjectWrapper;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import javax.annotation.ParametersAreNonnullByDefault;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
@ParametersAreNonnullByDefault
public final class zzdra implements zzdpg, zzdgy {
    private final zzbuw zza;
    private final zzdco zzb;
    private final zzdep zzc;
    private final zzdbu zzd;
    private final zzdkb zze;
    private final Context zzf;
    private final zzfjk zzg;
    private final VersionInfoParcel zzh;
    private final zzfkd zzi;
    private boolean zzj = false;
    private boolean zzk = false;
    private boolean zzl = true;
    private final zzbus zzm;
    private final zzbut zzn;

    public zzdra(zzbus zzbusVar, zzbut zzbutVar, zzbuw zzbuwVar, zzdco zzdcoVar, zzdep zzdepVar, zzdbu zzdbuVar, zzdkb zzdkbVar, Context context, zzfjk zzfjkVar, VersionInfoParcel versionInfoParcel, zzfkd zzfkdVar) {
        this.zzm = zzbusVar;
        this.zzn = zzbutVar;
        this.zza = zzbuwVar;
        this.zzb = zzdcoVar;
        this.zzc = zzdepVar;
        this.zzd = zzdbuVar;
        this.zze = zzdkbVar;
        this.zzf = context;
        this.zzg = zzfjkVar;
        this.zzh = versionInfoParcel;
        this.zzi = zzfkdVar;
    }

    private static final HashMap zzB(Map map) {
        HashMap map2 = new HashMap();
        if (map == null) {
            return map2;
        }
        synchronized (map) {
            for (Map.Entry entry : map.entrySet()) {
                View view = (View) ((WeakReference) entry.getValue()).get();
                if (view != null) {
                    map2.put((String) entry.getKey(), view);
                }
            }
        }
        return map2;
    }

    private final void zzi(View view) {
        try {
            zzbuw zzbuwVar = this.zza;
            if (zzbuwVar != null && !zzbuwVar.zzu()) {
                zzbuwVar.zzw(ObjectWrapper.wrap(view));
                this.zzd.onAdClicked();
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmf)).booleanValue()) {
                    this.zze.zzdu();
                    return;
                }
                return;
            }
            zzbus zzbusVar = this.zzm;
            if (zzbusVar != null && !zzbusVar.zzq()) {
                zzbusVar.zzn(ObjectWrapper.wrap(view));
                this.zzd.onAdClicked();
                if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmf)).booleanValue()) {
                    this.zze.zzdu();
                    return;
                }
                return;
            }
            zzbut zzbutVar = this.zzn;
            if (zzbutVar == null || zzbutVar.zzo()) {
                return;
            }
            zzbutVar.zzl(ObjectWrapper.wrap(view));
            this.zzd.onAdClicked();
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzmf)).booleanValue()) {
                this.zze.zzdu();
            }
        } catch (RemoteException e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzj("Failed to call handleClick", e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final void zzA() {
        try {
            zzbuw zzbuwVar = this.zza;
            if (zzbuwVar != null) {
                zzbuwVar.zzC();
            }
        } catch (RemoteException e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzj("Failed to call destroy", e);
        }
    }

    /* JADX WARN: Code duplicated, block: B:50:0x00cc A[Catch: JSONException -> 0x0044, RemoteException -> 0x011e, TRY_LEAVE, TryCatch #0 {JSONException -> 0x0044, blocks: (B:47:0x00b1, B:48:0x00c6, B:50:0x00cc), top: B:70:0x00b1 }] */
    /* JADX WARN: Code duplicated, block: B:82:0x005f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:85:0x0044 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:88:0x00c6 A[SYNTHETIC] */
    @Override // com.google.android.gms.internal.ads.zzdpg
    public final void zza(View view, Map map, Map map2, View.OnTouchListener onTouchListener, View.OnClickListener onClickListener) {
        Object obj;
        ClassLoader classLoader;
        Iterator it;
        IObjectWrapper iObjectWrapperZzq;
        try {
            IObjectWrapper iObjectWrapperWrap = ObjectWrapper.wrap(view);
            JSONObject jSONObject = this.zzg.zzaj;
            boolean z = true;
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzci)).booleanValue() && jSONObject.length() != 0) {
                Map map3 = map == null ? new HashMap() : map;
                Map map4 = map2 == null ? new HashMap() : map2;
                HashMap map5 = new HashMap();
                map5.putAll(map3);
                map5.putAll(map4);
                Iterator<String> itKeys = jSONObject.keys();
                loop0: while (itKeys.hasNext()) {
                    String next = itKeys.next();
                    JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray(next);
                    if (jSONArrayOptJSONArray != null) {
                        WeakReference weakReference = (WeakReference) map5.get(next);
                        if (weakReference != null && (obj = weakReference.get()) != null) {
                            Class<?> cls = obj.getClass();
                            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcj)).booleanValue() && next.equals("3010")) {
                                zzbuw zzbuwVar = this.zza;
                                Object objUnwrap = null;
                                if (zzbuwVar != null) {
                                    try {
                                        iObjectWrapperZzq = zzbuwVar.zzq();
                                    } catch (RemoteException | IllegalArgumentException unused) {
                                    }
                                } else {
                                    zzbus zzbusVar = this.zzm;
                                    if (zzbusVar != null) {
                                        iObjectWrapperZzq = zzbusVar.zzw();
                                    } else {
                                        zzbut zzbutVar = this.zzn;
                                        iObjectWrapperZzq = zzbutVar != null ? zzbutVar.zzu() : null;
                                    }
                                }
                                if (iObjectWrapperZzq != null) {
                                    objUnwrap = ObjectWrapper.unwrap(iObjectWrapperZzq);
                                }
                                if (objUnwrap != null) {
                                    cls = objUnwrap.getClass();
                                    ArrayList arrayList = new ArrayList();
                                    com.google.android.gms.ads.internal.util.zzbp.zza(jSONArrayOptJSONArray, arrayList);
                                    com.google.android.gms.ads.internal.zzt.zzc();
                                    classLoader = this.zzf.getClassLoader();
                                    it = arrayList.iterator();
                                    while (true) {
                                        if (it.hasNext()) {
                                            if (Class.forName((String) it.next(), false, classLoader).isAssignableFrom(cls)) {
                                            }
                                        }
                                    }
                                }
                            } else {
                                try {
                                    ArrayList arrayList2 = new ArrayList();
                                    com.google.android.gms.ads.internal.util.zzbp.zza(jSONArrayOptJSONArray, arrayList2);
                                    com.google.android.gms.ads.internal.zzt.zzc();
                                    classLoader = this.zzf.getClassLoader();
                                    it = arrayList2.iterator();
                                    while (true) {
                                        if (it.hasNext()) {
                                            if (Class.forName((String) it.next(), false, classLoader).isAssignableFrom(cls)) {
                                            }
                                        }
                                    }
                                } catch (JSONException unused2) {
                                    continue;
                                }
                            }
                        }
                        z = false;
                        break;
                    }
                }
            }
            this.zzl = z;
            HashMap mapZzB = zzB(map);
            HashMap mapZzB2 = zzB(map2);
            zzbuw zzbuwVar2 = this.zza;
            if (zzbuwVar2 != null) {
                zzbuwVar2.zzx(iObjectWrapperWrap, ObjectWrapper.wrap(mapZzB), ObjectWrapper.wrap(mapZzB2));
                return;
            }
            zzbus zzbusVar2 = this.zzm;
            if (zzbusVar2 != null) {
                zzbusVar2.zzy(iObjectWrapperWrap, ObjectWrapper.wrap(mapZzB), ObjectWrapper.wrap(mapZzB2));
                zzbusVar2.zzo(iObjectWrapperWrap);
                return;
            }
            zzbut zzbutVar2 = this.zzn;
            if (zzbutVar2 != null) {
                zzbutVar2.zzw(iObjectWrapperWrap, ObjectWrapper.wrap(mapZzB), ObjectWrapper.wrap(mapZzB2));
                zzbutVar2.zzm(iObjectWrapperWrap);
            }
        } catch (RemoteException e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzj("Failed to call trackView", e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final void zzb(View view, Map map) {
        try {
            IObjectWrapper iObjectWrapperWrap = ObjectWrapper.wrap(view);
            zzbuw zzbuwVar = this.zza;
            if (zzbuwVar != null) {
                zzbuwVar.zzy(iObjectWrapperWrap);
                return;
            }
            zzbus zzbusVar = this.zzm;
            if (zzbusVar != null) {
                zzbusVar.zzs(iObjectWrapperWrap);
                return;
            }
            zzbut zzbutVar = this.zzn;
            if (zzbutVar != null) {
                zzbutVar.zzq(iObjectWrapperWrap);
            }
        } catch (RemoteException e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzj("Failed to call untrackView", e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final void zzc(View view, View view2, Map map, Map map2, boolean z, ImageView.ScaleType scaleType) {
        if (this.zzk && this.zzg.zzL) {
            return;
        }
        zzi(view);
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final void zzd(String str) {
    }

    @Override // com.google.android.gms.internal.ads.zzdgy
    public final void zzdH() {
        try {
            zzbuw zzbuwVar = this.zza;
            if (zzbuwVar == null || !zzbuwVar.zzt()) {
                return;
            }
            zzfjk zzfjkVar = this.zzg;
            if (zzfjkVar.zze == 4 || zzfjkVar.zzaD) {
                zzbuwVar.zzv();
                this.zzb.zza();
            }
        } catch (RemoteException e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzj("Failed to report impression from an adapter", e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdgy
    public final void zzdI() {
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final void zze(Bundle bundle) {
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final void zzf(View view, View view2, Map map, Map map2, boolean z, ImageView.ScaleType scaleType, int i) {
        if (!this.zzk) {
            int i2 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Custom click reporting for 3p ads failed. enableCustomClickGesture is not set.");
        } else if (this.zzg.zzL) {
            zzi(view2);
        } else {
            int i3 = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzi("Custom click reporting for 3p ads failed. Ad unit id not in allow list.");
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final void zzg() {
        this.zzk = true;
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final boolean zzh() {
        return this.zzg.zzL;
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final void zzj(View view, MotionEvent motionEvent, View view2) {
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final void zzk(Bundle bundle) {
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final JSONObject zzl(View view, Map map, Map map2, ImageView.ScaleType scaleType) {
        return null;
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final JSONObject zzm(View view, Map map, Map map2, ImageView.ScaleType scaleType) {
        return null;
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final void zzn() {
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final void zzo(View view) {
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final void zzp(zzbmx zzbmxVar) {
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final void zzq() {
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final void zzr(com.google.android.gms.ads.internal.client.zzdg zzdgVar) {
        int i = com.google.android.gms.ads.internal.util.zze.zza;
        com.google.android.gms.ads.internal.util.client.zzo.zzi("Mute This Ad is not supported for 3rd party ads");
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final void zzs(com.google.android.gms.ads.internal.client.zzdc zzdcVar) {
        int i = com.google.android.gms.ads.internal.util.zze.zza;
        com.google.android.gms.ads.internal.util.client.zzo.zzi("Mute This Ad is not supported for 3rd party ads");
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final void zzt() {
        int i = com.google.android.gms.ads.internal.util.zze.zza;
        com.google.android.gms.ads.internal.util.client.zzo.zzi("Mute This Ad is not supported for 3rd party ads");
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final int zzu() {
        return 0;
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final boolean zzv() {
        return true;
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final void zzw(View view, Map map, Map map2, ImageView.ScaleType scaleType) {
        try {
            if (!this.zzj) {
                this.zzj = com.google.android.gms.ads.internal.zzt.zzo().zzg(this.zzf, this.zzh.afmaVersion, this.zzg.zzC.toString(), this.zzi.zzg);
            }
            if (this.zzl) {
                zzbuw zzbuwVar = this.zza;
                if (zzbuwVar == null) {
                    zzbus zzbusVar = this.zzm;
                    if (zzbusVar != null && !zzbusVar.zzp()) {
                        zzbusVar.zzm();
                        this.zzb.zza();
                        return;
                    }
                    zzbut zzbutVar = this.zzn;
                    if (zzbutVar == null || zzbutVar.zzn()) {
                        return;
                    }
                    zzbutVar.zzk();
                    this.zzb.zza();
                    return;
                }
                zzfjk zzfjkVar = this.zzg;
                if (zzfjkVar.zzaD) {
                    if (zzbuwVar.zzt()) {
                        return;
                    }
                    zzbuwVar.zzv();
                    this.zzb.zza();
                    return;
                }
                if (zzbuwVar.zzt() && zzfjkVar.zze == 4) {
                    this.zzc.zza();
                } else {
                    zzbuwVar.zzv();
                    this.zzb.zza();
                }
            }
        } catch (RemoteException e) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzj("Failed to call recordImpression", e);
        }
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final void zzx(View view, Map map, Map map2, ImageView.ScaleType scaleType) {
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final void zzy() {
    }

    @Override // com.google.android.gms.internal.ads.zzdpg
    public final boolean zzz(Bundle bundle) {
        return false;
    }
}
