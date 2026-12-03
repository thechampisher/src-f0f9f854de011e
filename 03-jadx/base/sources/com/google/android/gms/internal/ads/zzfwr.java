package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.Looper;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfwr {
    private final Context zza;
    private final Looper zzb;

    public zzfwr(Context context, Looper looper) {
        this.zza = context;
        this.zzb = looper;
    }

    public final void zza(String str) {
        zzfxb zzfxbVarZza = zzfxd.zza();
        Context context = this.zza;
        zzfxbVarZza.zza(context.getPackageName());
        zzfxbVarZza.zzc(2);
        zzfwz zzfwzVarZza = zzfxa.zza();
        zzfwzVarZza.zza(str);
        zzfwzVarZza.zzb(2);
        zzfxbVarZza.zzb(zzfwzVarZza);
        new zzfws(context, this.zzb, (zzfxd) zzfxbVarZza.zzbu()).zza();
    }
}
