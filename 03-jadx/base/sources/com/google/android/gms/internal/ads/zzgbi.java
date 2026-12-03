package com.google.android.gms.internal.ads;

import android.content.Context;
import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgbi {
    private static zzgbi zzb;
    final zzgbj zza;

    private zzgbi(Context context) {
        this.zza = zzgbj.zza(context);
    }

    public static final zzgbi zza(Context context) {
        zzgbi zzgbiVar;
        synchronized (zzgbi.class) {
            if (zzb == null) {
                zzb = new zzgbi(context);
            }
            zzgbiVar = zzb;
        }
        return zzgbiVar;
    }

    public final void zzb(boolean z) throws IOException {
        synchronized (zzgbi.class) {
            zzgbj zzgbjVar = this.zza;
            zzgbjVar.zzb("paidv2_publisher_option", Boolean.valueOf(z));
            if (!z) {
                zzgbjVar.zzf("paidv2_creation_time");
                zzgbjVar.zzf("paidv2_id");
                zzgbjVar.zzf("vendor_scoped_gpid_v2_id");
                zzgbjVar.zzf("vendor_scoped_gpid_v2_creation_time");
            }
        }
    }

    public final boolean zzc() {
        boolean zZze;
        synchronized (zzgbi.class) {
            zZze = this.zza.zze("paidv2_publisher_option", true);
        }
        return zZze;
    }

    public final void zzd(boolean z) throws IOException {
        synchronized (zzgbi.class) {
            this.zza.zzb("paidv2_user_option", Boolean.valueOf(z));
        }
    }

    public final boolean zze() {
        boolean zZze;
        synchronized (zzgbi.class) {
            zZze = this.zza.zze("paidv2_user_option", true);
        }
        return zZze;
    }
}
