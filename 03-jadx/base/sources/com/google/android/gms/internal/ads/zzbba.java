package com.google.android.gms.internal.ads;

import android.content.Context;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbba implements Runnable {
    final /* synthetic */ int zza;
    final /* synthetic */ zzbbc zzb;

    zzbba(zzbbc zzbbcVar, int i, boolean z) {
        this.zza = i;
        Objects.requireNonNull(zzbbcVar);
        this.zzb = zzbbcVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        zzaxw zzaxwVarZza;
        int i = this.zza;
        zzbbc zzbbcVar = this.zzb;
        if (i > 0) {
            try {
                Thread.sleep(i * 1000);
            } catch (InterruptedException unused) {
            }
        }
        try {
            Context context = zzbbcVar.zza;
            zzaxwVarZza = zzfwo.zza(context, context.getPackageName(), Integer.toString(context.getPackageManager().getPackageInfo(context.getPackageName(), 0).versionCode));
        } catch (Throwable unused2) {
            zzaxwVarZza = null;
        }
        zzbbc zzbbcVar2 = this.zzb;
        zzbbcVar2.zzs(zzaxwVarZza);
        int i2 = this.zza;
        if (i2 < 4) {
            if (zzaxwVarZza != null && zzaxwVarZza.zza() && !zzaxwVarZza.zzb().equals("0000000000000000000000000000000000000000000000000000000000000000") && zzaxwVarZza.zzg() && zzaxwVarZza.zzh().zza() && zzaxwVarZza.zzh().zzb() != -2) {
                return;
            }
            zzbbcVar2.zzp(i2 + 1, true);
        }
    }
}
