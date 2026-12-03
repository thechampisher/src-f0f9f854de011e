package com.google.android.gms.internal.ads;

import java.lang.reflect.InvocationTargetException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbch extends zzbcp {
    private final StackTraceElement[] zzh;

    public zzbch(zzbbc zzbbcVar, String str, String str2, zzaww zzawwVar, int i, int i2, StackTraceElement[] stackTraceElementArr) {
        super(zzbbcVar, "X/GUPFxOS4avlKtq36LXcZb7PXup/zZuW1HHrjvnbrOdArq87fiVHm1/XdqEH3+6", "yUIicuApz/OaGeh0f0RdAIADq1zJ0l0UU+b4jbryt0s=", zzawwVar, i, 45);
        this.zzh = stackTraceElementArr;
    }

    @Override // com.google.android.gms.internal.ads.zzbcp
    protected final void zza() throws IllegalAccessException, InvocationTargetException {
        StackTraceElement[] stackTraceElementArr = this.zzh;
        if (stackTraceElementArr != null) {
            zzbat zzbatVar = new zzbat((String) this.zze.invoke(null, stackTraceElementArr));
            zzaww zzawwVar = this.zzd;
            synchronized (zzawwVar) {
                zzawwVar.zzC(zzbatVar.zza.longValue());
                if (zzbatVar.zzb.booleanValue()) {
                    zzawwVar.zzag(true != zzbatVar.zzc.booleanValue() ? 2 : 1);
                } else {
                    zzawwVar.zzag(3);
                }
            }
        }
    }
}
