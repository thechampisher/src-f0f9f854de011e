package com.google.android.gms.ads.internal.util;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import androidx.browser.customtabs.CustomTabsIntent;
import com.google.android.gms.internal.ads.zzbiv;
import com.google.android.gms.internal.ads.zzbiw;
import com.google.android.gms.internal.ads.zzimk;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzk implements zzbiv {
    final /* synthetic */ zzbiw zza;
    final /* synthetic */ Bundle zzb;
    final /* synthetic */ Context zzc;
    final /* synthetic */ Uri zzd;

    zzk(zzs zzsVar, zzbiw zzbiwVar, Bundle bundle, Context context, Uri uri) {
        this.zza = zzbiwVar;
        this.zzb = bundle;
        this.zzc = context;
        this.zzd = uri;
        Objects.requireNonNull(zzsVar);
    }

    @Override // com.google.android.gms.internal.ads.zzbiv
    public final void zza() {
        zzbiw zzbiwVar = this.zza;
        CustomTabsIntent.Builder builder = new CustomTabsIntent.Builder(zzbiwVar.zzc());
        zzs.zzai(builder, this.zzb);
        CustomTabsIntent customTabsIntentBuild = builder.build();
        Intent intent = customTabsIntentBuild.intent;
        Context context = this.zzc;
        intent.setPackage(zzimk.zza(context));
        customTabsIntentBuild.launchUrl(context, this.zzd);
        zzbiwVar.zzb((Activity) context);
    }
}
