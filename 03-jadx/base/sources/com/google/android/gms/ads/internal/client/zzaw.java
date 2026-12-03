package com.google.android.gms.ads.internal.client;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.widget.FrameLayout;
import com.google.android.gms.ads.h5.OnH5AdsEventListener;
import com.google.android.gms.internal.ads.zzbln;
import com.google.android.gms.internal.ads.zzbnc;
import com.google.android.gms.internal.ads.zzbnd;
import com.google.android.gms.internal.ads.zzbpy;
import com.google.android.gms.internal.ads.zzbuh;
import com.google.android.gms.internal.ads.zzbxz;
import com.google.android.gms.internal.ads.zzbyd;
import com.google.android.gms.internal.ads.zzbyg;
import com.google.android.gms.internal.ads.zzbzf;
import com.google.android.gms.internal.ads.zzcbn;
import com.google.android.gms.internal.ads.zzcbz;
import com.google.android.gms.internal.ads.zzcdr;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzaw {
    private final zzk zza;
    private final zzi zzb;
    private final zzfc zzc;
    private final zzbnc zzd;
    private final zzbyd zze;
    private zzbzf zzf;
    private final zzl zzg;

    public zzaw(zzk zzkVar, zzi zziVar, zzfc zzfcVar, zzbnc zzbncVar, zzcbz zzcbzVar, zzbyd zzbydVar, zzbnd zzbndVar, zzl zzlVar) {
        this.zza = zzkVar;
        this.zzb = zziVar;
        this.zzc = zzfcVar;
        this.zzd = zzbncVar;
        this.zze = zzbydVar;
        this.zzg = zzlVar;
    }

    static /* synthetic */ void zzl(Context context, String str) {
        Bundle bundle = new Bundle();
        bundle.putString("action", "no_ads_fallback");
        bundle.putString("flow", str);
        zzay.zza().zzi(context, zzay.zzg().afmaVersion, "gmob-apps", bundle, true);
    }

    public final zzbu zza(Context context, zzr zzrVar, String str, zzbuh zzbuhVar) {
        return (zzbu) new zzam(this, context, zzrVar, str, zzbuhVar).zzd(context, false);
    }

    public final zzbu zzb(Context context, zzr zzrVar, String str, zzbuh zzbuhVar) {
        return (zzbu) new zzan(this, context, zzrVar, str, zzbuhVar).zzd(context, false);
    }

    public final zzbq zzc(Context context, String str, zzbuh zzbuhVar) {
        return (zzbq) new zzap(this, context, str, zzbuhVar).zzd(context, false);
    }

    public final zzch zzd(Context context, zzbuh zzbuhVar) {
        return (zzch) new zzar(this, context, zzbuhVar).zzd(context, false);
    }

    public final zzbln zze(Context context, FrameLayout frameLayout, FrameLayout frameLayout2) {
        return (zzbln) new zzav(this, frameLayout, frameLayout2, context).zzd(context, false);
    }

    public final zzcbn zzf(Context context, String str, zzbuh zzbuhVar) {
        return (zzcbn) new zzaa(this, context, str, zzbuhVar).zzd(context, false);
    }

    public final zzbyg zzg(Activity activity) {
        zzac zzacVar = new zzac(this, activity);
        Intent intent = activity.getIntent();
        boolean booleanExtra = false;
        if (intent.hasExtra("com.google.android.gms.ads.internal.overlay.useClientJar")) {
            booleanExtra = intent.getBooleanExtra("com.google.android.gms.ads.internal.overlay.useClientJar", false);
        } else {
            com.google.android.gms.ads.internal.util.client.zzo.zzf("useClientJar flag not found in activity intent extras.");
        }
        return (zzbyg) zzacVar.zzd(activity, booleanExtra);
    }

    public final zzdt zzh(Context context, zzbuh zzbuhVar) {
        return (zzdt) new zzae(this, context, zzbuhVar).zzd(context, false);
    }

    public final zzcdr zzi(Context context, zzbuh zzbuhVar) {
        return (zzcdr) new zzag(this, context, zzbuhVar).zzd(context, false);
    }

    public final zzbxz zzj(Context context, zzbuh zzbuhVar) {
        return (zzbxz) new zzai(this, context, zzbuhVar).zzd(context, false);
    }

    public final zzbpy zzk(Context context, zzbuh zzbuhVar, OnH5AdsEventListener onH5AdsEventListener) {
        return (zzbpy) new zzak(this, context, zzbuhVar, onH5AdsEventListener).zzd(context, false);
    }

    final /* synthetic */ zzk zzm() {
        return this.zza;
    }

    final /* synthetic */ zzi zzn() {
        return this.zzb;
    }

    final /* synthetic */ zzfc zzo() {
        return this.zzc;
    }

    final /* synthetic */ zzbnc zzp() {
        return this.zzd;
    }

    final /* synthetic */ zzbyd zzq() {
        return this.zze;
    }

    final /* synthetic */ zzbzf zzr() {
        return this.zzf;
    }

    final /* synthetic */ void zzs(zzbzf zzbzfVar) {
        this.zzf = zzbzfVar;
    }

    final /* synthetic */ zzl zzt() {
        return this.zzg;
    }
}
