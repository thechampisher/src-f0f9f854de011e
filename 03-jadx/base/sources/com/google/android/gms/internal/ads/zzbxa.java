package com.google.android.gms.internal.ads;

import android.content.DialogInterface;
import android.content.Intent;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbxa implements DialogInterface.OnClickListener {
    final /* synthetic */ zzbxc zza;

    zzbxa(zzbxc zzbxcVar) {
        Objects.requireNonNull(zzbxcVar);
        this.zza = zzbxcVar;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i) {
        zzbxc zzbxcVar = this.zza;
        Intent intentZzb = zzbxcVar.zzb();
        com.google.android.gms.ads.internal.zzt.zzc();
        com.google.android.gms.ads.internal.util.zzs.zzY(zzbxcVar.zzc(), intentZzb);
    }
}
