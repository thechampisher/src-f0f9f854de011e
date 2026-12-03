package com.google.android.gms.internal.ads;

import android.content.pm.ApkChecksum;
import android.content.pm.PackageManager$OnChecksumsReadyListener;
import java.util.List;
import kotlin.io.path.ExceptionsCollector$$ExternalSyntheticApiModelOutline0;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzayu implements PackageManager$OnChecksumsReadyListener {
    final zzhbo zza = zzhbo.zze();

    public final void onChecksumsReady(List list) {
        if (list == null) {
            this.zza.zza("");
            return;
        }
        try {
            int size = list.size();
            for (int i = 0; i < size; i++) {
                ApkChecksum apkChecksumM12605m = ExceptionsCollector$$ExternalSyntheticApiModelOutline0.m12605m(list.get(i));
                if (apkChecksumM12605m.getType() == 8) {
                    zzhbo zzhboVar = this.zza;
                    zzgyh zzgyhVarZzi = zzgyh.zzn().zzi();
                    byte[] value = apkChecksumM12605m.getValue();
                    zzhboVar.zza(zzgyhVarZzi.zzj(value, 0, value.length));
                    return;
                }
            }
        } catch (Throwable unused) {
        }
        this.zza.zza("");
    }
}
