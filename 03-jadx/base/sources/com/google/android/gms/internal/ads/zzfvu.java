package com.google.android.gms.internal.ads;

import java.util.HashSet;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public abstract class zzfvu extends zzfvv {
    protected final HashSet zza;
    protected final JSONObject zzb;
    protected final long zzc;

    public zzfvu(zzfvn zzfvnVar, HashSet hashSet, JSONObject jSONObject, long j) {
        super(zzfvnVar);
        this.zza = new HashSet(hashSet);
        this.zzb = jSONObject;
        this.zzc = j;
    }
}
