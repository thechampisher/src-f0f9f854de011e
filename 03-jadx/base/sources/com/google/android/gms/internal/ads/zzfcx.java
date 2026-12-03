package com.google.android.gms.internal.ads;

import com.google.android.gms.appset.AppSetIdInfo;
import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzfcx implements zzhad {
    static final /* synthetic */ zzfcx zza = new zzfcx();

    private /* synthetic */ zzfcx() {
    }

    @Override // com.google.android.gms.internal.ads.zzhad
    public final /* synthetic */ ListenableFuture zza(Object obj) {
        AppSetIdInfo appSetIdInfo = (AppSetIdInfo) obj;
        return appSetIdInfo == null ? zzhav.zza(new zzfcz(null, -1)) : zzhav.zza(new zzfcz(appSetIdInfo.getId(), appSetIdInfo.getScope()));
    }
}
