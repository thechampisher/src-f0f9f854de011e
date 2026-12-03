package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Bundle;
import android.text.TextUtils;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.Iterator;
import java.util.Objects;
import java.util.concurrent.Executor;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeop implements zzhad {
    private final zzfop zza;
    private final zzdby zzb;
    private final zzfrb zzc;
    private final zzfrf zzd;
    private final Executor zze;
    private final ScheduledExecutorService zzf;
    private final zzcxb zzg;
    private final zzeoi zzh;
    private final zzelc zzi;
    private final Context zzj;
    private final zzfpj zzk;
    private final zzens zzl;
    private final zzdyl zzm;

    zzeop(Context context, zzfop zzfopVar, zzeoi zzeoiVar, zzdby zzdbyVar, zzfrb zzfrbVar, zzfrf zzfrfVar, zzcxb zzcxbVar, Executor executor, ScheduledExecutorService scheduledExecutorService, zzelc zzelcVar, zzfpj zzfpjVar, zzens zzensVar, zzdyl zzdylVar) {
        this.zzj = context;
        this.zza = zzfopVar;
        this.zzh = zzeoiVar;
        this.zzb = zzdbyVar;
        this.zzc = zzfrbVar;
        this.zzd = zzfrfVar;
        this.zzg = zzcxbVar;
        this.zze = executor;
        this.zzf = scheduledExecutorService;
        this.zzi = zzelcVar;
        this.zzk = zzfpjVar;
        this.zzl = zzensVar;
        this.zzm = zzdylVar;
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0061  */
    static String zzb(zzfjv zzfjvVar) {
        String string = "No fill.";
        String str = true != ((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgB)).booleanValue() ? "No ad config." : "No fill.";
        zzfjn zzfjnVar = zzfjvVar.zzb.zzb;
        int i = zzfjnVar.zzf;
        if (i == 0) {
            string = str;
        } else if (i >= 200 && i < 300) {
            if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzgA)).booleanValue()) {
                string = str;
            }
        } else if (i < 300 || i >= 400) {
            StringBuilder sb = new StringBuilder(String.valueOf(i).length() + 35);
            sb.append("Received error HTTP response code: ");
            sb.append(i);
            string = sb.toString();
        } else {
            string = "No location header to follow redirect or too many redirects.";
        }
        zzfjm zzfjmVar = zzfjnVar.zzj;
        return zzfjmVar != null ? zzfjmVar.zza() : string;
    }

    @Override // com.google.android.gms.internal.ads.zzhad
    public final /* synthetic */ ListenableFuture zza(Object obj) throws Exception {
        int i;
        Bundle bundle;
        final zzfjv zzfjvVar = (zzfjv) obj;
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcN)).booleanValue() && (bundle = zzfjvVar.zzb.zzd) != null) {
            this.zzm.zzg(bundle);
        }
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzcO)).booleanValue()) {
            this.zzm.zzf(zzdxz.RENDERING_START.zza(), com.google.android.gms.ads.internal.zzt.zzk().currentTimeMillis());
        }
        String strZzb = zzb(zzfjvVar);
        zzelc zzelcVar = this.zzi;
        zzfju zzfjuVar = zzfjvVar.zzb;
        zzfjn zzfjnVar = zzfjuVar.zzb;
        zzelcVar.zza(zzfjnVar);
        if (((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzjA)).booleanValue() && (i = zzfjnVar.zzf) != 0 && (i < 200 || i >= 300)) {
            return zzhav.zzc(new zzeom(3, strZzb));
        }
        String str = zzfjnVar.zzq;
        if (!((Boolean) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzew)).booleanValue() || TextUtils.isEmpty(str)) {
            for (zzfjk zzfjkVar : zzfjuVar.zza) {
                zzelcVar.zzb(zzfjkVar);
                Iterator it = zzfjkVar.zza.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        zzelcVar.zze(zzfjkVar, 0L, zzflf.zzd(1, null, null));
                        break;
                    }
                    zzekx zzekxVarZza = this.zzg.zza(zzfjkVar.zzb, (String) it.next());
                    if (zzekxVarZza != null && zzekxVarZza.zza(zzfjvVar, zzfjkVar)) {
                        break;
                    }
                }
            }
        } else {
            zzelcVar.zzc(str, zzfjuVar.zza);
        }
        zzdby zzdbyVar = this.zzb;
        zzcss zzcssVar = new zzcss(zzfjvVar, this.zzd, this.zzc);
        Executor executor = this.zze;
        zzdbyVar.zzq(zzcssVar, executor);
        if (zzfjnVar.zzr > 1) {
            return this.zzl.zza(zzfjvVar);
        }
        String strZzb2 = zzb(zzfjvVar);
        zzfop zzfopVar = this.zza;
        zzfoj zzfojVar = zzfoj.RENDER_CONFIG_INIT;
        Objects.requireNonNull(zzfopVar);
        zzfnw zzfnwVarZzi = zzfoa.zza(zzhav.zzc(new zzeom(3, strZzb2)), zzfojVar, zzfopVar).zzi();
        final zzeoi zzeoiVar = this.zzh;
        zzeoiVar.zza();
        int i2 = 0;
        for (final zzfjk zzfjkVar2 : zzfjuVar.zza) {
            for (String str2 : zzfjkVar2.zza) {
                final zzekx zzekxVarZza2 = this.zzg.zza(zzfjkVar2.zzb, str2);
                if (zzekxVarZza2 != null && zzekxVarZza2.zza(zzfjvVar, zzfjkVar2)) {
                    zzfog zzfogVarZza = zzfopVar.zza(zzfoj.RENDER_CONFIG_WATERFALL, zzfnwVarZzi);
                    StringBuilder sb = new StringBuilder(String.valueOf(i2).length() + 15 + String.valueOf(str2).length());
                    sb.append("render-config-");
                    sb.append(i2);
                    sb.append("-");
                    sb.append(str2);
                    zzfnwVarZzi = zzfogVarZza.zza(sb.toString()).zzg(Throwable.class, new zzhad() { // from class: com.google.android.gms.internal.ads.zzeoo
                        @Override // com.google.android.gms.internal.ads.zzhad
                        public final /* synthetic */ ListenableFuture zza(Object obj2) {
                            return this.zza.zzc(zzfjkVar2, zzfjvVar, zzekxVarZza2, (Throwable) obj2);
                        }
                    }).zzi();
                    break;
                }
            }
            i2++;
        }
        Objects.requireNonNull(zzeoiVar);
        zzfnwVarZzi.addListener(new Runnable() { // from class: com.google.android.gms.internal.ads.zzeon
            @Override // java.lang.Runnable
            public final /* synthetic */ void run() {
                zzeoiVar.zzb();
            }
        }, executor);
        return zzfnwVarZzi;
    }

    final /* synthetic */ ListenableFuture zzc(zzfjk zzfjkVar, zzfjv zzfjvVar, zzekx zzekxVar, Throwable th) {
        zzfoz zzfozVarZzn = zzfoz.zzn(this.zzj, 12);
        zzfozVarZzn.zzi(zzfjkVar.zzE);
        zzfozVarZzn.zza();
        ListenableFuture listenableFutureZzi = zzhav.zzi(zzekxVar.zzb(zzfjvVar, zzfjkVar), zzfjkVar.zzR, TimeUnit.MILLISECONDS, this.zzf);
        this.zzh.zze(zzfjvVar, zzfjkVar, listenableFutureZzi, this.zzc);
        zzfpi.zzd(listenableFutureZzi, this.zzk, zzfozVarZzn);
        return listenableFutureZzi;
    }
}
