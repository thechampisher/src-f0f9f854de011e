package com.google.android.gms.internal.mlkit_translate;

import java.util.Iterator;
import org.json.JSONObject;

/* JADX INFO: compiled from: com.google.mlkit:translate@@17.0.3 */
/* JADX INFO: loaded from: classes7.dex */
public final /* synthetic */ class zzvu implements Iterable {
    public final /* synthetic */ JSONObject zza;

    @Override // java.lang.Iterable
    public final Iterator iterator() {
        long j = zzvy.zza;
        return this.zza.keys();
    }
}
