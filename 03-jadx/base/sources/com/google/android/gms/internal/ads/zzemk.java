package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.content.Context;
import android.net.Uri;
import android.text.TextUtils;
import androidx.browser.customtabs.CustomTabsIntent;
import com.google.android.gms.ads.internal.overlay.AdOverlayInfoParcel;
import com.google.android.gms.ads.internal.util.client.VersionInfoParcel;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzemk implements zzekx {
    private final Context zza;
    private final zzdml zzb;
    private final Executor zzc;
    private final zzfjj zzd;
    private final zzdyq zze;

    public zzemk(Context context, Executor executor, zzdml zzdmlVar, zzfjj zzfjjVar, zzdyq zzdyqVar) {
        this.zza = context;
        this.zzb = zzdmlVar;
        this.zzc = executor;
        this.zzd = zzfjjVar;
        this.zze = zzdyqVar;
    }

    private static String zze(zzfjk zzfjkVar) {
        try {
            return zzfjkVar.zzv.getString("tab_url");
        } catch (Exception unused) {
            return null;
        }
    }

    @Override // com.google.android.gms.internal.ads.zzekx
    public final boolean zza(zzfjv zzfjvVar, zzfjk zzfjkVar) {
        Context context = this.zza;
        return (context instanceof Activity) && zzbiw.zza(context) && !TextUtils.isEmpty(zze(zzfjkVar));
    }

    @Override // com.google.android.gms.internal.ads.zzekx
    public final ListenableFuture zzb(final zzfjv zzfjvVar, final zzfjk zzfjkVar) {
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzoA)).booleanValue()) {
            zzdyp zzdypVarZza = this.zze.zza();
            zzdypVarZza.zzc("action", "cstm_tbs_rndr");
            zzdypVarZza.zzd();
        }
        String strZze = zze(zzfjkVar);
        final Uri uri = strZze != null ? Uri.parse(strZze) : null;
        final zzfjn zzfjnVar = zzfjvVar.zzb.zzb;
        return zzhav.zzj(zzhav.zza(null), new zzhad() { // from class: com.google.android.gms.internal.ads.zzemj
            @Override // com.google.android.gms.internal.ads.zzhad
            public final /* synthetic */ ListenableFuture zza(Object obj) {
                return this.zza.zzc(uri, zzfjvVar, zzfjkVar, zzfjnVar, obj);
            }
        }, this.zzc);
    }

    final /* synthetic */ ListenableFuture zzc(Uri uri, zzfjv zzfjvVar, zzfjk zzfjkVar, zzfjn zzfjnVar, Object obj) {
        try {
            CustomTabsIntent customTabsIntentBuild = new CustomTabsIntent.Builder().build();
            customTabsIntentBuild.intent.setData(uri);
            com.google.android.gms.ads.internal.overlay.zzc zzcVar = new com.google.android.gms.ads.internal.overlay.zzc(customTabsIntentBuild.intent, null);
            zzcfb zzcfbVar = new zzcfb();
            zzdlf zzdlfVarZzd = this.zzb.zzd(new zzcxo(zzfjvVar, zzfjkVar, null), new zzdli(new zzemi(this, zzcfbVar, zzfjkVar), null));
            zzcfbVar.zzc(new AdOverlayInfoParcel(zzcVar, null, zzdlfVarZzd.zzi(), null, new VersionInfoParcel(0, 0, false), null, null, zzfjnVar.zzb));
            this.zzd.zzd();
            return zzhav.zza(zzdlfVarZzd.zzh());
        } catch (Throwable th) {
            int i = com.google.android.gms.ads.internal.util.zze.zza;
            com.google.android.gms.ads.internal.util.client.zzo.zzg("Error in CustomTabsAdRenderer", th);
            throw th;
        }
    }

    final /* synthetic */ zzdyq zzd() {
        return this.zze;
    }
}
