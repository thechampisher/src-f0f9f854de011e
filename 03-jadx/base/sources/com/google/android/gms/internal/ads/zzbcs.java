package com.google.android.gms.internal.ads;

import android.content.Context;
import android.content.pm.ApkChecksum;
import android.content.pm.PackageManager;
import android.content.pm.PackageManager$OnChecksumsReadyListener;
import android.os.Build;
import androidx.exifinterface.media.ExifInterface;
import java.security.cert.CertificateEncodingException;
import java.util.List;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Executor;
import kotlin.io.path.ExceptionsCollector$$ExternalSyntheticApiModelOutline0;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzbcs {
    public static String zza(Context context, String str, List list, Executor executor) throws ExecutionException, InterruptedException, PackageManager.NameNotFoundException, CertificateEncodingException {
        if (Build.VERSION.SDK_INT <= 30 && !Build.VERSION.CODENAME.equals(ExifInterface.LATITUDE_SOUTH)) {
            return null;
        }
        final zzhbo zzhboVarZze = zzhbo.zze();
        context.getPackageManager().requestChecksums(str, false, 8, list, new PackageManager$OnChecksumsReadyListener() { // from class: com.google.android.gms.internal.ads.zzbcr
            public final /* synthetic */ void onChecksumsReady(List list2) {
                zzhbo zzhboVar = zzhboVarZze;
                if (list2 == null) {
                    zzhboVar.zza((Object) null);
                    return;
                }
                try {
                    int size = list2.size();
                    for (int i = 0; i < size; i++) {
                        ApkChecksum apkChecksumM12605m = ExceptionsCollector$$ExternalSyntheticApiModelOutline0.m12605m(list2.get(i));
                        if (apkChecksumM12605m.getType() == 8) {
                            zzhboVar.zza(zzbbf.zza(apkChecksumM12605m.getValue()));
                            return;
                        }
                    }
                    zzhboVar.zza((Object) null);
                } catch (Throwable unused) {
                    zzhboVar.zza((Object) null);
                }
            }
        });
        return (String) zzhboVarZze.get();
    }
}
