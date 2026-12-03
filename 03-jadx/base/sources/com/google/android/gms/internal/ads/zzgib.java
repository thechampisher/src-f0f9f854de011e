package com.google.android.gms.internal.ads;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzgib implements zzgia {
    private final String zza;
    private final String zzb;
    private final zzggx zzc;
    private final zzaww zzd;
    private final zzgpf zze;

    public zzgib(String str, String str2, zzaww zzawwVar, zzggx zzggxVar, zzgpf zzgpfVar) {
        this.zza = str;
        this.zzb = str2;
        this.zzd = zzawwVar;
        this.zzc = zzggxVar;
        this.zze = zzgpfVar;
    }

    @Override // java.util.concurrent.Callable
    public final /* bridge */ /* synthetic */ Object call() throws Exception {
        try {
            this.zze.zza();
            Method methodZzc = this.zzc.zzc(this.zza, this.zzb);
            if (methodZzc != null) {
                zza(methodZzc, this.zzd);
            }
            this.zze.zzc();
            return null;
        } catch (Throwable th) {
            try {
                this.zze.zzb(th);
                throw th;
            } catch (Throwable th2) {
                this.zze.zzc();
                throw th2;
            }
        }
    }

    protected abstract void zza(Method method, zzaww zzawwVar) throws IllegalAccessException, InvocationTargetException;
}
