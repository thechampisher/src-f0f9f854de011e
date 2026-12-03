package com.google.android.gms.internal.ads;

import android.content.Context;
import java.io.IOException;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgbl extends zzgbk {
    private static zzgbl zzd;

    private zzgbl(Context context) {
        super(context, "paidv1_id", "paidv1_creation_time", "PaidV1LifecycleImpl");
    }

    public static final zzgbl zzh(Context context) {
        zzgbl zzgblVar;
        synchronized (zzgbl.class) {
            if (zzd == null) {
                zzd = new zzgbl(context);
            }
            zzgblVar = zzd;
        }
        return zzgblVar;
    }

    public final zzgbh zzi(long j, boolean z) throws IOException {
        zzgbh zzgbhVarZza;
        synchronized (zzgbl.class) {
            zzgbhVarZza = zza(null, null, j, z);
        }
        return zzgbhVarZza;
    }

    public final zzgbh zzj(String str, String str2, long j, boolean z) throws IOException {
        zzgbh zzgbhVarZza;
        synchronized (zzgbl.class) {
            zzgbhVarZza = zza(str, str2, j, z);
        }
        return zzgbhVarZza;
    }

    public final void zzk() throws IOException {
        synchronized (zzgbl.class) {
            zzc(false);
        }
    }

    public final void zzl() throws IOException {
        synchronized (zzgbl.class) {
            zzc(true);
        }
    }
}
