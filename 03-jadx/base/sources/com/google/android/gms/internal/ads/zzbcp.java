package com.google.android.gms.internal.ads;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.concurrent.Callable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzbcp implements Callable {
    protected final zzbbc zza;
    protected final String zzb;
    protected final String zzc;
    protected final zzaww zzd;
    protected Method zze;
    protected final int zzf;
    protected final int zzg;

    public zzbcp(zzbbc zzbbcVar, String str, String str2, zzaww zzawwVar, int i, int i2) {
        getClass().getSimpleName();
        this.zza = zzbbcVar;
        this.zzb = str;
        this.zzc = str2;
        this.zzd = zzawwVar;
        this.zzf = i;
        this.zzg = i2;
    }

    @Override // java.util.concurrent.Callable
    public final /* bridge */ /* synthetic */ Object call() throws Exception {
        int i;
        try {
            long jNanoTime = System.nanoTime();
            zzbbc zzbbcVar = this.zza;
            Method methodZzo = zzbbcVar.zzo(this.zzb, this.zzc);
            this.zze = methodZzo;
            if (methodZzo == null) {
                return null;
            }
            zza();
            zzazt zzaztVarZzh = zzbbcVar.zzh();
            if (zzaztVarZzh == null || (i = this.zzf) == Integer.MIN_VALUE) {
                return null;
            }
            zzaztVarZzh.zza(this.zzg, i, (System.nanoTime() - jNanoTime) / 1000, null, null);
            return null;
        } catch (IllegalAccessException | InvocationTargetException unused) {
            return null;
        }
    }

    protected abstract void zza() throws IllegalAccessException, InvocationTargetException;
}
