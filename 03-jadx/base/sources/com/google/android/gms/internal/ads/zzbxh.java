package com.google.android.gms.internal.ads;

import android.content.DialogInterface;
import java.util.Objects;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
final class zzbxh implements DialogInterface.OnClickListener {
    final /* synthetic */ zzbxi zza;

    zzbxh(zzbxi zzbxiVar) {
        Objects.requireNonNull(zzbxiVar);
        this.zza = zzbxiVar;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i) {
        this.zza.zzg("User canceled the download.");
    }
}
