package com.google.android.gms.internal.ads;

import android.content.Context;
import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgbn {
    private static zzgbn zzb;
    final zzgbj zza;

    private zzgbn(Context context) {
        this.zza = zzgbj.zza(context);
        zzgbi.zza(context);
    }

    public static final zzgbn zza(Context context) {
        zzgbn zzgbnVar;
        synchronized (zzgbn.class) {
            if (zzb == null) {
                zzb = new zzgbn(context);
            }
            zzgbnVar = zzb;
        }
        return zzgbnVar;
    }

    public final void zzb(zzgbh zzgbhVar) throws IOException {
        synchronized (zzgbn.class) {
            zzgbj zzgbjVar = this.zza;
            zzgbjVar.zzf("vendor_scoped_gpid_v2_id");
            zzgbjVar.zzf("vendor_scoped_gpid_v2_creation_time");
        }
    }
}
