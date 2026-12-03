package com.google.android.gms.internal.ads;

import android.content.Context;
import com.google.common.util.concurrent.ListenableFuture;
import com.google.mlkit.nl.translate.TranslateLanguage;
import java.util.concurrent.Callable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfaz implements zzfbp {
    private final zzcde zza;
    private final zzhbf zzb;
    private final Context zzc;

    public zzfaz(zzcde zzcdeVar, zzhbf zzhbfVar, Context context) {
        this.zza = zzcdeVar;
        this.zzb = zzhbfVar;
        this.zzc = context;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        return this.zzb.submit(new Callable() { // from class: com.google.android.gms.internal.ads.zzfay
            @Override // java.util.concurrent.Callable
            public final /* synthetic */ Object call() {
                return this.zza.zzc();
            }
        });
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 34;
    }

    final /* synthetic */ zzfba zzc() {
        zzcde zzcdeVar = this.zza;
        Context context = this.zzc;
        if (!zzcdeVar.zza(context)) {
            return new zzfba(null, null, null, null, null);
        }
        String strZzh = zzcdeVar.zzh(context);
        String str = strZzh == null ? "" : strZzh;
        String strZzi = zzcdeVar.zzi(context);
        String str2 = strZzi == null ? "" : strZzi;
        String strZzj = zzcdeVar.zzj(context);
        String str3 = strZzj == null ? "" : strZzj;
        boolean zZza = zzcdeVar.zza(context);
        Long l = null;
        String str4 = true != zZza ? null : TranslateLanguage.PERSIAN;
        if ("TIME_OUT".equals(str2)) {
            l = (Long) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzaW);
        }
        return new zzfba(str, str2, str3, str4 == null ? "" : str4, l);
    }
}
