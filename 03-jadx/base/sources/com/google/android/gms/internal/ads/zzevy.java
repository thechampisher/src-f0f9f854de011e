package com.google.android.gms.internal.ads;

import com.google.android.gms.common.util.Strings;
import com.google.common.util.concurrent.ListenableFuture;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzevy implements zzfbp {
    private final zzfgj zza;

    zzevy(zzfgj zzfgjVar) {
        this.zza = zzfgjVar;
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final ListenableFuture zza() {
        zzfgj zzfgjVar = this.zza;
        if (zzfgjVar == null) {
            return zzhav.zza(new zzevx(null));
        }
        String strZza = zzfgjVar.zza();
        return Strings.isEmptyOrWhitespace(strZza) ? zzhav.zza(new zzevx(null)) : zzhav.zza(new zzevx(strZza));
    }

    @Override // com.google.android.gms.internal.ads.zzfbp
    public final int zzb() {
        return 15;
    }
}
