package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.android.gms.ads.admanager.AppEventListener;
import java.util.Collections;
import java.util.List;
import javax.annotation.ParametersAreNonnullByDefault;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzdzp implements AppEventListener, zzdfc, com.google.android.gms.ads.internal.client.zza, zzdbw, zzdcq, zzdcr, zzddk, zzdbz, zzfoq {
    private final List zza;
    private final zzdzd zzb;
    private long zzc;

    public zzdzp(zzdzd zzdzdVar, zzcmo zzcmoVar) {
        this.zzb = zzdzdVar;
        this.zza = Collections.singletonList(zzcmoVar);
    }

    private final void zzi(Class cls, String str, Object... objArr) {
        String simpleName = cls.getSimpleName();
        String.valueOf(simpleName);
        this.zzb.zza(this.zza, "Event-".concat(String.valueOf(simpleName)), str, objArr);
    }

    @Override // com.google.android.gms.ads.internal.client.zza
    public final void onAdClicked() {
        zzi(com.google.android.gms.ads.internal.client.zza.class, "onAdClicked", new Object[0]);
    }

    @Override // com.google.android.gms.ads.admanager.AppEventListener
    public final void onAppEvent(String str, String str2) {
        zzi(AppEventListener.class, "onAppEvent", str, str2);
    }

    @Override // com.google.android.gms.internal.ads.zzdcr
    public final void zza(Context context) {
        zzi(zzdcr.class, "onPause", context);
    }

    @Override // com.google.android.gms.internal.ads.zzdcr
    public final void zzb(Context context) {
        zzi(zzdcr.class, "onResume", context);
    }

    @Override // com.google.android.gms.internal.ads.zzdcr
    public final void zzc(Context context) {
        zzi(zzdcr.class, "onDestroy", context);
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    @ParametersAreNonnullByDefault
    public final void zzd(zzcau zzcauVar, String str, String str2) {
        zzi(zzdbw.class, "onRewarded", zzcauVar, str, str2);
    }

    @Override // com.google.android.gms.internal.ads.zzdbz
    public final void zzdJ(com.google.android.gms.ads.internal.client.zze zzeVar) {
        zzi(zzdbz.class, "onAdFailedToLoad", Integer.valueOf(zzeVar.zza), zzeVar.zzb, zzeVar.zzc);
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzdK() {
        zzi(zzdbw.class, "onAdLeftApplication", new Object[0]);
    }

    @Override // com.google.android.gms.internal.ads.zzfoq
    public final void zzdL(zzfoj zzfojVar, String str) {
        zzi(zzfoi.class, "onTaskCreated", str);
    }

    @Override // com.google.android.gms.internal.ads.zzfoq
    public final void zzdM(zzfoj zzfojVar, String str) {
        zzi(zzfoi.class, "onTaskStarted", str);
    }

    @Override // com.google.android.gms.internal.ads.zzfoq
    public final void zzdN(zzfoj zzfojVar, String str, Throwable th) {
        zzi(zzfoi.class, "onTaskFailed", str, th.getClass().getSimpleName());
    }

    @Override // com.google.android.gms.internal.ads.zzfoq
    public final void zzdO(zzfoj zzfojVar, String str) {
        zzi(zzfoi.class, "onTaskSucceeded", str);
    }

    @Override // com.google.android.gms.internal.ads.zzdfc
    public final void zzdP(zzcai zzcaiVar) {
        this.zzc = com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime();
        zzi(zzdfc.class, "onAdRequest", new Object[0]);
    }

    @Override // com.google.android.gms.internal.ads.zzdfc
    public final void zzdQ(zzfjv zzfjvVar) {
    }

    @Override // com.google.android.gms.internal.ads.zzdcq
    public final void zzdr() {
        zzi(zzdcq.class, "onAdImpression", new Object[0]);
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzds() {
        zzi(zzdbw.class, "onAdClosed", new Object[0]);
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzdt() {
        zzi(zzdbw.class, "onAdOpened", new Object[0]);
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zze() {
        zzi(zzdbw.class, "onRewardedVideoStarted", new Object[0]);
    }

    @Override // com.google.android.gms.internal.ads.zzdbw
    public final void zzf() {
        zzi(zzdbw.class, "onRewardedVideoCompleted", new Object[0]);
    }

    @Override // com.google.android.gms.internal.ads.zzddk
    public final void zzg() {
        long jElapsedRealtime = com.google.android.gms.ads.internal.zzt.zzk().elapsedRealtime() - this.zzc;
        StringBuilder sb = new StringBuilder(String.valueOf(jElapsedRealtime).length() + 21);
        sb.append("Ad Request Latency : ");
        sb.append(jElapsedRealtime);
        com.google.android.gms.ads.internal.util.zze.zza(sb.toString());
        zzi(zzddk.class, "onAdLoaded", new Object[0]);
    }
}
