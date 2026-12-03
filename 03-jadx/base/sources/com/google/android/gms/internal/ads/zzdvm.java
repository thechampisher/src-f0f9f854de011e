package com.google.android.gms.internal.ads;

import android.graphics.Rect;
import android.view.MotionEvent;
import android.view.View;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.Map;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdvm {
    private final zzdbu zza;
    private final zzdkb zzb;
    private final zzddd zzc;
    private final zzddq zzd;
    private final zzdeh zze;
    private final zzdha zzf;
    private final Executor zzg;
    private final zzdjx zzh;
    private final zzctl zzi;
    private final com.google.android.gms.ads.internal.zzb zzj;
    private final zzccs zzk;
    private final zzazz zzl;
    private final zzdgr zzm;
    private final zzejl zzn;
    private final zzfrf zzo;
    private final zzdyq zzp;
    private final zzcso zzq;
    private final zzdvs zzr;
    private final zzdzt zzs;
    private final zzdax zzt;
    private final zzdas zzu;

    public zzdvm(zzdbu zzdbuVar, zzddd zzdddVar, zzddq zzddqVar, zzdeh zzdehVar, zzdha zzdhaVar, Executor executor, zzdjx zzdjxVar, zzctl zzctlVar, com.google.android.gms.ads.internal.zzb zzbVar, zzccs zzccsVar, zzazz zzazzVar, zzdgr zzdgrVar, zzejl zzejlVar, zzfrf zzfrfVar, zzdyq zzdyqVar, zzdkb zzdkbVar, zzcso zzcsoVar, zzdvs zzdvsVar, zzdzt zzdztVar, zzdax zzdaxVar, zzdas zzdasVar) {
        this.zza = zzdbuVar;
        this.zzc = zzdddVar;
        this.zzd = zzddqVar;
        this.zze = zzdehVar;
        this.zzf = zzdhaVar;
        this.zzg = executor;
        this.zzh = zzdjxVar;
        this.zzi = zzctlVar;
        this.zzj = zzbVar;
        this.zzk = zzccsVar;
        this.zzl = zzazzVar;
        this.zzm = zzdgrVar;
        this.zzn = zzejlVar;
        this.zzo = zzfrfVar;
        this.zzp = zzdyqVar;
        this.zzb = zzdkbVar;
        this.zzq = zzcsoVar;
        this.zzr = zzdvsVar;
        this.zzs = zzdztVar;
        this.zzt = zzdaxVar;
        this.zzu = zzdasVar;
    }

    public static final ListenableFuture zzj(zzcjz zzcjzVar, String str, String str2, final zzdyl zzdylVar, zzfpj zzfpjVar) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcQ)).booleanValue()) {
            zzdylVar.zzf(zzdxz.RENDERING_WEBVIEW_LOAD_HTML_START.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        final zzcfb zzcfbVar = new zzcfb();
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzki)).booleanValue()) {
            zzfoz zzfozVarZzn = zzfoz.zzn(zzcjzVar.getContext(), 112);
            zzfozVarZzn.zza();
            zzfpi.zzd(zzcfbVar, zzfpjVar, zzfozVarZzn);
        }
        zzcjzVar.zzP().zzG(new zzclv() { // from class: com.google.android.gms.internal.ads.zzdvk
            @Override // com.google.android.gms.internal.ads.zzclv
            public final /* synthetic */ void zza(boolean z, int i, String str3, String str4) {
                zzcfb zzcfbVar2 = zzcfbVar;
                if (z) {
                    if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcQ)).booleanValue()) {
                        zzdylVar.zzf(zzdxz.RENDERING_WEBVIEW_LOAD_HTML_END.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
                    }
                    zzcfbVar2.zzc(null);
                    return;
                }
                int length = String.valueOf(i).length();
                StringBuilder sb = new StringBuilder(length + 55 + String.valueOf(str3).length() + 15 + String.valueOf(str4).length());
                sb.append("Ad Web View failed to load. Error code: ");
                sb.append(i);
                sb.append(", Description: ");
                sb.append(str3);
                sb.append(", Failing URL: ");
                sb.append(str4);
                zzcfbVar2.zzd(new Exception(sb.toString()));
            }
        });
        zzcjzVar.zzau(str, str2, null);
        return zzcfbVar;
    }

    final /* synthetic */ void zza() {
        this.zza.onAdClicked();
    }

    final /* synthetic */ void zzb(String str, String str2) {
        this.zzf.zzb(str, str2);
    }

    final /* synthetic */ void zzc() {
        this.zzc.zzb();
    }

    final /* synthetic */ boolean zzd(View view, MotionEvent motionEvent) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzlu)).booleanValue() && motionEvent != null && motionEvent.getAction() == 0) {
            this.zzr.zza(motionEvent);
        }
        this.zzj.zza();
        if (view == null) {
            return false;
        }
        view.performClick();
        return false;
    }

    final /* synthetic */ void zze(View view) {
        this.zzj.zza();
    }

    final /* synthetic */ void zzf(zzcjz zzcjzVar, zzcjz zzcjzVar2, Map map) {
        this.zzi.zzn(zzcjzVar);
    }

    final /* synthetic */ zzddd zzg() {
        return this.zzc;
    }

    final /* synthetic */ zzdgr zzh() {
        return this.zzm;
    }

    public final void zzi(final zzcjz zzcjzVar, boolean z, zzboy zzboyVar, zzdyl zzdylVar) {
        zzazu zzazuVarZzb;
        zzbhm zzbhmVar = zzbhv.zzcQ;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
            zzdylVar.zzf(zzdxz.RENDERING_CONFIGURE_WEBVIEW_START.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        zzcjzVar.zzP().zzab(new com.google.android.gms.ads.internal.client.zza() { // from class: com.google.android.gms.internal.ads.zzdvl
            @Override // com.google.android.gms.ads.internal.client.zza
            public final /* synthetic */ void onAdClicked() {
                this.zza.zza();
            }
        }, this.zzd, this.zze, new zzbnn() { // from class: com.google.android.gms.internal.ads.zzdve
            @Override // com.google.android.gms.internal.ads.zzbnn
            public final /* synthetic */ void zzb(String str, String str2) {
                this.zza.zzb(str, str2);
            }
        }, new com.google.android.gms.ads.internal.overlay.zzad() { // from class: com.google.android.gms.internal.ads.zzdvf
            @Override // com.google.android.gms.ads.internal.overlay.zzad
            public final /* synthetic */ void zzl() {
                this.zza.zzc();
            }
        }, z, zzboyVar, this.zzj, new zzdvd(this), this.zzk, this.zzn, this.zzo, this.zzp, null, this.zzb, null, null, null, this.zzq, this.zzs, this.zzt, this.zzu);
        zzcjzVar.setOnTouchListener(new View.OnTouchListener() { // from class: com.google.android.gms.internal.ads.zzdvg
            @Override // android.view.View.OnTouchListener
            public final /* synthetic */ boolean onTouch(View view, MotionEvent motionEvent) {
                this.zza.zzd(view, motionEvent);
                return false;
            }
        });
        zzcjzVar.setOnClickListener(new View.OnClickListener() { // from class: com.google.android.gms.internal.ads.zzdvh
            @Override // android.view.View.OnClickListener
            public final /* synthetic */ void onClick(View view) {
                this.zza.zze(view);
            }
        });
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzdz)).booleanValue() && (zzazuVarZzb = this.zzl.zzb()) != null) {
            zzazuVarZzb.zzh(zzcjzVar.zzE());
        }
        zzdjx zzdjxVar = this.zzh;
        Executor executor = this.zzg;
        zzdjxVar.zzq(zzcjzVar, executor);
        zzdjxVar.zzq(new zzbdv() { // from class: com.google.android.gms.internal.ads.zzdvi
            @Override // com.google.android.gms.internal.ads.zzbdv
            public final /* synthetic */ void zzdj(zzbdu zzbduVar) {
                Rect rect = zzbduVar.zzd;
                zzcjzVar.zzP().zza(rect.left, rect.top, false);
            }
        }, executor);
        zzdjxVar.zza(zzcjzVar.zzE());
        zzcjzVar.zzab("/trackActiveViewUnit", new zzbov() { // from class: com.google.android.gms.internal.ads.zzdvj
            @Override // com.google.android.gms.internal.ads.zzbov
            public final /* synthetic */ void zza(Object obj, Map map) {
                this.zza.zzf(zzcjzVar, (zzcjz) obj, map);
            }
        });
        this.zzi.zzo(zzcjzVar);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhmVar)).booleanValue()) {
            zzdylVar.zzf(zzdxz.RENDERING_CONFIGURE_WEBVIEW_END.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
    }
}
