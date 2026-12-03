package com.google.android.gms.internal.ads;

import com.google.android.gms.appset.AppSetIdInfo;
import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final /* synthetic */ class zzeuz implements zzhad {
    static final /* synthetic */ zzeuz zza = new zzeuz();

    private /* synthetic */ zzeuz() {
    }

    @Override // com.google.android.gms.internal.ads.zzhad
    public final /* synthetic */ ListenableFuture zza(Object obj) {
        AppSetIdInfo appSetIdInfo = (AppSetIdInfo) obj;
        return appSetIdInfo == null ? zzhav.zza(new zzevd(null, -1)) : zzhav.zza(new zzevd(appSetIdInfo.getId(), appSetIdInfo.getScope()));
    }
}
