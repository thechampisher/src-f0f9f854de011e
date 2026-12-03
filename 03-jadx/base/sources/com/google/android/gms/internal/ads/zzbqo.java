package com.google.android.gms.internal.ads;

import android.os.ParcelFileDescriptor;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbqo extends zzbql {
    final /* synthetic */ zzcfb zza;

    zzbqo(zzbqp zzbqpVar, zzcfb zzcfbVar) {
        this.zza = zzcfbVar;
        Objects.requireNonNull(zzbqpVar);
    }

    @Override // com.google.android.gms.internal.ads.zzbqm
    public final void zzb(ParcelFileDescriptor parcelFileDescriptor) {
        this.zza.zzc(parcelFileDescriptor);
    }
}
