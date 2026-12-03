package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.RemoteException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzeda {
    private final Context zza;
    private zzarh zzb;

    zzeda(Context context) {
        this.zza = context;
    }

    public final void zza() {
        this.zzb = zzarg.zza(this.zza);
    }

    public final void zzb(zzark zzarkVar) {
        this.zzb.zzb(zzarkVar);
    }

    public final void zzc() {
        this.zzb.zzc();
    }

    public final zzarl zzd() {
        try {
            zzarh zzarhVar = this.zzb;
            if (zzarhVar == null || !zzarhVar.zza()) {
                return null;
            }
            return zzarhVar.zzd();
        } catch (RemoteException unused) {
            return null;
        }
    }
}
