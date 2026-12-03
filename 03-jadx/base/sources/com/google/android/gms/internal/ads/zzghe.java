package com.google.android.gms.internal.ads;

import android.app.Activity;
import android.view.View;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzghe extends zzgib {
    private final Activity zza;
    private final View zzb;

    zzghe(zzaww zzawwVar, zzggx zzggxVar, View view, Activity activity, zzgph zzgphVar) {
        super("vHVbss8pw1Cpnxa+PMwS+HqvkYaWBQAIcFfY+FwdQ2tWvE3LPpZAADuI68WVxWes", "ri7nMNpYfS5JOjamXgVP7WWe2AZppaDil2fVwn8UTH0=", zzawwVar, zzggxVar, zzgphVar.zza(111));
        this.zzb = view;
        this.zza = activity;
    }

    @Override // com.google.android.gms.internal.ads.zzgib
    protected final void zza(Method method, zzaww zzawwVar) throws IllegalAccessException, InvocationTargetException {
        Object[] objArr = (Object[]) method.invoke("", this.zzb, this.zza);
        objArr.getClass();
        Object[] objArr2 = objArr;
        synchronized (zzawwVar) {
            zzawwVar.zzS(((Long) objArr2[0]).longValue());
            zzawwVar.zzT(((Long) objArr2[1]).longValue());
            zzawwVar.zzU((String) objArr2[2]);
        }
    }
}
