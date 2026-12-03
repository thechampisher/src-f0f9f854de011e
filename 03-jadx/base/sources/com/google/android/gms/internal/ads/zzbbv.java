package com.google.android.gms.internal.ads;

import java.util.concurrent.Callable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbbv implements Callable {
    private final zzbbc zza;
    private final zzaww zzb;

    public zzbbv(zzbbc zzbbcVar, zzaww zzawwVar) {
        this.zza = zzbbcVar;
        this.zzb = zzawwVar;
    }

    @Override // java.util.concurrent.Callable
    public final /* bridge */ /* synthetic */ Object call() throws Exception {
        zzbbc zzbbcVar = this.zza;
        if (zzbbcVar.zzm() != null) {
            zzbbcVar.zzm().get();
        }
        zzaxw zzaxwVarZzl = zzbbcVar.zzl();
        if (zzaxwVarZzl == null) {
            return null;
        }
        try {
            zzaww zzawwVar = this.zzb;
            synchronized (zzawwVar) {
                try {
                    zzawwVar.zzaY(zzaxwVarZzl.zzaN(), zzicn.zza());
                } catch (Throwable th) {
                    throw th;
                }
            }
            return null;
        } catch (zzids | NullPointerException unused) {
            return null;
        }
    }
}
