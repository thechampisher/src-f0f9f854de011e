package com.google.android.gms.internal.ads;

import android.text.TextUtils;
import com.google.common.util.concurrent.ListenableFuture;
import java.util.regex.Pattern;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfpi {
    public static boolean zza(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        return Pattern.matches((String) com.google.android.gms.ads.internal.client.zzba.zzc().zzd(zzbhv.zzka), str);
    }

    public static void zzb(ListenableFuture listenableFuture, zzfoz zzfozVar) {
        if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
            zzhav.zzr(zzhan.zzw(listenableFuture), new zzfpe(zzfozVar), zzcew.zzh);
        }
    }

    public static zzfnp zzc(final zzfoz zzfozVar) {
        return new zzfnp() { // from class: com.google.android.gms.internal.ads.zzfph
            @Override // com.google.android.gms.internal.ads.zzfnp
            public final /* synthetic */ Object zza(Object obj) {
                if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
                    zzfozVar.zza();
                }
                return obj;
            }
        };
    }

    public static void zzd(ListenableFuture listenableFuture, zzfpj zzfpjVar, zzfoz zzfozVar) {
        zzh(listenableFuture, zzfpjVar, zzfozVar, false);
    }

    public static void zze(ListenableFuture listenableFuture, zzfpj zzfpjVar, zzfoz zzfozVar) {
        zzh(listenableFuture, zzfpjVar, zzfozVar, true);
    }

    public static void zzf(ListenableFuture listenableFuture, zzfpj zzfpjVar, zzfoz zzfozVar) {
        if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
            zzhav.zzr(zzhan.zzw(listenableFuture), new zzfpg(zzfpjVar, zzfozVar), zzcew.zzh);
        }
    }

    public static int zzg(zzfkd zzfkdVar) {
        int iZzg = com.google.android.gms.ads.nonagon.signalgeneration.zzv.zzg(zzfkdVar) - 1;
        return (iZzg == 0 || iZzg == 1) ? 7 : 23;
    }

    private static void zzh(ListenableFuture listenableFuture, zzfpj zzfpjVar, zzfoz zzfozVar, boolean z) {
        if (((Boolean) zzbjo.zzc.zze()).booleanValue()) {
            zzhav.zzr(zzhan.zzw(listenableFuture), new zzfpf(zzfpjVar, zzfozVar, z), zzcew.zzh);
        }
    }
}
