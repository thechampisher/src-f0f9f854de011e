package com.google.android.gms.internal.ads;

import android.content.Context;
import java.lang.reflect.InvocationTargetException;
import java.util.List;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbcf extends zzbcp {
    private List zzh;
    private final Context zzi;

    public zzbcf(zzbbc zzbbcVar, String str, String str2, zzaww zzawwVar, int i, int i2, Context context) {
        super(zzbbcVar, "XXF2CX++qjQzFfJDmqd+84h356GlStFLqQSTRbbce/csPkd7M5mpQw1l7igXWffL", "FGCYjW2JaOcRH3mqSkgHIxbWzEwOVje6sx286yuA1xM=", zzawwVar, i, 31);
        this.zzh = null;
        this.zzi = context;
    }

    @Override // com.google.android.gms.internal.ads.zzbcp
    protected final void zza() throws IllegalAccessException, InvocationTargetException {
        zzaww zzawwVar = this.zzd;
        zzawwVar.zzq(-1L);
        zzawwVar.zzr(-1L);
        Context contextZzb = this.zzi;
        if (contextZzb == null) {
            contextZzb = this.zza.zzb();
        }
        if (this.zzh == null) {
            this.zzh = (List) this.zze.invoke(null, contextZzb);
        }
        List list = this.zzh;
        if (list == null || list.size() != 2) {
            return;
        }
        synchronized (zzawwVar) {
            zzawwVar.zzq(((Long) this.zzh.get(0)).longValue());
            zzawwVar.zzr(((Long) this.zzh.get(1)).longValue());
        }
    }
}
