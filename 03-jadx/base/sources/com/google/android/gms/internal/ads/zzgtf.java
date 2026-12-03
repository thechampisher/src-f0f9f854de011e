package com.google.android.gms.internal.ads;

import java.io.Serializable;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgtf {
    public static zzgtb zza(zzgtb zzgtbVar) {
        if ((zzgtbVar instanceof zzgte) || (zzgtbVar instanceof zzgtc)) {
            return zzgtbVar;
        }
        return zzgtbVar instanceof Serializable ? new zzgtc(zzgtbVar) : new zzgte(zzgtbVar);
    }
}
