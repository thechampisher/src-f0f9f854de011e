package com.google.android.gms.internal.mlkit_translate;

import com.google.mlkit.common.sdkinternal.LazyInstanceMap;
import com.google.mlkit.common.sdkinternal.MlKitContext;
import com.google.mlkit.common.sdkinternal.SharedPrefManager;

/* JADX INFO: compiled from: com.google.mlkit:translate@@17.0.3 */
/* JADX INFO: loaded from: classes7.dex */
final class zzvk extends LazyInstanceMap {
    private zzvk() {
        throw null;
    }

    /* synthetic */ zzvk(zzvj zzvjVar) {
    }

    @Override // com.google.mlkit.common.sdkinternal.LazyInstanceMap
    protected final /* bridge */ /* synthetic */ Object create(Object obj) {
        zzus zzusVar = (zzus) obj;
        MlKitContext mlKitContext = MlKitContext.getInstance();
        return new zzuy(mlKitContext.getApplicationContext(), (SharedPrefManager) mlKitContext.get(SharedPrefManager.class), new zzut(MlKitContext.getInstance().getApplicationContext(), zzusVar), zzusVar.zzb());
    }
}
