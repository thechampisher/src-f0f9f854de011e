package com.google.android.gms.internal.ads;

import android.util.DisplayMetrics;
import android.view.View;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzgig extends zzgib {
    private final DisplayMetrics zza;
    private final View zzb;

    zzgig(zzaww zzawwVar, zzggx zzggxVar, DisplayMetrics displayMetrics, View view, zzgph zzgphVar) {
        super("8I/XlSBeT3tBjLeIE2paC6mF24sLYoafQk4qjTOEZP5H+0OvuAqvRNXoaDeqSNp0", "DAAqVAU58Xxt/32HFMBO3QUWO7KAUC03lTF+D65e5O8=", zzawwVar, zzggxVar, zzgphVar.zza(124));
        this.zza = displayMetrics;
        this.zzb = view;
    }

    @Override // com.google.android.gms.internal.ads.zzgib
    protected final void zza(Method method, zzaww zzawwVar) throws IllegalAccessException, InvocationTargetException {
        View view = this.zzb;
        if (view == null) {
            return;
        }
        Object objInvoke = method.invoke("", this.zza, view);
        objInvoke.getClass();
        Long[] lArr = (Long[]) objInvoke;
        zzaxu zzaxuVarZza = zzaxv.zza();
        zzaxuVarZza.zzb(lArr[2].longValue());
        zzaxuVarZza.zzc(lArr[1].longValue());
        zzaxuVarZza.zzd(lArr[0].longValue());
        zzaxuVarZza.zza(lArr[3].longValue());
        zzaxuVarZza.zze(lArr[4].longValue());
        zzawwVar.zzM((zzaxv) zzaxuVarZza.zzbu());
    }
}
