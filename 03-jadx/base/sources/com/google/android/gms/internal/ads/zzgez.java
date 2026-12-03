package com.google.android.gms.internal.ads;

import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzgez implements zzhad {
    static final /* synthetic */ zzgez zza = new zzgez();

    private /* synthetic */ zzgez() {
    }

    @Override // com.google.android.gms.internal.ads.zzhad
    public final /* synthetic */ ListenableFuture zza(Object obj) {
        final zzgev zzgevVar = (zzgev) obj;
        return zzhav.zzk(zzgevVar.zzb(), new zzgsa() { // from class: com.google.android.gms.internal.ads.zzgfa
            @Override // com.google.android.gms.internal.ads.zzgsa
            public final /* synthetic */ Object apply(Object obj2) {
                return zzgevVar;
            }
        }, zzhbm.zza());
    }
}
